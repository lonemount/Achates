package achates.emit;

import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/**
 * review/M8-T5t: drives the branch's {@code LeanScratch} (compiled from the checkout's source beside the stand-in {@code Emitted})
 * on the plants {@code run.sh} made under {@code T}, one case at a time, with a stand-in {@code lake} first on PATH that appends
 * {@code pwd=<physical cwd> args=[a][b]...} to {@code $MARKER} and prints {@code standin-out}. Each case prints one judged line;
 * {@code run.sh} compares them with {@code expected/probe.txt}.
 *
 * <p>The three Lake starts of the tests, in the forms the branch writes them: {@code query} is EmitterTest's installed-Lean query
 * ({@code run(lake(leanDir(), "env", "lean", file), leanDir(), "", t)}, lines 561 and 639, pinned by {@code run.sh}); {@code build}
 * and {@code attempt} are the scratch helpers themselves.
 */
public final class Probe {
    static Path t;
    static Path root;
    static Path marker;

    public static void main(String[] a) throws Exception {
        t = Path.of(a[0]);
        root = Path.of(a[1]);
        marker = t.resolve("marker");
        Path file = t.resolve("q dir/Query file.lean");
        if (a.length > 2 && a[2].equals("relative")) {
            relative(file);
            return;
        }
        if (a.length > 2 && (a[2].equals("latin1") || a[2].equals("real-latin1"))) {
            latin1(file, a[2].equals("real-latin1"));
            return;
        }
        if (a.length > 2 && a[2].equals("real-relative")) {
            // tools/real-lake.sh, F3 with the real Lake: the working directory is T/f3, achates.lean.dir lean or /proc/self/cwd/lean.
            for (String[] c : F3) {
              for (String mode : List.of("query", "build")) {
                Outcome o = run(Path.of(c[1]), mode, file);
                say("F3." + c[0] + "." + mode + " with the real lake: "
                        + (o.result().contains("M8_T7_R7_CONFIG_EXECUTED") ? "the planted lakefile.lean RAN" : "the planted lakefile.lean did not run")
                        + "; " + o.result());
              }
            }
            // F4 (round 3): the package's require path /proc/self/cwd/../f3/lean, read by Lake's process in the package under T/jtmp.
            Outcome o = run(Path.of("/proc/self/cwd/../f3/lean"), "build", file);
            say("F4.proc-cwd-up.build with the real lake: "
                    + (o.result().contains("M8_T7_R7_CONFIG_EXECUTED") ? "the planted lakefile.lean RAN" : "the planted lakefile.lean did not run")
                    + "; " + o.result());
            return;
        }
        if (a.length > 2 && a[2].equals("real")) {
            // tools/real-lake.sh: F1's plants with the real Lake on PATH: does Lake run the configuration the check did not read?
            for (String p : List.of("f1-direct/lean.planted", "f1-link/lean", "f2/x\n/lean", "f2-link/lean")) {
                for (String mode : List.of("query", "build")) {
                    Outcome o = run(t.resolve(p), mode, file);
                    String name = p.startsWith("f2/") ? "F2.f2-direct" : (p.startsWith("f2") ? "F2." : "F1.") + p.substring(0, p.indexOf('/'));
                    say(name + "." + mode + " with the real lake: "
                            + (o.result().contains("M8_T7_R7_CONFIG_EXECUTED") ? "the planted lakefile.lean RAN" : "the planted lakefile.lean did not run")
                            + "; " + o.result());
                }
            }
            // F4 (round 3): the build's require path, a TOML string Lake decodes: the escape and the quote forms of run.sh.
            for (String[] c : List.of(new String[] {"escape", "f4/co\\u0041/lean"}, new String[] {"quote", "f4/p/lean\" #/../../q/lean"})) {
                Outcome o = run(t.resolve(c[1]), "build", file);
                say("F4." + c[0] + ".build with the real lake: "
                        + (o.result().contains("M8_T7_R7_CONFIG_EXECUTED") ? "the planted lakefile.lean RAN" : "the planted lakefile.lean did not run")
                        + "; " + o.result());
            }
            // The control: the checkout's own lean/ through the helper, the real Lake: Lean runs the file, nothing else is printed.
            Outcome o = run(root.resolve("lean"), "query", file);
            say("the checkout's lean/ with the real lake: " + o.result());
            return;
        }

        // The route's shape: <root>/scripts/lake.sh --root <root> -C <dir> <args...>, root the parent of the real path.
        route("route.plain", t.resolve("clean/lean"), t.resolve("pkg dir"), "env", "lean", "a b.lean", "");
        route("route.link", t.resolve("link-clean/lean"), t.resolve("pkg dir"), "build");
        route("route.ancestor-link", t.resolve("anc/lean"), t.resolve("pkg dir"), "build");
        route("route.dot", Path.of(t + "/clean/lean/."), t.resolve("pkg dir"), "build");
        route("route.real", root.resolve("lean"), root.resolve("lean"), "env", "lean", "x.lean");

        // The helper's refusal: no regular file at <root>/scripts/lake.sh; nothing starts.
        for (String p : List.of("missing", "route-dir", "route-dangling", "route-fifo")) {
            for (String mode : List.of("query", "build", "attempt")) {
                helperRefusal(p + "." + mode, t.resolve(p + "/lean"), t.resolve(p + "/scripts/lake.sh"), mode, file);
            }
        }

        // The route's refusals through the helper: the tree checked is the one whose lean/ the run reads, not the JVM's checkout.
        for (String p : List.of("planted-file", "planted-dir", "planted-dangling", "toolchain", "link-dirty")) {
            for (String mode : List.of("query", "build", "attempt")) {
                processCase(p + "." + mode, t.resolve(p + "/lean"), mode, file);
            }
        }

        // Admitted: the stand-in starts once, in the package, with the arguments unchanged, and its output is the run's.
        for (String p : List.of("clean", "link-clean", "anc")) {
            for (String mode : List.of("query", "build", "attempt")) {
                processCase(p + "." + mode, t.resolve(p + "/lean"), mode, file);
            }
        }
        processCase("real.query", root.resolve("lean"), "query", file);
        processCase("real.build", root.resolve("lean"), "build", file);

        // F1: the real Lean directory is not named lean. Lake reads it (the package's require path, or -C), the check reads the
        // sibling <parent>/lean. The run must not start Lake on a tree the check did not read.
        for (String p : List.of("f1-direct/lean.planted", "f1-link/lean")) {
            for (String mode : List.of("query", "build", "attempt")) {
                mustNotStart("F1." + p.substring(0, p.indexOf('/')) + "." + mode, t.resolve(p), mode, file);
            }
        }

        // F2 (round 2): the real Lean directory is named lean, its parent's name ends in a newline (f2/x\n/lean, the second
        // opinion's lakefile.lean in it), and a clean f2/x/lean is beside it. The route's `root="$(cd "$root" && pwd)"` drops the
        // trailing newline, so the check reads f2/x/lean while Lake reads f2/x\n/lean. Directly, or through a checkout whose lean
        // is a link to it.
        for (String[] c : List.of(new String[] {"f2-direct", "f2/x\n/lean"}, new String[] {"f2-link", "f2-link/lean"})) {
            for (String mode : List.of("query", "build", "attempt")) {
                mustNotStart("F2." + c[0] + "." + mode, t.resolve(c[1]), mode, file);
            }
        }
        // F1's rule is a path component, not a text suffix (round 2): f1-direct/planted-lean, the plant again, ends in "lean".
        for (String mode : List.of("query", "build", "attempt")) {
            mustNotStart("F1.f1-suffix." + mode, t.resolve("f1-direct/planted-lean"), mode, file);
        }

        // F4 (round 3): a build's Lake reads the Lean directory through the package's require path, the text the helper writes
        // into a TOML basic string, which Lake decodes and resolves in its own process. (escape) the checkout f4/co<backslash>u0041
        // (clean), its lean/ as Gradle configures it; the string's escape names the planted sibling f4/coA. (quote) the JVM resolves
        // f4/p/lean" #/../../q/lean to the clean f4/q/lean; the string ends at the quote, at the planted f4/p/lean.
        for (String[] c : List.of(new String[] {"escape", "f4/co\\u0041/lean", "f4/co\\u0041/lean"},
                new String[] {"quote", "f4/p/lean\" #/../../q/lean", "f4/q/lean"})) {
            for (String mode : List.of("build", "attempt")) {
                readsChecked("F4." + c[0] + "." + mode, t.resolve(c[1]), t.resolve(c[2]), mode, file);
            }
        }
        // ... and the admitted builds keep their require: the checked lean/, as Lake's process resolves it.
        for (String[] c : List.of(new String[] {"clean", "build"}, new String[] {"clean", "attempt"}, new String[] {"link-clean", "build"},
                new String[] {"anc", "build"})) {
            requiresChecked("F4.control." + c[0] + "." + c[1], t.resolve(c[0] + "/lean"), t.resolve("clean/lean"), c[1], file);
        }
        requiresChecked("F4.control.real.build", root.resolve("lean"), root.resolve("lean"), "build", file);
    }

    /** F3's two Lean directories: the relative {@code lean}, and an absolute path that each process resolves from its own working directory. */
    static final List<String[]> F3 = List.of(new String[] {"relative", "lean"}, new String[] {"proc-cwd", "/proc/self/cwd/lean"});

    /**
     * F3 (round 2), run by {@code run.sh} in a second JVM whose working directory is {@code T/f3}: {@code achates.lean.dir} is
     * the relative {@code lean} or {@code /proc/self/cwd/lean}. The helper checks {@code T/f3/lean} (its real path, in the JVM);
     * the query's process starts in that directory and the route runs {@code env -C <the same text>}, which resolves it again,
     * from there: {@code T/f3/lean/lean}, which holds the second opinion's lakefile.lean. Lake must start in the checked lean/
     * (or in the package, for a build), or not at all.
     */
    static void relative(Path file) throws Exception {
        Path checked = t.resolve("f3/lean");
        for (String[] c : F3) {
            for (String mode : List.of("query", "build", "attempt")) {
                Outcome o = run(Path.of(c[1]), mode, file);
                String want = mode.equals("query") ? "pwd=" + checked + " " : "pwd=" + t.resolve("jtmp/achates-emit-");
                boolean ok = o.starts().isEmpty() ? o.failed() : o.starts().size() == 1 && o.starts().get(0).startsWith(want);
                say("F3." + c[0] + "." + mode + ": " + (ok ? "Lake started in the checked lean/ (or the package), or not at all"
                        : "lake started on a tree the check did not read " + o.starts() + " (" + o.result() + ")"));
            }
        }
        // F4 (round 3), in this JVM's directory T/f3: /proc/self/cwd/../f3/lean is T/f3/lean to the JVM, which checks it, and
        // T/jtmp/f3/lean (planted) to Lake's process, whose directory is the package under T/jtmp.
        for (String mode : List.of("build", "attempt")) {
            readsChecked("F4.proc-cwd-up." + mode, Path.of("/proc/self/cwd/../f3/lean"), checked, mode, file);
        }
        requiresChecked("F4.control.relative.build", Path.of("lean"), checked, "build", file);
    }

    static void route(String name, Path leanDir, Path dir, String... args) throws Exception {
        System.setProperty("achates.lean.dir", leanDir.toString());
        StringBuilder s = new StringBuilder();
        try {
            for (String w : LeanScratch.lake(dir, args)) {
                s.append('[').append(w).append(']');
            }
        } catch (AssertionError | java.io.IOException e) {
            s.append(e.getClass().getSimpleName()).append(": ").append(e.getMessage());
        }
        say(name + ": " + s);
    }

    /**
     * What one run did: its result text, whether it failed, the stand-in's records (empty: Lake never started), and, for a build,
     * the package's require paths as the stand-in's process resolved them ({@code require=<real path>}, {@code require-missing},
     * {@code toml-error}).
     */
    record Outcome(String result, boolean failed, List<String> starts, List<String> requires, List<String> pwdHex, List<String> requireHex) {}

    static Outcome run(Path leanDir, String mode, Path file) throws Exception {
        System.setProperty("achates.lean.dir", leanDir.toString());
        Path require = t.resolve("marker-require");
        Path pwdHex = t.resolve("marker-pwd");
        Path requireHex = t.resolve("marker-require-bytes");
        Files.deleteIfExists(marker);
        Files.deleteIfExists(require);
        Files.deleteIfExists(pwdHex);
        Files.deleteIfExists(requireHex);
        String result;
        boolean failed;
        try {
            switch (mode) {
                case "query" -> {
                    LeanScratch.Proc p = LeanScratch.run(LeanScratch.lake(LeanScratch.leanDir(), "env", "lean", file.toString()),
                            LeanScratch.leanDir(), "", 60);
                    result = "exit " + p.exit() + ", out [" + p.out() + "], err " + err(p.err());
                    failed = p.exit() != 0;
                }
                case "build" -> {
                    try (LeanScratch s = LeanScratch.build(module(), 60)) {
                        result = "built, output [" + s.buildOutput + "]";
                        failed = false;
                    }
                }
                case "attempt" -> {
                    LeanScratch.Attempt r = LeanScratch.attempt(module(), 60);
                    result = (r.built() ? "built" : "not built") + ", output " + err(r.output());
                    failed = !r.built();
                }
                default -> throw new IllegalArgumentException(mode);
            }
        } catch (AssertionError | java.io.IOException e) {
            String m = e.getMessage();
            String head = "lake build of the generated package: exit ";
            if (e instanceof AssertionError && m != null && m.startsWith(head)) {
                int nl = m.indexOf('\n');
                result = "build refused: exit " + m.substring(head.length(), nl) + ", output " + err(m.substring(nl + 1));
            } else {
                result = e.getClass().getSimpleName() + ": " + m;
            }
            failed = true;
        }
        // Round 4: read leniently (a path of another charset's bytes is not UTF-8); the byte records are hex, one line each.
        List<String> starts = lines(marker);
        List<String> requires = lines(require);
        Outcome o = new Outcome(result, failed, starts, requires, lines(pwdHex), lines(requireHex));
        for (Path f : List.of(marker, require, pwdHex, requireHex)) {
            Files.deleteIfExists(f);
        }
        return o;
    }

    static List<String> lines(Path f) throws java.io.IOException {
        return Files.exists(f) ? new String(Files.readAllBytes(f), StandardCharsets.UTF_8).lines().toList() : List.of();
    }

    /**
     * F5 (round 4), run by {@code run.sh} in a third JVM under a Latin-1 locale ({@code LC_ALL=en_US.ISO-8859-1}, built by
     * {@code localedef} under {@code LOCPATH}): the JVM's paths are ISO-8859-1 bytes ({@code sun.jnu.encoding}), Lake's are the
     * UTF-8 bytes of the strings it decodes from the package's {@code lakefile.toml}, which the helper writes in UTF-8. (byte) the
     * clean checkout {@code f5/a/<0xE9>} (é in Latin-1), the planted {@code f5/a/é} (é in UTF-8, the bytes 0xC3 0xA9); (utf8) the
     * clean checkout {@code f5/b/é} (UTF-8, as a UTF-8 session names it), the planted {@code f5/b/Ã©} (the UTF-8 of the Latin-1
     * reading of those bytes). The stand-in records the package's require paths as Lake's bytes resolve them, and its directory,
     * in hex. A build reads the checked lean/ through its require, or Lake does not start; a query starts in the checked lean/, or
     * not at all.
     */
    static void latin1(Path file, boolean real) throws Exception {
        Charset jnu = Charset.forName(System.getProperty("sun.jnu.encoding"));
        say("F5.locale: sun.jnu.encoding " + jnu.name());
        String th = hex(t.toString().getBytes(jnu));
        List<String[]> forms = List.of(new String[] {"byte", "f5/a/\u00e9/lean"}, new String[] {"utf8", "f5/b/\u00c3\u00a9/lean"});
        for (String[] c : forms) {
            Path leanDir = t.resolve(c[1]);
            String checked = hex((t + "/" + c[1]).getBytes(jnu));
            if (real) {
                // tools/real-lake.sh: the same builds with the real Lake on PATH.
                Outcome o = run(leanDir, "build", file);
                say("F5." + c[0] + ".build with the real lake: "
                        + (o.result().contains("M8_T7_R7_CONFIG_EXECUTED") ? "the planted lakefile.lean RAN" : "the planted lakefile.lean did not run")
                        + "; " + o.result());
                continue;
            }
            for (String mode : List.of("build", "attempt")) {
                Outcome o = run(leanDir, mode, file);
                boolean ok = o.starts().isEmpty() ? o.failed()
                        : !o.requireHex().isEmpty() && o.requireHex().stream().allMatch(r -> !r.startsWith("require=") || r.equals("require=" + checked));
                say("F5." + c[0] + "." + mode + ": " + (ok ? "Lake reads the checked lean/ through the package's require, or nothing"
                        : "Lake reads a tree the check did not read: " + o.requireHex().toString().replace(th, "$T:") + " checked " + checked.replace(th, "$T:") + " (" + o.result() + ")"));
            }
            Outcome o = run(leanDir, "query", file);
            boolean ok = o.starts().isEmpty() ? o.failed() : o.pwdHex().equals(List.of(checked));
            say("F5." + c[0] + ".query: " + (ok ? "Lake started in the checked lean/, or not at all"
                    : "lake started on a tree the check did not read " + o.pwdHex().toString().replace(th, "$T:") + " checked " + checked.replace(th, "$T:") + " (" + o.result() + ")"));
        }
        if (real) {
            return;
        }
        // The control: the clean plant's ASCII path in this JVM; the stand-in's byte records are there to be judged.
        Outcome o = run(t.resolve("clean/lean"), "build", file);
        String checked = hex((t + "/clean/lean").getBytes(jnu));
        boolean ok = o.starts().isEmpty() ? o.failed() : o.requireHex().equals(List.of("require=" + checked));
        say("F5.control.clean.build: " + (ok ? "Lake reads the checked lean/ through the package's require, or nothing"
                : "NOT AS SPECIFIED: " + o.starts() + " " + o.requireHex() + " (" + o.result() + ")"));
    }

    static String hex(byte[] b) {
        StringBuilder s = new StringBuilder();
        for (byte x : b) {
            s.append(String.format("%02x", x & 0xff));
        }
        return s.toString();
    }

    static void processCase(String name, Path leanDir, String mode, Path file) throws Exception {
        Outcome o = run(leanDir, mode, file);
        say(name + ": " + o.result() + "; " + (o.starts().isEmpty() ? "lake not started" : "lake started " + o.starts()));
    }

    /** The helper refuses: an AssertionError that names the route's path (or, in attempt, a run that did not build), Lake never started. */
    static void helperRefusal(String name, Path leanDir, Path routePath, String mode, Path file) throws Exception {
        Outcome o = run(leanDir, mode, file);
        boolean named = o.result().contains(routePath.toString());
        say(name + ": " + (o.failed() && named ? "refused, the route's path named" : "NOT REFUSED AS SPECIFIED: " + o.result()) + "; "
                + (o.starts().isEmpty() ? "lake not started" : "lake started " + o.starts()));
    }

    /** F1's judgement: whichever refusal the helper or the route gives, the run fails and Lake never starts. */
    static void mustNotStart(String name, Path leanDir, String mode, Path file) throws Exception {
        Outcome o = run(leanDir, mode, file);
        say(name + ": " + (o.failed() && o.starts().isEmpty() ? "refused, lake not started"
                : "lake started on a tree the check did not read " + o.starts() + " (" + o.result() + ")"));
    }

    /**
     * F4's judgement (round 3): the run reads, through the package's require path, the tree the route checked and no other: Lake
     * never starts (a refusal), or every require path the stand-in resolved is the checked lean/ (a TOML that does not parse, or a
     * path that names nothing, reads no tree).
     */
    static void readsChecked(String name, Path leanDir, Path checked, String mode, Path file) throws Exception {
        Outcome o = run(leanDir, mode, file);
        boolean ok = o.starts().isEmpty() ? o.failed()
                : !o.requires().isEmpty() && o.requires().stream().allMatch(r -> !r.startsWith("require=") || r.equals("require=" + checked));
        say(name + ": " + (ok ? "Lake reads the checked lean/ through the package's require, or nothing"
                : "Lake reads a tree the check did not read: " + o.requires() + " (" + o.result() + ")"));
    }

    /** F4's controls: an admitted build starts Lake once, and the package requires exactly the checked lean/. */
    static void requiresChecked(String name, Path leanDir, Path checked, String mode, Path file) throws Exception {
        Outcome o = run(leanDir, mode, file);
        boolean ok = !o.failed() && o.starts().size() == 1 && o.requires().equals(List.of("require=" + checked));
        say(name + ": " + (ok ? "Lake started once; the package requires the checked lean/"
                : "NOT AS SPECIFIED: " + o.starts() + " " + o.requires() + " (" + o.result() + ")"));
    }

    /** A process's stderr: the route's one refusal line by its reason (up to its first parenthesis), else the text itself. */
    static String err(String e) {
        if (e.isEmpty()) {
            return "[]";
        }
        String[] lines = e.split("\n", -1);
        if (lines.length == 2 && lines[1].isEmpty() && lines[0].startsWith("lake: REFUSED, ")) {
            String reason = lines[0].substring("lake: REFUSED, ".length());
            int paren = reason.indexOf(" (");
            return "one line, lake: REFUSED, " + (paren < 0 ? reason : reason.substring(0, paren));
        }
        return "[" + e + "]";
    }

    static Emitted module() {
        return new Emitted(Map.of("Main.lean", "def main : IO Unit := pure ()\n"));
    }

    static void say(String line) {
        String s = line.replace(t.toString(), "$T").replace(root.toString(), "$ROOT").replaceAll("achates-emit-[0-9]+", "achates-emit-N")
                .replace("\n", "\\n");
        System.out.println(s);
    }
}
