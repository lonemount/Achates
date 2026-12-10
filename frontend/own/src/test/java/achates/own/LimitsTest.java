package achates.own;

import static achates.own.T.m;
import static achates.own.T.n;
import static achates.own.T.retVoid;
import static achates.own.T.set;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertDoesNotThrow;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The limits of docs/ownership.md section 1: the analysis of a method judges at most 1,000,000 statements (the passes of a loop counted) and nests at
 * most 100,000 levels (an outline's body counted where it stands); past either the document gets no manifest ({@link OwnException}), and a document
 * that stays inside is judged as any other. The tests of the real limits are in the deep tier: the chain is a document of some megabytes, and a nest of
 * loops runs the whole million. The small ones, with limits of the test's choosing ({@code MethodAnalysis#judge}), run in every tier.
 */
@Tag("fast")
class LimitsTest {
    /** {@code d} loops, each inside the body of the one outside it; the innermost has {@code a[0] = 1}. Each loop leaves by a conditional {@code break}. */
    private static T.M loopNest(int d) {
        // loop 1 { if (i >= k) break 1; loop 2 { if (i >= k) break 2; ... a[0] = 1 } }   (V-LBL-1: ids 0, 1, ... in the order of the text)
        List<Ir.Code> body = new ArrayList<>(T.put("a", n(0), n(1)));
        for (int level = d - 1; level >= 0; level--) {
            List<Ir.Code> w = new ArrayList<>();
            w.add(T.iff(T.cmp(Ir.CmpOp.icmpge, v("i"), v("k")), List.of(T.brk(level))));
            w.addAll(body);
            body = new ArrayList<>(List.of(T.loop(level, w.toArray())));
        }
        return m("nest").p("a", "[I").p("k", "I").local("i", "I").body(set("i", n(0)), body, retVoid());
    }

    private static Ir.Lifted lifted(T.M mm) {
        return mm.build();
    }

    private static MethodAnalysis.Judgement judge(Ir.Lifted l, long steps, int depth) {
        java.util.Map<String, Ir.Type> types = Scan.typesOf(l);
        return MethodAnalysis.judge(l, types, Scan.of(l, types, TypeClasses.NONE).allocations, TypeClasses.NONE, steps, depth);
    }

    @Test
    void aNestOfLoopsIsJudgedAgainForEachPassOfTheLoopAroundIt() {
        Ir.Lifted l = lifted(loopNest(10));
        // 10 loops: the innermost statement is judged at least 2^10 times
        assertDoesNotThrow(() -> judge(l, 1_000_000, 1_000));
        MethodAnalysis.LimitException e = assertThrows(MethodAnalysis.LimitException.class, () -> judge(l, 1_000, 1_000));
        assertTrue(e.getMessage().contains("p.A#nest([II)V") && e.getMessage().contains("statement judgements"), e.getMessage());
    }

    @Test
    void theStepsAreCountedForEveryStatementJudgedInAStateOtherThanBottom() {
        Ir.Lifted l = lifted(m("small").p("a", "[I").body(T.put("a", n(0), n(1)), retVoid()));
        // nonnull, check.index, store, return: four statements
        assertDoesNotThrow(() -> judge(l, 4, 10));
        assertThrows(MethodAnalysis.LimitException.class, () -> judge(l, 3, 10));
    }

    @Test
    void theDepthCountsTheListsOfStatementsThatNest() {
        Ir.Code innermost = T.iff(T.ne(v("c"), n(2)), T.put("a", n(0), n(1)));
        Ir.Code middle = T.iff(T.ne(v("c"), n(1)), T.seq(innermost));
        Ir.Code outer = T.iff(T.ne(v("c"), n(0)), T.seq(middle));
        Ir.Lifted l = lifted(m("deep").p("a", "[I").p("c", "I").body(outer, retVoid()));
        // the body, then three ifs: four lists
        assertDoesNotThrow(() -> judge(l, 1_000, 4));
        assertThrows(MethodAnalysis.LimitException.class, () -> judge(l, 1_000, 3));
    }

    @Test
    @Tag("deep")
    void aNestOfLoopsPastTheLimitGetsNoManifest() {
        // 28 loops: far more than 1,000,000 judgements
        Ir.Document d = T.doc(loopNest(28));
        OwnException e = assertThrows(OwnException.class, () -> OwnChecker.check(d));
        assertTrue(e.getMessage().contains("p.A#nest([II)V") && e.getMessage().contains("1000000") && e.getMessage().contains("no manifest"), e.getMessage());
    }

    @Test
    void aNestOfTwelveLoopsIsJudged() {
        Checked c = T.check(loopNest(12));
        T.assertAccepted(c, "p.A#nest([II)V");
    }

    // ---- depth, through a chain of outlines ----------------------------------------------------------------------------------------------

    /** {@code outlines} outlines of 31 switches each, the next outline at the innermost level; the last one assigns {@code x}. */
    private static T.M chain(int outlines) {
        T.M mm = m("chain").local("x", "I");
        mm.body(nest(31, T.outlined(0)), retVoid());
        for (int i = 0; i < outlines; i++) {
            mm.outline(i, nest(31, i + 1 < outlines ? T.outlined(i + 1) : set("x", n(0))));
        }
        return mm;
    }

    private static Ir.Code nest(int levels, Ir.Code innermost) {
        Ir.Code c = innermost;
        for (int i = 0; i < levels; i++) {
            c = T.sw(n(0), List.of(), List.of(c));
        }
        return c;
    }

    @Test
    @Tag("deep")
    void aChainOfOutlinesBelowTheLimitIsFollowed() {
        // 2,500 outlines of 31 switches: about 80,000 levels along the chain, on the checker's own stack
        Checked c = T.check(chain(2_500));
        T.assertAccepted(c, "p.A#chain()V");
    }

    @Test
    @Tag("deep")
    void aChainOfOutlinesPastTheLimitGetsNoManifest() {
        // 3,300 outlines: about 105,000 levels
        Ir.Document d = T.doc(chain(3_300));
        OwnException e = assertThrows(OwnException.class, () -> OwnChecker.check(d));
        assertTrue(e.getMessage().contains("100000 levels") && e.getMessage().contains("p.A#chain()V"), e.getMessage());
        assertEquals(100_000, MethodAnalysis.MAX_DEPTH);
        assertEquals(1_000_000L, MethodAnalysis.MAX_STEPS);
    }
}
