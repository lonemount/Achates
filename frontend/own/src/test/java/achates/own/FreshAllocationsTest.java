package achates.own;

import static achates.own.T.assertRejected;
import static achates.own.T.assertSummary;
import static achates.own.T.at;
import static achates.own.T.copy;
import static achates.own.T.get;
import static achates.own.T.iff;
import static achates.own.T.loop;
import static achates.own.T.m;
import static achates.own.T.n;
import static achates.own.T.newArr;
import static achates.own.T.newArrN;
import static achates.own.T.put;
import static achates.own.T.putRow;
import static achates.own.T.retRef;
import static achates.own.T.retVoid;
import static achates.own.T.set;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertEquals;

import achates.ir.Ir.CmpOp;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Rule {@code fresh-allocations} (docs/ownership.md section 6; example 3 of section 11): a fresh array has one owner, a local; it may be moved into a
 * slot, and then the local, and every local bound to it or to a part of it, is rebound to the slot; it may be returned if it was not moved.
 */
@Tag("fast")
class FreshAllocationsTest {
    // ---- accepts ---------------------------------------------------------------------------------------------------------------

    @Test
    void aFreshArrayIsReturned() {
        Checked c = T.check(m("fresh").p("n", "I").ret("[I").local("t1", "[I").body(newArr("t1", "[I", v("n")), retRef("t1")));
        assertSummary(c, "p.A#fresh(I)[I", List.of(), List.of());
        assertEquals("fresh", T.accepted(c, "p.A#fresh(I)[I").returns().kind());
    }

    @Test
    void aFreshArrayIsMovedIntoASlot() {
        // m[i] = new int[k]
        Checked c = T.check(m("moveRow").p("m", "[[I").p("i", "I").p("k", "I").local("t1", "[I")
                .body(newArr("t1", "[I", v("k")), putRow("m", v("i"), "t1"), retVoid()));
        assertSummary(c, "p.A#moveRow([[III)V", List.of("m"), List.of("m"));
    }

    @Test
    void theLocalFollowsTheMoveAndWritesReachTheSlot() {
        // int[] t = new int[4]; m[0] = t; t[0] = 1;  after the move t is Ref((P(0), 0)).
        Checked c = T.check(m("moveThenWrite").p("m", "[[I").local("t", "[I")
                .body(newArr("t", "[I", n(4)), putRow("m", n(0), "t"), put("t", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#moveThenWrite([[I)V", List.of("m"), List.of("m"));
        // the resolution says so: the store of the element into t has t at the slot
        MethodResolution r = c.resolutions().get("p.A#moveThenWrite([[I)V");
        StatementFacts last = r.statements().get(r.statements().lastKey());
        assertEquals("P(0)[0]", last.use("t").orElseThrow().toString());
    }

    @Test
    void theCopyOfAParametersElementsIsAccepted() {
        // int[] c = new int[a.length]; for (int i = 0; i < c.length; i++) c[i] = a[i]; return c;
        Checked c = T.check(m("copy").p("a", "[I").ret("[I").local("c", "[I").local("i", "I").local("x", "I")
                .body(T.nonnull("a"), newArr("c", "[I", T.len("a")), set("i", n(0)),
                        T.block(0, loop(1, T.nonnull("a"), T.iff(T.cmp(CmpOp.icmpge, v("i"), T.len("a")), List.of(T.brk(0))),
                                get("x", "a", v("i")), put("c", v("i"), v("x")), set("i", T.add(v("i"), n(1))))),
                        retRef("c")));
        assertSummary(c, "p.A#copy([I)[I", List.of("a"), List.of());
        assertEquals("fresh", T.accepted(c, "p.A#copy([I)[I").returns().kind());
    }

    @Test
    void aFreshMultiArrayIsReturned() {
        // new int[n][m]: every row is non-null
        Checked c = T.check(m("full").p("n", "I").p("k", "I").ret("[[I").local("g", "[[I").body(newArrN("g", "[[I", v("n"), v("k")), retRef("g")));
        assertSummary(c, "p.A#full(II)[[I", List.of(), List.of());
    }

    @Test
    void aFreshArrayMovedIntoAFreshArrayThenIntoAParameterEndsUnderTheParameter() {
        // g = new int[2][2]; t = new int[3]; g[0] = t; z[i] = g; t[0] = 9;  (MoveChain.freshIntoFresh)
        Checked c = T.check(m("freshIntoFresh").p("z", "[[[I").p("i", "I").local("g", "[[I").local("t", "[I")
                .body(newArrN("g", "[[I", n(2), n(2)), newArr("t", "[I", n(3)), putRow("g", n(0), "t"), putRow("z", v("i"), "g"), put("t", n(0), n(9)),
                        retVoid()));
        assertSummary(c, "p.A#freshIntoFresh([[[II)V", List.of("z"), List.of("z"));
        // t is (P(0), i, 0) at the last store
        MethodResolution r = c.resolutions().get("p.A#freshIntoFresh([[[II)V");
        StatementFacts last = r.statements().get(r.statements().lastKey());
        assertEquals("P(0)[i][0]", last.use("t").orElseThrow().toString());
    }

    @Test
    void aRowOfAFreshArrayFollowsTheMove() {
        // g = new int[2][2]; r = g[1]; z[0] = g; r[0] = 4;
        Checked c = T.check(m("rowFollows").p("z", "[[[I").local("g", "[[I").local("r", "[I")
                .body(newArrN("g", "[[I", n(2), n(2)), get("r", "g", n(1)), putRow("z", n(0), "g"), put("r", n(0), n(4)), retVoid()));
        assertSummary(c, "p.A#rowFollows([[[I)V", List.of("z"), List.of("z"));
        MethodResolution rs = c.resolutions().get("p.A#rowFollows([[[I)V");
        StatementFacts last = rs.statements().get(rs.statements().lastKey());
        assertEquals("P(0)[0][1]", last.use("r").orElseThrow().toString());
    }

    @Test
    void aRowOfAFreshArrayIsReturned() {
        // g = new int[2][n]; return g[0];  nothing else holds the row afterwards
        Checked c = T.check(m("retRowOfFresh").p("n", "I").ret("[I").local("g", "[[I").local("t", "[I")
                .body(newArrN("g", "[[I", n(2), v("n")), get("t", "g", n(0)), retRef("t")));
        assertSummary(c, "p.A#retRowOfFresh(I)[I", List.of(), List.of());
        assertEquals("fresh", T.accepted(c, "p.A#retRowOfFresh(I)[I").returns().kind());
    }

    @Test
    void aFreshArrayHoldingAMovedFreshArrayIsReturned() {
        // g = new int[2][n]; t = new int[n]; g[1] = t; t[0] = 1; return g;
        Checked c = T.check(m("moveIntoFreshThenReturn").p("n", "I").ret("[[I").local("g", "[[I").local("t", "[I")
                .body(newArrN("g", "[[I", n(2), v("n")), newArr("t", "[I", v("n")), putRow("g", n(1), "t"), put("t", n(0), n(1)), retRef("g")));
        assertSummary(c, "p.A#moveIntoFreshThenReturn(I)[[I", List.of(), List.of());
    }

    @Test
    void twoLevelsOfRewrites() {
        // t = new int[2]; g = new int[1][1]; g[0] = t; z[i] = g; g[0][1] = 5; t[0] = 6;
        Checked c = T.check(m("twoLevels").p("z", "[[[I").p("i", "I").local("t", "[I").local("g", "[[I").local("r", "[I")
                .body(newArr("t", "[I", n(2)), newArrN("g", "[[I", n(1), n(1)), putRow("g", n(0), "t"), putRow("z", v("i"), "g"),
                        get("r", "g", n(0)), put("r", n(1), n(5)), put("t", n(0), n(6)), retVoid()));
        assertSummary(c, "p.A#twoLevels([[[II)V", List.of("z"), List.of("z"));
    }

    // ---- rejects ---------------------------------------------------------------------------------------------------------------

    @Test
    void aFreshArrayMovedTwice() {
        // int[] t = new int[4]; m[0] = t; m[1] = t;  at the second store t is Ref((P(0), 0)).
        Checked c = T.check(m("moveTwice").p("m", "[[I").local("t", "[I")
                .body(newArr("t", "[I", n(4)), putRow("m", n(0), "t"), at(9, putRow("m", n(1), "t")), retVoid()));
        assertRejected(c, "p.A#moveTwice([[I)V", "ALIAS_STORE@9");
    }

    @Test
    void aFreshArrayReturnedAfterItWasMoved() {
        Checked c = T.check(m("moveThenReturn").p("m", "[[I").ret("[I").local("t", "[I")
                .body(newArr("t", "[I", n(4)), putRow("m", n(0), "t"), at(8, retRef("t"))));
        assertRejected(c, "p.A#moveThenReturn([[I)[I", "ALIAS_RETURN@8");
    }

    @Test
    void aPartOfAFreshArrayStoredElsewhere() {
        // g = new int[2][3]; m[0] = g[0]; return g;
        Checked c = T.check(m("partStored").p("m", "[[I").ret("[[I").local("g", "[[I").local("t", "[I")
                .body(newArrN("g", "[[I", n(2), n(3)), get("t", "g", n(0)), at(11, putRow("m", n(0), "t")), retRef("g")));
        assertRejected(c, "p.A#partStored([[I)[[I", "ALIAS_STORE@11");
    }

    @Test
    void theCopyOfAMovedFreshArrayIsRewrittenToo() {
        // t = new int[2]; u = t; m[0] = t; m[1] = u;  u was rewritten by the first move
        Checked c = T.check(m("moveTwiceViaCopy").p("m", "[[I").local("t", "[I").local("u", "[I")
                .body(newArr("t", "[I", n(2)), copy("u", "t"), putRow("m", n(0), "t"), at(12, putRow("m", n(1), "u")), retVoid()));
        assertRejected(c, "p.A#moveTwiceViaCopy([[I)V", "ALIAS_STORE@12");
    }

    @Test
    void aRowOfAParameterStoredIntoAFreshArray() {
        // g = new int[1][1]; g[0] = m[0]; return g;
        Checked c = T.check(m("rowOfParamIntoFresh").p("m", "[[I").ret("[[I").local("g", "[[I").local("t", "[I")
                .body(newArrN("g", "[[I", n(1), n(1)), get("t", "m", n(0)), at(13, putRow("g", n(0), "t")), retRef("g")));
        assertRejected(c, "p.A#rowOfParamIntoFresh([[I)[[I", "ALIAS_STORE@13");
    }

    @Test
    void aFreshArrayThatHoldsAMovedFreshArrayIsReturnedAfterMovingIntoAParameter() {
        // g = new int[2][2]; t = new int[3]; g[0] = t; z[0] = g; return g;  g is (P(0), 0) after the move
        Checked c = T.check(m("retPartMoved").p("z", "[[[I").ret("[[I").local("g", "[[I").local("t", "[I")
                .body(newArrN("g", "[[I", n(2), n(2)), newArr("t", "[I", n(3)), putRow("g", n(0), "t"), putRow("z", n(0), "g"), at(14, retRef("g"))));
        assertRejected(c, "p.A#retPartMoved([[[I)[[I", "ALIAS_RETURN@14");
    }

    @Test
    void aFreshArrayStoredIntoItselfIsNotAMoveOfARoot() {
        // t = new int[2][2]; t[0] = t[1];  t[1] is a part of a fresh array
        Checked c = T.check(m("selfPart").ret("V").local("g", "[[I").local("t", "[I")
                .body(newArrN("g", "[[I", n(2), n(2)), get("t", "g", n(1)), at(5, putRow("g", n(0), "t")), retVoid()));
        assertRejected(c, "p.A#selfPart()V", "ALIAS_STORE@5");
    }

    @Test
    void aMoveInALoopFollowsTheFixpoint() {
        // for (...) { t = new int[2]; m[i] = t; } : each pass is a new allocation moved once; accepted
        Checked c = T.check(m("moveInLoop").p("m", "[[I").p("n", "I").local("i", "I").local("t", "[I")
                .body(set("i", n(0)),
                        T.block(0, loop(1, iff(T.cmp(CmpOp.icmpge, v("i"), v("n")), List.of(T.brk(0))),
                                newArr("t", "[I", n(2)), putRow("m", v("i"), "t"), set("i", T.add(v("i"), n(1))))),
                        retVoid()));
        assertSummary(c, "p.A#moveInLoop([[II)V", List.of("m"), List.of("m"));
    }

    @Test
    void aFreshArrayMovedInOneArmIsTwoPathsAtTheJoin() {
        // if (c) m[0] = t; return t;  t is Ref((P(0), 0)) in one arm and Ref((A(s))) in the other
        Checked c = T.check(m("armMove").p("m", "[[I").p("c", "I").ret("[I").local("t", "[I")
                .body(newArr("t", "[I", n(2)), iff(T.ne(v("c"), n(0)), putRow("m", n(0), "t")), at(6, retRef("t"))));
        assertRejected(c, "p.A#armMove([[II)[I", "AMBIGUOUS_PATH@6");
    }
}
