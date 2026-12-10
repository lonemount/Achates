package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.conformance.Verdict;
import achates.diff.MethodResult;
import achates.ir.JsonTree;
import achates.scan.ScanReport;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/** {@code achates eval-corpus} (docs/scan.md section 8), without the differential: the libraries file, the jars, the scan of a library's own classes, the counts, the report. */
@Tag("fast")
class EvalCorpusCommandTest {
    @TempDir Path tmp;

    private record Result(int exit, String out, String err) {}

    private static Result run(String... args) {
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(err, true));
        int exit = cl.execute(args);
        return new Result(exit, out.toString(), err.toString());
    }

    private static final Map<String, String> DEPENDENCY = Map.of("q/B.java", """
            package q;
            public class B {
                public static int twice(int x) { return x + x; }
                public static int neg(int x) { return -x; }
            }
            """);

    private static final Map<String, String> LIBRARY = Map.of("p/A.java", """
            package p;
            public class A {
                public static int add(int a, int b) { return a + b; }
                public static int viaB(int a) { return q.B.twice(a); }
                public static double d(double a) { return a * 2.0; }
            }
            """);

    /** {@code jars/} with the dependency and the library, and the libs file for them. */
    private Path fixture() throws Exception {
        Path jars = Files.createDirectories(tmp.resolve("jars"));
        Path dep = CorpusTestJars.compiledJar(jars, "dep-1.jar", DEPENDENCY);
        Path lib = CorpusTestJars.compiledJar(jars, "lib-1.jar", LIBRARY, dep);
        Path toml = tmp.resolve("libs.toml");
        Files.writeString(toml, CorpusTestJars.libsToml("lib", lib, "dep", dep));
        return toml;
    }

    private List<String> args(Path toml, String tag, String... more) {
        List<String> a = new ArrayList<>(List.of("eval-corpus", "--libs", toml.toString(), "--profile", "quick", "--report", tmp.resolve("out-" + tag + "/report.md").toString(),
                "--scan-dir", tmp.resolve("out-" + tag + "/scan").toString(), "--out", tmp.resolve("out-" + tag + "/lean").toString(),
                "--cache", tmp.resolve("cache-" + tag).toString(), "--root", FixturesCommand.findRoot(Path.of("").toAbsolutePath()).toString(), "--no-diff"));
        a.addAll(List.of(more));
        return a;
    }

    @Test
    void aLibraryIsScannedOnTheClassPathOfItsDependenciesAndOnlyItsOwnClassesAreCounted() throws Exception {
        Path toml = fixture();
        Result r = run(args(toml, "a").toArray(String[]::new));
        assertEquals(0, r.exit(), r.out() + r.err());
        Path dir = tmp.resolve("out-a");
        ScanReport scan = ScanReport.read(Files.readAllBytes(dir.resolve("scan/lib.json")));
        assertFalse(scan.rows().isEmpty());
        for (ScanReport.Row row : scan.rows()) {
            assertTrue(row.id().startsWith("p.A#"), "a dependency's method is not the library's: " + row.id());
        }
        Map<String, String> verdict = new LinkedHashMap<>();
        scan.rows().forEach(row -> verdict.put(row.id(), row.verdict()));
        assertEquals("ACCEPTED", verdict.get("p.A#add(II)I"));
        assertEquals("ACCEPTED", verdict.get("p.A#viaB(I)I"), "a callee in the dependency is analysed all the same");
        assertEquals("REJECTED", verdict.get("p.A#d(D)D"));
        assertEquals(1, scan.units().size(), "one unit holds the library and its dependency");
        assertEquals(2, scan.units().get(0).classes(), "p.A and q.B: the unit counts the classes of the whole class path");
        assertTrue(Files.isRegularFile(dir.resolve("scan/lib.md")));
        List<String> intrinsics = Files.readAllLines(dir.resolve("scan/intrinsics-lib.txt"));
        assertTrue(intrinsics.get(intrinsics.size() - 1).equals("total\t0"), intrinsics.toString());
        assertEquals(46, intrinsics.stream().filter(l -> l.endsWith("\t0") && !l.startsWith("total") && !l.startsWith("#")).count());

        String md = Files.readString(dir.resolve("report.md"));
        assertTrue(md.contains("| lib | " + scan.summary().methods() + " | " + scan.summary().accepted() + " | " + scan.summary().rejected() + " |"), md);
        assertTrue(md.contains("| `p` |"), md);
        assertTrue(md.contains("Not run (`--no-diff`)."), md);
        assertTrue(md.contains("(a) `typeSwitch` sites:** 0"), md);
        JsonTree.Obj json = (JsonTree.Obj) JsonTree.parse(Files.readAllBytes(dir.resolve("report.json")));
        assertEquals("achates-eval-corpus/0.1", ((JsonTree.Str) json.members().get("schema")).value());
        JsonTree.Obj lib = (JsonTree.Obj) ((JsonTree.Arr) json.members().get("libraries")).items().get(0);
        assertEquals("lib", ((JsonTree.Str) lib.members().get("name")).value());
        assertFalse(lib.members().containsKey("differential"));
    }

    @Test
    void theReportsAreTheSameBytesFromAnEmptyMemoAndFromAKeptOne() throws Exception {
        Path toml = fixture();
        assertEquals(0, run(args(toml, "x").toArray(String[]::new)).exit());
        List<String> again = args(toml, "y");
        again.set(again.indexOf("--cache") + 1, tmp.resolve("cache-x").toString());   // the memo the first run filled
        assertEquals(0, run(again.toArray(String[]::new)).exit());
        for (String f : List.of("scan/lib.md", "scan/lib.json", "scan/intrinsics-lib.txt")) {
            assertEquals(Files.readString(tmp.resolve("out-x").resolve(f)), Files.readString(tmp.resolve("out-y").resolve(f)), f);
        }
        List<String> third = args(toml, "z");
        assertEquals(0, run(third.toArray(String[]::new)).exit());
        assertEquals(Files.readString(tmp.resolve("out-x/scan/lib.json")), Files.readString(tmp.resolve("out-z/scan/lib.json")));
        // the times are the one thing that differs between runs, and they are in their own section
        String a = Files.readString(tmp.resolve("out-x/report.md")).replace("out-x", "out");
        String b = Files.readString(tmp.resolve("out-z/report.md")).replace("out-z", "out");
        assertEquals(a.substring(0, a.indexOf("## Times")), b.substring(0, b.indexOf("## Times")));
    }

    @Test
    void aJarThatDiffersOrIsMissingStopsTheRunBeforeAnythingIsWritten() throws Exception {
        Path toml = fixture();
        Files.write(tmp.resolve("jars/dep-1.jar"), new byte[] {1});
        Result differs = run(args(toml, "h").toArray(String[]::new));
        assertEquals(2, differs.exit());
        assertTrue(differs.err().contains("dep-1.jar") && differs.err().contains("pins"), differs.err());
        assertFalse(Files.exists(tmp.resolve("out-h")), "nothing is written");
        Files.delete(tmp.resolve("jars/dep-1.jar"));
        Result missing = run(args(toml, "m").toArray(String[]::new));
        assertEquals(2, missing.exit());
        assertTrue(missing.err().contains("is not there"), missing.err());
        assertFalse(Files.exists(tmp.resolve("out-m")));
    }

    /** The libs file of {@link #fixture} with these {@code [[library.bounds]]} tables added at the end of the library's table, before its dependency. */
    private Path fixtureWithBounds(String... tables) throws Exception {
        Path toml = fixture();
        String text = Files.readString(toml);
        int dependency = text.indexOf("\n[[library.dependencies]]");
        StringBuilder bounds = new StringBuilder();
        for (String t : tables) {
            bounds.append('\n').append(t);
        }
        Files.writeString(toml, text.substring(0, dependency) + bounds + text.substring(dependency));
        return toml;
    }

    private static String bound(String method, String bound) {
        return "[[library.bounds]]\nmethod = \"" + method + "\"\nbound = \"" + bound + "\"\n";
    }

    @Test
    void aBoundOnAMethodOfTheLibraryIsAcceptedAndOneThatTheJarCannotHoldStopsTheRunWithTheLineBeforeAnythingIsWritten() throws Exception {
        Path ok = fixtureWithBounds(bound("p.A#add(II)I", "#0 in -9..9"), bound("p.A#viaB(I)I", "a in 0..100"));
        Result good = run(args(ok, "g").toArray(String[]::new));
        assertEquals(0, good.exit(), good.out() + good.err());

        Map<String, String> bad = new LinkedHashMap<>();
        bad.put(bound("p.A#nothing(I)I", "#0 in 0..9"), "p.A has no method nothing(I)I");
        bad.put(bound("p.A#add(II)I", "#2 in 0..9"), "bound-target");
        bad.put(bound("p.A#add(II)I", "#0 in 0..9999999999"), "bound-range");
        bad.put(bound("q.B#twice(I)I", "#0 in 0..9"), "has no class q.B");   // a dependency's method is not the library's
        int k = 0;
        for (Map.Entry<String, String> e : bad.entrySet()) {
            Path toml = fixtureWithBounds(e.getKey());
            String tag = "b" + k++;
            Result r = run(args(toml, tag).toArray(String[]::new));
            assertEquals(2, r.exit(), e.getValue() + ": " + r.out() + r.err());
            assertTrue(r.err().contains(toml + ":") && r.err().contains(e.getValue()), r.err());
            assertFalse(Files.exists(tmp.resolve("out-" + tag)), "nothing is written");
        }
    }

    @Test
    void aBoundedMethodThatTheScanDoesNotListStopsTheRunWithTheLineOfItsMethodKey() throws Exception {
        Path toml = fixtureWithBounds(bound("p.A#add(II)I", "#0 in 0..9"), bound("p.A#viaB(I)I", "#0 in 0..9"));
        CorpusLibs.Library lib = CorpusLibs.read(toml).get(0);
        EvalCorpusCommand.requireListed("libs.toml", lib, Set.of("p.A#add(II)I", "p.A#viaB(I)I", "p.A#d(D)D"));
        CorpusLibs.LibsException e = org.junit.jupiter.api.Assertions.assertThrows(CorpusLibs.LibsException.class,
                () -> EvalCorpusCommand.requireListed("libs.toml", lib, Set.of("p.A#add(II)I", "p.A#d(D)D")));
        assertEquals("libs.toml:" + lib.bounds().get(1).methodLine() + ": lib: the scan does not list p.A#viaB(I)I", e.getMessage());
    }

    @Test
    void anUnknownLibraryAProfileOrAFileThatDoesNotReadAreUsageErrors() throws Exception {
        Path toml = fixture();
        Result unknown = run(args(toml, "u", "--only", "nope").toArray(String[]::new));
        assertEquals(2, unknown.exit());
        assertTrue(unknown.err().contains("--only nope") && unknown.err().contains("[lib]"), unknown.err());
        List<String> bad = args(toml, "p");
        bad.set(bad.indexOf("--profile") + 1, "slow");
        assertEquals(2, run(bad.toArray(String[]::new)).exit());
        Path broken = tmp.resolve("broken.toml");
        Files.writeString(broken, "[[library]]\nname = \"x\"\n");
        Result unread = run(args(broken, "b").toArray(String[]::new));
        assertEquals(2, unread.exit());
        assertTrue(unread.err().contains("broken.toml"), unread.err());
        assertFalse(Files.exists(tmp.resolve("out-u")) || Files.exists(tmp.resolve("out-p")) || Files.exists(tmp.resolve("out-b")));
    }

    @Test
    void theClassesOfADependencyAreLeftOutOfTheRowsTheFailuresAndTheOutsideConstraints() {
        ScanReport.Row own = new ScanReport.Row("u", "p.A#f()I", true, ScanReport.ACCEPTED, List.of(), List.of());
        ScanReport.Row dep = new ScanReport.Row("u", "q.B#g()I", true, ScanReport.ACCEPTED, List.of(), List.of());
        ScanReport whole = new ScanReport(ScanReport.ALL, List.of("lib.jar", "dep.jar"), List.of(), List.of(new ScanReport.Unit("lib.jar:dep.jar", "javac", 2)), List.of(own, dep),
                List.of(new ScanReport.Outside("u", "p.A#f()I", List.of("p.L"), List.of()), new ScanReport.Outside("u", "q.B#g()I", List.of("q.L"), List.of())), List.of(),
                List.of(new ScanReport.Failure("u", "", "unit"), new ScanReport.Failure("u", "p.A", "mine"), new ScanReport.Failure("u", "q.B", "theirs")));
        ScanReport mine = EvalCorpusCommand.restrict(whole, Set.of("p.A"));
        assertEquals(List.of("p.A#f()I"), mine.rows().stream().map(ScanReport.Row::id).toList());
        assertEquals(List.of("p.A#f()I"), mine.outside().stream().map(ScanReport.Outside::id).toList());
        assertEquals(List.of("unit", "mine"), mine.failures().stream().map(ScanReport.Failure::message).sorted(java.util.Comparator.reverseOrder()).toList());
        assertEquals(1, mine.summary().methods());
    }

    // ---- the classes of result ----------------------------------------------------------------------------------------------------

    private static MethodResult result(MethodResult.Status status, int mismatches, int jvmTimeouts, int modelTimeouts, int crashes, MethodResult.Mismatch... kept) {
        return new MethodResult("u", "p.A#f()I", status, 10, mismatches, 0, List.of(kept), jvmTimeouts, modelTimeouts, crashes, 1, 1, false, "note");
    }

    private static MethodResult.Mismatch mismatch(Verdict v) {
        return new MethodResult.Mismatch(1, v, "{}", "{}", "{}");
    }

    @Test
    void aResultIsAPassAMismatchAViolationATimeoutOrAFailureInThatOrderOfPrecedence() {
        assertEquals("pass", EvalCorpusCommand.kindOf(result(MethodResult.Status.PASS, 0, 0, 0, 0)));
        assertEquals("failure", EvalCorpusCommand.kindOf(result(MethodResult.Status.ERROR, 0, 0, 0, 0)));
        assertEquals("failure", EvalCorpusCommand.kindOf(result(MethodResult.Status.NOT_MODELED, 0, 0, 0, 0)));
        assertEquals("mismatch", EvalCorpusCommand.kindOf(result(MethodResult.Status.FAIL, 1, 0, 0, 0, mismatch(Verdict.MISMATCH))));
        assertEquals("mismatch", EvalCorpusCommand.kindOf(result(MethodResult.Status.FAIL, 1, 0, 0, 0, mismatch(Verdict.UNREADABLE))));
        assertEquals("violation", EvalCorpusCommand.kindOf(result(MethodResult.Status.FAIL, 2, 0, 0, 0, mismatch(Verdict.MISMATCH), mismatch(Verdict.HEAP_VIOLATION))));
        assertEquals("timeout", EvalCorpusCommand.kindOf(result(MethodResult.Status.FAIL, 0, 1, 0, 0)));
        assertEquals("timeout", EvalCorpusCommand.kindOf(result(MethodResult.Status.FAIL, 1, 0, 0, 0, mismatch(Verdict.BOTH_TIMEOUT))));
        assertEquals("timeout", EvalCorpusCommand.kindOf(result(MethodResult.Status.FAIL, 1, 0, 0, 0, mismatch(Verdict.BOTH_DIVERGE))));
        assertEquals("failure", EvalCorpusCommand.kindOf(result(MethodResult.Status.FAIL, 0, 0, 0, 1)), "a crash with no row to show");
        assertEquals("mismatch", EvalCorpusCommand.kindOf(result(MethodResult.Status.FAIL, 3, 0, 0, 0)), "mismatches the result did not keep");
    }

    @Test
    void thePackageOfAMethodAndTheSizeBucketsAndTheClosureSizesAreAsDocumented() {
        assertEquals("p.q", CorpusReport.packageOf("p.q.C$D#m(I)V"));
        assertEquals("(default)", CorpusReport.packageOf("C#m()V"));
        assertEquals(List.of("0", "1", "2-4", "2-4", "5-9", "10-19", "20-49", "50+"), List.of(0, 1, 2, 4, 5, 19, 20, 50).stream().map(CorpusReport::bucket).toList());
        assertEquals("10-19", CorpusReport.bucket(19));
        assertEquals("20-49", CorpusReport.bucket(20));
        assertEquals("50+", CorpusReport.bucket(50));
        Map<String, Set<String>> calls = Map.of("a", Set.of("b", "c"), "b", Set.of("c", "a"), "c", Set.of("d"));
        assertEquals(Map.of("a", 3, "c", 1, "d", 0), CorpusUnits.closureSizes(calls, List.of("a", "c", "d")), "a cycle back to the method does not count the method");
    }
}
