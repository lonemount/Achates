package achates.own;

import static achates.own.T.get;
import static achates.own.T.iff;
import static achates.own.T.isNull;
import static achates.own.T.kase;
import static achates.own.T.m;
import static achates.own.T.n;
import static achates.own.T.ne;
import static achates.own.T.newArr;
import static achates.own.T.nonnull;
import static achates.own.T.put;
import static achates.own.T.putRow;
import static achates.own.T.ret;
import static achates.own.T.retRef;
import static achates.own.T.retVoid;
import static achates.own.T.set;
import static achates.own.T.setNull;
import static achates.own.T.sw;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * What the emitter reads (docs/ownership.md section 9): for each statement that uses a reference local, in a reachable state, the binding of each such
 * local before the statement; for a store of a row whether it is a move and of which root; for each allocation statement its root; a statement in the
 * state {@code ⊥} has no entry. The address of a statement is its position in the text.
 */
@Tag("fast")
class ResolutionTest {
    private static final StmtAddr BODY = StmtAddr.list(-1);

    private static MethodResolution resolution(Checked c, String id) {
        MethodResolution r = c.resolutions().get(id);
        assertTrue(r != null, id + " has no resolution");
        return r;
    }

    // ---- the entries of a method with a move ----------------------------------------------------------------------------------------

    @Test
    void theMoveAndTheLocalThatFollowsIt() {
        // body: [0] check.newsize [1] t = new int[4] [2] nonnull m [3] check.index m 0 [4] m[0] = t [5] nonnull t [6] check.index t 0 [7] t[0] = 1 [8] return
        Checked c = T.check(m("moveThenWrite").p("m", "[[I").local("t", "[I")
                .body(newArr("t", "[I", n(4)), putRow("m", n(0), "t"), put("t", n(0), n(1)), retVoid()));
        MethodResolution r = resolution(c, "p.A#moveThenWrite([[I)V");
        assertEquals(List.of(BODY.at(1), BODY.at(2), BODY.at(3), BODY.at(4), BODY.at(5), BODY.at(6), BODY.at(7)), List.copyOf(r.statements().keySet()));
        assertEquals(Optional.of(Root.alloc(0)), r.at(BODY.at(1)).orElseThrow().allocates());
        assertEquals(Optional.empty(), r.at(BODY.at(1)).orElseThrow().moves());
        assertEquals("P(0)", r.at(BODY.at(2)).orElseThrow().use("m").orElseThrow().toString());
        StatementFacts move = r.at(BODY.at(4)).orElseThrow();
        assertEquals(Optional.of(Root.alloc(0)), move.moves());
        assertEquals("P(0)", move.use("m").orElseThrow().toString());
        assertEquals("A(0)", move.use("t").orElseThrow().toString());
        // after the move t is the slot
        assertEquals("P(0)[0]", r.at(BODY.at(5)).orElseThrow().use("t").orElseThrow().toString());
        assertEquals("P(0)[0]", r.at(BODY.at(7)).orElseThrow().use("t").orElseThrow().toString());
        assertEquals(Optional.empty(), r.at(BODY.at(7)).orElseThrow().moves());
    }

    @Test
    void aStatementThatUsesNoReferenceHasNoEntry() {
        Checked c = T.check(m("scalars").p("x", "I").ret("I").local("y", "I").body(set("y", T.add(v("x"), n(1))), ret(v("y"))));
        assertEquals(java.util.Map.of(), resolution(c, "p.A#scalars(I)I").statements());
    }

    @Test
    void thePathOfARowReadHasTheIndexExpressionAsAnIrTree() {
        // [0] nonnull m [1] check.index m i [2] t1 = m[i] [3] nonnull t1 ... the path of t1 is (P(0), load i)
        Checked c = T.check(m("row").p("m", "[[I").p("i", "I").local("t1", "[I").body(get("t1", "m", v("i")), put("t1", n(0), n(1)), retVoid()));
        MethodResolution r = resolution(c, "p.A#row([[II)V");
        Bound b = r.at(BODY.at(3)).orElseThrow().use("t1").orElseThrow();
        assertEquals(new Bound.Ref(new Path(Root.param(0), List.of(PathStep.index(v("i"))))), b);
        assertEquals(Root.param(0), ((Bound.Ref) b).path().root());
        assertEquals(List.of(v("i")), ((Bound.Ref) b).path().steps()); // M3's accessor: the index expressions
        assertEquals(List.of(PathStep.index(v("i"))), ((Bound.Ref) b).path().parts());
    }

    @Test
    void aLengthInTheCountOfAnAllocationIsAUse() {
        // [0] nonnull a [1] check.newsize alen(a) [2] c = new int[alen(a)]
        Checked c = T.check(m("copy").p("a", "[I").ret("[I").local("c", "[I").body(nonnull("a"), newArr("c", "[I", T.len("a")), retRef("c")));
        MethodResolution r = resolution(c, "p.A#copy([I)[I");
        assertEquals("P(0)", r.at(BODY.at(1)).orElseThrow().use("a").orElseThrow().toString());
        assertEquals("P(0)", r.at(BODY.at(2)).orElseThrow().use("a").orElseThrow().toString());
        assertEquals(Optional.of(Root.alloc(0)), r.at(BODY.at(2)).orElseThrow().allocates());
        assertEquals("A(0)", r.at(BODY.at(3)).orElseThrow().use("c").orElseThrow().toString());
    }

    // ---- the state ⊥ ---------------------------------------------------------------------------------------------------------------

    @Test
    void aStatementAfterACertainThrowHasNoEntry() {
        // [0] r = null [1] nonnull r [2] nonnull a [3] check.index a 0 [4] a[0] = 1: from [2] on the state is ⊥
        Checked c = T.check(m("afterNpe").p("a", "[I").local("r", "[I").body(setNull("r", "[I"), nonnull("r"), put("a", n(0), n(1)), retVoid()));
        MethodResolution r = resolution(c, "p.A#afterNpe([I)V");
        assertEquals(List.of(BODY.at(1)), List.copyOf(r.statements().keySet()));
        assertEquals("null", r.at(BODY.at(1)).orElseThrow().use("r").orElseThrow().toString());
        assertTrue(r.at(BODY.at(1)).orElseThrow().use("r").orElseThrow() instanceof Bound.Null);
    }

    @Test
    void theArmOfANullTestThatNoExecutionTakesHasNoEntry() {
        // r = null; if (r == null) { a[0] = 1 } else { a[1] = 2 }: the else arm is ⊥
        Checked c = T.check(m("arms").p("a", "[I").local("r", "[I")
                .body(setNull("r", "[I"), iff(isNull("r"), put("a", n(0), n(1)), put("a", n(1), n(2))), retVoid()));
        MethodResolution r = resolution(c, "p.A#arms([I)V");
        StmtAddr iff = BODY.at(1);
        assertTrue(r.at(iff).isPresent(), "the nullcmp uses r");
        assertEquals("null", r.at(iff).orElseThrow().use("r").orElseThrow().toString());
        assertTrue(r.at(iff.in(0).at(0)).isPresent());
        assertFalse(r.statements().keySet().stream().anyMatch(a -> a.steps().size() >= 3 && a.steps().get(1) == 1), "nothing in the else arm");
    }

    // ---- addresses -------------------------------------------------------------------------------------------------------------------

    @Test
    void anIfAddressesItsArms() {
        // [0] if (c != 0) { [then 0..2] a[0] = 1 } else { [else 0..2] b[0] = 1 }
        Checked c = T.check(m("arms").p("a", "[I").p("b", "[I").p("c", "I")
                .body(iff(ne(v("c"), n(0)), put("a", n(0), n(1)), put("b", n(0), n(1))), retVoid()));
        MethodResolution r = resolution(c, "p.A#arms([I[II)V");
        StmtAddr iff = BODY.at(0);
        assertEquals("P(0)", r.at(iff.in(0).at(0)).orElseThrow().use("a").orElseThrow().toString());
        assertEquals("P(1)", r.at(iff.in(1).at(0)).orElseThrow().use("b").orElseThrow().toString());
        assertTrue(r.at(iff).isEmpty(), "a cmp is no use of a reference");
    }

    @Test
    void aSwitchAddressesItsCasesAndItsDefault() {
        Checked c = T.check(m("sw").p("a", "[I").p("b", "[I").p("d", "[I").p("k", "I")
                .body(sw(v("k"), List.of(kase(put("a", n(0), n(1)), 0), kase(put("b", n(0), n(1)), 1)), put("d", n(0), n(1))), retVoid()));
        MethodResolution r = resolution(c, "p.A#sw([I[I[II)V");
        StmtAddr s = BODY.at(0);
        assertEquals("P(0)", r.at(s.in(0).at(0)).orElseThrow().use("a").orElseThrow().toString());
        assertEquals("P(1)", r.at(s.in(1).at(0)).orElseThrow().use("b").orElseThrow().toString());
        assertEquals("P(2)", r.at(s.in(2).at(0)).orElseThrow().use("d").orElseThrow().toString());
    }

    @Test
    void aLoopAndABlockAddressTheirBody() {
        // [0] i = 0 [1] block { [0] loop { [0] if (i >= k) break 0; [1..3] a[0] = 1; [4] i++ } } [2] return
        Checked c = T.check(m("lp").p("a", "[I").p("k", "I").local("i", "I")
                .body(set("i", n(0)), T.block(0, T.loop(1, T.iff(T.cmp(Ir.CmpOp.icmpge, v("i"), v("k")), List.of(T.brk(0))), put("a", n(0), n(1)),
                        set("i", T.add(v("i"), n(1))))), retVoid()));
        MethodResolution r = resolution(c, "p.A#lp([II)V");
        StmtAddr loop = BODY.at(1).in(0).at(0);
        assertEquals("P(0)", r.at(loop.in(0).at(1)).orElseThrow().use("a").orElseThrow().toString());
        assertEquals("P(0)", r.at(loop.in(0).at(3)).orElseThrow().use("a").orElseThrow().toString());
    }

    @Test
    void anOutlineHasAnAddressOfItsOwn() {
        // body: [0] outlined 0 [1] return; outline 0: [0] nonnull a [1] check.index [2] store
        Checked c = T.check(m("out").p("a", "[I").body(T.outlined(0), retVoid()).outline(0, put("a", n(0), n(1))));
        MethodResolution r = resolution(c, "p.A#out([I)V");
        assertEquals("P(0)", r.at(StmtAddr.list(0).at(0)).orElseThrow().use("a").orElseThrow().toString());
        assertTrue(r.at(BODY.at(0)).isEmpty(), "the outlined statement uses nothing itself");
        assertEquals("outline0[0]", StmtAddr.list(0).at(0).toString());
    }

    @Test
    void allocationsAreNumberedInTheOrderOfTheTextBodyFirstThenTheOutlines() {
        // body: [0] size [1] g = new (A(0)); if ... then [size, h = new] (A(1)), else [size, h = new] (A(2)); outline 0: [size, g = new] (A(3))
        Checked c = T.check(m("count").p("c", "I").ret("I").local("g", "[I").local("h", "[I")
                .body(newArr("g", "[I", n(1)), iff(ne(v("c"), n(0)), newArr("h", "[I", n(2)), newArr("h", "[I", n(3))), T.outlined(0), ret(n(0)))
                .outline(0, newArr("g", "[I", n(4))));
        MethodResolution r = resolution(c, "p.A#count(I)I");
        assertEquals(Optional.of(Root.alloc(0)), r.at(BODY.at(1)).orElseThrow().allocates());
        StmtAddr iff = BODY.at(2);
        assertEquals(Optional.of(Root.alloc(1)), r.at(iff.in(0).at(1)).orElseThrow().allocates());
        assertEquals(Optional.of(Root.alloc(2)), r.at(iff.in(1).at(1)).orElseThrow().allocates());
        assertEquals(Optional.of(Root.alloc(3)), r.at(StmtAddr.list(0).at(1)).orElseThrow().allocates());
    }

    @Test
    void aRejectedMethodHasNoResolution() {
        Checked c = T.check(m("bad").p("m", "[[I").p("b", "[I").body(putRow("m", n(0), "b"), retVoid()));
        assertFalse(c.resolutions().containsKey("p.A#bad([[I[I)V"));
        assertEquals(Optional.empty(), c.accepted("p.A#bad([[I[I)V"));
    }

    @Test
    void theAddressOfAnArrayIsEvenAndOfAStatementOdd() {
        StmtAddr stmt = BODY.at(2);
        assertEquals("body[2]", stmt.toString());
        assertEquals("body[2]/1[0]", stmt.in(1).at(0).toString());
        org.junit.jupiter.api.Assertions.assertThrows(IllegalStateException.class, () -> stmt.at(0));
        org.junit.jupiter.api.Assertions.assertThrows(IllegalStateException.class, () -> BODY.in(0));
        assertTrue(BODY.at(1).compareTo(BODY.at(2)) < 0);
        assertTrue(BODY.at(2).compareTo(BODY.at(2).in(0).at(0)) < 0);
        assertTrue(BODY.at(9).compareTo(StmtAddr.list(0).at(0)) < 0, "the body comes before the outlines");
    }
}
