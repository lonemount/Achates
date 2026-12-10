package achates.own;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class FixpointBlockTest {
    private static final String FIRST_MEMBER = "p.A#f0(I[I)I";
    private static final String SECOND_MEMBER = "p.A#f1(I[I)I";
    private static final int PLAIN_CYCLE_FACE = 75;
    private static final Ir.Code INCREMENT = T.set("x", T.add(T.v("x"), T.n(1)));

    @Test
    void eachEndIncludesEqualityAndExcludesTheNextIntegerWithoutOverflow() {
        long[] ends = {16_384, 16_384, 8_388_608, 1_048_576, 131_072};
        for (int i = 0; i < ends.length; i++) {
            BigInteger[] measures = {BigInteger.ZERO, BigInteger.ZERO, BigInteger.ZERO, BigInteger.ZERO, BigInteger.ZERO};
            measures[i] = BigInteger.valueOf(ends[i]);
            assertTrue(FixpointCheck.within(measures[0], measures[1], measures[2], measures[3], measures[4]));
            measures[i] = measures[i].add(BigInteger.ONE);
            assertFalse(FixpointCheck.within(measures[0], measures[1], measures[2], measures[3], measures[4]));
            measures[i] = BigInteger.ONE.shiftLeft(128);
            assertFalse(FixpointCheck.within(measures[0], measures[1], measures[2], measures[3], measures[4]));
        }
        assertTrue(FixpointCheck.within(BigInteger.valueOf(4096), BigInteger.valueOf(4096),
                BigInteger.valueOf(1048576), BigInteger.valueOf(131072), BigInteger.valueOf(32768)));
        assertFalse(FixpointCheck.within(BigInteger.valueOf(4096), BigInteger.valueOf(4096),
                BigInteger.valueOf(1048577), BigInteger.valueOf(131072), BigInteger.valueOf(32768)));
    }

    @Test
    void aCycleAtTheFaceFitsAndOneMoreStatementRefusesMembersAndClosesCallers() {
        Checked inside = T.check(cycle(boundaryBody(INCREMENT, PLAIN_CYCLE_FACE), true));
        assertEquals(3, inside.manifest().methods().stream().filter(Manifest.Accepted.class::isInstance).count());
        assertEquals(1, inside.fixpointBlocks().size());
        assertTrue(inside.fixpointBlocks().values().iterator().next().within());
        Checked outside = T.check(cycle(boundaryBody(INCREMENT, PLAIN_CYCLE_FACE + 1), true));
        for (String member : List.of(FIRST_MEMBER, SECOND_MEMBER)) {
            assertTrue(outside.rejected(member).orElseThrow().reasons().stream()
                    .anyMatch(r -> r.code().equals("FIXPOINT_BLOCK")));
        }
        assertTrue(T.reasons(outside, "p.A#caller(I[I)I").stream().anyMatch(r -> r.startsWith("UNKNOWN_EXTERNAL:")));
        assertTrue(outside.resolutions().isEmpty());
        assertTrue(outside.fixpointBlocks().isEmpty());
    }

    @Test
    void aCycleOfThirtyTwoMembersOfFourCallsReachesTheFaceByItsReferences() {
        // J = nR = 32 x 128 = 4,096 carries a quarter of the bound: with n, R or their product left out of the
        // judgement, the block one statement past the face would still fit.
        var body = new ArrayList<Ir.Code>();
        for (int i = 0; i < 120; i++) body.addAll(T.get("x", "a", T.v("x")));
        for (int i = 0; i < 18; i++) body.add(INCREMENT);
        Checked inside = T.check(ring(body));
        assertEquals(33, inside.manifest().methods().stream().filter(Manifest.Accepted.class::isInstance).count());
        assertEquals(1, inside.fixpointBlocks().size());
        FixpointCheck.Block block = inside.fixpointBlocks().values().iterator().next();
        assertTrue(block.within());
        assertEquals(32, block.n());
        assertEquals(BigInteger.valueOf(128), block.references());
        assertEquals(BigInteger.valueOf(4096), block.j());
        assertEquals(BigInteger.valueOf(2810), block.nodes());
        assertEquals(BigInteger.valueOf(150980), block.q());
        assertEquals(BigInteger.valueOf(584870), block.p());
        assertEquals(BigInteger.valueOf(128), block.a());
        body.add(INCREMENT);
        Checked outside = T.check(ring(body));
        for (int i = 0; i < 32; i++) {
            assertTrue(T.reasons(outside, "p.A#f" + i + "(I[I)I").stream().anyMatch(r -> r.startsWith("FIXPOINT_BLOCK:")));
        }
        assertTrue(T.reasons(outside, "p.A#caller(I[I)I").stream().anyMatch(r -> r.startsWith("UNKNOWN_EXTERNAL:")));
        assertTrue(outside.fixpointBlocks().isEmpty());
    }

    @Test
    void pureStepsDoNotCountAsBinds() {
        var pure = new ArrayList<Ir.Code>();
        var binds = new ArrayList<Ir.Code>();
        for (int i = 0; i < 10; i++) {
            pure.add(INCREMENT);
            binds.add(T.divCheck(T.v("x")));
        }
        var base = T.check(cycle(List.of(), false)).fixpointBlocks().values().iterator().next();
        var p = T.check(cycle(pure, false)).fixpointBlocks().values().iterator().next();
        var b = T.check(cycle(binds, false)).fixpointBlocks().values().iterator().next();
        long baseBinds = base.functions().stream().mapToLong(FixpointCheck.Function::binds).sum();
        assertEquals(baseBinds, p.functions().stream().mapToLong(FixpointCheck.Function::binds).sum());
        assertEquals(baseBinds + 10, b.functions().stream().mapToLong(FixpointCheck.Function::binds).sum());
        assertEquals(p.q(), b.q());
        assertTrue(b.p().compareTo(p.p()) > 0);
    }

    @Test
    void eachBodyEndRefusesTheFirstStatementBeyondItsFace() {
        Ir.Expr wide = T.v("x");
        for (int op = 0; op < 63; op++) wide = T.add(wide, T.n(1));
        checkBodyFace(T.set("x", wide), 3, 2_117, 183_209, 887_108);
        checkBodyFace(INCREMENT, PLAIN_CYCLE_FACE, 2_105, 250_025, 882_020);
        checkBodyFace(T.divCheck(T.v("x")), 55, 1_895, 230_425, 895_830);
    }

    private static void checkBodyFace(Ir.Code step, int size, long nodes, long quadratic, long bindNodes) {
        var body = boundaryBody(step, size);
        Checked inside = T.check(cycle(body, false));
        assertTrue(inside.accepted(FIRST_MEMBER).isPresent());
        FixpointCheck.Block block = inside.fixpointBlocks().values().iterator().next();
        assertEquals(BigInteger.valueOf(nodes), block.nodes(), block::toString);
        assertEquals(BigInteger.valueOf(quadratic), block.q());
        assertEquals(BigInteger.valueOf(bindNodes), block.p());
        body.add(step);
        Checked outside = T.check(cycle(body, false));
        for (String member : List.of(FIRST_MEMBER, SECOND_MEMBER)) {
            assertTrue(T.reasons(outside, member).stream().anyMatch(r -> r.startsWith("FIXPOINT_BLOCK:")));
        }
    }

    @Test
    void varyingLiveLocalsCanPutTheBlockAboveTheBound() {
        var small = T.check(carryingLocals(12)).fixpointBlocks().values().iterator().next();
        assertTrue(small.functions().stream().allMatch(f -> f.parameters() >= 12));
        assertTrue(small.within());
        var reasons = T.reasons(T.check(carryingLocals(126)), "p.A#wide(I)I");
        assertEquals(1, reasons.size());
        assertTrue(reasons.getFirst().startsWith("FIXPOINT_BLOCK:"));
        long arityCount = Long.parseLong(reasons.getFirst().split(", A=")[1]);
        assertTrue(arityCount > FixpointCheck.A_MAX);
    }

    private static Ir.Document carryingLocals(int count) {
        var method = T.m("wide").p("x", "I").ret("I");
        var initial = new ArrayList<Ir.Code>();
        var loop = new ArrayList<Ir.Code>();
        loop.add(T.iff(T.lt(T.v("x"), T.n(1)), List.of(T.brk(0))));
        for (int j = 0; j < 8; j++) {
            loop.add(T.iff(T.lt(T.v("x"), T.n(j + 1)),
                    List.of(T.set("x", T.sub(T.v("x"), T.n(1)))),
                    List.of(T.set("x", T.sub(T.v("x"), T.n(2))))));
        }
        for (int i = 0; i < count; i++) {
            String local = "v" + i;
            method.local(local, "I");
            initial.add(T.set(local, T.n(i)));
            loop.add(T.set(local, T.add(T.v(local), T.n(1))));
        }
        // Keep the final expression within the IR's expression-depth limit.
        var result = new ArrayList<Ir.Code>();
        result.add(T.set("x", T.n(0)));
        for (int i = 0; i < count; i++) result.add(T.set("x", T.add(T.v("x"), T.v("v" + i))));
        result.add(T.ret(T.v("x")));
        return T.doc(method.body(initial, T.loop(0, loop), result));
    }

    @Test
    void aLoopWithMoreResultComponentsThanParametersChargesTheResultWidth() {
        var loop = T.loop(0,
                T.set("a", T.v("x")), T.set("b", T.add(T.v("x"), T.n(1))),
                T.iff(T.lt(T.v("x"), T.n(1)), List.of(T.brk(0))),
                T.iff(T.lt(T.v("x"), T.n(2)),
                        List.of(T.set("x", T.n(0))), List.of(T.set("x", T.n(1)))),
                T.set("x", T.sub(T.v("x"), T.n(1))));
        var block = T.check(T.m("widerResult").p("x", "I").ret("I").local("a", "I").local("b", "I")
                .body(loop, T.ret(T.add(T.v("a"), T.v("b"))))).fixpointBlocks().values().iterator().next();
        assertTrue(block.functions().stream().allMatch(f -> f.parameters() == 1 && f.resultWidth() == 2));
        assertEquals(BigInteger.valueOf(2 * block.n()), block.a());
    }

    @Test
    void markerWithItsOwnReasonAlsoReportsWhenItsCalleeLeaves() {
        Ir.Type array = Ir.Type.valueOf("[I");
        var p = new Ir.Param("a", array, false, false);
        var marker = new Ir.Param("marker", Ir.Type.valueOf("Ljava/lang/Object;"), false, false, true);
        var helper = new Ir.Lifted("p.A#alias$default([ILjava/lang/Object;)[I", Ir.Compiler.assembler,
                List.of(p, marker), new Ir.Ret(array, false, false), List.of(new Ir.Local("x", Ir.Type.I)),
                List.of(T.setCall("x", FIRST_MEMBER, T.n(1), T.v("a")), T.ret(T.v("a"))));
        for (int size : new int[] {PLAIN_CYCLE_FACE, PLAIN_CYCLE_FACE + 1}) {
            var methods = new ArrayList<>(cycle(boundaryBody(INCREMENT, size), false).methods());
            methods.add(helper);
            var reasons = T.reasons(T.check(T.doc(methods.toArray(Ir.Method[]::new))), helper.id());
            assertTrue(reasons.contains("ALIAS_RETURN"));
            assertTrue(reasons.contains("UNSUPPORTED_TYPE:Ljava/lang/Object;"));
            boolean outside = size > PLAIN_CYCLE_FACE;
            assertEquals(outside, reasons.contains("UNKNOWN_EXTERNAL:" + FIRST_MEMBER));
            assertEquals(outside ? 3 : 2, reasons.size());
        }
    }

    @Test
    void aMutualBlockInsideOneMethodIsJudgedButALoneLongDefinitionIsNot() {
        var body = boundaryBody(INCREMENT, 78);
        Checked small = T.check(internal(body));
        assertTrue(small.accepted("p.A#inside(I[I)I").isPresent());
        assertFalse(small.fixpointBlocks().isEmpty());
        body.add(INCREMENT);
        Checked big = T.check(internal(body));
        assertTrue(T.reasons(big, "p.A#inside(I[I)I").stream().anyMatch(r -> r.startsWith("FIXPOINT_BLOCK:")));
        // This body also exceeds the weighted limit if charged as a block.
        Checked lone = T.check(T.m("lone").p("x", "I").p("a", "[I").ret("I")
                .body(boundaryBody(INCREMENT, 84), T.ret(T.v("x"))));
        assertTrue(lone.accepted("p.A#lone(I[I)I").isPresent());
        assertTrue(lone.fixpointBlocks().isEmpty());
    }

    private static Ir.Document internal(List<Ir.Code> body) {
        var loop = new ArrayList<Ir.Code>();
        loop.add(T.iff(T.lt(T.v("x"), T.n(1)), List.of(T.brk(0)), List.of()));
        loop.add(T.iff(T.lt(T.v("x"), T.n(2)), List.of(T.set("x", T.n(3))), List.of(T.set("x", T.n(4)))));
        loop.addAll(body);
        loop.add(T.set("x", T.sub(T.v("x"), T.n(1))));
        return T.doc(T.m("inside").p("x", "I").p("a", "[I").ret("I").body(T.loop(0, loop), T.ret(T.v("x"))));
    }

    private static ArrayList<Ir.Code> boundaryBody(Ir.Code step, int size) {
        // Each read adds three binds and twelve nodes with its null and index checks.
        var body = new ArrayList<Ir.Code>();
        for (int i = 0; i < 140; i++) body.addAll(T.get("x", "a", T.v("x")));
        for (int i = 0; i < size; i++) body.add(step);
        return body;
    }

    private static Ir.Document cycle(List<Ir.Code> extra, boolean caller) {
        var first = cycleMember("f0", SECOND_MEMBER, extra);
        var second = cycleMember("f1", FIRST_MEMBER, List.of());
        if (!caller) return T.doc(first, second);
        return T.doc(first, second, T.m("caller").p("x", "I").p("a", "[I").ret("I").local("r", "I")
                .body(T.setCall("r", FIRST_MEMBER, T.v("x"), T.v("a")), T.ret(T.v("r"))));
    }

    /** Thirty-two members, each calling the next four times; the first carries the extra statements. */
    private static Ir.Document ring(List<Ir.Code> extra) {
        var methods = new ArrayList<T.M>();
        for (int i = 0; i < 32; i++) {
            String next = "p.A#f" + (i + 1) % 32 + "(I[I)I";
            methods.add(T.m("f" + i).p("x", "I").p("a", "[I").ret("I").local("r", "I").body(
                    T.iff(T.lt(T.v("x"), T.n(1)), List.of(T.ret(T.n(0))), List.of()), i == 0 ? extra : List.of(),
                    T.setCall("r", next, T.sub(T.v("x"), T.n(1)), T.v("a")), T.setCall("r", next, T.v("r"), T.v("a")),
                    T.setCall("r", next, T.v("r"), T.v("a")), T.setCall("r", next, T.v("r"), T.v("a")), T.ret(T.v("r"))));
        }
        methods.add(T.m("caller").p("x", "I").p("a", "[I").ret("I").local("r", "I")
                .body(T.setCall("r", "p.A#f0(I[I)I", T.v("x"), T.v("a")), T.ret(T.v("r"))));
        return T.doc(methods.toArray(T.M[]::new));
    }

    private static T.M cycleMember(String name, String target, List<Ir.Code> extra) {
        return T.m(name).p("x", "I").p("a", "[I").ret("I").local("r", "I").body(
                T.iff(T.lt(T.v("x"), T.n(1)), List.of(T.ret(T.n(0))), List.of()), extra,
                T.setCall("r", target, T.sub(T.v("x"), T.n(1)), T.v("a")), T.ret(T.v("r")));
    }
}
