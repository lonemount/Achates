package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.conformance.BatchProcess;
import achates.conformance.Verdict;
import achates.diff.Sides;
import achates.diff.Unit;
import achates.value.Outcome;
import achates.value.Value;
import achates.value.ValueCodec;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/**
 * {@code achates counterexample} without Lean (M8-T6): the comparison and the inputs of {@link Counterexample} on two sides that answer from a function, and the
 * usage errors of the command. The model, built and edited, is {@link CounterexampleModelTest}'s.
 */
@Tag("fast")
class CounterexampleTest {
    private static final String ID = "ex.A#add(II)I";
    @TempDir Path tmp;

    private static String ok(int v) {
        return ValueCodec.encodeOutcome(new Outcome.Ok(new Value.Int(v), List.of()));
    }

    /** The two ints of an {@code add(II)I} input line. */
    private static int[] args(String line) {
        try {
            return ValueCodec.decodeInput(line, Counterexample.Plan.of(unit(), ID).id().params(), achates.value.ClassTable.EMPTY).stream()
                    .mapToInt(d -> ((Value.Int) d).value()).toArray();
        } catch (achates.value.ValueFormatException e) {
            throw new IllegalStateException(e);
        }
    }

    /** Both sides answer from a function of the input line; the monitor finds {@code violations} on the JVM side. */
    private record Fake(Function<String, String> jvm, Function<String, String> model, Function<String, String> violation) implements Sides {
        Fake(Function<String, String> jvm, Function<String, String> model) {
            this(jvm, model, line -> "");
        }

        @Override
        public Answers jvm(List<Path> classpath, String methodId, List<Integer> writes, List<String> inputs, long timeoutMs) {
            return new Answers(inputs.stream().map(jvm).toList(), 0, 0, "", inputs.stream().map(violation).toList());
        }

        @Override
        public Answers model(Path exe, String methodId, List<String> inputs, long timeoutMs, long startupMs) {
            return new Answers(inputs.stream().map(model).toList(), 0, 0, "");
        }

        @Override
        public void close() {}
    }

    private static Unit unit() {
        return new Unit("ex/A", List.of(), "h", List.of(ID), () -> prepared());
    }

    private static Unit.Prepared prepared() {
        return new Unit.Prepared(Path.of("/pkg/.lake/build/bin/main"), Set.of(ID));
    }

    private static Counterexample.Result compare(Sides sides, List<String> inputs) throws Exception {
        Unit unit = unit();
        return Counterexample.compare(unit, Counterexample.Plan.of(unit, ID), prepared(), "h", inputs, 2000, 10_000, sides);
    }

    @Test
    void theEdgeInputsComeFirstAndACountTakesTheFirstOnes() throws Exception {
        Unit unit = unit();
        Counterexample.Plan plan = Counterexample.Plan.of(unit, ID);
        List<String> many = Counterexample.generate(unit, plan, "h", 200, 7, tmp, new Fake(l -> "", l -> ""));
        List<String> few = Counterexample.generate(unit, plan, "h", 5, 7, tmp, new Fake(l -> "", l -> ""));
        assertEquals(200, many.size());
        assertEquals(5, few.size());
        assertEquals(many.subList(0, 5), few, "a smaller count is a prefix of a larger one: the edge profile first");
        assertTrue(many.contains(ValueCodec.encodeInput(List.of(new Value.Int(Integer.MAX_VALUE), new Value.Int(Integer.MAX_VALUE)))), "an edge input: MAX, MAX");
        assertTrue(many.contains(ValueCodec.encodeInput(List.of(new Value.Int(Integer.MIN_VALUE), new Value.Int(Integer.MIN_VALUE)))), "an edge input: MIN, MIN");
        assertEquals(many, Counterexample.generate(unit, plan, "h", 200, 7, tmp, new Fake(l -> "", l -> "")), "the same seed, the same inputs");
        assertFalse(many.equals(Counterexample.generate(unit, plan, "h", 200, 8, tmp, new Fake(l -> "", l -> ""))), "another seed draws other random rows");
    }

    @Test
    void aPinnedInputComesBeforeTheEdgeValues() throws Exception {
        Unit unit = unit();
        Counterexample.Plan plan = Counterexample.Plan.of(unit, ID);
        String pinned = ValueCodec.encodeInput(List.of(new Value.Int(12345), new Value.Int(-678)));
        Files.writeString(tmp.resolve(achates.diff.Pins.fileName(ID)), pinned + "\n");
        List<String> lines = Counterexample.generate(unit, plan, "h", 200, 7, tmp, new Fake(l -> "", l -> ""));
        assertEquals(pinned, lines.get(0));
    }

    @Test
    void everyDisagreementIsReportedWithBothOutcomes() throws Exception {
        List<String> inputs = Counterexample.generate(unit(), Counterexample.Plan.of(unit(), ID), "h", 200, 7, tmp, new Fake(l -> "", l -> ""));
        // the model is wrong on every input whose first argument is negative: well over the twenty rows the differential keeps
        Function<String, String> jvm = l -> ok(args(l)[0] + args(l)[1]);
        Function<String, String> model = l -> ok(args(l)[0] < 0 ? 0 : args(l)[0] + args(l)[1]);
        Counterexample.Result r = compare(new Fake(jvm, model), inputs);
        long wrong = inputs.stream().filter(l -> args(l)[0] < 0 && args(l)[0] + args(l)[1] != 0).count();
        assertTrue(wrong > 20, "the test needs more rows than the differential keeps: " + wrong);
        assertEquals(200, r.inputs());
        assertEquals(wrong, r.disagreements().size());
        for (Counterexample.Row row : r.disagreements()) {
            assertEquals(Verdict.MISMATCH, row.verdict());
            assertEquals(inputs.get(row.row() - 1), row.input());
            assertEquals(jvm.apply(row.input()), row.jvm());
            assertEquals(model.apply(row.input()), row.model());
        }
    }

    @Test
    void anAgreementIsNoDisagreementAndAnEmptyInputListRunsNothing() throws Exception {
        Function<String, String> same = l -> ok(args(l)[0] + args(l)[1]);
        List<String> inputs = Counterexample.generate(unit(), Counterexample.Plan.of(unit(), ID), "h", 50, 7, tmp, new Fake(same, same));
        Counterexample.Result r = compare(new Fake(same, same), inputs);
        assertEquals(50, r.inputs());
        assertEquals(List.of(), r.disagreements());
        assertEquals(new Counterexample.Result(0, List.of(), 0, ""), compare(new Fake(same, same), List.of()));
    }

    @Test
    void aTimeoutAHeapViolationAndARowTheModelDidNotRunAreDisagreements() throws Exception {
        String one = ValueCodec.encodeInput(List.of(new Value.Int(1), new Value.Int(1)));
        String two = ValueCodec.encodeInput(List.of(new Value.Int(2), new Value.Int(2)));
        String three = ValueCodec.encodeInput(List.of(new Value.Int(3), new Value.Int(3)));
        String four = ValueCodec.encodeInput(List.of(new Value.Int(4), new Value.Int(4)));
        Fake sides = new Fake(
                l -> l.equals(one) ? Sides.TIMEOUT_LINE : ok(args(l)[0] + args(l)[1]),
                l -> l.equals(one) ? ValueCodec.encodeOutcome(new Outcome.Div()) : l.equals(four) ? BatchProcess.NOT_RUN : ok(args(l)[0] + args(l)[1]),
                l -> l.equals(two) ? "rule 3: the result was reachable at entry" : "");
        Counterexample.Result r = compare(sides, List.of(one, two, three, four));
        assertEquals(List.of(1, 2, 4), r.disagreements().stream().map(Counterexample.Row::row).toList());
        assertEquals(Verdict.BOTH_DIVERGE, r.disagreements().get(0).verdict());
        assertEquals(Verdict.HEAP_VIOLATION, r.disagreements().get(1).verdict());
        assertTrue(r.disagreements().get(1).jvm().endsWith("[heap-shape: rule 3: the result was reachable at entry]"), r.disagreements().get(1).jvm());
        assertEquals(Verdict.UNREADABLE, r.disagreements().get(2).verdict());
        assertEquals(BatchProcess.NOT_RUN, r.disagreements().get(2).model());
    }

    @Test
    void aSideThatAnswersTheWrongNumberOfLinesIsAFailureNotAnAgreement() {
        Sides short1 = new Sides() {
            @Override
            public Answers jvm(List<Path> classpath, String methodId, List<Integer> writes, List<String> inputs, long timeoutMs) {
                return new Answers(List.of(), 0, 0, "");
            }

            @Override
            public Answers model(Path exe, String methodId, List<String> inputs, long timeoutMs, long startupMs) {
                return new Answers(inputs, 0, 0, "");
            }

            @Override
            public void close() {}
        };
        assertThrows(IllegalStateException.class, () -> compare(short1, List.of(ValueCodec.encodeInput(List.of(new Value.Int(1), new Value.Int(1))))));
    }

    @Test
    void theLinesOfAFileAreReadInTheValueFormat() throws IOException {
        Counterexample.Plan plan = Counterexample.Plan.of(unit(), ID);
        Path file = tmp.resolve("in.ndjson");
        String canonical = ValueCodec.encodeInput(List.of(new Value.Int(1), new Value.Int(2)));
        Files.writeString(file, canonical + "\n" + canonical);   // a missing final newline is tolerated
        assertEquals(List.of(canonical, canonical), Counterexample.read(file, plan));
        Files.writeString(file, canonical + "\n{\"v\":\"achates-value/0.1\",\"args\":[1]}\n");
        IllegalArgumentException bad = assertThrows(IllegalArgumentException.class, () -> Counterexample.read(file, plan));
        assertTrue(bad.getMessage().contains("line 2"), bad.getMessage());
        Files.writeString(file, "");
        assertEquals(List.of(), Counterexample.read(file, plan));
    }

    @Test
    void aMethodThatIsNotInTheValueFormatOrWritesAnArrayWithoutAShapeIsRefused() {
        Unit unit = new Unit("ex/A", List.of(), "h", List.of("ex.A#f([I)I"), () -> prepared());
        IllegalArgumentException array = assertThrows(IllegalArgumentException.class, () -> Counterexample.Plan.of(unit, "ex.A#f([I)I"));
        assertTrue(array.getMessage().contains("which parameters the method writes"), array.getMessage());
        assertThrows(IllegalArgumentException.class, () -> Counterexample.Plan.of(unit, "ex.A#f(Q)I"));
    }

    @Test
    void thePackageOfAnExecutableIsFourLevelsUp() {
        assertEquals(Path.of("/a/b"), CounterexampleCommand.packageOf(LeanBuild.exe(Path.of("/a/b"))));
    }

    @Test
    void theDirectoryOfAClassPathPackageNamesTheMethodTheCompilerAndThePath() {
        String key = CounterexampleCommand.key("javac", List.of(Path.of("/x.jar")), ID);
        assertEquals(12, key.length());
        assertEquals(key, CounterexampleCommand.key("javac", List.of(Path.of("/x.jar")), ID));
        assertFalse(key.equals(CounterexampleCommand.key("kotlinc", List.of(Path.of("/x.jar")), ID)));
        assertFalse(key.equals(CounterexampleCommand.key("javac", List.of(Path.of("/y.jar")), ID)));
        assertFalse(key.equals(CounterexampleCommand.key("javac", List.of(Path.of("/x.jar")), "ex.A#sub(II)I")));
    }

    private record Result(int exit, String out, String err) {}

    private Result command(String... args) throws IOException {
        Files.createDirectories(tmp.resolve("lean"));
        Files.writeString(tmp.resolve("lean/lean-toolchain"), "leanprover/lean4:v4.0.0\n");
        return commandIn(tmp, args);
    }

    private Result commandIn(Path root, String... args) {
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(err, true));
        List<String> all = new ArrayList<>(List.of("counterexample", "--root", root.toString(), "--milestone", "M1"));
        all.addAll(List.of(args));
        return new Result(cl.execute(all.toArray(String[]::new)), out.toString(), err.toString());
    }

    @Test
    void aUsageErrorIsExitTwoNeverOne() throws IOException {
        // no lean/lean-toolchain under the root
        Result noLean = commandIn(tmp, "--method", ID);
        assertEquals(2, noLean.exit, noLean.err);
        assertTrue(noLean.err.contains("no lean/lean-toolchain"), noLean.err);
        for (String[] args : new String[][] {
                {"--method", "all"}, {"--method", "gen.G0001#f()I"}, {"--method", ID, "--count", "0"}, {"--method", ID, "--timeout-ms", "0"},
                {"--method", ID, "--compiler", "gcc"}, {"--method", ID, "--compiler", "assembler"},
                {"--method", ID, "--count", "5", "--inputs", "in.ndjson"}, {"--method", ID, "--inputs", "missing.ndjson"},
                {"--method", ID, "--package", "no-such-dir"}, {"--method", ID, "--out", "somewhere"},
                {"--method", ID, "--class-path", "x.jar", "tests/fixtures/java"}, {"--method", ID, "--class-path", "x.jar", "--built", "b"}}) {
            Result r = command(args);
            assertEquals(2, r.exit, String.join(" ", args) + ": " + r.err);
            assertEquals("", r.out, String.join(" ", args));
            assertTrue(r.err.contains("achates counterexample: "), r.err);
        }
        assertEquals(2, command().exit, "--method is required");
    }

    @Test
    void aMethodNoFixtureHasIsExitTwo() throws IOException {
        Result r = command("--method", ID);
        assertEquals(2, r.exit, r.err);
        assertTrue(r.err.contains("no judged ACCEPT method has the id " + ID), r.err);
    }


    @Test
    void aMethodTheClassPathDoesNotHaveIsExitTwoWithTheReason() throws Exception {
        Path jar = CorpusTestJars.compiledJar(Files.createDirectories(tmp.resolve("jars")), "lib-1.jar", Map.of("p/A.java", """
                package p;
                public class A {
                    public static int add(int a, int b) { return a + b; }
                }
                """));
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Result r = commandIn(repo, "--method", "p.A#nope(II)I", "--class-path", jar.toString(), "--out", tmp.resolve("lean").toString(), "--cache", tmp.resolve("cache").toString());
        assertEquals(2, r.exit, r.out + r.err);
        assertTrue(r.err.contains("no model for p.A#nope(II)I on the class path"), r.err);
        assertTrue(r.err.contains("p.A#nope(II)I: "), "the reason of the lifter is shown: " + r.err);
        assertFalse(Files.exists(tmp.resolve("lean/c0000/.lake")), "nothing was built");
    }

    @Test
    void theHelpNamesTheExitCodes() {
        StringWriter out = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        assertEquals(0, cl.execute("counterexample", "--help"));
        assertTrue(out.toString().contains("Exit 0 when the sides agree"), out.toString());
        assertTrue(out.toString().contains("--package"), out.toString());
    }
}
