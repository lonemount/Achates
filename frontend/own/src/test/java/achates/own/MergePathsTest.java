package achates.own;

import static achates.own.T.assertRejected;
import static achates.own.T.assertSummary;
import static achates.own.T.at;
import static achates.own.T.brk;
import static achates.own.T.copy;
import static achates.own.T.get;
import static achates.own.T.iff;
import static achates.own.T.kase;
import static achates.own.T.m;
import static achates.own.T.n;
import static achates.own.T.ne;
import static achates.own.T.put;
import static achates.own.T.retVoid;
import static achates.own.T.set;
import static achates.own.T.sw;
import static achates.own.T.v;

import achates.ir.Ir.CmpOp;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Rule {@code merge-paths} (docs/ownership.md section 6; example 5 of section 11): two different paths that meet at a join are unusable, and a use of
 * the local after the join is {@code AMBIGUOUS_PATH}; the join is harmless if the local is assigned again before it is read.
 */
@Tag("fast")
class MergePathsTest {
    @Test
    void twoParametersMeetAfterAnIf() {
        // int[] t; if (c) t = a; else t = b; t[0] = 1;
        Checked c = T.check(m("ifjoin").p("a", "[I").p("b", "[I").p("c", "I").local("t", "[I")
                .body(iff(ne(v("c"), n(0)), List.of(copy("t", "a")), List.of(copy("t", "b"))), at(5, put("t", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#ifjoin([I[II)V", "AMBIGUOUS_PATH@5");
    }

    @Test
    void theSamePathInBothArmsIsOnePath() {
        Checked c = T.check(m("same").p("a", "[I").p("c", "I").local("t", "[I")
                .body(iff(ne(v("c"), n(0)), List.of(copy("t", "a")), List.of(copy("t", "a"))), put("t", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#same([II)V", List.of("a"), List.of("a"));
    }

    @Test
    void theSameVariableRowInBothArmsIsOnePath() {
        // c ? m[i] : m[i]
        Checked c = T.check(m("sameRow").p("m", "[[I").p("i", "I").p("c", "I").local("t", "[I")
                .body(iff(ne(v("c"), n(0)), get("t", "m", v("i")), get("t", "m", v("i"))), put("t", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#sameRow([[III)V", List.of("m"), List.of("m"));
    }

    @Test
    void twoConstantRowsAreTwoPaths() {
        // c ? m[0] : m[1]
        Checked c = T.check(m("twoRows").p("m", "[[I").p("c", "I").local("t", "[I")
                .body(iff(ne(v("c"), n(0)), get("t", "m", n(0)), get("t", "m", n(1))), at(8, put("t", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#twoRows([[II)V", "AMBIGUOUS_PATH@8");
    }

    @Test
    void aJoinIsHarmlessWhenTheLocalIsAssignedBeforeItIsRead() {
        Checked c = T.check(m("rebound").p("a", "[I").p("b", "[I").p("c", "I").local("t", "[I")
                .body(iff(ne(v("c"), n(0)), List.of(copy("t", "a")), List.of(copy("t", "b"))), copy("t", "a"), put("t", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#rebound([I[II)V", List.of("a"), List.of("a"));
    }

    @Test
    void aCopyOfAnUnusableBindingIsNoUse() {
        // u = t after the join is no use; only the store through u is
        Checked c = T.check(m("copyJoin").p("a", "[I").p("b", "[I").p("c", "I").local("t", "[I").local("u", "[I")
                .body(iff(ne(v("c"), n(0)), List.of(copy("t", "a")), List.of(copy("t", "b"))), copy("u", "t"), retVoid()));
        T.assertAccepted(c, "p.A#copyJoin([I[II)V");
    }

    @Test
    void aCopyOfAnUnusableBindingIsUnusableToo() {
        Checked c = T.check(m("copyJoinUse").p("a", "[I").p("b", "[I").p("c", "I").local("t", "[I").local("u", "[I")
                .body(iff(ne(v("c"), n(0)), List.of(copy("t", "a")), List.of(copy("t", "b"))), copy("u", "t"), at(6, put("u", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#copyJoinUse([I[II)V", "AMBIGUOUS_PATH@6");
    }

    @Test
    void anArmThatEndsDoesNotJoin() {
        // if (c) t = a; else return; t[0] = 1;
        Checked c = T.check(m("armEnds").p("a", "[I").p("b", "[I").p("c", "I").local("t", "[I")
                .body(iff(ne(v("c"), n(0)), List.of(copy("t", "a")), List.of(retVoid())), put("t", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#armEnds([I[II)V", List.of("a"), List.of("a"));
    }

    @Test
    void aLoopHeadJoinsTheBodysRebinding() {
        // int[] t = a; for (...) { t[0]++; t = b; }
        Checked c = T.check(m("loopRebind").p("a", "[I").p("b", "[I").p("n", "I").local("t", "[I").local("i", "I").local("x", "I")
                .body(copy("t", "a"), set("i", n(0)),
                        T.block(0, T.loop(1, iff(T.cmp(CmpOp.icmpge, v("i"), v("n")), List.of(brk(0))),
                                at(9, get("x", "t", n(0)), put("t", n(0), T.add(v("x"), n(1)))), copy("t", "b"), set("i", T.add(v("i"), n(1))))),
                        retVoid()));
        assertRejected(c, "p.A#loopRebind([I[II)V", "AMBIGUOUS_PATH@9");
    }

    @Test
    void aSwitchJoinsItsCases() {
        // switch (k) { case 0: t = a; case 1: t = a; default: t = b } t[0] = 1;
        Checked c = T.check(m("switchJoin").p("a", "[I").p("b", "[I").p("k", "I").local("t", "[I")
                .body(sw(v("k"), List.of(kase(List.of(copy("t", "a")), 0), kase(List.of(copy("t", "a")), 1)), List.of(copy("t", "b"))),
                        at(8, put("t", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#switchJoin([I[II)V", "AMBIGUOUS_PATH@8");
    }

    @Test
    void aSwitchOfOnePathIsOnePath() {
        Checked c = T.check(m("switchSame").p("a", "[I").p("k", "I").local("t", "[I")
                .body(sw(v("k"), List.of(kase(List.of(copy("t", "a")), 0), kase(List.of(copy("t", "a")), 1)), List.of(copy("t", "a"))),
                        put("t", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#switchSame([II)V", List.of("a"), List.of("a"));
    }

    @Test
    void aBreakJoinsAtTheEndOfItsBlock() {
        // block { if (c) { t = a; break } t = b } t[0] = 1;
        Checked c = T.check(m("breakJoin").p("a", "[I").p("b", "[I").p("c", "I").local("t", "[I")
                .body(T.block(0, iff(ne(v("c"), n(0)), List.of(copy("t", "a"), brk(0))), copy("t", "b")), at(7, put("t", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#breakJoin([I[II)V", "AMBIGUOUS_PATH@7");
    }

    @Test
    void aBreakAndTheFallThroughOfTheSamePathAreOne() {
        Checked c = T.check(m("breakSame").p("a", "[I").p("c", "I").local("t", "[I")
                .body(T.block(0, iff(ne(v("c"), n(0)), List.of(copy("t", "a"), brk(0))), copy("t", "a")), put("t", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#breakSame([II)V", List.of("a"), List.of("a"));
    }
}
