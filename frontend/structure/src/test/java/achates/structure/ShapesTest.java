package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;

/**
 * The patterns of {@code javac} (the task's list: every loop shape, break and continue also labeled, returns inside nested loops,
 * ternaries, short circuits, dense and sparse switches, fall-through, switch expressions with {@code yield}, a switch inside a
 * loop, an {@code else if} chain): each method of {@code resources/shapes/Shapes.java} is compiled, lifted into blocks,
 * structured, and run on edge and sampled arguments against the JVM and against the block form's trace ({@link Checks}).
 */
@Tag("fast")
class ShapesTest {
    private static final Map<String, byte[]> CLASSES = compile();
    private static final Pipeline.Built ECJ = Pipeline.Built.compile("ecj", "Shapes.java", source("Shapes.java"));
    private static final Pipeline.Built KOTLINC = Pipeline.Built.compile("kotlinc", "Shapes.kt", source("Shapes.kt"));

    private static String source(String file) {
        try (InputStream in = ShapesTest.class.getResourceAsStream("/shapes/" + file)) {
            return new String(in.readAllBytes(), StandardCharsets.UTF_8);
        } catch (IOException e) {
            throw new IllegalStateException(e);
        }
    }

    private static Map<String, byte[]> compile() {
        return Compile.java("p.Shapes", source("Shapes.java"));
    }

    static Stream<String> methods() throws Exception {
        return Checks.ids(CLASSES, "p.Shapes").stream();
    }

    static Stream<String> ecjMethods() throws Exception {
        return Checks.ids(ECJ.classes(), "p.Shapes").stream();
    }

    @ParameterizedTest
    @MethodSource("methods")
    void everyMethodAgreesWithTheJvmAndWithItsBlocks(String id) throws Exception {
        Checks.sameAsJvm(CLASSES, id, 500);
    }

    @ParameterizedTest
    @MethodSource("ecjMethods")
    void everyMethodUnderEcjAgreesWithTheJvmAndWithItsBlocks(String id) throws Exception {
        Checks.sameAsJvm(ECJ, id, 500);
    }

    static Stream<String> kotlinMethods() throws Exception {
        return Checks.ids(KOTLINC.classes(), "p.ShapesKt").stream();
    }

    @ParameterizedTest
    @MethodSource("kotlinMethods")
    void everyKotlinMethodAgreesWithTheJvmAndWithItsBlocks(String id) throws Exception {
        Checks.sameAsJvm(KOTLINC, id, 500);
    }

    @Test
    void theClassHasTheMethodsTheseTestsAreAbout() throws Exception {
        List<String> ids = Checks.ids(CLASSES, "p.Shapes");
        assertTrue(ids.size() >= 40, "methods: " + ids.size());
    }

    private static Ir.Lifted structured(String name, String descriptor) throws Exception {
        return Pipeline.structured(CLASSES, "p.Shapes#" + name + descriptor);
    }

    /** The kinds of statement in a method, counted. */
    private static Map<String, Integer> kinds(Ir.Lifted m) {
        List<List<Ir.Code>> arrays = new ArrayList<>();
        GraphsTest.collect(m.code(), arrays);
        Map<String, Integer> counts = new java.util.TreeMap<>();
        for (List<Ir.Code> a : arrays) {
            for (Ir.Code c : a) {
                counts.merge(c.getClass().getSimpleName(), 1, Integer::sum);
            }
        }
        return counts;
    }

    @Test
    void aWhileLoopIsALoopWithItsTestAtTheTopAndABreak() throws Exception {
        Ir.Lifted m = structured("whileLoop", "(I)I");
        Map<String, Integer> k = kinds(m);
        assertEquals(1, k.get("Loop"));
        assertEquals(1, k.get("Break"));
        assertFalse(k.containsKey("Block"), "one exit needs no block: " + k);
        assertFalse(k.containsKey("Continue"), "the end of the body repeats: " + k);
        Ir.Loop loop = (Ir.Loop) m.code().stream().filter(c -> c instanceof Ir.Loop).findFirst().orElseThrow();
        assertInstanceOf(loop.body().get(0), Ir.If.class);
    }

    @Test
    void aLoopWithTwoExitsHasABlockForTheSecond() throws Exception {
        Map<String, Integer> k = kinds(structured("twoExits", "(I)I"));
        assertEquals(1, k.get("Loop"), k.toString());
        assertTrue(k.getOrDefault("Break", 0) >= 1, k.toString());
    }

    @Test
    void aSwitchIsASwitchAndAFallThroughNeedsABlock() throws Exception {
        assertEquals(1, kinds(structured("denseSwitch", "(I)I")).get("Switch"));
        Map<String, Integer> k = kinds(structured("fallThrough", "(I)I"));
        assertEquals(1, k.get("Switch"), k.toString());
        assertTrue(k.getOrDefault("Block", 0) >= 1, "a fall-through is a block and a break: " + k);
    }

    // ---- what the structurer makes of the layouts of ECJ and kotlinc

    private static Ir.Lifted structured(Pipeline.Built built, String className, String name, String descriptor) throws Exception {
        return Pipeline.structured(built, className + "#" + name + descriptor);
    }

    @Test
    void anEcjLoopWithItsTestAtTheBottomIsTheSameLoopAsJavacs() throws Exception {
        for (String name : List.of("whileLoop", "forLoop")) {
            Ir.Lifted e = structured(ECJ, "p.Shapes", name, "(I)I");
            Ir.Lifted j = structured(Pipeline.Built.javac(CLASSES), "p.Shapes", name, "(I)I");
            Map<String, Integer> k = kinds(e);
            assertEquals(1, k.get("Loop"), name + ": " + k);
            assertEquals(1, k.get("Break"), name + ": " + k);
            assertEquals(1, k.get("If"), name + ": the test is not copied: " + k);
            assertFalse(k.containsKey("Block"), name + ": " + k);
            assertEquals(kinds(j), k, name + ": javac's layout gives the same statements");
            Ir.Loop loop = (Ir.Loop) e.code().stream().filter(c -> c instanceof Ir.Loop).findFirst().orElseThrow();
            assertInstanceOf(loop.body().get(0), Ir.If.class);
        }
        // do/while: the test is at the bottom for javac too
        Map<String, Integer> dw = kinds(structured(ECJ, "p.Shapes", "doWhile", "(I)I"));
        assertEquals(1, dw.get("Loop"), dw.toString());
        assertEquals(1, dw.get("If"), dw.toString());
    }

    @Test
    void aClosedKotlinRangeNeedsABlockForTheTwoExitsOfItsLoop() throws Exception {
        Map<String, Integer> k = kinds(structured(KOTLINC, "p.ShapesKt", "closedRange", "(I)I"));
        // if (i <= last) { loop { body; if (i == last) break; i += 1 } }: the loop is left from inside it, to the end of the block
        assertEquals(1, k.get("Loop"), k.toString());
        assertEquals(1, k.get("Block"), k.toString());
        assertEquals(2, k.get("If"), k.toString());
        // `until` tests before the loop and at the top of it: a plain while
        Map<String, Integer> u = kinds(structured(KOTLINC, "p.ShapesKt", "untilLoop", "(I)I"));
        assertEquals(1, u.get("Loop"), u.toString());
        assertFalse(u.containsKey("Block"), u.toString());
    }

    @Test
    void aTailrecFunctionIsALoopThatStartsTheMethod() throws Exception {
        for (String name : List.of("sumTo", "gcdRec", "collatzSteps")) {
            Ir.Lifted m = structured(KOTLINC, "p.ShapesKt", name, "(II)I");
            assertInstanceOf(m.code().get(0), Ir.Loop.class);
            Map<String, Integer> k = kinds(m);
            assertEquals(1, k.get("Loop"), name + ": " + k);
            assertFalse(k.containsKey("AssignCall") || k.containsKey("CallStmt"), name + ": no call of itself: " + k);
        }
    }

    @Test
    void aKotlinWhenOnConstantsIsASwitchAndOnRangesAChainOfTests() throws Exception {
        Map<String, Integer> dense = kinds(structured(KOTLINC, "p.ShapesKt", "denseWhen", "(I)I"));
        assertEquals(1, dense.get("Switch"), dense.toString());
        Ir.Lifted shared = structured(KOTLINC, "p.ShapesKt", "sharedArms", "(I)I");
        Ir.Switch s = (Ir.Switch) shared.code().stream().filter(c -> c instanceof Ir.Switch).findFirst().orElseThrow();
        assertTrue(s.cases().stream().anyMatch(c -> c.keys().size() > 1), "an arm with several keys is one case: " + Show.method(shared));
        Map<String, Integer> ranges = kinds(structured(KOTLINC, "p.ShapesKt", "whenRanges", "(I)I"));
        assertFalse(ranges.containsKey("Switch"), ranges.toString());
        assertTrue(ranges.get("If") >= 8, ranges.toString());
    }

    /**
     * docs/ir-spec.md L21: a {@code nop} (kotlinc writes one for a line with no code of its own: the last section of {@code Shapes.kt})
     * costs no statement and no block. The structured method of each function that holds one is the structured method of the same
     * class file with its {@code nop}s taken out ({@link Nops}): the same body, locals and lines, and no reason of its own.
     */
    @Test
    void aNopOfKotlincIsNoStatementAndNoBlock() throws Exception {
        Pipeline.Built stripped = Nops.strip(KOTLINC);
        java.util.Set<String> withNops = Nops.withNops(KOTLINC.classes());
        assertTrue(Nops.withNops(stripped.classes()).isEmpty(), "the helper takes every nop out");
        int compared = 0;
        for (String id : Checks.ids(KOTLINC.classes(), "p.ShapesKt")) {
            if (withNops.contains(id)) {
                assertEquals(Pipeline.structured(stripped, id), Pipeline.structured(KOTLINC, id), id + ": the nops change nothing of the structured method");
                compared++;
            }
        }
        assertTrue(compared >= 7, "functions with a nop: " + compared + " of " + withNops);
        assertEquals(java.util.Set.of(), Nops.withNops(Pipeline.Built.javac(CLASSES).classes()), "javac writes no nop");
    }

    private static void assertInstanceOf(Object o, Class<?> c) {
        assertTrue(c.isInstance(o), o + " is not a " + c.getSimpleName());
    }
}
