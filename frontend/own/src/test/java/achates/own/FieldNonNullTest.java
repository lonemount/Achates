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
import static achates.own.T.loop;
import static achates.own.T.lt;
import static achates.own.T.n;
import static achates.own.T.newArr;
import static achates.own.T.newObj;
import static achates.own.T.putF;
import static achates.own.T.ret;
import static achates.own.T.retVoid;
import static achates.own.T.seq;
import static achates.own.T.set;
import static achates.own.T.setNull;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertEquals;

import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The rule {@code field-nonnull} (docs/ownership.md section 6; section 4, "Definite assignment"; example 14 of section 11, the parts that need no call):
 * a constructor assigns every field of an array or class type a non-null value before any read and before it returns, on every path; a field is never
 * stored a null or maybe-null value. A constructor's call of another constructor, and a call that takes {@code this}, are M4-T2b's.
 *
 * <p>Each constructor is alone in its document: two constructors of one class are overloads whose name suffix is M4-T4b's.
 */
@Tag("fast")
class FieldNonNullTest {
    private static final String ID = "p.Box#<init>(II)V";

    private static Checked ctorBox(Object... body) {
        return T.check(Cls.ALL, ctor("p.Box").p("x", "I").p("n", "I").local("t", "[I").local("u", "[I").body(body));
    }

    // ---- the constructor that assigns everything (example 14, the accept) ----------------------------------------------------------

    @Test
    void aConstructorThatAssignsEveryFieldBeforeItReturnsIsAccepted() {
        // Box(int x, int n) { this.x = x; this.w = new int[n]; }   returns: fresh; the receiver is in no list
        Checked c = ctorBox(putF("this", "p.Box", "x", v("x")), newArr("t", "[I", v("n")), putF("this", "p.Box", "w", v("t")), retVoid());
        Manifest.Accepted e = T.accepted(c, ID);
        assertEquals(List.of(), e.reads());
        assertEquals(List.of(), e.writes());
        assertEquals("fresh", e.returns().kind());
        assertEquals(List.of(), e.returns().updated());
        assertEquals(List.of("clinit_ok", "no_stack_overflow", "no_oom"), e.assumes());
    }

    @Test
    void aFieldIsReadAfterItIsAssigned() {
        // this.w = new int[n]; int[] u = this.w; u[0] = 1   (u is Ref((P(0), .w)): a write of the receiver, which is in no list)
        Checked c = ctorBox(newArr("t", "[I", v("n")), putF("this", "p.Box", "w", v("t")), getF("u", "this", "p.Box", "w"), T.put("u", n(0), n(1)), retVoid());
        Manifest.Accepted e = T.accepted(c, ID);
        assertEquals(List.of(), e.writes());
        assertEquals(List.of(), e.reads());
    }

    @Test
    void aScalarFieldNeedsNothingItStartsAtZero() {
        // Box(int x, int n) { int k = this.x; this.w = new int[n]; }: x is a scalar, read before it is assigned
        Checked c = T.check(Cls.ALL, ctor("p.Box").p("x", "I").p("n", "I").local("t", "[I").local("k", "I")
                .body(getF("k", "this", "p.Box", "x"), newArr("t", "[I", v("n")), putF("this", "p.Box", "w", v("t")), retVoid()));
        assertSummary(c, ID, List.of(), List.of());
    }

    // ---- NULLABLE_FIELD (example 14) ---------------------------------------------------------------------------------------------

    @Test
    void aFieldLeftUnassignedAtTheReturnIsNullableField() {
        // Box(int x) { this.x = x; }   w is not in DA at the return
        Checked c = ctorBox(putF("this", "p.Box", "x", v("x")), at(9, retVoid()));
        assertRejected(c, ID, "NULLABLE_FIELD@9");
    }

    @Test
    void aFieldReadBeforeItIsAssignedIsNullableField() {
        // int[] t = this.w; this.x = x; this.w = new int[1];
        Checked c = ctorBox(at(5, getF("t", "this", "p.Box", "w")), putF("this", "p.Box", "x", v("x")), newArr("u", "[I", n(1)), putF("this", "p.Box", "w", v("u")), retVoid());
        assertRejected(c, ID, "NULLABLE_FIELD@5");
    }

    @Test
    void aReadThroughACopyOfThisIsAReadOfTheReceiver() {
        // Box u = this; int[] t = u.w;   a local bound to (P(0)) is the same path
        Checked c = T.check(Cls.ALL, ctor("p.Box").p("x", "I").p("n", "I").local("q", Cls.BOX_T).local("t", "[I").local("u", "[I")
                .body(copy("q", "this"), at(5, getF("t", "q", "p.Box", "w")), newArr("u", "[I", n(1)), putF("this", "p.Box", "w", v("u")), retVoid()));
        assertRejected(c, ID, "NULLABLE_FIELD@5");
    }

    @Test
    void aNullStoredIntoAFieldIsNullableFieldAndAssignsNothing() {
        // Bad(long x) { this.w = null; }   the store, and the return (w is not in DA)
        Checked c = T.check(Cls.ALL, ctor("p.Box").p("x", "I").p("n", "I").body(at(5, putF("this", "p.Box", "w", T.nul("[I"))), at(6, retVoid())));
        assertRejected(c, ID, "NULLABLE_FIELD@5", "NULLABLE_FIELD@6");
    }

    @Test
    void aNullLocalStoredIntoAFieldIsNullableFieldToo() {
        Checked c = ctorBox(setNull("t", "[I"), at(5, putF("this", "p.Box", "w", v("t"))), at(6, retVoid()));
        assertRejected(c, ID, "NULLABLE_FIELD@5", "NULLABLE_FIELD@6");
    }

    @Test
    void aMaybeNullValueStoredIntoAFieldIsNullableFieldAndNotNullElements() {
        // static void set(Box b, int c) { int[] t = null; if (c > 0) t = new int[1]; b.w = t; }   t is maybe-null at the store
        Checked c = T.check(Cls.ALL, g("set").p("b", Cls.BOX_T).p("c", "I").local("t", "[I")
                .body(setNull("t", "[I"), iff(lt(n(0), v("c")), newArr("t", "[I", n(1))), at(7, putF("b", "p.Box", "w", v("t"))), retVoid()));
        assertRejected(c, "p.G#set(Lp/Box;I)V", "NULLABLE_FIELD@7");
    }

    @Test
    void aStaleOrTwoPathValueStoredIntoAFieldIsAmbiguousPathAsAnyUseIs() {
        // static void two(Box b, Box a, Box d, int c) { int[] t = c ? a.w : d.w; b.w = t; }: two paths; as a use that is not a null, AMBIGUOUS_PATH only
        Checked c = T.check(Cls.ALL, g("two").p("b", Cls.BOX_T).p("a", Cls.BOX_T).p("d", Cls.BOX_T).p("c", "I").local("t", "[I")
                .body(iff(lt(n(0), v("c")), seq(getF("t", "a", "p.Box", "w")), seq(getF("t", "d", "p.Box", "w"))), at(7, putF("b", "p.Box", "w", v("t"))), retVoid()));
        assertRejected(c, "p.G#two(Lp/Box;Lp/Box;Lp/Box;I)V", "AMBIGUOUS_PATH@7");
    }

    @Test
    void aNullIsRefusedInEveryMethodNotOnlyInAConstructor() {
        // void clear() { this.w = null; }
        Checked c = T.check(Cls.ALL, T.inst("p.Box", "clear").body(at(4, putF("this", "p.Box", "w", T.nul("[I"))), retVoid()));
        assertRejected(c, "p.Box#clear()V", "NULLABLE_FIELD@4");
    }

    @Test
    void anEarlyReturnBeforeEveryFieldIsAssignedIsNullableFieldAtThatReturn() {
        // a constructor with two paths: one assigns w, one returns early
        Checked c = ctorBox(iff(lt(n(0), v("n")), at(5, retVoid())), newArr("t", "[I", v("n")), putF("this", "p.Box", "w", v("t")), at(8, retVoid()));
        assertRejected(c, ID, "NULLABLE_FIELD@5");
    }

    // ---- DA is an intersection at a join, and a loop may run zero times -------------------------------------------------------------

    @Test
    void aFieldAssignedInOneArmOnlyIsNotInDaAfterTheJoin() {
        // if (n > 0) { this.w = new int[n]; }  return;   (DA joins by intersection: a union would accept this)
        Checked c = ctorBox(iff(lt(n(0), v("n")), seq(newArr("t", "[I", v("n")), putF("this", "p.Box", "w", v("t")))), at(7, retVoid()));
        assertRejected(c, ID, "NULLABLE_FIELD@7");
    }

    @Test
    void aFieldAssignedInBothArmsIsInDaAfterTheJoin() {
        Checked c = ctorBox(iff(lt(n(0), v("n")), seq(newArr("t", "[I", v("n")), putF("this", "p.Box", "w", v("t"))), seq(newArr("u", "[I", n(1)), putF("this", "p.Box", "w", v("u")))),
                retVoid());
        T.accepted(c, ID);
    }

    @Test
    void aFieldAssignedInTheBodyOfALoopIsNotInDaAfterIt() {
        // block 0 { loop 1 { if (…) break 0; this.w = new int[n]; continue 1 } } return   (the loop may run zero times)
        Checked c = ctorBox(block(0, loop(1, iff(T.ne(n(0), n(0)), seq(brk(0))), newArr("t", "[I", v("n")), putF("this", "p.Box", "w", v("t")), cont(1))), at(9, retVoid()));
        assertRejected(c, ID, "NULLABLE_FIELD@9");
    }

    @Test
    void aFieldAssignedBeforeALoopIsInDaInsideAndAfterIt() {
        Checked c = ctorBox(newArr("t", "[I", v("n")), putF("this", "p.Box", "w", v("t")),
                block(0, loop(1, getF("u", "this", "p.Box", "w"), iff(T.ne(n(0), n(0)), seq(brk(0))), cont(1))), retVoid());
        T.accepted(c, ID);
    }

    @Test
    void aThrowEndsThePathSoItsStateIsNotJoinedWithTheOthers() {
        // Box(int x, int n) { if (n < 0) throw new IllegalArgumentException(); this.w = new int[n]; }   the arm that throws returns nowhere: DA after the join is the other arm's
        Checked c = ctorBox(iff(lt(v("n"), n(0)), seq(T.thr("java.lang.IllegalArgumentException"))), newArr("t", "[I", v("n")), putF("this", "p.Box", "w", v("t")), retVoid());
        assertSummary(c, ID, List.of(), List.of());
        // and a constructor whose only return comes after a throw on one arm and an assignment on the other is accepted too
        Checked d = ctorBox(iff(lt(v("n"), n(0)), seq(T.thr("java.lang.IllegalStateException")), seq(newArr("t", "[I", v("n")), putF("this", "p.Box", "w", v("t")))), retVoid());
        T.accepted(d, ID);
    }

    // ---- a field of a value class's type, copied ----------------------------------------------------------------------------------------

    @Test
    void aConstructorBuildsAValueAndCopiesItIntoTheField() {
        // Wrap(int n) { Pt t = new Pt(); this.pt = t; this.n = n; }   (the constructor of Pt is M4-T2b's): both fields are assigned before the return
        Checked c = T.check(Cls.ALL, ctor("p.Wrap").p("n", "I").local("t", Cls.PT_T)
                .body(newObj("t", "p.Pt"), putF("this", "p.Wrap", "pt", v("t")), putF("this", "p.Wrap", "n", v("n")), retVoid()));
        Manifest.Accepted e = T.accepted(c, "p.Wrap#<init>(I)V");
        assertEquals("fresh", e.returns().kind());
        assertEquals(List.of(), e.writes());
    }

    @Test
    void aConstructorThatDoesNotAssignTheValueFieldIsNullableField() {
        Checked c = T.check(Cls.ALL, ctor("p.Wrap").p("n", "I").body(putF("this", "p.Wrap", "n", v("n")), at(6, retVoid())));
        assertRejected(c, "p.Wrap#<init>(I)V", "NULLABLE_FIELD@6");
    }

    @Test
    void theOtherFieldsOfAnObjectThatAConstructorBuildsAreAnythingTheCallerLikes() {
        // an owned class's constructor can store a fresh array it builds into more than one of its own fields: Cell(…) { this.b = new Box(); this.m = new int[1][1]; }
        Checked c = T.check(Cls.ALL, ctor("p.Cell").local("t", Cls.BOX_T).local("u", "[[I")
                .body(newObj("t", "p.Box"), putF("this", "p.Cell", "b", v("t")), T.newArrN("u", "[[I", n(1), n(1)), putF("this", "p.Cell", "m", v("u")), retVoid()));
        T.accepted(c, "p.Cell#<init>()V");
    }

    @Test
    void aConstructorThatStoresItsArrayParameterIntoAFieldIsAliasStore() {
        // Box(int[] a) { this.w = a; }   shares the caller's array with the new object, like setW; the field is assigned all the same (DA), so nothing else
        Checked c = T.check(Cls.ALL, ctor("p.Box").p("a", "[I").body(at(5, putF("this", "p.Box", "w", v("a"))), at(6, retVoid())));
        assertRejected(c, "p.Box#<init>([I)V", "ALIAS_STORE@5");
    }

    @Test
    void anAcceptedConstructorLeavesAnInstanceMethodAlone() {
        // the rule is per method: a method that reads the field is accepted by itself
        Checked c = T.check(Cls.ALL, T.inst("p.Box", "peek").ret("I").local("t", "[I").local("x", "I")
                .body(getF("t", "this", "p.Box", "w"), T.get("x", "t", n(0)), ret(v("x"))));
        assertSummary(c, "p.Box#peek()I", List.of("this"), List.of());
    }
}
