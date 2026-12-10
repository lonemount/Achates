package achates.own;

import static achates.own.T.assertRejected;
import static achates.own.T.at;
import static achates.own.T.callStmt;
import static achates.own.T.get;
import static achates.own.T.iff;
import static achates.own.T.isNull;
import static achates.own.T.m;
import static achates.own.T.n;
import static achates.own.T.newArr;
import static achates.own.T.nonnull;
import static achates.own.T.put;
import static achates.own.T.putRow;
import static achates.own.T.ret;
import static achates.own.T.retVoid;
import static achates.own.T.set;
import static achates.own.T.setCall;
import static achates.own.T.setNull;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertEquals;

import achates.ir.Ir;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Rule {@code callee-models} and the closure of docs/ownership.md section 8, "Callees" (example 8 of section 11): the accepted methods are the largest
 * subset {@code S*} of {@code S}, the methods with no reason of their own, such that every callee of each member is in {@code S*}; a method of
 * {@code S} that is not in {@code S*} is rejected with {@code UNKNOWN_EXTERNAL:<callee id>} at the line of each call whose callee is not in {@code S*}.
 */
@Tag("fast")
class CalleeTest {
    private static final String C = "p.C";

    private static T.M f() {
        // A null-row store keeps this helper rejected under KN4; its former guarded maybe-null read is now accepted.
        return T.M.of(C, "f").p("n", "I").ret("I").local("t", "[I").local("x", "I").local("grid", "[[I")
                .body(T.newArrN("grid", "[[I", n(1), n(1)), T.putNull("grid", n(0), "[I"), setNull("t", "[I"), iff(T.cmp(Ir.CmpOp.icmpgt, v("n"), n(0)), newArr("t", "[I", v("n"))), iff(isNull("t"), List.of(ret(n(0)))),
                        get("x", "t", n(0)), ret(v("x")));
    }

    private static T.M h() {
        return T.M.of(C, "h").p("n", "I").ret("I").body(ret(v("n")));
    }

    @Test
    void aGuardedMaybeNullCalleeAndItsCallerAreAccepted() {
        T.M guarded = T.M.of(C, "guarded").p("n", "I").ret("I").local("t", "[I").local("x", "I")
                .body(setNull("t", "[I"), iff(T.cmp(Ir.CmpOp.icmpgt, v("n"), n(0)), newArr("t", "[I", v("n"))),
                        iff(isNull("t"), List.of(ret(n(0)))), get("x", "t", n(0)), ret(v("x")));
        T.M caller = T.M.of(C, "caller").p("n", "I").ret("I").local("x", "I")
                .body(setCall("x", guarded.id(), v("n")), ret(v("x")));
        Checked c = T.check(guarded, caller);
        T.assertAccepted(c, guarded.id());
        T.assertAccepted(c, caller.id());
        assertEquals(List.of(guarded.id()), T.accepted(c, caller.id()).callees());
    }

    @Test
    void aCallerOfARejectedMethodIsRejectedAtTheCall() {
        // g(n) { return f(n) + 1; }
        Checked c = T.check(f(), T.M.of(C, "g").p("n", "I").ret("I").local("x", "I")
                .body(at(11, setCall("x", "p.C#f(I)I", v("n"))), ret(T.add(v("x"), n(1)))));
        assertRejected(c, "p.C#f(I)I", "NULL_ELEMENTS");
        assertRejected(c, "p.C#g(I)I", "UNKNOWN_EXTERNAL:p.C#f(I)I@11");
    }

    @Test
    void theRejectionPassesToTheCallersOfTheCaller() {
        Checked c = T.check(f(),
                T.M.of(C, "g").p("n", "I").ret("I").local("x", "I").body(at(11, setCall("x", "p.C#f(I)I", v("n"))), ret(v("x"))),
                T.M.of(C, "k").p("n", "I").ret("I").local("x", "I").body(at(12, setCall("x", "p.C#g(I)I", v("n"))), ret(v("x"))));
        assertRejected(c, "p.C#k(I)I", "UNKNOWN_EXTERNAL:p.C#g(I)I@12");
    }

    @Test
    void methodsThatCallEachOtherAreBothAccepted() {
        // ev(n) = n == 0 ? 1 : od(n - 1); od(n) = n == 0 ? 0 : ev(n - 1)
        Checked c = T.check(
                T.M.of(C, "ev").p("n", "I").ret("I").local("x", "I")
                        .body(iff(T.eq(v("n"), n(0)), List.of(ret(n(1)))), setCall("x", "p.C#od(I)I", T.sub(v("n"), n(1))), ret(v("x"))),
                T.M.of(C, "od").p("n", "I").ret("I").local("x", "I")
                        .body(iff(T.eq(v("n"), n(0)), List.of(ret(n(0)))), setCall("x", "p.C#ev(I)I", T.sub(v("n"), n(1))), ret(v("x"))));
        assertEquals(List.of("p.C#od(I)I"), T.accepted(c, "p.C#ev(I)I").callees());
        assertEquals(List.of("p.C#ev(I)I"), T.accepted(c, "p.C#od(I)I").callees());
    }

    @Test
    void aRecursiveCallListsTheMethodItself() {
        Checked c = T.check(T.M.of(C, "rec").p("n", "I").ret("I").local("x", "I")
                .body(iff(T.eq(v("n"), n(0)), List.of(ret(n(0)))), setCall("x", "p.C#rec(I)I", T.sub(v("n"), n(1))), ret(v("x"))));
        assertEquals(List.of("p.C#rec(I)I"), T.accepted(c, "p.C#rec(I)I").callees());
    }

    @Test
    void aCycleWithOneMemberOutsideSIsOutOfSStar() {
        // ev calls od, od calls ev and f (f is rejected): od has no reason of its own, so od and ev are both out
        Checked c = T.check(f(),
                T.M.of(C, "ev").p("n", "I").ret("I").local("x", "I").body(at(5, setCall("x", "p.C#od(I)I", v("n"))), ret(v("x"))),
                T.M.of(C, "od").p("n", "I").ret("I").local("x", "I").local("y", "I")
                        .body(setCall("x", "p.C#ev(I)I", v("n")), at(8, setCall("y", "p.C#f(I)I", v("n"))), ret(T.add(v("x"), v("y")))));
        // od's call of ev is a call whose callee is not in S* either: the reason has no line (the call has none)
        assertRejected(c, "p.C#od(I)I", "UNKNOWN_EXTERNAL:p.C#ev(I)I", "UNKNOWN_EXTERNAL:p.C#f(I)I@8");
        assertRejected(c, "p.C#ev(I)I", "UNKNOWN_EXTERNAL:p.C#od(I)I@5");
    }

    @Test
    void aMethodWithAReasonOfItsOwnAddsNoCalleeReason() {
        // m(a, b, m): m[0] = b (ALIAS_STORE) and calls f: the reason is its own alone
        Checked c = T.check(f(), T.M.of(C, "ownAndDead").p("m", "[[I").p("b", "[I").p("n", "I").ret("I").local("x", "I")
                .body(at(4, putRow("m", n(0), "b")), at(5, setCall("x", "p.C#f(I)I", v("n"))), ret(v("x"))));
        assertRejected(c, "p.C#ownAndDead([[I[II)I", "ALIAS_STORE@4");
    }

    @Test
    void twoRejectedCalleesOnOneLineAreTwoReasons() {
        Checked c = T.check(f(), T.M.of(C, "f2").p("n", "I").ret("I").local("t", "[I").local("x", "I").local("grid", "[[I")
                        .body(T.newArrN("grid", "[[I", n(1), n(1)), T.putNull("grid", n(0), "[I"), setNull("t", "[I"), iff(T.cmp(Ir.CmpOp.icmpgt, v("n"), n(0)), newArr("t", "[I", v("n"))), iff(isNull("t"), List.of(ret(n(0)))),
                                get("x", "t", n(0)), ret(v("x"))),
                T.M.of(C, "two").p("n", "I").ret("I").local("x", "I").local("y", "I")
                        .body(at(9, setCall("x", "p.C#f(I)I", v("n")), setCall("y", "p.C#f2(I)I", v("n"))), ret(T.add(v("x"), v("y")))));
        assertRejected(c, "p.C#two(I)I", "UNKNOWN_EXTERNAL:p.C#f(I)I@9", "UNKNOWN_EXTERNAL:p.C#f2(I)I@9");
    }

    @Test
    void aCallAfterACertainThrowIsACalleeAll() {
        // int[] r = null; int v = r[0]; return f(n) + v;   afterNpe: the call is in the state ⊥ and is a callee all the same
        Checked c = T.check(f(), h(), T.M.of(C, "afterNpe").p("n", "I").ret("I").local("r", "[I").local("x", "I").local("y", "I")
                        .body(setNull("r", "[I"), get("x", "r", n(0)), at(7, setCall("y", "p.C#f(I)I", v("n"))), ret(T.add(v("x"), v("y")))),
                T.M.of(C, "afterNpeGood").p("n", "I").ret("I").local("r", "[I").local("x", "I").local("y", "I")
                        .body(setNull("r", "[I"), get("x", "r", n(0)), at(7, setCall("y", "p.C#h(I)I", v("n"))), ret(T.add(v("x"), v("y")))));
        assertRejected(c, "p.C#afterNpe(I)I", "UNKNOWN_EXTERNAL:p.C#f(I)I@7");
        assertEquals(List.of("p.C#h(I)I"), T.accepted(c, "p.C#afterNpeGood(I)I").callees());
    }

    @Test
    void aCallInTheDeadArmOfANullTestIsACalleeToo() {
        // if (a == null) { return f(n); } return a[0];
        Checked c = T.check(f(), T.M.of(C, "dead").p("a", "[I").p("n", "I").ret("I").local("x", "I").local("y", "I")
                .body(iff(isNull("a"), T.seq(at(6, setCall("y", "p.C#f(I)I", v("n"))), ret(v("y")))), get("x", "a", n(0)), ret(v("x"))));
        assertRejected(c, "p.C#dead([II)I", "UNKNOWN_EXTERNAL:p.C#f(I)I@6");
    }

    @Test
    void aCallInTheArmOfANullTestOnNullIsACallee() {
        Checked c = T.check(f(), h(), T.M.of(C, "nullArmCall").p("n", "I").ret("I").local("r", "[I").local("y", "I")
                        .body(setNull("r", "[I"), iff(T.notNull("r"), T.seq(at(6, setCall("y", "p.C#f(I)I", v("n"))), ret(v("y")))), ret(n(0))),
                T.M.of(C, "nullArmGood").p("n", "I").ret("I").local("r", "[I").local("y", "I")
                        .body(setNull("r", "[I"), iff(T.notNull("r"), T.seq(setCall("y", "p.C#h(I)I", v("n")), ret(v("y")))), ret(n(0))));
        assertRejected(c, "p.C#nullArmCall(I)I", "UNKNOWN_EXTERNAL:p.C#f(I)I@6");
        assertEquals(List.of("p.C#h(I)I"), T.accepted(c, "p.C#nullArmGood(I)I").callees());
    }

    @Test
    void calleesAreSortedByTheBytesOfTheirIdsAndListedOnce() {
        Checked c = T.check(
                T.M.of(C, "z").p("n", "I").ret("I").body(ret(v("n"))),
                T.M.of(C, "a").p("n", "I").ret("I").body(ret(v("n"))),
                T.M.of(C, "B").p("n", "I").ret("I").body(ret(v("n"))),
                T.M.of(C, "main").p("n", "I").ret("I").local("x", "I")
                        .body(setCall("x", "p.C#z(I)I", v("n")), setCall("x", "p.C#a(I)I", v("x")), setCall("x", "p.C#z(I)I", v("x")),
                                setCall("x", "p.C#B(I)I", v("x")), callStmt("p.C#a(I)I", v("x")), ret(v("x"))));
        assertEquals(List.of("p.C#B(I)I", "p.C#a(I)I", "p.C#z(I)I"), T.accepted(c, "p.C#main(I)I").callees());
    }

    @Test
    void aCallInAnOutlineIsACallee() {
        Checked c = T.check(f(), T.M.of(C, "outl").p("n", "I").ret("I").local("x", "I")
                .body(T.outlined(0), ret(v("x"))).outline(0, at(9, setCall("x", "p.C#f(I)I", v("n")))));
        assertRejected(c, "p.C#outl(I)I", "UNKNOWN_EXTERNAL:p.C#f(I)I@9");
    }

    @Test
    void aCallStatementAsWellAsAnAssignedCallCounts() {
        Checked c = T.check(f(), T.M.of(C, "stmt").p("n", "I").ret("I").body(at(3, callStmt("p.C#f(I)I", v("n"))), ret(n(0))));
        assertRejected(c, "p.C#stmt(I)I", "UNKNOWN_EXTERNAL:p.C#f(I)I@3");
    }

    @Test
    void aWriteOfAnArrayDoesNotMakeACallee() {
        // the closure reads the calls of the IR only
        Checked c = T.check(m("noCall").p("a", "[I").body(nonnull("a"), put("a", n(0), n(1)), retVoid()), h2());
        assertEquals(List.of(), T.accepted(c, "p.A#noCall([I)V").callees());
    }

    private static T.M h2() {
        return m("unrelated").p("x", "I").ret("I").local("y", "I").body(set("y", v("x")), ret(v("y")));
    }
}
