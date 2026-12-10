package achates.structure;

import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.lift.BlockForm;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Random Java methods through {@code javac}, the lifter's block form and the structurer ({@link RandomJava}): each method is
 * valid, gives the JVM's outcome on edge and sampled arguments, and runs the block form's trace.
 */
@Tag("fast")
class RandomProgramTest {
    /** {@link #run(String, long, int, int, int, int)} with {@code javac}. */
    static int[] run(long firstSeed, int classes, int methods, int depth, int arguments) throws Exception {
        return run("javac", firstSeed, classes, methods, depth, arguments);
    }

    /**
     * The random source of one class of one compiler's language: Java for {@code javac} and {@code ecj}, Kotlin for {@code kotlinc}.
     * The generators write what {@code javac} (and {@code kotlinc}) accept. ECJ is stricter about a {@code switch} on a constant
     * selector, where it finds code in the other arms unreachable and variables unassigned: a class that ECJ rejects is counted
     * ({@link #compilerRejected}) and left out, and a run that leaves out many fails. Any other compiler's rejection is a failure.
     */
    private static Pipeline.Built compileRandom(String compiler, String name, String javaSource, String kotlinSource, long seed) {
        boolean kotlin = compiler.equals("kotlinc");
        try {
            return Pipeline.Built.compile(compiler, name + (kotlin ? ".kt" : ".java"), kotlin ? kotlinSource : javaSource);
        } catch (IllegalStateException e) {
            if (compiler.equals("ecj")) {
                compilerRejected++;
                return null;
            }
            throw new AssertionError("the generator wrote a program that " + compiler + " rejects (seed " + seed + "):\n" + e.getMessage() + "\n"
                    + (kotlin ? kotlinSource : javaSource), e);
        }
    }

    /** Classes that ECJ rejected in the last {@link #run} or {@link #runWithCalls} (see {@link #compileRandom}). */
    private static int compilerRejected;

    /**
     * True when the lifter refuses {@code id} for a reason that ECJ's and kotlinc's output has and the spec asks for, and nothing else:
     * unreachable code (ECJ and kotlinc, section 7 step 2) or kotlinc's {@code Unit}; see {@link Checks#refusedForKnownReasons}. A
     * {@code nop} is no reason (L21).
     */
    private static boolean refusedForKnownReasons(Pipeline.Built built, String id) throws Exception {
        if (!(Pipeline.blocks(built, id).get(0) instanceof BlockForm.Refused r)) {
            return false;
        }
        return Checks.refusedForKnownReasons(built, new Ir.Document(List.of(r.record()))).contains(id);
    }

    /**
     * Compiles {@code classes} classes of {@code methods} methods with {@code compiler}; the number of methods checked and of
     * statements of each kind seen. A method that ECJ or kotlinc wrote with unreachable code is refused, which the spec says is right,
     * and is left out of the count: {@link #knownRefusals}. A method with a {@code nop} (kotlinc, in the natural layout of
     * {@link RandomKotlin}) is lifted like any other and counted in {@link #nopFunctions}.
     */
    static int[] run(String compiler, long firstSeed, int classes, int methods, int depth, int arguments) throws Exception {
        int checked = 0;
        int loops = 0;
        int switches = 0;
        int blocks = 0;
        int outlined = 0;
        skipped = 0;
        knownRefusals = 0;
        nopFunctions = 0;
        compilerRejected = 0;
        for (long seed = firstSeed; seed < firstSeed + classes; seed++) {
            String name = "R" + seed;
            String javaSource = compiler.equals("kotlinc") ? null : RandomJava.source(name, seed, methods, depth);
            String kotlinSource = compiler.equals("kotlinc") ? RandomKotlin.source(name, seed, methods, depth) : null;
            String source = javaSource != null ? javaSource : kotlinSource;
            Pipeline.Built compiled = compileRandom(compiler, name, javaSource, kotlinSource, seed);
            if (compiled == null) {
                continue;
            }
            List<String> ids;
            try {
                ids = Checks.ids(compiled.classes(), compiler.equals("kotlinc") ? "p." + name + "Kt" : "p." + name);
            } catch (VerifyError e) {
                skipped++; // the compiler wrote a class that HotSpot rejects (javac, with deep nests): no method of it can be run or lifted
                continue;
            }
            java.util.Set<String> withNops = Nops.withNops(compiled.classes());
            for (String id : ids) {
                Ir.Lifted m;
                try {
                    if (refusedForKnownReasons(compiled, id)) {
                        knownRefusals++;
                        continue;
                    }
                    m = Checks.sameAsJvm(compiled, id, arguments);
                } catch (AssertionError | Exception e) {
                    throw new AssertionError(compiler + ": " + id + " (seed " + seed + "):\n" + source, e);
                }
                checked++;
                nopFunctions += withNops.contains(id) ? 1 : 0;
                List<List<Ir.Code>> arrays = new java.util.ArrayList<>();
                GraphsTest.collect(m.code(), arrays);
                m.outlines().forEach(o -> GraphsTest.collect(o.body(), arrays));
                for (List<Ir.Code> a : arrays) {
                    for (Ir.Code c : a) {
                        loops += c instanceof Ir.Loop ? 1 : 0;
                        switches += c instanceof Ir.Switch ? 1 : 0;
                        blocks += c instanceof Ir.Block ? 1 : 0;
                        outlined += c instanceof Ir.Outlined ? 1 : 0;
                    }
                }
            }
        }
        return new int[] {checked, loops, switches, blocks, outlined, skipped};
    }

    /** Classes that the compiler wrote and the JVM's verifier rejects, in the last {@link #run}. */
    private static int skipped;

    /** Methods of the last {@link #run} that the lifter refused for unreachable code or kotlinc's {@code Unit} ({@link #refusedForKnownReasons}). */
    private static int knownRefusals;

    /** Methods of the last {@link #run} or {@link #runWithCalls} that hold a {@code nop}, were lifted and agree with the JVM (L21). */
    private static int nopFunctions;

    /**
     * {@link #run} with calls ({@link RandomJava#sourceWithCalls}): every method of the class, the helpers included, is lifted with the
     * closure of 7.1, structured and run against the JVM, and its trace is the block form's, calls and callees included. The number
     * of methods checked, of statements that are calls (and how many are dropped) and of loops that hold one.
     */
    static int[] runWithCalls(long firstSeed, int classes, int methods, int depth, int arguments) throws Exception {
        return runWithCalls("javac", firstSeed, classes, methods, depth, arguments);
    }

    /** {@link #runWithCalls(long, int, int, int, int)} with {@code compiler}. */
    static int[] runWithCalls(String compiler, long firstSeed, int classes, int methods, int depth, int arguments) throws Exception {
        int checked = 0;
        int callsSeen = 0;
        int dropped = 0;
        int inLoops = 0;
        compilerRejected = 0;
        knownRefusals = 0;
        nopFunctions = 0;
        boolean kotlin = compiler.equals("kotlinc");
        for (long seed = firstSeed; seed < firstSeed + classes; seed++) {
            String name = "C" + seed;
            String javaSource = kotlin ? null : RandomJava.sourceWithCalls(name, seed, methods, depth);
            String kotlinSource = kotlin ? RandomKotlin.sourceWithCalls(name, seed, methods, depth) : null;
            String source = kotlin ? kotlinSource : javaSource;
            Pipeline.Built compiled = compileRandom(compiler, name, javaSource, kotlinSource, seed);
            if (compiled == null) {
                continue;
            }
            List<String> ids;
            try {
                ids = Checks.ids(compiled.classes(), kotlin ? "p." + name + "Kt" : "p." + name);
            } catch (VerifyError e) {
                continue;
            }
            java.util.Set<String> withNops = Nops.withNops(compiled.classes());
            for (String id : ids) {
                Ir.Lifted m;
                try {
                    m = Checks.sameAsJvmWithCalls(compiled, id, arguments);
                } catch (AssertionError | Exception e) {
                    throw new AssertionError(compiler + ": " + id + " (seed " + seed + "):\n" + source, e);
                }
                if (m == null) {
                    knownRefusals++;
                    continue; // refused for dead code in it or in a callee (Checks.refusedForKnownReasons): a model that is not there is not compared
                }
                checked++;
                nopFunctions += withNops.contains(id) ? 1 : 0;
                List<List<Ir.Code>> arrays = new java.util.ArrayList<>();
                GraphsTest.collect(m.code(), arrays);
                m.outlines().forEach(o -> GraphsTest.collect(o.body(), arrays));
                for (List<Ir.Code> a : arrays) {
                    for (Ir.Code c : a) {
                        callsSeen += c instanceof Ir.AssignCall || c instanceof Ir.CallStmt ? 1 : 0;
                        dropped += c instanceof Ir.CallStmt ? 1 : 0;
                        if (c instanceof Ir.Loop l) {
                            List<List<Ir.Code>> inner = new java.util.ArrayList<>();
                            GraphsTest.collect(l.body(), inner);
                            inLoops += inner.stream().flatMap(List::stream).anyMatch(x -> x instanceof Ir.AssignCall || x instanceof Ir.CallStmt) ? 1 : 0;
                        }
                    }
                }
            }
        }
        return new int[] {checked, callsSeen, dropped, inLoops};
    }

    @Test
    void randomJavaMethodsWithCallsAgreeWithTheJvmAndTheirBlocks() throws Exception {
        int[] r = runWithCalls(1, 2, 10, 3, 15);
        assertTrue(r[0] >= 2 * 14 - 2, "methods " + r[0]);
        assertTrue(r[1] > 15 && r[2] > 1 && r[3] > 0, "calls " + r[1] + ", dropped " + r[2] + ", loops with a call " + r[3]);
    }

    @Test
    @Tag("deep")
    void manyMoreRandomJavaMethodsWithCallsAgreeWithTheJvmAndTheirBlocks() throws Exception {
        int[] r = runWithCalls(1_000, 400, 10, 4, 40);
        assertTrue(r[0] > 5_000 && r[1] > 5_000, "methods " + r[0] + ", calls " + r[1]);
    }

    @Test
    void randomJavaMethodsAgreeWithTheJvmAndTheirBlocks() throws Exception {
        int[] r = run(1, 1, 24, 4, 40);
        assertTrue(r[0] >= 24, "methods " + r[0]);
        assertTrue(r[1] > 8 && r[2] > 2 && r[3] > 2, "loops " + r[1] + ", switches " + r[2] + ", blocks " + r[3]);
    }

    @Test
    void randomJavaMethodsUnderEcjAgreeWithTheJvmAndTheirBlocks() throws Exception {
        int[] r = run("ecj", 1, 1, 24, 4, 40);
        assertTrue(r[0] >= 24 && compilerRejected == 0, "methods " + r[0] + ", classes that ecj rejects: " + compilerRejected);
        assertTrue(r[1] > 8 && r[2] > 2 && r[3] > 2, "loops " + r[1] + ", switches " + r[2] + ", blocks " + r[3]);
    }

    @Test
    void randomJavaMethodsWithCallsUnderEcjAgreeWithTheJvmAndTheirBlocks() throws Exception {
        int[] r = runWithCalls("ecj", 1, 2, 10, 3, 15);
        assertTrue(r[0] >= 2 * 14 - 2 && compilerRejected == 0, "methods " + r[0] + ", classes that ecj rejects: " + compilerRejected);
        assertTrue(r[1] > 15 && r[2] > 1 && r[3] > 0, "calls " + r[1] + ", dropped " + r[2] + ", loops with a call " + r[3]);
    }

    /**
     * A small kotlinc run for the deep tier's smoke: the first kotlinc compile in a test JVM costs about 3 CPU seconds and a class of
     * functions as many again, which a 60-second {@code make t0} cannot spare; {@code ShapesTest} has the one Kotlin source of the fast tier.
     */
    @Test
    @Tag("deep")
    void randomKotlinFunctionsAgreeWithTheJvmAndTheirBlocks() throws Exception {
        int[] r = run("kotlinc", 1, 1, 8, 4, 30); // kotlinc takes seconds for a class of 24 functions: the deep tier has the large runs
        assertTrue(r[0] >= 6, "functions " + r[0] + ", refused for dead code " + knownRefusals);
        assertTrue(r[1] > 3 && r[2] > 0 && r[3] > 0, "loops " + r[1] + ", switches " + r[2] + ", blocks " + r[3]);
    }

    @Test
    @Tag("deep")
    void randomKotlinFunctionsWithCallsAgreeWithTheJvmAndTheirBlocks() throws Exception {
        int[] r = runWithCalls("kotlinc", 1, 1, 8, 3, 15);
        assertTrue(r[0] >= 9, "functions " + r[0]);
        assertTrue(r[1] > 6 && r[2] > 0, "calls " + r[1] + ", dropped " + r[2] + ", loops with a call " + r[3]);
    }

    /** One line of what a deep run did, for the log of the tier (docs/runs). */
    private static void report(String what, int[] r) {
        System.out.println(what + ": " + r[0] + " methods checked, " + nopFunctions + " of them with a nop, " + knownRefusals + " refused for dead code, "
                + compilerRejected + " classes the compiler rejects, " + Arrays.toString(r));
    }

    @Test
    @Tag("deep")
    void manyMoreRandomJavaMethodsUnderEcjAgreeWithTheJvmAndTheirBlocks() throws Exception {
        int[] r = run("ecj", 3_000, 120, 25, 4, 60);
        report("ecj random", r);
        assertTrue(r[0] > 1_800 && r[5] <= 18, "methods " + r[0] + ", classes that ecj wrote and HotSpot rejects: " + r[5]);
        assertTrue(compilerRejected * 3 < 120, "classes that ecj rejects: " + compilerRejected + " of 120");
        assertTrue(knownRefusals * 20 < r[0], "methods refused for dead code: " + knownRefusals + " of " + (r[0] + knownRefusals));
    }

    @Test
    @Tag("deep")
    void manyMoreRandomJavaMethodsWithCallsUnderEcjAgreeWithTheJvmAndTheirBlocks() throws Exception {
        int[] r = runWithCalls("ecj", 4_000, 300, 10, 4, 40);
        report("ecj random with calls", r);
        assertTrue(r[0] > 3_000 && r[1] > 3_000, "methods " + r[0] + ", calls " + r[1]);
        assertTrue(compilerRejected * 3 < 300, "classes that ecj rejects: " + compilerRejected + " of 300");
        assertTrue(knownRefusals * 20 < r[0], "methods refused for dead code: " + knownRefusals + " of " + (r[0] + knownRefusals));
    }

    @Test
    @Tag("deep")
    void manyMoreRandomKotlinFunctionsAgreeWithTheJvmAndTheirBlocks() throws Exception {
        int[] r = run("kotlinc", 5_000, 40, 25, 4, 60);
        report("kotlinc random", r);
        assertTrue(r[0] > 750, "functions " + r[0] + ", refused for dead code " + knownRefusals);
        assertTrue(knownRefusals * 4 < r[0], "refused for dead code " + knownRefusals + " of " + (r[0] + knownRefusals));
    }

    @Test
    @Tag("deep")
    void manyMoreRandomKotlinFunctionsWithCallsAgreeWithTheJvmAndTheirBlocks() throws Exception {
        int[] r = runWithCalls("kotlinc", 6_000, 80, 10, 4, 40);
        report("kotlinc random with calls", r);
        assertTrue(r[0] > 550 && r[1] > 550, "functions " + r[0] + ", calls " + r[1]);
    }

    @Test
    @Tag("deep")
    void deeplyNestedRandomKotlinFunctionsAreOutlinedAndAgree() throws Exception {
        int[] r = run("kotlinc", 7_000, 30, 1, 40, 20);
        report("kotlinc deep nests", r);
        assertTrue(r[0] >= 6, "functions " + r[0] + ", refused for dead code " + knownRefusals + ", outlined " + r[4]);
    }

    @Test
    void deeplyNestedRandomMethodsAreOutlinedAndAgree() throws Exception {
        int[] r = run(500, 6, 1, 40, 20);
        assertTrue(r[0] >= 4 && r[5] <= 2, "methods " + r[0] + ", classes that javac wrote and HotSpot rejects: " + r[5]);
    }
}
