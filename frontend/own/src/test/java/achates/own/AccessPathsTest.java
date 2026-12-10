package achates.own;

import static achates.own.T.add;
import static achates.own.T.and;
import static achates.own.T.assertRejected;
import static achates.own.T.assertSummary;
import static achates.own.T.at;
import static achates.own.T.copy;
import static achates.own.T.eq;
import static achates.own.T.get;
import static achates.own.T.iff;
import static achates.own.T.len;
import static achates.own.T.m;
import static achates.own.T.n;
import static achates.own.T.newArr;
import static achates.own.T.nonnull;
import static achates.own.T.put;
import static achates.own.T.putRow;
import static achates.own.T.ret;
import static achates.own.T.retVoid;
import static achates.own.T.set;
import static achates.own.T.sub;
import static achates.own.T.v;

import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Rule {@code access-paths} (docs/ownership.md section 6; examples 4 and 9 of section 11): a reference local is a reborrow, kept while the expressions
 * of its path and the slots on it are as they were; it is ended by an assignment to a local that the path reads (event 1) and by a store of a row into
 * a slot the path may go through (event 2, "covering"), and a use of an ended path is {@code AMBIGUOUS_PATH}.
 */
@Tag("fast")
class AccessPathsTest {
    // ---- event 2: a store of a row into a slot -----------------------------------------------------------------------------------

    @Test
    void aPathThroughTheSlotOfAMoveIsEnded() {
        // int[] t = m[0]; m[0] = new int[2]; t[0] = 1;
        Checked c = T.check(m("stale").p("m", "[[I").local("t", "[I").local("g", "[I")
                .body(get("t", "m", n(0)), newArr("g", "[I", n(2)), putRow("m", n(0), "g"), at(7, put("t", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#stale([[I)V", "AMBIGUOUS_PATH@7");
    }

    @Test
    void aPathBesideTheSlotIsKept() {
        // int[] t = m[0]; m[1] = new int[2]; t[0] = 1;  the constants 0 and 1 are two slots
        Checked c = T.check(m("beside").p("m", "[[I").local("t", "[I").local("g", "[I")
                .body(get("t", "m", n(0)), newArr("g", "[I", n(2)), putRow("m", n(1), "g"), put("t", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#beside([[I)V", List.of("m"), List.of("m"));
    }

    @Test
    void aPathThatIsDeadWhenTheStoreRunsIsNoReport() {
        Checked c = T.check(m("dead").p("m", "[[I").local("t", "[I").local("g", "[I")
                .body(get("t", "m", n(0)), newArr("g", "[I", n(2)), putRow("m", n(0), "g"), retVoid()));
        T.assertAccepted(c, "p.A#dead([[I)V");
    }

    @Test
    void aVariableSlotMayBeTheConstantSlot() {
        // t = m[0]; m[i] = new int[2]; t[0] = 1;  i may be 0
        Checked c = T.check(m("varSlot").p("m", "[[I").p("i", "I").local("t", "[I").local("g", "[I")
                .body(get("t", "m", n(0)), newArr("g", "[I", n(2)), putRow("m", v("i"), "g"), at(8, put("t", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#varSlot([[II)V", "AMBIGUOUS_PATH@8");
    }

    @Test
    void aVariablePathMayBeTheConstantSlot() {
        // t = m[i]; m[0] = new int[2]; t[0] = 1;
        Checked c = T.check(m("varPath").p("m", "[[I").p("i", "I").local("t", "[I").local("g", "[I")
                .body(get("t", "m", v("i")), newArr("g", "[I", n(2)), putRow("m", n(0), "g"), at(8, put("t", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#varPath([[II)V", "AMBIGUOUS_PATH@8");
    }

    @Test
    void theSameVariableIsTheSameSlot() {
        // t = m[i]; m[i] = new int[2]; t[0] = 1;
        Checked c = T.check(m("sameVar").p("m", "[[I").p("i", "I").local("t", "[I").local("g", "[I")
                .body(get("t", "m", v("i")), newArr("g", "[I", n(2)), putRow("m", v("i"), "g"), at(8, put("t", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#sameVar([[II)V", "AMBIGUOUS_PATH@8");
    }

    @Test
    void aPathBelowTheSlotIsEnded() {
        // t = z[0]; u = t[1]; z[0] = new int[2][2]; u[0] = 1;  the path of u goes through the slot (P(0), 0)
        Checked c = T.check(m("below").p("z", "[[[I").local("t", "[[I").local("u", "[I").local("g", "[[I")
                .body(get("t", "z", n(0)), get("u", "t", n(1)), T.newArrN("g", "[[I", n(2), n(2)), putRow("z", n(0), "g"), at(9, put("u", n(0), n(1))),
                        retVoid()));
        assertRejected(c, "p.A#below([[[I)V", "AMBIGUOUS_PATH@9");
    }

    @Test
    void aPathAboveTheSlotIsKept() {
        // t = z[0]; t[1] = new int[2]; (the slot (P(0), 0, 1)) ; t[0] = ...  t ends at (P(0), 0), above the slot: still valid
        Checked c = T.check(m("above").p("z", "[[[I").local("t", "[[I").local("g", "[I")
                .body(get("t", "z", n(0)), newArr("g", "[I", n(2)), putRow("t", n(1), "g"), get("g", "t", n(0)), retVoid()));
        T.assertAccepted(c, "p.A#above([[[I)V");
    }

    @Test
    void aSlotOfAnotherRootCoversNothing() {
        // t = m[0]; n[0] = new int[2]; t[0] = 1;
        Checked c = T.check(m("otherRoot").p("m", "[[I").p("n", "[[I").local("t", "[I").local("g", "[I")
                .body(get("t", "m", n(0)), newArr("g", "[I", n(2)), putRow("n", n(0), "g"), put("t", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#otherRoot([[I[[I)V", List.of("m", "n"), List.of("m", "n"));
    }

    @Test
    void aScalarWriteEndsNoPath() {
        // t = m[i]; u = m[i]; u[0] = 5; t[0] = 1;
        Checked c = T.check(m("scalarWrite").p("m", "[[I").p("i", "I").local("t", "[I").local("u", "[I")
                .body(get("t", "m", v("i")), get("u", "m", v("i")), put("u", n(0), n(5)), put("t", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#scalarWrite([[II)V", List.of("m"), List.of("m"));
    }

    @Test
    void theParametersOwnBindingIsNeverCovered() {
        // m[0] = new int[2]; m[1] = m[1]...  the binding of the parameter m itself is its root
        Checked c = T.check(m("ownBinding").p("m", "[[I").local("g", "[I").local("h", "[I")
                .body(newArr("g", "[I", n(2)), putRow("m", n(0), "g"), newArr("h", "[I", n(2)), putRow("m", n(1), "h"), retVoid()));
        assertSummary(c, "p.A#ownBinding([[I)V", List.of("m"), List.of("m"));
    }

    @Test
    void aPathEndedInOneArmIsEndedAfterTheJoin() {
        // t = m[i]; if (c) { i++; } t[0] = 1;  the path is stale on one path that reaches the store
        Checked c = T.check(m("oneArm").p("m", "[[I").p("i", "I").p("c", "I").local("t", "[I")
                .body(get("t", "m", v("i")), iff(T.ne(v("c"), n(0)), List.of(set("i", add(v("i"), n(1))))), at(7, put("t", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#oneArm([[III)V", "AMBIGUOUS_PATH@7");
    }

    @Test
    void aMoveInOneArmEndsThePathAfterTheJoin() {
        // t = m[0]; if (c) { m[0] = new int[2]; } t[0] = 1;
        Checked c = T.check(m("moveArm").p("m", "[[I").p("c", "I").local("t", "[I").local("g", "[I")
                .body(get("t", "m", n(0)), iff(T.ne(v("c"), n(0)), T.seq(newArr("g", "[I", n(2)), putRow("m", n(0), "g"))), at(8, put("t", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#moveArm([[II)V", "AMBIGUOUS_PATH@8");
    }

    // ---- event 1: an assignment to a local that the path reads ---------------------------------------------------------------------

    @Test
    void anIndexAssignedAfterTheReadEndsThePath() {
        // int[] t = m[i]; i++; t[0] = 1;
        Checked c = T.check(m("idx").p("m", "[[I").p("i", "I").local("t", "[I")
                .body(get("t", "m", v("i")), set("i", add(v("i"), n(1))), at(6, put("t", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#idx([[II)V", "AMBIGUOUS_PATH@6");
    }

    @Test
    void theEndOfAPathReachesTheCopies() {
        // t = m[i]; u = t; i = 0; u[0] = 1;
        Checked c = T.check(m("copies").p("m", "[[I").p("i", "I").local("t", "[I").local("u", "[I")
                .body(get("t", "m", v("i")), T.copy("u", "t"), set("i", n(0)), at(7, put("u", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#copies([[II)V", "AMBIGUOUS_PATH@7");
    }

    @Test
    void anIndexAssignedBeforeTheReadIsFine() {
        // i++; t = m[i]; t[0] = 1;
        Checked c = T.check(m("before").p("m", "[[I").p("i", "I").local("t", "[I")
                .body(set("i", add(v("i"), n(1))), get("t", "m", v("i")), put("t", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#before([[II)V", List.of("m"), List.of("m"));
    }

    @Test
    void anAssignmentToAnotherLocalEndsNothing() {
        Checked c = T.check(m("other").p("m", "[[I").p("i", "I").p("j", "I").local("t", "[I")
                .body(get("t", "m", v("i")), set("j", add(v("j"), n(1))), put("t", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#other([[III)V", List.of("m"), List.of("m"));
    }

    @Test
    void aLocalThatReadsItselfInItsOwnIndexIsStaleAtOnce() {
        // t = m[t.length & 1]... with t a row of m: the path of the new t reads t, which the assignment has just changed
        Checked c = T.check(m("selfIndex").p("m", "[[I").local("t", "[I")
                .body(get("t", "m", n(0)), nonnull("t"), T.get("t", "m", and(len("t"), n(1))), at(8, put("t", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#selfIndex([[I)V", "AMBIGUOUS_PATH@8");
    }

    @Test
    void anAssignmentThroughACallEndsThePathToo() {
        Checked c = T.check(m("callAssign").p("m", "[[I").p("i", "I").local("t", "[I")
                .body(get("t", "m", v("i")), T.setCall("i", "p.A#id(I)I", v("i")), at(6, put("t", n(0), n(1))), retVoid()),
                m("id").p("x", "I").ret("I").body(ret(v("x"))));
        assertRejected(c, "p.A#callAssign([[II)V", "AMBIGUOUS_PATH@6");
    }

    // ---- the length of an array in an index (example 9) -----------------------------------------------------------------------------

    @Test
    void theLengthOfTheParametersOwnArrayIsAllowedInAnIndex() {
        // m[m.length - 1][0] = x
        Checked c = T.check(m("last").p("m", "[[I").p("x", "I").local("t1", "[I")
                .body(get("t1", "m", sub(len("m"), n(1))), put("t1", n(0), v("x")), retVoid()));
        assertSummary(c, "p.A#last([[II)V", List.of("m"), List.of("m"));
    }

    @Test
    void theLengthOfARowInAnIndexMakesThePathStaleFromTheStart() {
        // int[] t = m[0]; int[] u = n[t.length & 1]; u[0] = 1;
        Checked c = T.check(m("lenRow").p("m", "[[I").p("n", "[[I").local("t", "[I").local("u", "[I")
                .body(get("t", "m", n(0)), nonnull("t"), get("u", "n", and(len("t"), n(1))), at(7, put("u", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#lenRow([[I[[I)V", "AMBIGUOUS_PATH@7");
    }

    @Test
    void theLengthOfTheArrayThatMovesInTheSlotIndex() {
        // int[] t = new int[2]; m[t.length & 1] = t; t[0] = 1;
        Checked c = T.check(m("moveSlotLen").p("m", "[[I").local("t", "[I")
                .body(newArr("t", "[I", n(2)), nonnull("t"), putRow("m", and(len("t"), n(1)), "t"), at(8, put("t", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#moveSlotLen([[I)V", "AMBIGUOUS_PATH@8");
    }

    @Test
    void aParameterAssignedAfterItsLengthWasReadEndsThePath() {
        // int[] t = m[a.length & 1]; a = b; t[0] = 1;
        Checked c = T.check(m("lenReassigned").p("m", "[[I").p("a", "[I").p("b", "[I").local("t", "[I")
                .body(nonnull("a"), get("t", "m", and(len("a"), n(1))), copy("a", "b"), at(6, put("t", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#lenReassigned([[I[I[I)V", "AMBIGUOUS_PATH@6");
    }

    @Test
    void theLengthOfARowOnTheRightOfAnIndexIsStaleToo() {
        // int[] t = m[0]; int[] u = n[0 + t.length]; u[0] = 1;
        Checked c = T.check(m("lenRowRight").p("m", "[[I").p("n", "[[I").local("t", "[I").local("u", "[I")
                .body(get("t", "m", n(0)), nonnull("t"), get("u", "n", add(n(0), len("t"))), at(7, put("u", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#lenRowRight([[I[[I)V", "AMBIGUOUS_PATH@7");
    }

    @Test
    void theLengthOfAParameterReadInTwoArmsIsOnePathAtTheJoin() {
        // x = a; if (c & 1 == 0) { t = m[x.length & 1]; } else { x = b; t = m[x.length & 1]; } t[0] = 7;
        Checked c = T.check(twoParams(false));
        assertSummary(c, "p.A#twoParams([[I[I[II)V", List.of("m", "a", "b"), List.of("m"));
    }

    @Test
    void theLengthOfAnArrayThatIsTwoPathsIsUsedAfterTheJoin() {
        Checked c = T.check(twoParams(true));
        assertRejected(c, "p.A#usedAfter([[I[I[II)I", "AMBIGUOUS_PATH@10");
    }

    private static T.M twoParams(boolean usedAfter) {
        T.M mm = m(usedAfter ? "usedAfter" : "twoParams").p("m", "[[I").p("a", "[I").p("b", "[I").p("c", "I").local("x", "[I").local("t", "[I");
        Object tail = usedAfter ? List.of(at(10, nonnull("x"), ret(len("x")))) : List.of(retVoid());
        mm = usedAfter ? mm.ret("I") : mm;
        return mm.body(copy("x", "a"),
                iff(eq(and(v("c"), n(1)), n(0)),
                        T.seq(nonnull("x"), get("t", "m", and(len("x"), n(1)))),
                        T.seq(copy("x", "b"), nonnull("x"), get("t", "m", and(len("x"), n(1))))),
                put("t", n(0), n(7)), tail);
    }
}
