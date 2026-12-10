package achates.own;

import static achates.own.T.assertRejected;
import static achates.own.T.assertSummary;
import static achates.own.T.at;
import static achates.own.T.block;
import static achates.own.T.brk;
import static achates.own.T.cont;
import static achates.own.T.copy;
import static achates.own.T.ctor;
import static achates.own.T.g;
import static achates.own.T.getF;
import static achates.own.T.iff;
import static achates.own.T.inst;
import static achates.own.T.loop;
import static achates.own.T.lt;
import static achates.own.T.n;
import static achates.own.T.newObj;
import static achates.own.T.putF;
import static achates.own.T.retVoid;
import static achates.own.T.seq;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertEquals;

import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The receiver of a value class (docs/ownership.md section 4, "The receiver of a value class"; rules 2, 4 and 5 of {@code field-nonnull}; example 20
 * of section 11): the objects of a value class are copied wherever they are stored, so a copy is the object only if nobody writes the object afterwards.
 * Review round 1 of M4-T3a found the shapes that break it ({@code ValueCtorLeak}, {@code ValueInitLeak}, {@code ValueCtorOther}); each is a test here.
 * The planted faults of the prototype that these catch: {@code noleak} (rule 2), {@code noleft} (rule 5), {@code nobase} (rule 4).
 *
 * <p>A call that takes the receiver, and {@code this(…)}, are the same events (a leave) and are M4-T2b's.
 */
@Tag("fast")
class ValueReceiverTest {
    private static Checked check(T.M m) {
        return T.check(Cls.ALL, m);
    }

    private static final String PT_ID = "p.Pt#<init>(ILp/Wrap;)V";

    /** {@code Pt(int x, Wrap w, …)}: a constructor of a value class that takes an object of a class that it can register itself in. */
    private static T.M pt(String... extra) {
        T.M m = ctor("p.Pt").p("x", "I").p("w", Cls.WRAP_T);
        for (int i = 0; i + 1 < extra.length; i += 2) {
            m.p(extra[i], extra[i + 1]);
        }
        return m;
    }

    // ---- the accepts (example 20) --------------------------------------------------------------------------------------------------

    @Test
    void theReceiverMayLeaveAfterItsFieldsAreWritten() {
        // Pt(int x, Wrap w, long z) { this.x = x; this.y = 1; w.pt = this; }   registers `this` after the fields are set: ACCEPT; writes: [w]; returns: fresh
        Checked c = check(pt("z", "J").body(putF("this", "p.Pt", "x", v("x")), putF("this", "p.Pt", "y", n(1)), putF("w", "p.Wrap", "pt", v("this")), retVoid()));
        String id = "p.Pt#<init>(ILp/Wrap;J)V";
        Manifest.Accepted e = T.accepted(c, id);
        assertEquals(List.of("w"), e.writes());
        assertEquals(List.of(), e.reads());
        assertEquals("fresh", e.returns().kind());
        assertEquals(List.of("w"), e.returns().updated());
        // the receiver is in no list, and the other reference parameter has its words
        assertEquals(List.of("nonnull(w)", "unshared(w)", "clinit_ok", "no_stack_overflow", "no_oom"), e.assumes());
    }

    @Test
    void aReadAfterTheReceiverLeftIsFine() {
        // w.pt = this; int k = this.x   (the copy is the object)
        Checked c = check(pt("k0", "I").local("k", "I").body(putF("this", "p.Pt", "x", v("x")), putF("this", "p.Pt", "y", n(1)), putF("w", "p.Wrap", "pt", v("this")),
                getF("k", "this", "p.Pt", "x"), retVoid()));
        T.accepted(c, "p.Pt#<init>(ILp/Wrap;I)V");
    }

    @Test
    void aValueClassWithValueFieldsCopiesTheValuesAndMayLeaveWhenAllAreAssigned() {
        // Seg(Pt a, Pt b) { this.a = a; this.b = b; }
        Checked c = check(ctor("p.Seg").p("a", Cls.PT_T).p("b", Cls.PT_T).body(putF("this", "p.Seg", "a", v("a")), putF("this", "p.Seg", "b", v("b")), retVoid()));
        Manifest.Accepted e = T.accepted(c, "p.Seg#<init>(Lp/Pt;Lp/Pt;)V");
        assertEquals(List.of(), e.writes());
        assertEquals("fresh", e.returns().kind());
        // Seg(Pt a, Pt b, Hold h, long z) { this.a = a; this.b = b; h.s = this; }   the receiver leaves after both fields are in DA; writes: [h]
        Checked d = check(ctor("p.Seg").p("a", Cls.PT_T).p("b", Cls.PT_T).p("h", Cls.HOLD_T).p("z", "J")
                .body(putF("this", "p.Seg", "a", v("a")), putF("this", "p.Seg", "b", v("b")), putF("h", "p.Hold", "s", v("this")), retVoid()));
        assertEquals(List.of("h"), T.accepted(d, "p.Seg#<init>(Lp/Pt;Lp/Pt;Lp/Hold;J)V").writes());
    }

    @Test
    void aValueClassConstructorWritesItsOwnScalarFieldsWithNoLeave() {
        Checked c = check(ctor("p.Pt").p("x", "I").body(putF("this", "p.Pt", "x", v("x")), putF("this", "p.Pt", "y", v("x")), retVoid()));
        assertSummary(c, "p.Pt#<init>(I)V", List.of(), List.of());
    }

    // ---- rule 5: a field written after the receiver left ---------------------------------------------------------------------------

    @Test
    void aFieldWrittenAfterTheReceiverLeftIsNullableField() {
        // Pt(int x, Wrap w) { w.pt = this; this.x = x; this.y = 1; }   w.pt.x is x on the JVM and 0 in the model
        Checked c = check(pt().body(at(4, putF("w", "p.Wrap", "pt", v("this"))), at(5, putF("this", "p.Pt", "x", v("x"))), at(6, putF("this", "p.Pt", "y", n(1))), retVoid()));
        assertRejected(c, PT_ID, "NULLABLE_FIELD@5", "NULLABLE_FIELD@6");
    }

    @Test
    void aFieldAssignedBetweenTwoStoresAroundTheLeakIsNullableFieldAtTheLateOne() {
        // Pt(int x, Wrap w, int z) { this.x = x; w.pt = this; this.y = 1; }
        Checked c = check(pt("z", "I").body(at(4, putF("this", "p.Pt", "x", v("x"))), at(5, putF("w", "p.Wrap", "pt", v("this"))), at(6, putF("this", "p.Pt", "y", n(1))), retVoid()));
        assertRejected(c, "p.Pt#<init>(ILp/Wrap;I)V", "NULLABLE_FIELD@6");
    }

    @Test
    void theReceiverLeavingThroughACopyOfItIsTheSameLeave() {
        // Pt(int x, Wrap w, short z) { Pt q = this; w.pt = q; this.x = x; this.y = 1; }   a local bound to (P(0)) is the receiver
        Checked c = check(pt("z", "S").local("q", Cls.PT_T).body(copy("q", "this"), putF("w", "p.Wrap", "pt", v("q")), at(5, putF("this", "p.Pt", "x", v("x"))),
                at(6, putF("this", "p.Pt", "y", n(1))), retVoid()));
        assertRejected(c, "p.Pt#<init>(ILp/Wrap;S)V", "NULLABLE_FIELD@5", "NULLABLE_FIELD@6");
    }

    @Test
    void aLeaveOnOnePathIsALeaveAfterTheJoin() {
        // if (n > 0) { w.pt = this; }   this.x = x   (L joins by or: the receiver has left on some path)
        Checked c = check(pt("k", "I").body(iff(lt(n(0), v("k")), seq(putF("w", "p.Wrap", "pt", v("this")))), at(6, putF("this", "p.Pt", "x", v("x"))),
                putF("this", "p.Pt", "y", n(1)), retVoid()));
        // the store of y, which has no line, is the second: it is after the join too
        assertRejected(c, "p.Pt#<init>(ILp/Wrap;I)V", "NULLABLE_FIELD", "NULLABLE_FIELD@6");
    }

    @Test
    void aLeaveInTheBodyOfALoopMakesAStoreAtTheTopOfTheBodyRule5() {
        // block 0 { loop 1 { this.x = x; w.pt = this; if (…) break 0; continue 1 } }   a leave in one pass is a leave at the head of the next
        Checked c = check(pt("k", "I").body(block(0, loop(1, at(5, putF("this", "p.Pt", "x", v("x"))), putF("w", "p.Wrap", "pt", v("this")),
                iff(lt(n(0), v("k")), seq(brk(0))), cont(1))), putF("this", "p.Pt", "y", n(1)), retVoid()));
        // the store at line 5, in the fixpoint's last pass, and the store of y after the loop (no line): the receiver has left on the path that breaks
        assertRejected(c, "p.Pt#<init>(ILp/Wrap;I)V", "NULLABLE_FIELD", "NULLABLE_FIELD@5");
    }

    // ---- rule 2: the receiver leaves only when its fields of an array or class type are assigned ------------------------------------

    @Test
    void theReceiverCopiedBeforeEveryFieldIsAssignedIsNullableField() {
        // Seg(Pt a, Pt b, Hold h) { this.a = a; h.s = this; this.b = b; }   b is not in DA when the receiver leaves (rule 2) and is written after (rule 5)
        Checked c = check(ctor("p.Seg").p("a", Cls.PT_T).p("b", Cls.PT_T).p("h", Cls.HOLD_T).body(putF("this", "p.Seg", "a", v("a")), at(5, putF("h", "p.Hold", "s", v("this"))),
                at(6, putF("this", "p.Seg", "b", v("b"))), retVoid()));
        assertRejected(c, "p.Seg#<init>(Lp/Pt;Lp/Pt;Lp/Hold;)V", "NULLABLE_FIELD@5", "NULLABLE_FIELD@6");
    }

    @Test
    void theReceiverCopiedWithNoFieldAssignedAtAllIsRule2() {
        Checked c = check(ctor("p.Seg").p("h", Cls.HOLD_T).body(at(5, putF("h", "p.Hold", "s", v("this"))), at(9, retVoid())));
        // rule 2 at the copy, and the return with a and b not in DA
        assertRejected(c, "p.Seg#<init>(Lp/Hold;)V", "NULLABLE_FIELD@5", "NULLABLE_FIELD@9");
    }

    // ---- rule 4: a final field of a value class is written by a constructor of its class, through its own receiver ----------------

    @Test
    void aFieldOfAnotherInstanceIsNullableField() {
        // Pt(Pt o) { o.x = 7; this.x = 0; this.y = 0; }   a final field of another instance (no compiler writes it, the JVM runs it)
        Checked c = check(ctor("p.Pt").p("o", Cls.PT_T).body(at(4, putF("o", "p.Pt", "x", n(7))), putF("this", "p.Pt", "x", n(0)), putF("this", "p.Pt", "y", n(0)), retVoid()));
        assertRejected(c, "p.Pt#<init>(Lp/Pt;)V", "NULLABLE_FIELD@4");
    }

    @Test
    void aStoreIntoAFieldOfAValueClassInAMethodThatIsNoConstructorIsNullableField() {
        // void setX(int v) { this.x = v; }   (the lifter refuses it first: L32; the rule does not rest on that)
        Checked c = check(inst("p.Pt", "setX").p("v", "I").body(at(4, putF("this", "p.Pt", "x", v("v"))), retVoid()));
        assertRejected(c, "p.Pt#setX(I)V", "NULLABLE_FIELD@4");
    }

    @Test
    void aWriteToAPartOfTheReceiverThatIsAValueClassIsNullableField() {
        // Seg(Pt a) { this.a = a; Pt t = this.a; t.x = 5; this.b = a; }   t is Ref((P(0), .a)), not the receiver
        Checked c = check(ctor("p.Seg").p("a", Cls.PT_T).local("t", Cls.PT_T).body(putF("this", "p.Seg", "a", v("a")), getF("t", "this", "p.Seg", "a"),
                at(5, putF("t", "p.Pt", "x", n(5))), putF("this", "p.Seg", "b", v("a")), retVoid()));
        assertRejected(c, "p.Seg#<init>(Lp/Pt;)V", "NULLABLE_FIELD@5");
    }

    @Test
    void aWriteToTheObjectThatTheConstructorHasJustMadeWithNewIsNullableField() {
        // static void makeWrite() { Pt t = new Pt(); t.x = 1; }   the root A(s) is not the receiver of a constructor
        Checked c = check(g("makeWrite").local("t", Cls.PT_T).body(newObj("t", "p.Pt"), at(4, putF("t", "p.Pt", "x", n(1))), retVoid()));
        assertRejected(c, "p.G#makeWrite()V", "NULLABLE_FIELD@4");
    }

    @Test
    void aConstructorOfAnotherClassMayNotWriteAFieldOfAValueClassEither() {
        // Wrap(Pt p) { p.x = 1; … }: K is Pt and the method is a constructor of Wrap
        Checked c = check(ctor("p.Wrap").p("p", Cls.PT_T).body(at(4, putF("p", "p.Pt", "x", n(1))), retVoid()));
        assertEquals(true, c.rejected("p.Wrap#<init>(Lp/Pt;)V").map(r -> T.reasonList(r.reasons()).contains("NULLABLE_FIELD@4")).orElse(false));
    }

    @Test
    void anOwnedClassNeedsNeitherRuleItsFieldsAreWrittenAnywhere() {
        // void setX(int v) { this.x = v; } on an owned class is fine, also after `this` was stored somewhere that it can be stored (nowhere: ALIAS_STORE)
        Checked c = check(inst("p.Box", "setX").p("v", "I").body(putF("this", "p.Box", "x", v("v")), putF("this", "p.Box", "x", n(2)), retVoid()));
        assertSummary(c, "p.Box#setX(I)V", List.of(), List.of("this"));
    }

    @Test
    void aValueClassParameterIsNeverListedInWrites() {
        // reading every field of a value-class parameter, in any method, gives reads and no writes
        Checked c = check(g("readPt").p("p", Cls.PT_T).p("w", Cls.WRAP_T).local("a", "I").body(getF("a", "p", "p.Pt", "x"), putF("w", "p.Wrap", "n", v("a")), retVoid()));
        assertSummary(c, "p.G#readPt(Lp/Pt;Lp/Wrap;)V", List.of("p"), List.of("w"));
    }
}
