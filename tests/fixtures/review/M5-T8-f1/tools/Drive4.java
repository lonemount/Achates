import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.PrintStream;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;
import org.gradle.api.internal.tasks.testing.junitplatform.ReviewWorker;

/**
 * run.sh's checks of M5-T8-f1's diff review (README, "Reviewer step on the diff"), in one JVM, on the branch's Judge, Recorder and Select.
 *   Drive4 <scratch> <plant classes> <pins> [--power]
 * 1. pins: each directory of expected/pins/ is one run of probes4.sh through the real step (Gradle 8.10's worker, the branch's recorder);
 *    its selections and records are laid out as modules and judged again; the row must equal the pinned `verdict` byte for byte.
 * 2. harness: R3-N1 without Gradle. ReviewWorker stands in for Gradle's worker; each case's classes are in a loader of their own
 *    (the thread's context loader, which the platform's discovery and service loading read), so Nesting's once-flag is per case.
 *    Select runs on the case's classes as deepSelection runs it; where probes4.sh pinned the same classes, the two selections
 *    must be equal. The row must match the case's pattern.
 * --power: run on a Judge without the one-file-per-JVM rule (run.sh --power plants it): plat2 and plat4 must then read `ok`, the
 *    round 3 verdict, and every other case must be unchanged; so the set fails when the rule is lost.
 * Since M5-T1-f1 the recorder reads its directory from the environment variable ACHATES_DEEP_RECORD (deepTest's Test.environment;
 * decision "M5-T1-f1, the tool JVM's arguments", item 5), which a JVM cannot set for itself: run.sh gives this JVM one directory,
 * emptied before each case, whose files are moved to the case's module/build/deep-record after it (the recorder names each file by
 * its pid and a nanoTime, and writes nothing else there). --absent: a JVM without the variable runs the green case; the recorder
 * writes nothing, and the judge must be red (c), no worker record (step 1a2: "the judge finds no record and the step is red").
 */
public final class Drive4 {
    private static Path scratch, plants, pins;
    private static boolean power;
    private static int failures, checks;

    public static void main(String[] a) throws Exception {
        scratch = Path.of(a[0]); plants = Path.of(a[1]); pins = Path.of(a[2]); power = a.length > 3 && a[3].equals("--power");
        if (a.length > 3 && a[3].equals("--absent")) {
            check(System.getenv("ACHATES_DEEP_RECORD") == null, "absent: this JVM has no ACHATES_DEEP_RECORD", "-", "unset");
            harness("absent", List.of("p/Plain", "p/Params", "p/ParamClass", "p/Outer", "p/Overloads", "p/FullFactory", "p/Ids"), false, null, "green",
                    "deep verdict: modules=1 entries=12 files=0 passing-tests=0 exit=0 -> RED \\(c\\) a: no worker record");
            System.out.println("drive4 --absent: " + checks + " checks, " + failures + " failed");
            System.exit(failures == 0 ? 0 : 1);
        }
        List<Path> cases;
        try (Stream<Path> s = Files.list(pins)) { cases = s.filter(Files::isDirectory).sorted().toList(); }
        for (Path c : cases) pin(c);
        List<String> green = List.of("p/Plain", "p/Params", "p/ParamClass", "p/Outer", "p/Overloads", "p/FullFactory", "p/Ids");
        String red2 = "-> RED \\(c\\) a: second file from worker JVM: [1-9][0-9]* [0-9T:.-]+Z";
        harness("green", green, false, null, "green",
                "deep verdict: modules=1 entries=12 files=1 passing-tests=16 exit=0 -> ok");
        harness("plat2", List.of("p/Plain", "p/NestedOnly", "org/junit/platform/zz/Nesting"), true, null, "plat2",
                "deep verdict: modules=1 entries=1 files=2 passing-tests=2 exit=0 " + (power ? "-> ok" : red2));
        harness("plat4", List.of("p/Plain", "p/NestedOnly", "p/Other", "org/junit/platform/zz/Nesting"), true, List.of("p.Other"), "plat4",
                "deep verdict: modules=1 entries=2 files=2 passing-tests=2 exit=0 " + (power ? "-> ok" : red2));
        harness("plat5-filter", List.of("p/Plain", "p/NestedOnly", "p/Other"), false, List.of("p.Other"), "plat5-filter",
                "deep verdict: modules=1 entries=2 files=1 passing-tests=1 exit=0 -> RED \\(f\\) a: entry incomplete in one file: "
                        + "\\[engine:junit-jupiter\\]/\\[class:p\\.Plain\\]/\\[method:ok\\(\\)\\]");
        harness("plat5-whole", List.of("p/Plain", "p/NestedOnly", "p/Other"), false, null, "plat5-whole",
                "deep verdict: modules=1 entries=2 files=1 passing-tests=2 exit=0 -> ok");
        System.out.println("drive4: " + checks + " checks, " + failures + " failed" + (power ? " (--power: the Judge without the one-file-per-JVM rule)" : ""));
        System.exit(failures == 0 ? 0 : 1);
    }

    /** The pinned rows; under --power, plat2 and plat4 read round 3's `ok` and nothing else moves. */
    private static void pin(Path c) throws IOException {
        String name = c.getFileName().toString();
        Path root = scratch.resolve("pins").resolve(name);
        List<Path> modules = new ArrayList<>();
        try (Stream<Path> s = Files.list(c)) {
            for (Path m : s.filter(Files::isDirectory).sorted().toList()) {
                Path mod = root.resolve(m.getFileName()), rec = mod.resolve("build/deep-record");
                Files.createDirectories(rec);
                if (Files.exists(m.resolve("selection.tsv"))) Files.copy(m.resolve("selection.tsv"), mod.resolve("build/deep-selection.tsv"));
                if (Files.isDirectory(m.resolve("record"))) try (Stream<Path> r = Files.list(m.resolve("record"))) {
                    for (Path f : r.toList()) Files.copy(f, rec.resolve(f.getFileName()));
                }
                modules.add(mod);
            }
        }
        int exit = Integer.parseInt(Files.readString(c.resolve("gradle-exit")).strip());
        String want = Files.readString(c.resolve("verdict")).strip();
        if (power && name.equals("plat2")) want = "deep verdict: modules=1 entries=1 files=2 passing-tests=2 exit=0 -> ok";
        if (power && name.equals("plat4")) want = "deep verdict: modules=1 entries=2 files=2 passing-tests=2 exit=0 -> ok";
        String got = judge(exit, modules, root);
        check(got.equals(want), "pin " + name, got, want);
    }

    /** One R3-N1 case: Select on the case's classes, ReviewWorker's run (on `worker`, else every class file), the Judge. */
    private static void harness(String name, List<String> prefixes, boolean listener, List<String> worker, String pinned, String pattern)
            throws Exception {
        Path root = scratch.resolve("harness").resolve(name), module = root.resolve("a"), classes = module.resolve("classes");
        List<String> names = new ArrayList<>();
        try (Stream<Path> s = Files.walk(plants)) {
            for (Path f : s.filter(p -> p.toString().endsWith(".class")).sorted().toList()) {
                String rel = plants.relativize(f).toString().replace('\\', '/');
                String stem = rel.substring(0, rel.length() - ".class".length());
                if (prefixes.stream().noneMatch(p -> stem.equals(p) || stem.startsWith(p + "$"))) continue;
                Files.createDirectories(classes.resolve(rel).getParent());
                Files.copy(f, classes.resolve(rel));
                names.add(stem.replace('/', '.'));
            }
        }
        if (listener) {
            Path svc = classes.resolve("META-INF/services/org.junit.platform.launcher.TestExecutionListener");
            Files.createDirectories(svc.getParent());
            Files.writeString(svc, "org.junit.platform.zz.Nesting\n");
        }
        Files.createDirectories(module.resolve("build"));
        Thread t = Thread.currentThread();
        ClassLoader before = t.getContextClassLoader();
        try (URLClassLoader loader = new URLClassLoader(new URL[] {classes.toUri().toURL()}, Drive4.class.getClassLoader())) {
            t.setContextClassLoader(loader);
            achates.deep.Select.main(new String[] {module.resolve("build/deep-selection.tsv").toString(), classes.toString(), "deep", "", "", ""});
            String env = System.getenv("ACHATES_DEEP_RECORD");
            Path shared = env == null ? null : Path.of(env);
            if (shared != null) {
                Files.createDirectories(shared);
                try (Stream<Path> s = Files.list(shared)) { for (Path f : s.toList()) Files.delete(f); }
            }
            Map<String, String> props = Map.of("nesting.target", "p.Plain", "nesting.deep", "true");   // the plants' own settings
            props.forEach(System::setProperty);
            try { ReviewWorker.execute(worker == null ? names : worker); }
            finally { props.keySet().forEach(System::clearProperty); }
            if (shared != null) {
                Path rec = module.resolve("build/deep-record");
                try (Stream<Path> s = Files.list(shared)) {
                    for (Path f : s.sorted().toList()) { Files.createDirectories(rec); Files.move(f, rec.resolve(f.getFileName())); }
                }
            }
        } finally { t.setContextClassLoader(before); }
        Path pinSel = pins.resolve(pinned).resolve("a/selection.tsv");
        String sel = Files.readString(module.resolve("build/deep-selection.tsv")), want = Files.readString(pinSel);
        check(sel.equals(want), "harness " + name + ": Select on the case's classes equals deepSelection's in probes4.sh",
                sel.equals(want) ? sel.lines().count() + " lines" : sel.strip().replace('\n', '|'), want.strip().replace('\n', '|'));
        String got = judge(0, List.of(module), root);
        check(got.matches(pattern), "harness " + name, got, pattern);
    }

    private static String judge(int exit, List<Path> modules, Path root) {
        PrintStream out = System.out;
        ByteArrayOutputStream buf = new ByteArrayOutputStream();
        try {
            System.setOut(new PrintStream(buf, true, StandardCharsets.UTF_8));
            achates.deep.Judge.judge(exit, modules);
        } finally { System.setOut(out); }
        return buf.toString(StandardCharsets.UTF_8).strip().replace(root + "/", "");
    }

    private static void check(boolean ok, String what, String got, String want) {
        checks++;
        if (ok) { System.out.println("ok   " + what + ": " + got); return; }
        failures++;
        System.out.println("FAIL " + what + "\n       got:  " + got + "\n       want: " + want);
    }
}
