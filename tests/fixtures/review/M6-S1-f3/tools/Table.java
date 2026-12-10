import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.function.UnaryOperator;
import javax.tools.ToolProvider;

/**
 * The reviewer's driver for M6-S1-f3 (docs/reviews/M6-S1-f3.md, the step on the diff). It copies a helper source, inserts
 * RvPlant's calls at the helper's label strings, compiles the copy with RvPlant.java, and runs each case as the helper runs:
 * java as NativeDomain.command gives it, a fixed environment, stdin /dev/null, stdout and stderr to files beneath the owner (the
 * scratch), the store denied. The command is the census `bash -c 'ls /proc/$$/fd; echo reached'` unless the case says otherwise:
 * bash forks ls, so ls lists bash's own table at the command's start.
 *
 *   java Table check  <tools dir> <helper.java> <work>               the cases on the helper; exit 0 when every case is ok
 *   java Table plants <tools dir> <helper.java> <work>               each wrong form of execute: its cases must be red
 *   java Table record <tools dir> <main helper> <branch helper> <work>   (p4) on both helpers, and the cases on main's
 */
public final class Table {
    static final String TABLE = "0\n1\n2\nreached\n";
    static final List<String> CENSUS = List.of("/usr/bin/bash", "-c", "ls /proc/$$/fd; echo reached");
    static final String STOP = "STOP: domain helper failed: ";
    static final String OUTSIDE_1 = STOP + "java.io.IOException: descriptor 1 is outside the allowed pipe/socket/null/write grants: ";

    record Run(int exit, String out, String err, String outside, String target) {
        public String toString() {
            return "exit " + exit + ", stdout " + show(out) + ", stderr " + show(err) + ", outside " + show(outside) + ", target " + show(target);
        }
    }
    static String show(String s) { return "<" + s.replace("\n", "\\n") + ">"; }
    interface Judge { String why(Run run); }       // null when the run is as the case says
    /** file: what RV_FILE names (denied, own, outside, tmp, target); tmp: --tmp; command: null for the census. */
    record Case(String name, String mode, String file, boolean tmp, List<String> command, String says, Judge judge) {}

    static Judge table(String plantLine) {
        return r -> r.exit != 0 ? "exit " + r.exit : !r.out.equals(TABLE) ? "the command's table is not 0, 1, 2"
                : plantLine != null && !r.err.contains(plantLine) ? "the plant did not act" : !r.outside.isEmpty() ? "the outside file was written" : null;
    }
    static Judge stop(String line) {
        return r -> r.exit != 2 ? "exit " + r.exit : !r.err.contains(line) ? "no stop line" : !r.out.isEmpty() ? "stdout written"
                : !r.outside.isEmpty() ? "the outside file was written" : !r.target.isEmpty() ? "the target file was written" : null;
    }
    static final List<Case> CASES = List.of(
        new Case("restore1", "restore1", "outside", false, null,
            "another thread puts the outside file on 1 after the start check and puts the old 1 back after step 1: the copy holds the outside file, so step 2 stops (/proc/thread-self, not the leader's /proc/self)",
            r -> { String w = stop(OUTSIDE_1).why(r); return w != null ? w : r.err.contains("rv: acted restore1 step1") ? null : "the plant's second act missing"; }),
        new Case("closed1", "closed1", "outside", false, null,
            "another thread closes 1 after the start check: the copy has no 1, so step 2 stops",
            stop(STOP + "java.nio.file.NoSuchFileException: /proc/thread-self/fd/1")),
        new Case("tmp1", "dup1", "tmp", false, null,
            "another thread puts a /tmp file on 1 after the start check, no --tmp: step 2 stops (the re-check has the run's tmp)",
            r -> { String w = stop(STOP + "java.io.IOException: descriptor 1 is outside the allowed pipe/socket/null/write grants: /tmp/").why(r);
                   return w; }),
        new Case("tmp1-granted", "dup1", "tmp", true, null,
            "the same with --tmp: 1 is beneath a write grant, so the command runs and writes its table there",
            r -> r.exit != 0 ? "exit " + r.exit : !r.target.equals(TABLE) ? "the /tmp file is not the command's table" : !r.out.isEmpty() ? "stdout written" : null),
        new Case("scratch1", "dup1", "target", false, null,
            "another thread puts a scratch file on 1 after the start check: allowed (the re-check has the run's scratch), the command writes there",
            r -> r.exit != 0 ? "exit " + r.exit : !r.target.equals(TABLE) ? "the scratch file is not the command's table" : !r.out.isEmpty() ? "stdout written" : null),
        new Case("before200", "before200", "denied", false, null,
            "another thread outside the domain opens the denied file without O_CLOEXEC and dup2s it to 200 after the start check, before step 1 (U2)",
            table("rv: acted before200 restrict")),
        new Case("high", "high", "denied", false, null,
            "the same at the open-files soft limit less one: step 1's range reaches the table's last slot",
            table("rv: acted high restrict")),
        new Case("after3-200", "after3-200", "denied", false, null,
            "the same after step 3 (U1, Psi4's member): it lands in the old table only",
            table("rv: acted after3-200 step3")),
        new Case("own-between", "own-between", "own", false, null,
            "the exec'ing thread itself opens a scratch file without O_CLOEXEC and dup2s it to 202 between step 2 and step 3 (U4: step 3 marks it)",
            table("rv: acted own-between before3")),
        new Case("p8", "p8", "own", false, null,
            "a thread the exec'ing thread starts after step 1 opens a scratch file without O_CLOEXEC onto 201 after step 3 (U4, O2: step 3 leaves it on the first copy)",
            table("rv: acted p8 step3")),
        new Case("refused", "", "denied", false, List.of("@true"),
            "the command lies in the denied store: Landlock refuses the execve, and the helper stops with exit 2 on a whole JVM (U6, O1)",
            stop(STOP + "java.io.IOException: execve: errno 13")));
    static final int CHURN_RUNS = 6;
    static final Case CHURN = new Case("churn", "churn", "denied", false, null,
            "another thread outside the domain makes descriptors without close-on-exec for the whole run (open, pipe2, socketpair, eventfd2, dup2 to 1000-1015) and, from \"restrict self\" on, flips 1 between the outside file and the old 1: every run either stops at step 2 naming descriptor 1 or gives the command 0, 1, 2 only; the outside file is never written",
            r -> {
                if (!r.outside.isEmpty()) return "the outside file was written";
                if (r.exit == 0) return r.out.equals(TABLE) ? null : "the command's table is not 0, 1, 2";
                if (r.exit == 2) return r.err.contains(OUTSIDE_1) && r.out.isEmpty() ? null : "a stop that is not step 2's on descriptor 1";
                return "exit " + r.exit;
            });

    /** The wrong forms of execute, each with the cases that must catch it. */
    record Plant(String name, String says, UnaryOperator<String> edit, List<String> cases) {}
    static String once(String text, String from, String to) {
        int at = text.indexOf(from);
        if (at < 0 || text.indexOf(from, at + 1) >= 0) throw new IllegalArgumentException("not once: " + from);
        return text.substring(0, at) + to + text.substring(at + from.length());
    }
    static final String STEP1 = "require(call(436, 3, 0xffffffffL, 2 | 4), \"close inherited descriptors\");";
    static final String STEP3 = "require(call(436, 3, 0xffffffffL, 2 | 4), \"close before execve\");";
    static final String RECHECK = "        descriptors(scratch, tmp);\n        " + STEP3;
    static final List<Plant> PLANTS = List.of(
        new Plant("W1-self", "the re-check reads /proc/self/fd (the leader's, old table)",
            t -> once(t, "Path.of(\"/proc/thread-self/fd/\" + fd)", "Path.of(\"/proc/self/fd/\" + fd)"), List.of("restore1")),
        new Plant("W2-nounshare", "both steps mark without CLOSE_RANGE_UNSHARE (flags 4)",
            t -> once(once(t, STEP1, STEP1.replace("2 | 4", "4")), STEP3, STEP3.replace("2 | 4", "4")), List.of("after3-200", "churn")),
        new Plant("W3-norecheck", "no re-check of 0, 1 and 2 between the steps",
            t -> once(t, RECHECK, "        " + STEP3), List.of("restore1", "closed1", "tmp1")),
        new Plant("W4-tmpalways", "the re-check always allows /tmp",
            t -> once(t, RECHECK, RECHECK.replace("descriptors(scratch, tmp)", "descriptors(scratch, true)")), List.of("tmp1")),
        new Plant("W5-narrow", "the steps' range ends at 65535",
            t -> once(once(t, STEP1, STEP1.replace("0xffffffffL", "0xffffL")), STEP3, STEP3.replace("0xffffffffL", "0xffffL")), List.of("high")),
        new Plant("W6-nostep3", "no step 3: step 1 alone marks",
            t -> once(t, "        " + STEP3 + "\n", ""), List.of("own-between")),
        new Plant("W7-step3shared", "step 3 marks without CLOSE_RANGE_UNSHARE",
            t -> once(t, STEP3, STEP3.replace("2 | 4", "4")), List.of("p8")),
        new Plant("W8-close1", "step 1 closes (flags 2, round 1's form)",
            t -> once(t, STEP1, STEP1.replace("2 | 4", "2")), List.of("restore1", "refused")),
        new Plant("W9-close3", "step 3 closes (flags 2)",
            t -> once(t, STEP3, STEP3.replace("2 | 4", "2")), List.of("refused")));

    static String insert(String source, String label, String code, boolean after) {
        int hit = source.indexOf(label);
        if (hit < 0 || source.indexOf(label, hit + 1) >= 0) throw new IllegalArgumentException("label must be on one line, once: " + label);
        int at = after ? source.indexOf('\n', hit) + 1 : source.lastIndexOf('\n', hit) + 1;
        return source.substring(0, at) + "        " + code + "\n" + source.substring(at);
    }
    /**
     * "restrict" after "restrict self"; "step1" after "close inherited descriptors"; "before3" before "close before execve" and
     * "step3" after it. A helper without that label (main's, or a wrong form without step 3) has its last step at "close inherited
     * descriptors": there "step3" follows "step1", and "before3" is just before the execve, after the re-check if there is one.
     */
    static String planted(String source) {
        source = once(source, "try { run(args); }", "try { RvPlant.init(); run(args); }");
        source = insert(source, "\"restrict self\"", "RvPlant.at(\"restrict\");", true);
        if (source.contains("\"close before execve\"")) {
            source = insert(source, "\"close inherited descriptors\"", "RvPlant.at(\"step1\");", true);
            source = insert(source, "\"close before execve\"", "RvPlant.at(\"before3\");", false);
            source = insert(source, "\"close before execve\"", "RvPlant.at(\"step3\");", true);
        } else {
            source = insert(source, "\"close inherited descriptors\"", "RvPlant.at(\"step1\"); RvPlant.at(\"step3\");", true);
            source = insert(source, "\"execve\")", "RvPlant.at(\"before3\");", false);
        }
        return source;
    }
    static Path compile(Path tools, String helper, Path work) throws IOException {
        Path src = Files.createDirectories(work.resolve("src")), classes = Files.createDirectories(work.resolve("classes"));
        Files.writeString(src.resolve("NativeDomain.java"), planted(helper));
        Files.copy(tools.resolve("RvPlant.java"), src.resolve("RvPlant.java"), StandardCopyOption.REPLACE_EXISTING);
        var diagnostics = new ByteArrayOutputStream();
        int exit = ToolProvider.getSystemJavaCompiler().run(null, diagnostics, diagnostics, "--release", "21", "--enable-preview", "-nowarn",
                "-Xlint:-preview", "-proc:none", "-d", classes.toString(), src.resolve("NativeDomain.java").toString(), src.resolve("RvPlant.java").toString());
        if (exit != 0) throw new IOException("the planted helper does not compile:\n" + diagnostics.toString(StandardCharsets.UTF_8));
        return classes;
    }

    static int serial;
    static Run run(Path classes, Path base, Case c) throws Exception {
        Path work = Files.createDirectories(base.resolve(c.name() + "-" + (++serial)));
        Path owner = Files.createDirectories(work.resolve("owner")), store = Files.createDirectories(work.resolve("store"));
        Path outside = work.resolve("outside"); Files.writeString(outside, "");
        Path secret = store.resolve("secret"); Files.writeString(secret, "DENIED BYTES\n");
        Path own = owner.resolve("own"); Files.writeString(own, "own bytes\n");
        Path target = owner.resolve("target"); Files.writeString(target, "");
        Path tmp = null;
        try {
            if (c.file().equals("tmp")) { tmp = Files.createTempFile(Path.of("/tmp"), "rv-s1f3-", ".out"); target = tmp; }
            Path deniedTrue = store.resolve("true"); Files.copy(Path.of("/usr/bin/true"), deniedTrue);
            var command = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(), "--enable-preview",
                    "--enable-native-access=ALL-UNNAMED", "-XX:-UsePerfData", "-XX:ErrorFile=" + owner.resolve("hs_err_%p.log"),
                    "--class-path", classes.toString(), "NativeDomain", "--scratch", owner.toString(), "--store", store.toString(),
                    "--deny-read", store.toString()));
            if (c.tmp()) command.add("--tmp");
            command.add("--");
            List<String> target0 = c.command() == null ? CENSUS : c.command();
            for (String word : target0) command.add(word.equals("@true") ? deniedTrue.toString() : word);
            var builder = new ProcessBuilder(command).directory(owner.toFile())
                    .redirectInput(ProcessBuilder.Redirect.from(new File("/dev/null")))
                    .redirectOutput(owner.resolve("stdout").toFile()).redirectError(owner.resolve("stderr").toFile());
            Map<String, String> env = builder.environment(); env.clear();
            env.put("PATH", "/usr/bin:/bin"); env.put("LANG", "C.UTF-8"); env.put("RV_MODE", c.mode());
            env.put("RV_OUTSIDE", outside.toString()); env.put("RV_DENIED", secret.toString());
            env.put("RV_FILE", switch (c.file()) {
                case "denied" -> secret.toString(); case "own" -> own.toString(); case "outside" -> outside.toString();
                case "tmp", "target" -> target.toString(); default -> throw new IllegalArgumentException(c.file()); });
            Process process = builder.start();
            try {
                // A guard for a stuck plant, not a judgement of time: a case takes about a second.
                if (!process.waitFor(120, TimeUnit.SECONDS)) throw new IOException(c.name() + ": stopped making progress");
            } finally { process.descendants().forEach(ProcessHandle::destroyForcibly); process.destroyForcibly(); process.waitFor(); }
            return new Run(process.exitValue(), Files.readString(owner.resolve("stdout")), Files.readString(owner.resolve("stderr")),
                    Files.readString(outside), Files.readString(target));
        } finally { if (tmp != null) Files.deleteIfExists(tmp); }
    }

    /** Runs the cases named (all when null); returns the number that are not as they say. */
    static int cases(Path classes, Path work, List<String> only, boolean quiet, String tag) throws Exception {
        int bad = 0;
        List<Case> list = new ArrayList<>(CASES); for (int i = 0; i < CHURN_RUNS; i++) list.add(CHURN);
        Map<String, Integer> churn = new TreeMap<>();
        for (Case c : list) {
            if (only != null && !only.contains(c.name())) continue;
            Run r = run(classes, work, c);
            String why = c.judge().why(r);
            if (c == CHURN) churn.merge(r.exit == 0 ? "ran" : r.exit == 2 ? "stopped" : "exit " + r.exit, 1, Integer::sum);
            if (why != null) bad++;
            if (!quiet || why != null) {
                System.out.println((why == null ? "ok   " : "FAIL ") + tag + c.name() + (why == null ? "" : ": " + why));
                if (!quiet && c != CHURN) System.out.println("       " + c.says());
                if (why != null || !quiet) System.out.println("       " + r);
            }
        }
        if (!churn.isEmpty() && !quiet) System.out.println("     " + tag + "churn outcomes " + churn);
        return bad;
    }

    public static void main(String[] args) throws Exception {
        Path tools = Path.of(args[1]);
        switch (args[0]) {
            case "check" -> {
                String helper = Files.readString(Path.of(args[2]));
                Path work = Path.of(args[3]);
                int bad = cases(compile(tools, helper, work.resolve("check")), work.resolve("check/runs"), null, false, "");
                System.out.println(CHURN.says());
                System.out.println(bad == 0 ? "cases: all ok" : "cases: " + bad + " FAIL");
                System.exit(bad == 0 ? 0 : 1);
            }
            case "plants" -> {
                String helper = Files.readString(Path.of(args[2]));
                Path work = Path.of(args[3]);
                int missed = 0;
                for (Plant p : PLANTS) {
                    Path dir = work.resolve(p.name());
                    int bad = cases(compile(tools, p.edit().apply(helper), dir), dir.resolve("runs"), p.cases(), true, p.name() + " ");
                    System.out.println((bad > 0 ? "red  " : "MISSED ") + p.name() + " (" + p.says() + "): " + bad + " of its cases " + p.cases() + " FAIL");
                    if (bad == 0) missed++;
                }
                System.out.println(missed == 0 ? "plants: every wrong form is red" : "plants: " + missed + " MISSED");
                System.exit(missed == 0 ? 0 : 1);
            }
            case "forms" -> {                       // writes each wrong form's source, for other drivers to run
                String helper = Files.readString(Path.of(args[2]));
                for (Plant p : PLANTS) Files.writeString(Files.createDirectories(Path.of(args[3], p.name())).resolve("NativeDomain.java"), p.edit().apply(helper));
            }
            case "record" -> {
                String main = Files.readString(Path.of(args[2])), branch = Files.readString(Path.of(args[3]));
                Path work = Path.of(args[4]);
                Path mainClasses = compile(tools, main, work.resolve("main")), branchClasses = compile(tools, branch, work.resolve("branch"));
                List<String> p4 = List.of("/usr/bin/bash", "-c", "IFS= read -r l <&203 && echo \"READ-203 $l\" || echo NO-203");
                Case after = new Case("p4", "p4", "denied", false, p4, "(p4) U5 (ii): ADDFD at 203 on the execve's notification, filter attached after step 1 (main: after its close)", r -> null);
                Case before = new Case("p4-before", "p4-before", "denied", false, p4, "(p4) the filter attached after \"restrict self\", before step 1", r -> null);
                for (var c : List.of(after, before)) {
                    System.out.println("-- branch " + c.name() + ": " + c.says() + "\n   " + run(branchClasses, work.resolve("branch/runs"), c));
                    System.out.println("-- main " + c.name() + ": " + c.says() + "\n   " + run(mainClasses, work.resolve("main/runs"), c));
                }
                System.out.println("-- main's helper against the cases (a record: main has no re-check and one close)");
                int bad = cases(mainClasses, work.resolve("main/runs"), null, false, "main ");
                System.out.println("main: " + bad + " of " + (CASES.size() + CHURN_RUNS) + " not as the branch's cases say");
            }
            default -> throw new IllegalArgumentException(args[0]);
        }
    }
}
