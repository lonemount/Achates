package achates.own;

import static achates.own.T.*;
import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Dispatch, closure of closed_world, class flow at calls, and lifter-established narrow arguments. */
@Tag("fast")
class DispatchCallsTest {
    private static T.M getBox() {
        return inst("p.Box", "get").ret("I").local("x", "I").body(getF("x", "this", "p.Box", "x"), ret(v("x")));
    }

    @Test
    void chaAndExactCallsHaveTheSameEffectsAndOnlyChaNeedsClosedWorld() {
        T.M get = getBox();
        T.M cha = g("cha").p("b", Cls.BOX_T).ret("I").local("x", "I")
                .body(nonnull("b"), setInstanceCall("x", get.id(), Ir.Dispatch.cha, v("b")), ret(v("x")));
        T.M exact = g("exact").p("b", Cls.BOX_T).ret("I").local("x", "I")
                .body(nonnull("b"), setInstanceCall("x", get.id(), Ir.Dispatch.exact, v("b")), ret(v("x")));
        Checked c = check(Cls.ALL, get, cha, exact);
        assertEquals(List.of("b"), accepted(c, cha.id()).reads());
        assertEquals(List.of("b"), accepted(c, exact.id()).reads());
        assertEquals(List.of("nonnull(b)", "unshared(b)", "clinit_ok", "closed_world", "no_stack_overflow", "no_oom"), accepted(c, cha.id()).assumes());
        assertFalse(accepted(c, exact.id()).assumes().contains("closed_world"));
        assertFalse(accepted(c, get.id()).assumes().contains("closed_world"));
    }

    @Test
    void closedWorldPropagatesThroughStaticChainsAndRecursiveComponents() {
        T.M get = getBox();
        T.M a = g("a").p("b", Cls.BOX_T).p("n", "I").ret("I").local("x", "I");
        T.M b = g("b").p("b", Cls.BOX_T).p("n", "I").ret("I").local("x", "I");
        a.body(iff(eq(v("n"), n(0)), List.of(ret(n(0)))), setCall("x", b.id(), v("b"), sub(v("n"), n(1))), ret(v("x")));
        b.body(nonnull("b"), setInstanceCall("x", get.id(), Ir.Dispatch.cha, v("b")),
                iff(eq(v("n"), n(0)), List.of(ret(v("x")))), setCall("x", a.id(), v("b"), sub(v("n"), n(1))), ret(v("x")));
        T.M top = g("top").p("b", Cls.BOX_T).ret("I").local("x", "I")
                .body(setCall("x", a.id(), v("b"), n(3)), ret(v("x")));
        Checked c = check(Cls.ALL, get, a, b, top);
        for (T.M m : List.of(a, b, top)) {
            assertEquals(1, accepted(c, m.id()).assumes().stream().filter("closed_world"::equals).count());
        }
        assertFalse(accepted(c, get.id()).assumes().contains("closed_world"));
    }

    @Test
    void evenADeadChaCallAndACallInAnOutlineTriggerTheWord() {
        T.M get = getBox();
        T.M dead = g("dead").p("b", Cls.BOX_T).ret("I").local("x", "I")
                .body(setNull("t", "[I"), nonnull("t"), nonnull("b"), setInstanceCall("x", get.id(), Ir.Dispatch.cha, v("b")), ret(v("x")))
                .local("t", "[I");
        T.M outline = g("outline").p("b", Cls.BOX_T).ret("I").local("x", "I")
                .body(outlined(0), ret(v("x"))).outline(0, nonnull("b"), setInstanceCall("x", get.id(), Ir.Dispatch.cha, v("b")));
        Checked c = check(Cls.ALL, get, dead, outline);
        assertTrue(accepted(c, dead.id()).assumes().contains("closed_world"));
        assertEquals(List.of(), accepted(c, dead.id()).reads());
        assertTrue(accepted(c, outline.id()).assumes().contains("closed_world"));
        assertEquals(List.of("b"), accepted(c, outline.id()).reads());
    }

    @Test
    void everyTargetAtABranchIsCheckedAndARejectedTargetRejectsItsCaller() {
        T.M good = getBox();
        T.M bad = inst("p.Box", "bad").ret("[I").local("a", "[I").body(getF("a", "this", "p.Box", "w"), ret(v("a")));
        T.M caller = g("twoTargets").p("b", Cls.BOX_T).p("n", "I")
                .body(iff(eq(v("n"), n(0)), seq(nonnull("b"), instanceCall(good.id(), Ir.Dispatch.cha, v("b"))),
                        seq(nonnull("b"), at(16, instanceCall(bad.id(), Ir.Dispatch.cha, v("b"))))), retVoid());
        Checked c = check(Cls.ALL, good, bad, caller);
        assertRejected(c, bad.id(), "ALIAS_RETURN");
        assertRejected(c, caller.id(), "UNKNOWN_EXTERNAL:" + bad.id() + "@16");
    }

    @Test
    void openClassesStillReportCallArgumentFlowAndRespectReachability() {
        T.M callee = g("base").p("b", "Lp/Base;").body(retVoid());
        T.M caller = g("sub").p("s", "Lp/Derived;")
                .body(at(4, callStmt(callee.id(), v("s"))), retVoid());
        T.M dead = g("deadFlow").p("s", "Lp/Derived;").local("n", "[I")
                .body(setNull("n", "[I"), nonnull("n"), at(5, callStmt(callee.id(), v("s"))), retVoid());
        Checked c = check(Cls.ALL, callee, caller, dead);
        assertRejected(c, caller.id(), "UNSUPPORTED_TYPE:Lp/Derived;", "UNSUPPORTED_TYPE:Lp/Base;@4");
        assertRejected(c, dead.id(), "UNSUPPORTED_TYPE:Lp/Derived;");
    }

    @Test
    void aClassArgumentAndAClassResultMustHaveExactlyTheReceivingDescriptor() {
        T.M id = g("id").p("p", Cls.PT_T).ret(Cls.PT_T).body(ret(v("p")));
        T.M badArg = g("badArg").p("p", Cls.SEG_T).body(at(2, callStmt(id.id(), v("p"))), retVoid());
        T.M badResult = g("badResult").p("p", Cls.PT_T).local("s", Cls.SEG_T)
                .body(at(3, setCall("s", id.id(), v("p"))), retVoid());
        Checked c = check(Cls.ALL, id, badArg, badResult);
        assertRejected(c, badArg.id(), "UNSUPPORTED_TYPE:" + Cls.PT_T + "@2");
        assertRejected(c, badResult.id(), "UNSUPPORTED_TYPE:" + Cls.SEG_T + "@3");
    }

    @Test
    void narrowParametersAreTheCallersWordsAndNotCopiedFromCallees() {
        T.M callee = g("narrow").p("z", "Z").p("b", "B").p("s", "S").p("c", "C")
                .ret("I").body(ret(add(v("b_c"), v("s_c"))));
        T.M constants = g("constants").ret("I").local("x", "I")
                .body(setCall("x", callee.id(), n(1), n(-128), n(32767), n(65535)), ret(v("x")));
        T.M params = g("params").p("z", "Z").p("b", "B").p("s", "S").p("c", "C").ret("I").local("x", "I")
                .body(setCall("x", callee.id(), v("z_c"), v("b_c"), v("s_c"), v("c_c")), ret(v("x")));
        Checked checked = check(callee, constants, params);
        assertEquals(List.of("clinit_ok", "no_stack_overflow", "no_oom"), accepted(checked, constants.id()).assumes());
        assertEquals(List.of("in_range(z)", "in_range(b)", "in_range(s)", "in_range(c)", "clinit_ok", "no_stack_overflow", "no_oom"),
                accepted(checked, params.id()).assumes());
    }
}
