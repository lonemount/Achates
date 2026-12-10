package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import achates.fixture.FixtureSet;
import achates.ir.NodeNotHandled;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/** The golden IR of the fixtures: {@code achates fixtures golden|ir}. */
@Tag("fast")
class GoldenIrTest {
    @TempDir Path tmp;

    @Test
    void anInternalFailureEndsOneUnitAndTheOtherUnitsAreWritten() throws Exception {
        repo(2);
        FixtureSet set = FixtureSet.load(tmp, List.of());
        var fixture = set.fixtures().getFirst();
        var good = GoldenIr.extract(set, 2, tmp.resolve("build/fixtures"));
        String key = GoldenIr.relative("javac", fixture);
        var unit = GoldenIr.Outcome.todo(fixture, "javac", "tests/fixtures/java/spec/Broken.java", tmp, List.of());
        var root = new IllegalStateException("frozen\r\nwrite\u0085line\u2028tail");
        root.setStackTrace(new StackTraceElement[] {
            new StackTraceElement("java.util.Objects", "requireNonNull", "Objects.java", 1),
            new StackTraceElement("achates.emit.Flow", "refuseFrozenWrite", "Flow.java", 2),
            new StackTraceElement("achates.own.OwnChecker", "check", "OwnChecker.java", 3)
        });
        var bad = GoldenIr.unit(unit, () -> { throw new IllegalArgumentException("wrapper", root); });
        assertEquals(1, bad.errors().size());
        assertEquals("internal-error", bad.errors().getFirst().rule());
        assertEquals("javac: java.lang.IllegalStateException at achates.emit.Flow.refuseFrozenWrite: frozen  write line tail", bad.errors().getFirst().message());
        var made = unit.made(good.parsed().get(key), good.documents().get(key), good.manifests().get(GoldenIr.relativeManifest("javac", fixture)),
                java.util.Map.of("Funs.lean", new String(good.lean().get("javac/java/spec/Arith/Funs.lean"), java.nio.charset.StandardCharsets.UTF_8)));
        var collected = GoldenIr.collect(List.of(bad, made), null);
        assertEquals(bad.errors(), collected.errors());
        assertEquals(1, collected.documents().size());
        assertEquals(1, collected.manifests().size());
        assertEquals(1, collected.lean().size());
        GoldenIr.writeAll(collected, tmp.resolve("out"));
        assertTrue(Files.isRegularFile(tmp.resolve("out/javac/java/spec/Arith.ir.json")));
        assertTrue(Files.isRegularFile(tmp.resolve("out/javac/java/spec/Arith.manifest.json")));
    }

    @Test
    void componentTypesAloneDecideInternalFailureParts() {
        var unit = GoldenIr.Outcome.todo(null, "javac", "tests/fixtures/java/spec/Broken.java", tmp, List.of());
        var root = new IllegalStateException("planted crash");
        root.setStackTrace(new StackTraceElement[] {
            new StackTraceElement("achates.lift.Translate", "method", "Translate.java", 1)
        });
        for (Exception failure : List.of(achates.lift.LiftFailure.internal("p.A#f()I", "wrapped", root),
                achates.structure.StructureFailure.internal("p.A#f()I", "wrapped", new IllegalArgumentException(root)),
                achates.own.OwnException.internal("wrapped", root), achates.emit.EmitException.internal("wrapped", root))) {
            var bad = GoldenIr.unit(unit, () -> {
                if (failure instanceof achates.lift.LiftFailure lift) throw lift;
                if (failure instanceof achates.structure.StructureFailure structure) throw structure;
                if (failure instanceof achates.own.OwnException own) throw own;
                throw (achates.emit.EmitException) failure;
            });
            assertEquals("internal-failure", bad.errors().getFirst().rule());
            assertEquals("javac: " + failure.getMessage(), bad.errors().getFirst().message());
            assertThrows(IllegalStateException.class, () -> PipelineFailures.rethrowInternal(failure));
        }
        for (Exception failure : List.of(new achates.lift.LiftFailure("p.A#f()I", "reason", root),
                new achates.structure.StructureFailure("p.A#f()I", "reason", root))) {
            var bad = GoldenIr.unit(unit, () -> {
                if (failure instanceof achates.lift.LiftFailure lift) throw lift;
                throw (achates.structure.StructureFailure) failure;
            });
            assertEquals("ir-extract-failed", bad.errors().getFirst().rule());
            assertEquals("javac: p.A#f()I: reason", bad.errors().getFirst().message());
        }
    }

    @Test
    void machineFailuresAndNodeStopsStillAbortAUnit() {
        var unit = GoldenIr.Outcome.todo(null, "javac", "broken", tmp, List.of());
        for (Throwable cause : List.of(new OutOfMemoryError("heap"), new StackOverflowError("stack"),
                new java.io.UncheckedIOException(new IOException("disk")), new InterruptedException("stop"))) {
            var failure = new IllegalStateException("wrapped", cause);
            assertEquals(failure, assertThrows(IllegalStateException.class, () -> GoldenIr.unit(unit, () -> { throw failure; })));
        }
        assertThrows(OutOfMemoryError.class, () -> GoldenIr.unit(unit, () -> { throw new OutOfMemoryError("heap"); }));
        assertThrows(NodeNotHandled.class, () -> GoldenIr.unit(unit, () -> {
            throw new IllegalStateException(new NodeNotHandled("emitter", "node", "M6"));
        }));
        var first = new IllegalStateException("first");
        var second = new IllegalStateException("second", first);
        first.initCause(second);
        assertEquals(first, assertThrows(IllegalStateException.class, () -> PipelineFailures.internal(first)));
    }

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

    private static final String ARITH =
            "// achates-fixture\n// source: jvm-spec\n// feature: Arith\n// compilers: javac\n// milestone: M%d\n"
                    + "// verdict: ACCEPT\n// evidence: diff+monitor\n\npackage spec;\n\npublic final class Arith {\n    static int add(int a, int b) { return a + b; }\n"
                    + "    static int div(int a, int b) { return a / b; }\n    static double twice(double d) { return d * 2.0; }\n}\n";

    private static final String GOLDEN = "tests/fixtures/expected/ir/javac/java/spec/Arith.ir.json";

    /** A repository at milestone M2 with one fixture of milestone {@code fixtureMilestone}, built. */
    private String[] repo(int fixtureMilestone) throws IOException {
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M2 (plan)\n");
        Path dir = Files.createDirectories(tmp.resolve("tests/fixtures/java/spec"));
        Files.writeString(dir.resolve("Arith.java"), ARITH.formatted(fixtureMilestone));
        Result b = run("fixtures", "build", "--root", tmp.toString(), "--out", tmp.resolve("build/fixtures").toString());
        assertEquals(0, b.exit(), b.err());
        return new String[] {"--root", tmp.toString(), "--built", tmp.resolve("build/fixtures").toString()};
    }

    private Result golden(String[] common, String... more) {
        String[] args = new String[common.length + more.length + 2];
        args[0] = "fixtures";
        args[1] = "golden";
        System.arraycopy(common, 0, args, 2, common.length);
        System.arraycopy(more, 0, args, 2 + common.length, more.length);
        return run(args);
    }

    @Test
    void aMissingGoldenOfTheCurrentMilestoneIsListedAndDoesNotFail() throws IOException {
        String[] c = repo(2);
        Result r = golden(c);
        assertEquals(0, r.exit(), r.err());
        assertTrue(r.out().contains("missing golden (listed, not failing: a fixture of M2): javac/java/spec/Arith.ir.json"), r.out());
        assertTrue(r.out().contains("1 document(s), 0 equal, 1 missing (listed), 0 failure(s)"), r.out());
    }

    @Test
    void aMissingGoldenOfAnEarlierMilestoneFails() throws IOException {
        String[] c = repo(1);
        Result r = golden(c);
        assertEquals(1, r.exit());
        assertTrue(r.out().contains("MISSING golden: javac/java/spec/Arith.ir.json"), r.out());
    }

    @Test
    void updateWritesTheGoldenAndThenTheCheckPasses() throws IOException {
        String[] c = repo(1);
        Result u = golden(c, "--update");
        assertEquals(0, u.exit(), u.err());
        assertTrue(u.out().contains("wrote javac/java/spec/Arith.ir.json"), u.out());
        String text = Files.readString(tmp.resolve(GOLDEN));
        assertTrue(text.contains("spec.Arith#add(II)I") && text.contains("spec.Arith#div(II)I") && text.contains("spec.Arith#twice(D)D"), text);
        assertTrue(text.contains("\"k\":\"check.divisor\""), "the division has its check");
        Result r = golden(c);
        assertEquals(0, r.exit(), r.out());
        assertTrue(r.out().contains("1 document(s), 1 equal, 0 missing (listed), 0 failure(s)"), r.out());
        assertEquals(0, golden(c, "--update").out().lines().filter(l -> l.startsWith("wrote") || l.startsWith("updated")).count(), "nothing to change");
    }

    @Test
    void aDifferenceFailsAndNamesTheLine() throws IOException {
        String[] c = repo(1);
        assertEquals(0, golden(c, "--update").exit());
        Path g = tmp.resolve(GOLDEN);
        Files.writeString(g, Files.readString(g).replace("\"op\":\"iadd\"", "\"op\":\"isub\""));
        Result r = golden(c);
        assertEquals(1, r.exit());
        assertTrue(r.out().contains("DIFFERS from the golden: javac/java/spec/Arith.ir.json: line "), r.out());
        assertEquals(0, golden(c, "--update").exit());
        assertEquals(0, golden(c).exit());
    }

    @Test
    void aGoldenNoFixtureProducesIsStaleAndUpdateRemovesIt() throws IOException {
        String[] c = repo(1);
        assertEquals(0, golden(c, "--update").exit());
        Path stale = tmp.resolve("tests/fixtures/expected/ir/javac/java/spec/Gone.ir.json");
        Files.writeString(stale, "{}\n");
        Result r = golden(c);
        assertEquals(1, r.exit());
        assertTrue(r.out().contains("STALE golden: javac/java/spec/Gone.ir.json"), r.out());
        assertTrue(golden(c, "--update").out().contains("removed javac/java/spec/Gone.ir.json"));
        assertFalse(Files.exists(stale));
    }

    @Test
    void aPathLimitsTheCheckAndLeavesOtherGoldensAlone() throws IOException {
        String[] c = repo(1);
        assertEquals(0, golden(c, "--update").exit());
        Path other = tmp.resolve("tests/fixtures/expected/ir/javac/java/spec/Other.ir.json");
        Files.writeString(other, "{}\n");
        Path fixture = tmp.resolve("tests/fixtures/java/spec/Arith.java");
        assertEquals(0, golden(c, fixture.toString()).exit());
        assertEquals(0, golden(c, "--update", fixture.toString()).exit());
        assertTrue(Files.exists(other));
    }

    @Test
    void anUnbuiltFixtureIsAnErrorAndNotASilentPass() throws IOException {
        repo(1);
        Result r = golden(new String[] {"--root", tmp.toString(), "--built", tmp.resolve("nowhere").toString()});
        assertEquals(1, r.exit());
        assertTrue(r.err().contains("not-built"), r.err());
    }

    @Test
    void aFixtureOfALaterMilestoneIsNotExtracted() throws IOException {
        String[] c = repo(4);
        Result r = golden(c);
        assertEquals(0, r.exit(), r.err());
        assertTrue(r.out().contains("0 document(s)"), r.out());
    }

    @Test
    void irWritesTheSameBytesEveryTime() throws IOException {
        repo(2);
        for (String d : new String[] {"a", "b"}) {
            Result r = run("fixtures", "ir", "--root", tmp.toString(), "--built", tmp.resolve("build/fixtures").toString(), "--out", tmp.resolve(d).toString());
            assertEquals(0, r.exit(), r.err());
        }
        String a = Files.readString(tmp.resolve("a/javac/java/spec/Arith.ir.json"));
        assertEquals(a, Files.readString(tmp.resolve("b/javac/java/spec/Arith.ir.json")));
        assertTrue(a.contains("\"code\":\"FLOAT\""), "the double method is a refusal record");
        assertEquals(0, run("validate-ir", tmp.resolve("a/javac/java/spec/Arith.ir.json").toString()).exit());
    }
    private static final String MANIFEST_GOLDEN = "tests/fixtures/expected/manifest/javac/java/spec/Arith.manifest.json";

    @Test
    void updateWritesTheManifestOfTheDocumentAndADifferenceInItNamesTheFile() throws IOException {
        String[] c = repo(1);
        Result u = golden(c, "--update");
        assertEquals(0, u.exit(), u.err());
        assertTrue(u.out().contains("wrote javac/java/spec/Arith.manifest.json"), u.out());
        String text = Files.readString(tmp.resolve(MANIFEST_GOLDEN));
        byte[] ir = Files.readAllBytes(tmp.resolve(GOLDEN));
        assertTrue(text.contains("\"ir_sha256\": \"" + Manifests.sha256(ir) + "\""), "the manifest names the golden document's bytes: " + text);
        assertTrue(text.contains("\"id\": \"spec.Arith#add(II)I\"") && text.contains("\"status\": \"ACCEPTED\""), text);
        assertTrue(text.contains("\"id\": \"spec.Arith#twice(D)D\"") && text.contains("\"status\": \"REJECTED\""), text);
        Result same = golden(c);
        assertEquals(0, same.exit(), same.out());
        assertTrue(same.out().contains("golden manifests: 1 manifest(s), 1 equal, 0 missing (listed), 0 failure(s)"), same.out());
        Files.writeString(tmp.resolve(MANIFEST_GOLDEN), text.replace("\"no_oom\"", "\"no_oomm\""));
        Result r = golden(c);
        assertEquals(1, r.exit());
        assertTrue(r.out().contains("DIFFERS from the golden: javac/java/spec/Arith.manifest.json: line "), r.out());
        assertEquals(0, golden(c, "--update").exit());
        assertEquals(0, golden(c).exit());
    }

    @Test
    void aMissingManifestGoldenFollowsTheRuleOfTheOthers() throws IOException {
        Result current = golden(repo(2));
        assertEquals(0, current.exit(), current.err());
        assertTrue(current.out().contains("missing golden (listed, not failing: a fixture of M2): javac/java/spec/Arith.manifest.json"), current.out());
        Result earlier = golden(repo(1));
        assertEquals(1, earlier.exit());
        assertTrue(earlier.out().contains("MISSING golden: javac/java/spec/Arith.manifest.json"), earlier.out());
    }

    @Test
    void aManifestNoFixtureProducesIsStale() throws IOException {
        String[] c = repo(1);
        assertEquals(0, golden(c, "--update").exit());
        Path stale = tmp.resolve("tests/fixtures/expected/manifest/javac/java/spec/Gone.manifest.json");
        Files.writeString(stale, "{}\n");
        Result r = golden(c);
        assertEquals(1, r.exit());
        assertTrue(r.out().contains("STALE golden: javac/java/spec/Gone.manifest.json"), r.out());
        assertTrue(golden(c, "--update").out().contains("removed javac/java/spec/Gone.manifest.json"));
        assertFalse(Files.exists(stale));
    }

    @Test
    void irWritesTheManifestBesideTheDocumentAndItNamesIt() throws IOException {
        repo(2);
        for (String d : new String[] {"a", "b"}) {
            Result r = run("fixtures", "ir", "--root", tmp.toString(), "--built", tmp.resolve("build/fixtures").toString(), "--out", tmp.resolve(d).toString());
            assertEquals(0, r.exit(), r.err());
        }
        byte[] m = Files.readAllBytes(tmp.resolve("a/javac/java/spec/Arith.manifest.json"));
        org.junit.jupiter.api.Assertions.assertArrayEquals(m, Files.readAllBytes(tmp.resolve("b/javac/java/spec/Arith.manifest.json")));
        assertTrue(new String(m, java.nio.charset.StandardCharsets.UTF_8).contains(Manifests.sha256(Files.readAllBytes(tmp.resolve("a/javac/java/spec/Arith.ir.json")))));
        // the pair is one `achates lean` accepts
        Result l = run("lean", tmp.resolve("a/javac/java/spec/Arith.ir.json").toString(), "--manifest", tmp.resolve("a/javac/java/spec/Arith.manifest.json").toString(), "--out",
                tmp.resolve("pkg").toString(), "--lean-dir=" + Path.of(System.getProperty("achates.lean.dir")));
        assertEquals(0, l.exit(), l.err());
    }

    private static final String LEAN_GOLDEN = "tests/fixtures/expected/lean/javac/java/spec/Arith/";

    /** The package the emitter writes for the fixture: its document as {@code fixtures ir} writes it, emitted by the emitter that the CLI calls. */
    private achates.emit.Emitted emittedArith(String[] common) throws Exception {
        List<String> args = new java.util.ArrayList<>(List.of("fixtures", "ir"));
        args.addAll(List.of(common));
        args.addAll(List.of("--out", tmp.resolve("document-of-arith").toString()));
        Result r = run(args.toArray(String[]::new));
        assertEquals(0, r.exit(), r.err());
        return EmittedPackage.of(tmp.resolve("document-of-arith/javac/java/spec/Arith.ir.json"));
    }

    @Test
    void aMissingLeanPackageIsOneLineAndFollowsTheSameRule() throws Exception {
        String[] common = repo(2);
        int modules = emittedArith(common).files().size();   // what the emitter writes for the fixture
        Result current = golden(common);
        assertEquals(0, current.exit(), current.err());
        assertTrue(current.out().contains("missing golden (listed, not failing: a fixture of M2): javac/java/spec/Arith\n"), current.out());
        assertTrue(current.out().contains("golden Lean: " + modules + " module(s) in 1 package(s), 0 equal, 1 package(s) missing (listed), 0 failure(s)"), current.out());
        Result earlier = golden(repo(1));
        assertEquals(1, earlier.exit());
        assertTrue(earlier.out().contains("MISSING golden: javac/java/spec/Arith ("), earlier.out());
    }

    @Test
    void updateWritesTheModulesAndADifferenceInOneNamesTheFile() throws Exception {
        String[] c = repo(1);
        Result u = golden(c, "--update");
        assertEquals(0, u.exit(), u.err());
        // the modules are the ones the emitter writes for the golden document, each as it wrote it
        achates.emit.Emitted emitted = EmittedPackage.of(tmp.resolve(GOLDEN));
        int modules = emitted.files().size();
        assertTrue(emitted.files().keySet().containsAll(List.of("Types.lean", "Consts.lean", "Funs.lean", "Bridge.lean", "Main.lean")), emitted.files().keySet().toString());
        for (var m : emitted.files().entrySet()) {
            assertTrue(u.out().contains("wrote javac/java/spec/Arith/" + m.getKey()), u.out());
            assertEquals(m.getValue(), Files.readString(tmp.resolve(LEAN_GOLDEN + m.getKey())), m.getKey());
        }
        assertFalse(Files.exists(tmp.resolve(LEAN_GOLDEN + "lakefile.toml")), "the package files hold a path of this machine: not a golden");
        String funs = Files.readString(tmp.resolve(LEAN_GOLDEN + "Funs.lean"));
        assertTrue(funs.contains("def spec.Arith.add") && funs.contains("def spec.Arith.div"), funs);
        assertEquals(0, golden(c).exit());
        Files.writeString(tmp.resolve(LEAN_GOLDEN + "Funs.lean"), funs.replace("def spec.Arith.add", "def spec.Arith.plus"));
        Result r = golden(c);
        assertEquals(1, r.exit());
        assertTrue(r.out().contains("DIFFERS from the golden: javac/java/spec/Arith/Funs.lean: line "), r.out());
        assertTrue(r.out().contains("golden Lean: " + modules + " module(s) in 1 package(s), " + (modules - 1) + " equal, 0 package(s) missing (listed), 1 failure(s)"), r.out());
        assertEquals(0, golden(c, "--update").exit());
        assertEquals(0, golden(c).exit());
    }

    @Test
    void aLeanModuleNoFixtureProducesIsStale() throws IOException {
        String[] c = repo(1);
        assertEquals(0, golden(c, "--update").exit());
        Path stale = tmp.resolve(LEAN_GOLDEN + "Old.lean");
        Files.writeString(stale, "-- gone\n");
        Result r = golden(c);
        assertEquals(1, r.exit());
        assertTrue(r.out().contains("STALE golden: javac/java/spec/Arith/Old.lean"), r.out());
        assertTrue(golden(c, "--update").out().contains("removed javac/java/spec/Arith/Old.lean"));
        assertFalse(Files.exists(stale));
    }

    @Test
    void leanWritesThePackagesTwiceTheSameListsThemAndRemovesNothing() throws Exception {
        achates.emit.Emitted emitted = emittedArith(repo(2));
        Path lean = Files.createDirectories(tmp.resolve("lean"));
        Files.writeString(lean.resolve("lean-toolchain"), "leanprover/lean4:v4.0.0\n");
        String[] args = {"fixtures", "lean", "--root", tmp.toString(), "--built", tmp.resolve("build/fixtures").toString(), "--lean-dir", lean.toString(), "--out", ""};
        args[args.length - 1] = tmp.resolve("a").toString();
        Result r = run(args);
        assertEquals(0, r.exit(), r.err());
        assertTrue(r.out().contains("1 package(s) written"), r.out());
        Path pkg = tmp.resolve("a/javac/java/spec/Arith");
        for (var f : emitted.files().entrySet()) {   // every module the emitter wrote, as it wrote it
            assertEquals(f.getValue(), Files.readString(pkg.resolve(f.getKey())), f.getKey());
        }
        for (String f : new String[] {"lakefile.toml", "lean-toolchain"}) {
            assertTrue(Files.isRegularFile(pkg.resolve(f)), f);
        }
        assertTrue(Files.readString(pkg.resolve("lakefile.toml")).contains("roots = [" + String.join(", ", LeanPackage.roots(emitted.files().keySet()).stream().map(root -> "\"" + root + "\"").toList()) + "]\n"));
        assertTrue(Files.readString(pkg.resolve("lakefile.toml")).contains("path = \"" + lean.toRealPath() + "\""));
        assertEquals("javac/java/spec/Arith\n", Files.readString(tmp.resolve("a/.packages")), "the list of the packages");
        args[args.length - 1] = tmp.resolve("b").toString();
        assertEquals(0, run(args).exit());
        assertEquals(Files.readString(pkg.resolve("Funs.lean")), Files.readString(tmp.resolve("b/javac/java/spec/Arith/Funs.lean")));
        assertEquals(Files.readString(tmp.resolve("a/.packages")), Files.readString(tmp.resolve("b/.packages")));
        // M6-flake9: a package that the plan does not hold is a differential or evidence run's, which may be building in it (a single fixture's, where the
        // plan has a pack): it stays, with its build, and the list does not name it
        Path other = Files.createDirectories(tmp.resolve("a/javac/java/spec/Gone/.lake"));
        Files.writeString(other.getParent().resolve("lakefile.toml"), "name = \"gen\"\n");
        Files.writeString(other.resolve("x"), "x");
        args[args.length - 1] = tmp.resolve("a").toString();
        assertEquals(0, run(args).exit());
        assertTrue(Files.isRegularFile(other.resolve("x")), "the package of another writer is not removed");
        assertTrue(Files.isRegularFile(pkg.resolve("Funs.lean")));
        assertEquals("javac/java/spec/Arith\n", Files.readString(tmp.resolve("a/.packages")), "the list holds the plan's packages only");
        try (var left = Files.list(tmp.resolve("a"))) {
            assertEquals(List.of(".packages", "javac"), left.map(f -> f.getFileName().toString()).sorted().toList(), "no temporary file is left");
        }
    }
}
