package achates.own;

import static achates.own.T.assertRejected;
import static achates.own.T.assertSummary;
import static achates.own.T.at;
import static achates.own.T.copy;
import static achates.own.T.get;
import static achates.own.T.iff;
import static achates.own.T.isNull;
import static achates.own.T.m;
import static achates.own.T.n;
import static achates.own.T.ne;
import static achates.own.T.newArr;
import static achates.own.T.newArrN;
import static achates.own.T.nonnull;
import static achates.own.T.notNull;
import static achates.own.T.nul;
import static achates.own.T.put;
import static achates.own.T.putNull;
import static achates.own.T.putRow;
import static achates.own.T.ret;
import static achates.own.T.retRef;
import static achates.own.T.retVoid;
import static achates.own.T.setNull;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertEquals;

import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Rules {@code null-elements} and {@code nonnull-params} (docs/ownership.md section 6; examples 6 and 7 of section 11), and the effect of a null on the
 * flow: {@code Null}, the maybe-null binding, the state after a certain {@code NullPointerException} and the arms of a null test.
 */
@Tag("fast")
class NullTest {
    // ---- null-elements ---------------------------------------------------------------------------------------------------------

    @Test
    void aMaybeNullReferenceIsReturned() {
        // int[] r = null; if (n > 0) r = new int[n]; return r;
        Checked c = T.check(m("mk").p("n", "I").ret("[I").local("r", "[I")
                .body(setNull("r", "[I"), iff(T.cmp(achates.ir.Ir.CmpOp.icmpgt, v("n"), n(0)), newArr("r", "[I", v("n"))), at(6, retRef("r"))));
        assertRejected(c, "p.A#mk(I)[I", "NULL_ELEMENTS@6");
    }

    @Test
    void aNullIsStoredIntoARow() {
        Checked c = T.check(m("clear").p("m", "[[I").body(at(4, putNull("m", n(0), "[I")), retVoid()));
        assertRejected(c, "p.A#clear([[I)V", "NULL_ELEMENTS@4");
    }

    @Test
    void aLocalThatHoldsNullIsStoredIntoARow() {
        Checked c = T.check(m("clearVia").p("m", "[[I").local("t", "[I").body(setNull("t", "[I"), at(5, putRow("m", n(0), "t")), retVoid()));
        assertRejected(c, "p.A#clearVia([[I)V", "NULL_ELEMENTS@5");
    }

    @Test
    void aNullIsReturned() {
        Checked c = T.check(m("retNull").ret("[I").body(at(3, ret(nul("[I")))));
        assertRejected(c, "p.A#retNull()[I", "NULL_ELEMENTS@3");
    }

    @Test
    void aLocalThatHoldsNullIsReturned() {
        Checked c = T.check(m("retNullLocal").ret("[I").local("t", "[I").body(setNull("t", "[I"), at(4, retRef("t"))));
        assertRejected(c, "p.A#retNullLocal()[I", "NULL_ELEMENTS@4");
    }

    @Test
    void aMaybeNullReferenceIsStored() {
        // t = c ? new int[1] : null; m[0] = t;
        Checked c = T.check(m("maybeStored").p("m", "[[I").p("c", "I").local("t", "[I")
                .body(iff(ne(v("c"), n(0)), newArr("t", "[I", n(1)), List.of(T.setNull("t", "[I"))), at(7, putRow("m", n(0), "t")), retVoid()));
        assertRejected(c, "p.A#maybeStored([[II)V", "NULL_ELEMENTS@7");
    }

    @Test
    void aMaybeNullReferenceIsTested() {
        // int[] t = null; if (n > 0) t = new int[n]; return t == null ? 0 : t[0];   (example 8's f)
        Checked c = T.check(m("f").p("n", "I").ret("I").local("t", "[I").local("x", "I")
                .body(setNull("t", "[I"), iff(T.cmp(achates.ir.Ir.CmpOp.icmpgt, v("n"), n(0)), newArr("t", "[I", v("n"))),
                        at(6, iff(isNull("t"), List.of(ret(n(0))))), at(7, get("x", "t", n(0))), ret(v("x"))));
        // KN4: the null arm returns; the non-null arm refines the copy group.
        assertSummary(c, "p.A#f(I)I", List.of(), List.of());
    }

    @Test
    void aMaybeNullReferenceIsReadThrough() {
        // t = c ? a : null; return t[0];   (example 7's may)
        Checked c = T.check(m("may").p("a", "[I").p("c", "I").ret("I").local("t", "[I").local("x", "I")
                .body(iff(ne(v("c"), n(0)), List.of(copy("t", "a")), List.of(setNull("t", "[I"))), at(7, get("x", "t", n(0))), ret(v("x"))));
        // T.get emits check.nonnull, which refines M before the read (or throws).
        assertSummary(c, "p.A#may([II)I", List.of("a"), List.of());
    }

    @Test
    void aMaybeNullReferenceWithTwoPathsIsBothReported() {
        // t = c ? a : (d ? b : null);  two paths, and null: both codes
        Checked c = T.check(m("both").p("a", "[I").p("b", "[I").p("c", "I").p("d", "I").ret("I").local("t", "[I").local("x", "I")
                .body(iff(ne(v("c"), n(0)), List.of(copy("t", "a")), List.of(iff(ne(v("d"), n(0)), List.of(copy("t", "b")), List.of(setNull("t", "[I"))))),
                        at(8, get("x", "t", n(0))), ret(v("x"))));
        assertRejected(c, "p.A#both([I[III)I", "AMBIGUOUS_PATH@8", "NULL_ELEMENTS@8");
    }

    @Test
    void everyRowOfAFreshMultiArrayIsNonNull() {
        // new int[n][m]
        Checked c = T.check(m("full").p("n", "I").p("k", "I").ret("[[I").local("g", "[[I").body(newArrN("g", "[[I", v("n"), v("k")), retRef("g")));
        assertSummary(c, "p.A#full(II)[[I", List.of(), List.of());
    }

    @Test
    void theLiftersNullElementsIsCopiedAsItIs() {
        // static int[][] g(int n) { return new int[n][]; }: the lifter refuses it
        Checked c = T.check(T.doc(T.refused("p.A#g(I)[[I", T.reason("NULL_ELEMENTS", null, 7, 3))));
        assertEquals(List.of("NULL_ELEMENTS#7@3"), T.reasons(c, "p.A#g(I)[[I"));
    }

    // ---- nonnull-params and the null tests ----------------------------------------------------------------------------------------

    @Test
    void aParameterIsUsedWithNoNullTest() {
        Checked c = T.check(m("first").p("a", "[I").ret("I").local("x", "I").body(get("x", "a", n(0)), ret(v("x"))));
        T.assertAccepted(c, "p.A#first([I)I");
        assertEquals(List.of("nonnull(a)", "unshared(a)", "clinit_ok", "no_stack_overflow", "no_oom"), T.accepted(c, "p.A#first([I)I").assumes());
    }

    @Test
    void aParameterIsTestedAgainstNull() {
        // if (a == null) return 0; return a[0];
        Checked c = T.check(m("nt").p("a", "[I").ret("I").local("x", "I")
                .body(iff(isNull("a"), List.of(ret(n(0)))), get("x", "a", n(0)), ret(v("x"))));
        assertSummary(c, "p.A#nt([I)I", List.of("a"), List.of());
    }

    @Test
    void aNotNullTestOfAParameter() {
        Checked c = T.check(m("nn").p("a", "[I").ret("I").local("x", "I")
                .body(iff(notNull("a"), T.seq(get("x", "a", n(0)), ret(v("x")))), ret(n(0))));
        assertSummary(c, "p.A#nn([I)I", List.of("a"), List.of());
    }

    @Test
    void theDeadArmOfANullTestOnAParameterIsAnalysedAsItStands() {
        // if (a == null) a = new int[1]; a[0] = 1;  the arm runs in no execution under A, but it is analysed: two paths at the join
        Checked c = T.check(m("defensive").p("a", "[I").local("g", "[I")
                .body(iff(isNull("a"), T.seq(newArr("a", "[I", n(1)))), at(5, put("a", n(0), n(1))), retVoid()));
        assertRejected(c, "p.A#defensive([I)V", "AMBIGUOUS_PATH@5");
    }

    @Test
    void anAliasStoreInTheDeadArmIsStillReported() {
        // if (a == null) { m[0] = b; }
        Checked c = T.check(m("deadAlias").p("a", "[I").p("m", "[[I").p("b", "[I")
                .body(iff(isNull("a"), at(6, putRow("m", n(0), "b"))), retVoid()));
        assertRejected(c, "p.A#deadAlias([I[[I[I)V", "ALIAS_STORE@6");
    }

    @Test
    void aWriteInTheDeadArmIsAWrite() {
        Checked c = T.check(m("deadWrite").p("a", "[I").p("b", "[I").body(iff(isNull("a"), put("b", n(0), n(1))), retVoid()));
        assertSummary(c, "p.A#deadWrite([I[I)V", List.of("b"), List.of("b"));
    }

    // ---- Null, and the state after a certain NullPointerException --------------------------------------------------------------------

    @Test
    void aCheckOfNullEndsTheStateAndWhatFollowsIsNotJudged() {
        // int[] r = null; r[0]... : the nonnull ends the path; the alias store, the write and the return after it are in no execution
        Checked c = T.check(m("afterNpe").p("m", "[[I").p("b", "[I").p("a", "[I").ret("[I").local("r", "[I")
                .body(setNull("r", "[I"), nonnull("r"), putRow("m", n(0), "b"), put("a", n(0), n(1)), retRef("b")));
        assertSummary(c, "p.A#afterNpe([[I[I[I)[I", List.of(), List.of());
    }

    @Test
    void theArmOfATestOnNullInWhichTheArgumentIsNotNullIsUnreachable() {
        // r = null; if (r == null) { /* analysed */ m[0] = b; } else { /* not */ m[1] = b; }
        Checked c = T.check(m("nullArm").p("m", "[[I").p("b", "[I").local("r", "[I")
                .body(setNull("r", "[I"), iff(isNull("r"), at(6, putRow("m", n(0), "b")), at(7, putRow("m", n(1), "b"))), retVoid()));
        assertRejected(c, "p.A#nullArm([[I[I)V", "ALIAS_STORE@6");
    }

    @Test
    void theOtherArmOfANotNullTest() {
        Checked c = T.check(m("notNullArm").p("m", "[[I").p("b", "[I").local("r", "[I")
                .body(setNull("r", "[I"), iff(notNull("r"), at(6, putRow("m", n(0), "b")), at(7, putRow("m", n(1), "b"))), retVoid()));
        assertRejected(c, "p.A#notNullArm([[I[I)V", "ALIAS_STORE@7");
    }

    @Test
    void aTestOnTheConstantNull() {
        Checked c = T.check(m("constArm").p("m", "[[I").p("b", "[I")
                .body(iff(T.nullIsNull("[I"), at(5, putRow("m", n(0), "b")), at(6, putRow("m", n(1), "b"))), retVoid()));
        assertRejected(c, "p.A#constArm([[I[I)V", "ALIAS_STORE@5");
        Checked d = T.check(m("constArm2").p("m", "[[I").p("b", "[I")
                .body(iff(T.nullIsNotNull("[I"), at(5, putRow("m", n(0), "b")), at(6, putRow("m", n(1), "b"))), retVoid()));
        assertRejected(d, "p.A#constArm2([[I[I)V", "ALIAS_STORE@6");
    }

    @Test
    void aNullStoredAndReturnedAfterACertainThrowIsAccepted() {
        Checked c = T.check(m("deadNull").p("m", "[[I").ret("[I").local("r", "[I")
                .body(setNull("r", "[I"), nonnull("r"), putNull("m", n(0), "[I"), ret(nul("[I"))));
        T.assertAccepted(c, "p.A#deadNull([[I)[I");
    }

    @Test
    void aCheckOfARefIsKeptAndChangesNothing() {
        Checked c = T.check(m("keep").p("a", "[I").body(nonnull("a"), put("a", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#keep([I)V", List.of("a"), List.of("a"));
    }

    @Test
    void aParameterAssignedNullIsNullAfterwards() {
        // a = null; a[0] = 1:  the parameter's root is never Null, the local is
        Checked c = T.check(m("nulled").p("a", "[I").body(setNull("a", "[I"), nonnull("a"), put("a", n(0), n(1)), retVoid()));
        assertSummary(c, "p.A#nulled([I)V", List.of(), List.of());
    }
}
