package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import achates.conformance.Verdict;
import achates.diff.*;
import achates.evidence.EvidenceFile;
import achates.fixture.FixtureSet;
import achates.jvmrun.JvmRunner;
import achates.value.*;
import achates.verify.MemoCache;
import achates.verify.Profile;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.*;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** M6-G9: a real monitor's CR must not split replies or downstream records. */
@Tag("fast")
class CarriageReturnFindingTest {
    static final String METHOD = "spec.G9#change([C)I";
    static final String UNIT = "javac/java/spec/G9";
    Path scratch, classes;

    @BeforeEach void compile() throws Exception {
        Path root = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        scratch = Files.createTempDirectory(Files.createDirectories(root.resolve("build/m6-p1-f1/merge-window/char-plants")), "run-");
        classes = Files.createDirectory(scratch.resolve("classes"));
        Path source = scratch.resolve("tests/fixtures/java/spec/G9.java");
        Files.createDirectories(source.getParent());
        Files.writeString(source, """
            // achates-fixture
            // source: jvm-spec
            // feature: G9
            // compilers: javac
            // milestone: M3
            // verdict: ACCEPT
            // evidence: diff+monitor
            package spec;
            public final class G9 {
              public static int change(char[] values) {
                int before = values[0];
                values[0] = 13;
                return before;
              }
            }
            """);
        assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, null, null,
            "--release", "21", "-d", classes.toString(), source.toString()));
        Files.writeString(scratch.resolve("STATUS.md"), "**Milestone:** M3 (plan)\n");
        System.out.println("plant records: " + scratch);
    }

    static String input(int value) { return "{\"v\":\"achates-value/0.1\",\"args\":[[" + value + "]]}"; }
    static String outcome(int value) { return ValueCodec.encodeOutcome(new Outcome.Ok(new Value.Int(value), List.of())); }
    static String finding(int value) {
        return "rule 4: arg0[0] is \r and was " + (char) value + ", and the summary says arg0 is not written";
    }
    static String shown(String text) { return text.replace("\r", "\\r").replace("\n", "\\n"); }

    @Test void eachCallKeepsItsWholeFindingAndOwnOutcomeAcrossReplay() throws Exception {
        var cache = new MemoCache(scratch.resolve("jvm-store"));
        List<String> failures = new ArrayList<>();
        rawWorker(failures);
        try (var runner = new JvmRunner(cache)) {
            // One worker, consecutive requests: the old reader gives request 2 the tail of finding 1.
            check(runner, List.of(input(65), input(66)), false, failures);
            check(runner, List.of(input(65), input(66)), true, failures);
        }
        try (var runner = new JvmRunner(cache)) {
            check(runner, List.of(input(65), input(66)), true, failures);
            if (runner.workersStarted() != 0) failures.add("later replay started a worker");
        }
        assertEquals(List.of(), failures);
    }

    private void rawWorker(List<String> failures) throws Exception {
        Class<?> type = Class.forName("achates.jvmrun.Worker");
        var constructor = type.getDeclaredConstructor(List.class);
        var shape = type.getDeclaredMethod("shape", achates.jvmrun.RunShape.class);
        var prepare = type.getDeclaredMethod("prepare", String.class, String.class);
        var call = type.getDeclaredMethod("call", String.class, String.class, String.class, long.class, boolean.class);
        for (var member : List.of(constructor, shape, prepare, call)) member.setAccessible(true);
        try (var worker = (AutoCloseable) constructor.newInstance(List.of(classes))) {
            shape.invoke(worker, achates.jvmrun.RunShape.STATIC);
            prepare.invoke(worker, METHOD, "-");
            for (int value : List.of(65, 66)) {
                var reply = call.invoke(worker, METHOD, "-", input(value), 20_000L, true);
                System.out.println("raw request " + (char) value + ": " + shown(reply.toString()));
                try { assertEquals(Optional.of(outcome(value) + "\t" + finding(value)), reply); }
                catch (AssertionError error) { failures.add(error.toString()); }
            }
        }
    }

    private void check(JvmRunner runner, List<String> inputs, boolean cached, List<String> failures) {
        try {
            var result = runner.run(List.of(classes), METHOD, List.of(), inputs, 20_000, true);
            System.out.println("worker cached=" + result.cached() + " " + shown(result.toString()));
            assertEquals(cached, result.cached());
            assertEquals(List.of(outcome(65), outcome(66)), result.lines());
            assertEquals(List.of(finding(65), finding(66)), result.violations());
        } catch (Exception | AssertionError error) {
            System.out.println("worker: " + shown(error.toString()));
            failures.add(error.toString());
        }
    }

    /** The JVM side is real; this model stand-in returns the entry char, the method's scalar result. */
    static final class PlantSides implements Sides {
        final Sides.Real real;
        PlantSides(MemoCache store) { real = new Sides.Real(store); }
        public Answers jvm(List<Path> cp, String method, List<Integer> writes, List<String> inputs, long timeout) throws Exception {
            return real.jvm(cp, method, writes, inputs, timeout);
        }
        public Answers model(Path exe, String method, List<String> inputs, long timeout, long startup) throws Exception {
            List<String> lines = new ArrayList<>();
            for (String input : inputs) {
                var array = (Datum.Arr) ValueCodec.decodeInput(input, List.of(new ValueType.Array(ValueType.CHAR))).getFirst();
                lines.add(outcome(((Value.Int) array.elements().getFirst()).value()));
            }
            return new Answers(lines, 0, 0, "");
        }
        public void endUnit() { real.endUnit(); }
        public void close() { real.close(); }
    }

    @Test void wholeFindingsReachStoredDiffEvidenceAndMutationRecords() throws Exception {
        var shape = new Unit.Shape(List.of(), new DiffInputs.ArrayOptions(List.of(new DiffInputs.Range(1, 1)), Set.of()));
        var unit = new Unit(UNIT, List.of(classes), "stand-in-model", List.of(METHOD),
            () -> new Unit.Prepared(scratch.resolve("unused-model"), Set.of(METHOD)), Map.of(), null, null, Map.of(),
            Map.of(METHOD, List.of(new DiffInputs.Range(65, 66))), Map.of(METHOD, shape));
        var store = new MemoCache(scratch.resolve("result-store"));
        StringWriter records = new StringWriter();
        var writer = new PrintWriter(records, true);
        var trace = MutationHits.trace(store, writer);
        List<MethodResult> results;
        try (var sides = new PlantSides(new MemoCache(store.root().resolve("jvm")))) {
            var config = new Diff.Config(Profile.SMOKE, 7, new MemoCache(store.root().resolve("diff")), null,
                "stand-in-runtime", "stand-in-lean", achates.diff.Fingerprints.evidenceJdkIdentity(), 20_000, 20_000, 1);
            results = MutationCalls.differential(new Diff(config, sides), List.of(unit), trace);
            var replay = MutationCalls.differential(new Diff(config, sides), List.of(unit), trace);
            System.out.println("differential: " + shown(results.toString()));
            System.out.println("stored differential replay: " + shown(replay.toString()));
            Files.write(scratch.resolve("diff-result.tsv"), results.getFirst().serialize());
            assertAll("whole differential and memo replay",
                () -> assertEquals(MethodResult.Status.FAIL, results.getFirst().status()),
                () -> assertEquals(2, results.getFirst().mismatchCount()),
                () -> assertTrue(replay.getFirst().cached()),
                () -> assertEquals(results.getFirst().mismatches(), replay.getFirst().mismatches()));
        }
        MethodResult result = results.getFirst();
        assertEquals(List.of(Verdict.HEAP_VIOLATION, Verdict.HEAP_VIOLATION), result.mismatches().stream().map(MethodResult.Mismatch::verdict).toList());
        for (int k = 0; k < 2; k++) {
            assertEquals(outcome(65 + k) + "  [heap-shape: " + finding(65 + k) + "]", result.mismatches().get(k).jvm());
        }

        var fixtures = FixtureSet.load(scratch, List.of(), false);
        assertEquals(List.of(), fixtures.errors());
        var errors = new ArrayList<achates.fixture.FixtureError>();
        // Deliberately planted summary: ACCEPT, writes=[] for the actual write. No checker or fixture verdict changes.
        byte[] manifest = ("{\"methods\":[{\"id\":\"" + METHOD + "\",\"status\":\"ACCEPTED\",\"reasons\":[]}]} ").getBytes(StandardCharsets.UTF_8);
        var judge = new EvidenceJudge(store, Map.of(EvidenceJudge.diffKey(UNIT, METHOD), result)).trace(trace);
        var judged = judge.judge(fixtures.fixtures().getFirst(), "javac", classes, List.of(classes), manifest, UNIT, 3, errors, null).getFirst();
        assertEquals(List.of(), errors);
        String json = EvidenceFile.render("java/spec/G9.java", "javac", List.of(judged));
        Files.writeString(scratch.resolve("G9.evidence.json"), json);
        assertFalse(judged.passed());
        assertTrue(judged.checks().getFirst().detail().contains(finding(65)));
        assertTrue(json.contains("is \\r and was A, and the summary says arg0 is not written"));
        assertFalse(json.contains("\r"), "JSON escapes the complete finding's CR");
        assertEquals(EvidenceJudge.MutationKind.FAIL, judge.mutationKind(UNIT, judged));
        MutationRows.differential(results, writer);
        MutationRows.evidence(UNIT, judged, writer);
        trace.unit("diff", EvidenceJudge.diffKey(UNIT, METHOD), "fail", List.of(trace.id(result)));
        trace.unit("evidence", EvidenceJudge.diffKey(UNIT, METHOD), "fail", judge.resultsUsed(judged));
        String text = records.toString();
        Files.writeString(scratch.resolve("mutation-records.tsv"), text);
        System.out.println("evidence: " + shown(json));
        System.out.println("mutation: " + shown(text));
        assertTrue(text.contains("\t2\t1\toracle\tfail"));
        assertTrue(text.contains("is \\r and was A, and the summary says arg0 is not written"));
        assertTrue(text.contains(MutationHits.sha(result.serialize())));
        assertFalse(text.contains("\r"), "mutation rows escape the whole finding's CR");
    }
}
