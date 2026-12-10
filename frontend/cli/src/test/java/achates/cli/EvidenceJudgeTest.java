package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.diff.MethodResult;
import achates.evidence.EvidenceFile.Check;
import achates.evidence.EvidenceFile.Judged;
import achates.fixture.Compilers;
import achates.fixture.Fixture;
import achates.fixture.FixtureBuild;
import achates.fixture.FixtureError;
import achates.fixture.FixtureSet;
import achates.verify.MemoCache;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/**
 * {@link EvidenceJudge} on fixtures built in a scratch tree, with a differential result put in by hand: the verdict and the reasons against the manifest, and
 * each evidence kind. The differential itself (Lean) is the gate's.
 */
@Tag("fast")
class EvidenceJudgeTest {
    @TempDir Path tmp;

    private static final String SPEC = "// achates-fixture\n// source: jvm-spec\n// feature: %1$s\n// compilers: javac\n// milestone: M3\n%2$s\n\npackage spec;\n\n%3$s\n";
    private static final String OWN = "// achates-fixture\n// source: ownership-rule\n// feature: %1$s\n// compilers: javac\n// milestone: M3\n// covers: rule:params-borrowed\n%2$s\n\npackage ownership;\n\n%3$s\n";

    private void write(String dir, String name, String template, String header, String body) throws IOException {
        Path d = Files.createDirectories(tmp.resolve("tests/fixtures/java/" + dir));
        Files.writeString(d.resolve(name + ".java"), template.formatted(name, header, body));
    }

    private Fixture build(String name) throws IOException {
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M3 (plan)\n");
        StringWriter err = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(new StringWriter(), true));
        cl.setErr(new PrintWriter(err, true));
        assertEquals(0, cl.execute("fixtures", "build", "--root", tmp.toString(), "--out", tmp.resolve("build/fixtures").toString()), err.toString());
        return FixtureSet.load(tmp, List.of(), false).fixtures().stream().filter(f -> f.key().matches(".*/" + name + "\\.(java|asm)")).findFirst().orElseThrow();
    }

    private EvidenceJudge lastJudge;

    private List<Judged> judge(Fixture f, Map<String, MethodResult> diff) throws IOException {
        Path built = tmp.resolve("build/fixtures");
        GoldenIr.Extraction found = GoldenIr.extract(FixtureSet.load(tmp, List.of(), false), 3, built);
        assertEquals(List.of(), found.errors());
        String compiler = f.header().parts().get(0).compilers().get(0);
        Path classes = FixtureBuild.classDir(built, compiler, f);
        List<FixtureError> errors = new ArrayList<>();
        lastJudge = new EvidenceJudge(new MemoCache(tmp.resolve("cache")), diff);
        List<Judged> out = lastJudge.judge(f, compiler, classes, Compilers.classPath(compiler, classes),
                found.manifests().get(GoldenIr.relativeManifest(compiler, f)), GoldenIr.packageDir(compiler, f), 3, errors,
                found.parsed().get(GoldenIr.relative(compiler, f)));
        assertEquals(List.of(), errors);
        return out;
    }

    private static MethodResult passing(String unit, String id) {
        return new MethodResult(unit, id, MethodResult.Status.PASS, 10, 0, 0, List.of(), 0, 0, 0, 1, 1, true, "");
    }

    private static Check only(Judged j, String kind) {
        return j.checks().stream().filter(c -> c.kind().equals(kind)).findFirst().orElseThrow();
    }

    @Test void differentialPreparationOriginCountsWithoutChangingJudgedChecks() throws Exception {
        write("spec", "Add", SPEC, "// verdict: ACCEPT\n// evidence: diff+monitor", "public final class Add { static int add(int a, int b) { return a + b; } }");
        Fixture fixture = build("Add");
        String unit = "javac/java/spec/Add", id = "spec.Add#add(II)I";
        for (boolean l1 : List.of(true, false)) {
            var recorder = new DiffUnits.PreparationFailures();
            var failure = DiffPreparationTest.failure(tmp.resolve("pack"), l1);
            org.junit.jupiter.api.Assertions.assertSame(failure, org.junit.jupiter.api.Assertions.assertThrows(LeanBuild.Failure.class,
                    () -> recorder.record(() -> { throw failure; }).call()));
            var result = MethodResult.error(unit, id, failure.getMessage());
            Judged judged = judge(fixture, Map.of(unit + "|" + id, result)).getFirst();
            var checks = judged.checks();
            lastJudge.preparationFailures(recorder);
            assertEquals(l1 ? EvidenceJudge.MutationKind.FAIL : EvidenceJudge.MutationKind.ERROR, lastJudge.mutationKind(unit, judged));
            assertEquals(checks, judged.checks());
            Judged lookalike = judge(fixture, Map.of(unit + "|" + id, MethodResult.error(unit, id, new String(failure.getMessage())))).getFirst();
            lastJudge.preparationFailures(recorder);
            assertEquals(EvidenceJudge.MutationKind.ERROR, lastJudge.mutationKind(unit, lookalike));
            Map<String, MethodResult> missing = new HashMap<>();
            Judged harness = judge(fixture, missing).getFirst();
            missing.put(unit + "|" + id, result);
            lastJudge.preparationFailures(recorder);
            assertEquals(EvidenceJudge.MutationKind.ERROR, lastJudge.mutationKind(unit, harness));
        }
    }

    @Test
    void anAcceptedMethodTakesTheDifferentialsResultAndNeedsOne() throws IOException {
        write("spec", "Add", SPEC, "// verdict: ACCEPT\n// evidence: diff+monitor", "public final class Add { static int add(int a, int b) { return a + b; } }");
        Fixture f = build("Add");
        String unit = "javac/java/spec/Add";
        String id = "spec.Add#add(II)I";
        Judged ok = judge(f, Map.of(unit + "|" + id, passing(unit, id))).get(0);
        assertEquals(List.of(), ok.problems());
        assertEquals("ACCEPTED", ok.manifest());
        assertTrue(ok.passed());
        assertEquals(EvidenceJudge.MutationKind.PASS, lastJudge.mutationKind(unit, ok));
        Judged none = judge(f, Map.of()).get(0);
        assertEquals(Check.FAIL, only(none, "diff+monitor").status());
        assertTrue(only(none, "diff+monitor").detail().contains("no result"));
        assertEquals(EvidenceJudge.MutationKind.ERROR, lastJudge.mutationKind(unit, none));
        MethodResult failing = new MethodResult(unit, id, MethodResult.Status.FAIL, 10, 1, 0,
                List.of(new MethodResult.Mismatch(3, achates.conformance.Verdict.HEAP_VIOLATION, "i1", "ok 1", "ok 2")), 0, 0, 0, 1, 1, false, "");
        Judged badMethod = judge(f, Map.of(unit + "|" + id, failing)).get(0);
        Check bad = only(badMethod, "diff+monitor");
        assertEquals(Check.FAIL, bad.status());
        assertTrue(bad.detail().contains("1 mismatch(es) in 10 row(s)") && bad.detail().contains("row 3"), bad.detail());
        assertEquals(EvidenceJudge.MutationKind.FAIL, lastJudge.mutationKind(unit, badMethod));
        Judged error = judge(f, Map.of(unit + "|" + id, MethodResult.error(unit, id, "L1: same words are not a type"))).get(0);
        assertEquals(EvidenceJudge.MutationKind.ERROR, lastJudge.mutationKind(unit, error));
    }

    @Test
    void anAcceptHeaderOnAMethodTheCheckerRejectsIsAProblemWhateverTheDifferentialSays() throws IOException {
        write("spec", "Dbl", SPEC, "// verdict: ACCEPT\n// evidence: diff+monitor", "public final class Dbl { static double twice(double d) { return d * 2.0; } }");
        Fixture f = build("Dbl");
        Judged j = judge(f, Map.of("javac/java/spec/Dbl|spec.Dbl#twice(D)D", passing("javac/java/spec/Dbl", "spec.Dbl#twice(D)D"))).get(0);
        assertEquals("REJECTED", j.manifest());
        assertEquals(1, j.problems().size());
        assertTrue(j.problems().get(0).startsWith("the header says ACCEPT, the manifest says REJECTED (FLOAT"), j.problems().toString());
        assertTrue(j.failed());
    }

    @Test
    void aRejectHeaderIsComparedWithTheManifestsReasons() throws IOException {
        write("spec", "Flt", SPEC, "// verdict: REJECT\n// reason: FLOAT\n// evidence: none", "public final class Flt { static double twice(double d) { return d * 2.0; } }");
        Judged ok = judge(build("Flt"), Map.of()).get(0);
        assertEquals(List.of(), ok.problems());
        assertTrue(ok.passed());
        assertEquals(List.of("none"), ok.checks().stream().map(Check::kind).toList());
        write("spec", "Flt", SPEC, "// verdict: REJECT\n// reason: INVOKEDYNAMIC\n// evidence: none", "public final class Flt { static double twice(double d) { return d * 2.0; } }");
        Judged wrong = judge(build("Flt"), Map.of()).get(0);
        assertEquals(2, wrong.problems().size(), wrong.problems().toString());
        assertTrue(wrong.problems().get(0).contains("lists INVOKEDYNAMIC") && wrong.problems().get(1).contains("manifest has FLOAT"), wrong.problems().toString());
    }

    @Test
    void aRejectHeaderOnAMethodTheCheckerAcceptsIsAProblem() throws IOException {
        write("spec", "Add", SPEC, "// verdict: REJECT\n// reason: FLOAT\n// evidence: none", "public final class Add { static int add(int a, int b) { return a + b; } }");
        Judged j = judge(build("Add"), Map.of()).get(0);
        assertEquals(1, j.problems().size());
        assertTrue(j.problems().get(0).contains("the manifest says ACCEPTED"), j.problems().toString());
    }

    @Test
    void anInstanceMethodRequiresAndUsesTheDifferential() throws IOException {
        write("spec", "Inst", SPEC, "// verdict: ACCEPT\n// evidence: diff+monitor", "public final class Inst { int k; int plus(int a) { return a + k; } }");
        Judged j = judge(build("Inst"), Map.of()).get(0);
        assertEquals(Check.FAIL, only(j, "diff+monitor").status());
        assertTrue(!j.passed());
        String unit = "javac/java/spec/Inst", id = "spec.Inst#plus(I)I";
        assertEquals(Check.PASS, only(judge(build("Inst"), Map.of(unit + "|" + id, passing(unit, id))).get(0), "diff+monitor").status());
    }

    private static final String WITNESS = "public final class %1$s {\n  static int[][] hold;\n  static void store(int[][] a, int[][] b) { a[0] = b[0]; }\n  static void other(int[] a) { }\n  static void quiet(int[][] a, int[][] b) { a[0][0] = b[0][0]; }\n}\n"
            + "final class %1$sDriver {\n  static void run() {\n    %2$s\n  }\n}";

    private void monitorFixture(String name, String reason, String call) throws IOException {
        monitorFixture(name, reason, "store", call);
    }

    private void monitorFixture(String name, String reason, String method, String call) throws IOException {
        write("ownership", name, OWN, "// verdict: REJECT\n// reason: " + reason + "\n// evidence: monitor\n// witness: " + name + "Driver#run\n// method: " + method + "([[I[[I)V",
                WITNESS.formatted(name, call));
    }

    @Test
    void monitorEvidenceNeedsAnActivationThatShowsTheSharingTheCodeNames() throws IOException {
        monitorFixture("Own1", "ALIAS_STORE", "int[][] a = {{1}}; int[][] b = {{2}}; Own1.store(a, b);");
        Judged shows = judge(build("Own1"), Map.of()).get(0);
        Check c = only(shows, "monitor");
        assertEquals(Check.PASS, c.status(), c.detail());
        assertTrue(c.detail().contains("Own1Driver#run: 1 activation(s), checks [1"), c.detail());
        // the checker now gives the header's reason (ALIAS_STORE), since the lifter lifts arrays: the reasons part has no problem
        assertEquals(List.of(), shows.problems());

        monitorFixture("Own2", "ALIAS_STORE", "int[][] a = {{1}}; int[][] b = {{2}}; Own2.other(a[0]);");
        Check none = only(judge(build("Own2"), Map.of()).get(0), "monitor");
        assertEquals(Check.FAIL, none.status());
        assertTrue(none.detail().contains("ran no activation"), none.detail());

        monitorFixture("Own3", "ALIAS_RETURN", "int[][] a = {{1}}; int[][] b = {{2}}; Own3.store(a, b);");
        Check wrongKind = only(judge(build("Own3"), Map.of()).get(0), "monitor");
        assertEquals(Check.PASS, wrongKind.status(), "store's violation is check 1, which ALIAS_RETURN names too: " + wrongKind.detail());

        monitorFixture("Own4", "ALIAS_STORE", "quiet", "int[][] a = {{1}}; int[][] b = {{2}}; Own4.quiet(a, b);");
        Check quiet = only(judge(build("Own4"), Map.of()).get(0), "monitor");
        assertEquals(Check.FAIL, quiet.status(), quiet.detail());
        assertTrue(quiet.detail().contains("no violation of check [1, 2] (ALIAS_STORE) in 1 activation(s)"), quiet.detail());
    }

    @Test
    void theWitnessRunIsMemoized() throws IOException {
        monitorFixture("Own6", "ALIAS_STORE", "int[][] a = {{1}}; int[][] b = {{2}}; Own6.store(a, b);");
        Fixture f = build("Own6");
        List<Judged> first = judge(f, Map.of());
        long stored = count(tmp.resolve("cache/evidence"));
        assertEquals(1, stored);
        List<Judged> again = judge(f, Map.of());
        assertEquals(stored, count(tmp.resolve("cache/evidence")), "the second run reads the first's result");
        assertEquals(first, again);
    }

    @Test void witnessBracketRecordsItsOwnSerializationAndUnitAssociations() throws IOException {
        monitorFixture("OwnRead", "ALIAS_STORE", "int[][] a = {{1}}; int[][] b = {{2}}; OwnRead.store(a, b);");
        Fixture f = build("OwnRead");
        List<Judged> first = judge(f, Map.of());
        Path upper = java.nio.file.Files.createDirectory(tmp.resolve("upper"));
        var store = new MemoCache(LayeredStore.root(upper, tmp.resolve("cache")));
        var trace = MutationHits.trace(store, new PrintWriter(new StringWriter()));
        Path built = tmp.resolve("build/fixtures");
        var found = GoldenIr.extract(FixtureSet.load(tmp, List.of(), false), 3, built);
        String compiler = f.header().parts().getFirst().compilers().getFirst();
        Path classes = FixtureBuild.classDir(built, compiler, f);
        String unit = GoldenIr.packageDir(compiler, f);
        var judge = new EvidenceJudge(store, Map.of()).trace(trace);
        List<FixtureError> errors = new ArrayList<>();
        List<Judged> again = judge.judge(f, compiler, classes, Compilers.classPath(compiler, classes),
                found.manifests().get(GoldenIr.relativeManifest(compiler, f)), unit, 3, errors, found.parsed().get(GoldenIr.relative(compiler, f)));
        assertEquals(List.of(), errors);
        assertEquals(first, again);
        for (Judged judged : again) trace.unit("evidence", unit + "|" + judged.id(), "pass", judge.resultsUsed(judged));
        var checked = trace.check("evidence", again.size());
        assertTrue(checked.passed(), checked.errors().toString());
        assertEquals(1, checked.results());
        assertEquals(1, checked.read());
        assertEquals(again.size(), checked.unitsRead());
        try (var files = java.nio.file.Files.list(upper)) { assertEquals(0, files.count()); }
    }

    @Test
    void staticReadChecksTheReadersOwnBytesAndDeclaredFieldsWithoutRunningAnInitializer() throws IOException {
        write("spec", "Read", SPEC, "// verdict: REJECT\n// reason: MUTABLE_STATIC\n// evidence: static-read\n"
                        + "// method: read()I\n// method: write()I\n// method: fixed()I\n// method: inherited()I\n// method: callee()I",
                "public class Read { static int x; static final int y; static { y = 1; if (true) throw new Error(); }\n"
                        + "static int read() { return x; } static int write() { return ++x; } static int fixed() { return y; }\n"
                        + "static int inherited() { return Sub.x; } static int callee() { return read(); } } class Sub extends Read {}");
        Fixture fixture = build("Read");
        List<Judged> judged = judge(fixture, Map.of());
        List<Check> checks = judged.stream().map(j -> only(j, "static-read")).toList();
        assertEquals(List.of(Check.PASS, Check.FAIL, Check.FAIL, Check.FAIL, Check.FAIL), checks.stream().map(Check::status).toList());
        assertEquals("SR1 (a): getstatic @0 spec/Read.x:I (field lacks ACC_STATIC or ACC_FINAL); SR2: no putstatic", checks.get(0).detail());
        assertTrue(checks.get(1).detail().startsWith("SR2 failed: putstatic @"), checks.get(1).detail());
        for (int i : List.of(2, 3, 4)) assertTrue(checks.get(i).detail().startsWith("SR1 failed:"), checks.get(i).detail());
        assertEquals(judged, judge(fixture, Map.of()), "byte-only details are deterministic");
        assertEquals(0, count(tmp.resolve("cache/evidence")), "static-read adds no witness memo");
    }

    @Test
    void staticReadTakesInstanceFieldsAndFinalFieldsWrittenOutsideClinitMatchingNameAndDescriptor() throws IOException {
        Path dir = Files.createDirectories(tmp.resolve("tests/fixtures/java/spec"));
        Files.writeString(dir.resolve("ByteReads.asm"), """
                // achates-fixture
                // source: jvm-spec
                // feature: ByteReads
                // compilers: assembler
                // milestone: M3
                // verdict: REJECT
                // reason: MUTABLE_STATIC
                // evidence: static-read
                // method: finalRead()I
                // method: instanceRead()I
                // method: wrongDescriptor()J
                // method: offsetRead()I

                .class spec/ByteReads 52
                .field static final x I
                .field static final x J
                .field final y I
                .method static <clinit> ()V
                  lconst_0
                  putstatic spec/ByteReads x J
                  return
                .end
                .method static writer ()V
                  iconst_1
                  putstatic spec/Other x I
                  return
                .end
                .method public static finalRead ()I
                  getstatic spec/ByteReads x I
                  ireturn
                .end
                .method public static instanceRead ()I
                  getstatic spec/ByteReads y I
                  ireturn
                .end
                .method public static wrongDescriptor ()J
                  getstatic spec/ByteReads x J
                  lreturn
                .end
                .method public static offsetRead ()I
                  iconst_0
                  tableswitch 0: L default: L
                L:
                  iconst_0
                  istore 256
                  iinc 256 1
                  getstatic spec/ByteReads x J
                  pop2
                  getstatic spec/ByteReads y I
                  ireturn
                .end
                .class spec/Other 52
                .field static x I
                """);
        Fixture fixture = build("ByteReads");
        List<Check> checks = judge(fixture, Map.of()).stream().map(j -> only(j, "static-read")).toList();
        assertEquals(List.of(Check.PASS, Check.PASS, Check.FAIL, Check.PASS), checks.stream().map(Check::status).toList());
        assertEquals("SR1 (b): getstatic @0 spec/ByteReads.x:I; writer spec/ByteReads#writer()V putstatic @1 spec/Other.x:I; SR2: no putstatic", checks.get(0).detail());
        assertTrue(checks.get(1).detail().startsWith("SR1 (a): getstatic @0 spec/ByteReads.y:I"), checks.get(1).detail());
        // tableswitch ends at 20, then iconst (1), wide istore (4), wide iinc (6), getstatic (3), pop2 (1).
        assertEquals("SR1 (a): getstatic @35 spec/ByteReads.y:I (field lacks ACC_STATIC or ACC_FINAL); SR2: no putstatic", checks.get(3).detail());
    }

    @Test
    void staticWritesAreJudgedAndMemoized() throws IOException {
        write("ownership", "OwnStatic", OWN, "// verdict: REJECT\n// reason: MUTABLE_STATIC\n// evidence: static-write\n// witness: OwnStaticDriver#run\n// method: put([I)V",
                "public final class OwnStatic { static int[] cache; static void put(int[] a) { cache = a; } }\nfinal class OwnStaticDriver { static void run() { OwnStatic.put(new int[1]); } }");
        Fixture fixture = build("OwnStatic");
        Judged j = judge(fixture, Map.of()).get(0);
        assertEquals(Check.PASS, only(j, "static-write").status(), only(j, "static-write").detail());
        assertEquals(1, count(tmp.resolve("cache/evidence")));
        assertEquals(j, judge(fixture, Map.of()).get(0));
        assertEquals(1, count(tmp.resolve("cache/evidence")));
    }

    @Test
    void sharedVsCopiedNeedsDifferentValuesAndAnActivationInBothMemoizedRuns() throws IOException {
        String header = "// verdict: REJECT\n// reason: IDENTITY\n// evidence: shared-vs-copied\n// witness: OwnIdentityDriver#run\n// method: same([I[I)I";
        String body = "public final class OwnIdentity { static int same(int[] a, int[] b) { return a == b ? 1 : 0; } }\n"
                + "final class OwnIdentityDriver { static int[] run(boolean shared) { int[] a = {1}; return new int[]{OwnIdentity.same(a, shared ? a : a.clone())}; } }";
        write("ownership", "OwnIdentity", OWN, header, body);
        Fixture fixture = build("OwnIdentity");
        Check first = only(judge(fixture, Map.of()).get(0), "shared-vs-copied");
        assertEquals(Check.PASS, first.status(), first.detail());
        assertEquals(2, count(tmp.resolve("cache/evidence")));
        assertEquals(first, only(judge(fixture, Map.of()).get(0), "shared-vs-copied"));
        assertEquals(2, count(tmp.resolve("cache/evidence")));

        write("ownership", "OwnIdentity", OWN, header, body.replace("return new int[]{OwnIdentity.same(a, shared ? a : a.clone())};", "OwnIdentity.same(a, shared ? a : a.clone()); return new int[]{1};"));
        Judged equalMethod = judge(build("OwnIdentity"), Map.of()).get(0);
        Check equal = only(equalMethod, "shared-vs-copied");
        assertEquals(Check.FAIL, equal.status());
        assertTrue(equal.detail().contains("results are equal"), equal.detail());
        assertEquals(4, count(tmp.resolve("cache/evidence")), "class content invalidates each run");
        assertEquals(EvidenceJudge.MutationKind.FAIL, lastJudge.mutationKind("javac/java/ownership/OwnIdentity", equalMethod));

        write("ownership", "OwnIdentity", OWN, header, body.replace("return new int[]{OwnIdentity.same(a, shared ? a : a.clone())};", "return shared ? new int[]{OwnIdentity.same(a, a)} : new int[]{0};"));
        Judged missingMethod = judge(build("OwnIdentity"), Map.of()).get(0);
        Check missing = only(missingMethod, "shared-vs-copied");
        assertEquals(Check.FAIL, missing.status());
        assertTrue(missing.detail().contains("no activation"), missing.detail());
        assertEquals(EvidenceJudge.MutationKind.ERROR, lastJudge.mutationKind("javac/java/ownership/OwnIdentity", missingMethod));
    }

    @Test
    void aliasArgsRequiresTheCallOverlapCheck() throws IOException {
        write("ownership", "OwnArgs", OWN, "// verdict: REJECT\n// reason: ALIAS_ARGS\n// evidence: monitor\n// witness: OwnArgsDriver#run\n// method: caller([I)V",
                "public final class OwnArgs { static void caller(int[] a) { write(a, a); } static void write(int[] a, int[] b) { a[0]++; } }\n"
                + "final class OwnArgsDriver { static void run() { OwnArgs.caller(new int[]{1}); } }");
        Check c = only(judge(build("OwnArgs"), Map.of()).get(0), "monitor");
        assertEquals(Check.PASS, c.status(), c.detail());
        assertTrue(c.detail().contains("checks [5]"), c.detail());
    }

    @Test
    void theMonitorUsesCheckerOwnershipAndItsMemoIncludesTheClassification() throws IOException {
        write("ownership", "OwnObject", OWN, "// verdict: REJECT\n// reason: ALIAS_ARGS\n// evidence: monitor\n// witness: OwnObjectDriver#run\n// method: caller()V",
                "public final class OwnObject { static void caller() { Box b = new Box(); b.add(b); } static final class Box { int n; void add(Box other) { n++; } } }\n"
                + "final class OwnObjectDriver { static void run() { OwnObject.caller(); } }");
        Fixture fixture = build("OwnObject");
        Path classes = FixtureBuild.classDir(tmp.resolve("build/fixtures"), "javac", fixture);
        var record = new achates.ir.Ir.ClassRecord("ownership.OwnObject$Box", achates.ir.Ir.ClassKind.FINAL, "java.lang.Object",
                List.of(new achates.ir.Ir.FieldRecord("n", "I", false, false, false)));
        byte[] manifest = "{\"methods\":[{\"id\":\"ownership.OwnObject#caller()V\",\"status\":\"REJECTED\",\"reasons\":[{\"code\":\"ALIAS_ARGS\"}]}]}".getBytes(java.nio.charset.StandardCharsets.UTF_8);
        var judge = new EvidenceJudge(new MemoCache(tmp.resolve("cache")), Map.of());
        var errors = new ArrayList<FixtureError>();
        var doc = new achates.ir.Ir.Document(List.of(), List.of(record));
        Check owned = only(judge.judge(fixture, "javac", classes, List.of(classes), manifest, "unit", 3, errors, doc).get(0), "monitor");
        assertEquals(Check.PASS, owned.status(), owned.detail());
        assertEquals(1, count(tmp.resolve("cache/evidence")));
        Check missing = only(judge.judge(fixture, "javac", classes, List.of(classes), manifest, "unit", 3, errors,
                new achates.ir.Ir.Document(List.of())).get(0), "monitor");
        assertEquals(Check.FAIL, missing.status(), missing.detail());
        assertEquals(2, count(tmp.resolve("cache/evidence")), "a changed classification must not reuse the owned result");
        assertEquals(List.of(), errors);
    }

    @Test
    void constructorDifferentialHasNoPendingBypass() throws IOException {
        write("spec", "Ctor", SPEC, "// verdict: ACCEPT\n// evidence: diff+monitor\n// method: <init>(I)V",
                "public final class Ctor { int n; Ctor(int n) { this.n = n; } }");
        Fixture fixture = build("Ctor");
        String unit = "javac/java/spec/Ctor", id = "spec.Ctor#<init>(I)V";
        assertEquals(Check.FAIL, only(judge(fixture, Map.of()).get(0), "diff+monitor").status());
        assertEquals(Check.PASS, only(judge(fixture, Map.of(unit + "|" + id, passing(unit, id))).get(0), "diff+monitor").status());
    }

    private static long count(Path dir) throws IOException {
        if (!Files.isDirectory(dir)) {
            return 0;
        }
        try (var s = Files.walk(dir)) {
            return s.filter(Files::isRegularFile).count();
        }
    }
}
