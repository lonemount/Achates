package achates.emit;

import static achates.emit.Cf.add;
import static achates.emit.Cf.block;
import static achates.emit.Cf.brk;
import static achates.emit.Cf.cmp;
import static achates.emit.Cf.code;
import static achates.emit.Cf.cont;
import static achates.emit.Cf.i;
import static achates.emit.Cf.local;
import static achates.emit.Cf.loop;
import static achates.emit.Cf.method;
import static achates.emit.Cf.outlined;
import static achates.emit.Cf.params;
import static achates.emit.Cf.ret;
import static achates.emit.Cf.set;
import static achates.emit.Cf.v;
import static achates.emit.Cf.when;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.BitSet;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The analysis that the emitter's tuples and join points rest on ({@link Flow}), on small methods whose answers are worked by hand. */
@Tag("fast")
class FlowTest {
    private static List<String> names(Flow f, BitSet s) {
        List<String> out = new ArrayList<>();
        for (int v = s.nextSetBit(0); v >= 0; v = s.nextSetBit(v + 1)) {
            out.add(f.vars.get(v));
        }
        return out;
    }

    /** {@code s = 0; k = 0; loop 0 { if (k >= n) break 0; s = s + k; k = k + 1 }; return s} */
    private static Ir.Lifted sum() {
        return method("p.A#sum(I)I", params("n", "I"), Ir.Type.I, List.of(local("s", Ir.Type.I), local("k", Ir.Type.I)),
                set("s", i(0)), set("k", i(0)),
                loop(0, when(cmp(Ir.CmpOp.icmpge, v("k"), v("n")), code(brk(0))), set("s", add(v("s"), v("k"))), set("k", add(v("k"), i(1)))),
                ret(v("s")));
    }

    @Test
    void theVariablesAreTheParametersThenTheLocalsInOrder() {
        Flow f = new Flow(sum(), Heap.none(sum()));
        assertEquals(List.of("n", "s", "k"), f.vars);
        assertEquals(0, f.var("n"));
        assertEquals(2, f.var("k"));
    }

    @Test
    void whatIsLiveAroundALoop() {
        Ir.Lifted m = sum();
        Flow f = new Flow(m, Heap.none(m));
        Ir.Code loop = m.code().get(2);
        // before the loop: the parameter, and s and k that it reads before it assigns them
        assertEquals(List.of("n", "s", "k"), names(f, f.liveIn(loop)));
        // after the loop: s, which the return reads (k is dead there)
        assertEquals(List.of("s"), names(f, f.liveAfter(m.code(), 2)));
        // after `k = 0`: the loop reads all three
        assertEquals(List.of("n", "s", "k"), names(f, f.liveAfter(m.code(), 1)));
        // the label 0: the code after the loop (s) and where the body starts (the loop's own entry set)
        assertEquals(List.of("s"), names(f, f.brkLive(0)));
        assertEquals(List.of("n", "s", "k"), names(f, f.contLive(0)));
    }

    @Test
    void aVariableAssignedBeforeEveryReadIsNotLiveAtTheStartOfTheLoop() {
        // loop 0 { t = n + 1; if (t > 5) break 0; n = t }: t is assigned first in each round
        Ir.Lifted m = method("p.A#f(I)I", params("n", "I"), Ir.Type.I, List.of(local("t", Ir.Type.I)),
                loop(0, set("t", add(v("n"), i(1))), when(cmp(Ir.CmpOp.icmpgt, v("t"), i(5)), code(brk(0))), set("n", v("t"))),
                ret(v("n")));
        Flow f = new Flow(m, Heap.none(m));
        assertEquals(List.of("n"), names(f, f.liveIn(m.code().get(0))));
        assertEquals(List.of("n", "t"), names(f, f.written(m.code())));
    }

    @Test
    void theExitsOfARegionInTheOrderOfTheirFirstOccurrence() {
        // block 0 { loop 1 { if (i >= n) break 1; if (i == m) return i; if (i > 100) break 0; if (i > 50) continue 1; i++ } }
        Ir.Code body = loop(1,
                when(cmp(Ir.CmpOp.icmpge, v("i"), v("n")), code(brk(1))),
                when(cmp(Ir.CmpOp.icmpeq, v("i"), v("m")), code(ret(v("i")))),
                when(cmp(Ir.CmpOp.icmpgt, v("i"), i(100)), code(brk(0))),
                when(cmp(Ir.CmpOp.icmpgt, v("i"), i(50)), code(cont(1))),
                set("i", add(v("i"), i(1))));
        Ir.Lifted m = method("p.A#g(II)I", params("n", "I", "m", "I"), Ir.Type.I, List.of(local("i", Ir.Type.I)),
                set("i", i(0)), block(0, body), ret(v("i")));
        Flow f = new Flow(m, Heap.none(m));
        Ir.Loop loop = (Ir.Loop) ((Ir.Block) m.code().get(1)).body().get(0);
        List<Flow.Exit> exits = f.jumpsOut(loop.body(), f.labelsIn(loop.body()), 1);
        assertEquals(List.of(new Flow.Exit(Flow.Kind.NORMAL, 0), new Flow.Exit(Flow.Kind.RETURN, 0), new Flow.Exit(Flow.Kind.BREAK, 0)), exits,
                "the loop's own break, the return, the break of block 0; its own continue is no exit");
        // a continue of an outer loop is an exit
        List<Flow.Exit> inner = f.jumpsOut(code(cont(1)), new BitSet(), 2);
        assertEquals(List.of(new Flow.Exit(Flow.Kind.CONTINUE, 1)), inner);
    }

    @Test
    void aLabelInsideTheRegionIsNotAnExit() {
        // loop 0 { block 1 { if (c) break 1; ... }; break 0 }: the break of block 1 stays inside
        Ir.Code l = loop(0, block(1, when(cmp(Ir.CmpOp.icmpgt, v("n"), i(1)), code(brk(1))), set("n", i(0))), brk(0));
        Ir.Lifted m = method("p.A#h(I)I", params("n", "I"), Ir.Type.I, List.of(), l, ret(v("n")));
        Flow f = new Flow(m, Heap.none(m));
        Ir.Loop loop = (Ir.Loop) m.code().get(0);
        assertEquals(List.of(new Flow.Exit(Flow.Kind.NORMAL, 0)), f.jumpsOut(loop.body(), f.labelsIn(loop.body()), 0));
        assertEquals(1, f.labelsIn(loop.body()).cardinality());
    }

    @Test
    void completionIsTheRuleOfTheSpec() {
        Ir.Lifted m = method("p.A#c(I)I", params("n", "I"), Ir.Type.I, List.of(),
                loop(0, when(cmp(Ir.CmpOp.icmpgt, v("n"), i(1)), code(brk(0))), set("n", add(v("n"), i(1)))),
                loop(1, set("n", i(0))),
                ret(v("n")));
        Flow f = new Flow(m, Heap.none(m));
        assertTrue(f.completes(m.code().get(0)), "a loop that a break leaves");
        assertFalse(f.completes(m.code().get(1)), "a loop that none leaves");
        assertFalse(f.completes(m.code().get(2)), "a return");
        assertTrue(f.completes(code()), "an empty array");
        assertFalse(f.completes(code(ret(i(0)))));
    }

    @Test
    void anOutlinedBlockIsEnteredByEveryAnalysis() {
        // body: x = 1; if (n > 0) { outlined 0 }; return x; outline 0: x = 2; break-free
        Ir.Lifted m = method("p.A#o(I)I", params("n", "I"), Ir.Type.I, List.of(local("x", Ir.Type.I)),
                code(set("x", i(1)), when(cmp(Ir.CmpOp.icmpgt, v("n"), i(0)), code(outlined(0))), ret(v("x"))),
                List.of(new Ir.Outline(0, code(set("x", add(v("x"), i(2)))))));
        Flow f = new Flow(m, Heap.none(m));
        Ir.Code o = ((Ir.If) m.code().get(1)).then().get(0);
        assertEquals(List.of("x"), names(f, f.written(o)));
        assertEquals(List.of("x"), names(f, f.liveIn(o)), "the outline reads x before assigning it");
        assertEquals(List.of("n", "x"), names(f, f.liveAfter(m.code(), 0)));
        assertTrue(f.completes(o));
    }
}
