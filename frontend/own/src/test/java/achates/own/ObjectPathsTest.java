package achates.own;

import static achates.own.T.assertRejected;
import static achates.own.T.assertSummary;
import static achates.own.T.at;
import static achates.own.T.copy;
import static achates.own.T.g;
import static achates.own.T.get;
import static achates.own.T.getF;
import static achates.own.T.inst;
import static achates.own.T.iff;
import static achates.own.T.n;
import static achates.own.T.newArr;
import static achates.own.T.newObj;
import static achates.own.T.put;
import static achates.own.T.putF;
import static achates.own.T.ret;
import static achates.own.T.retRef;
import static achates.own.T.retVoid;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertEquals;

import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The rules {@code params-borrowed}, {@code fresh-allocations}, {@code access-paths} and {@code merge-paths} for objects (docs/ownership.md section 6;
 * examples 10, 11 and 12 of section 11, the parts that need no call): a path goes through fields as well as elements, {@code this} is a parameter like
 * another, a fresh object is moved into a field once, and a write into a slot ends the paths through it. A call is M4-T2b's.
 */
@Tag("fast")
class ObjectPathsTest {
    private static Checked check(T.M... ms) {
        return T.check(Cls.ALL, ms);
    }

    // ---- params-borrowed: `this` and fields (example 10) ----------------------------------------------------------------------

    @Test
    void aScalarFieldOfThisIsWrittenInPlace() {
        Checked c = check(inst("p.Box", "setX").p("v", "I").body(putF("this", "p.Box", "x", v("v")), retVoid()));
        assertSummary(c, "p.Box#setX(I)V", List.of(), List.of("this"));
        Manifest.Accepted e = T.accepted(c, "p.Box#setX(I)V");
        assertEquals(List.of("nonnull(this)", "unshared(this)", "clinit_ok", "no_stack_overflow", "no_oom"), e.assumes());
        assertEquals("void", e.returns().kind());
    }

    @Test
    void anArrayFieldOfThisIsReadThroughALocalThatIsAReborrow() {
        // int get(int i) { return this.w[i]; }   t := this.w is Ref((P(0), .w)); reads: [this]
        Checked c = check(inst("p.Box", "get").p("i", "I").ret("I").local("t", "[I").local("x", "I")
                .body(getF("t", "this", "p.Box", "w"), get("x", "t", v("i")), ret(v("x"))));
        assertSummary(c, "p.Box#get(I)I", List.of("this"), List.of());
        assertEquals("value", T.accepted(c, "p.Box#get(I)I").returns().kind());
    }

    @Test
    void aFieldOfAFieldIsWrittenThroughTheParameter() {
        // static void nested(Cell c) { c.b.x = 5; }   t := c.b is Ref((P(0), .b)); the write is at (P(0), .b, .x)
        Checked c = check(g("nested").p("c", Cls.CELL_T).local("t", Cls.BOX_T).body(getF("t", "c", "p.Cell", "b"), putF("t", "p.Box", "x", n(5)), retVoid()));
        assertSummary(c, "p.G#nested(Lp/Cell;)V", List.of("c"), List.of("c"));
    }

    @Test
    void anArrayParameterStoredIntoAFieldIsAliasStore() {
        // static void setW(Box b, int[] a) { b.w = a; }   a is Ref((P(1))): not a fresh root
        Checked c = check(g("setW").p("b", Cls.BOX_T).p("a", "[I").body(putF("b", "p.Box", "w", v("a")), retVoid()));
        assertRejected(c, "p.G#setW(Lp/Box;[I)V", "ALIAS_STORE");
    }

    @Test
    void aFieldOfOneParameterStoredIntoAFieldOfAnotherIsAliasStore() {
        // static void fieldFromField(Box a, Box b) { a.w = b.w; }
        Checked c = check(g("fieldFromField").p("a", Cls.BOX_T).p("b", Cls.BOX_T).local("t", "[I")
                .body(getF("t", "b", "p.Box", "w"), putF("a", "p.Box", "w", v("t")), retVoid()));
        assertRejected(c, "p.G#fieldFromField(Lp/Box;Lp/Box;)V", "ALIAS_STORE");
    }

    @Test
    void aFieldOfThisReturnedIsAliasReturn() {
        // int[] getW() { return this.w; }
        Checked c = check(inst("p.Box", "getW").ret("[I").local("t", "[I").body(getF("t", "this", "p.Box", "w"), retRef("t")));
        assertRejected(c, "p.Box#getW()[I", "ALIAS_RETURN");
    }

    @Test
    void thisItselfReturnedIsAliasReturnForAnOwnedClass() {
        // Box self() { return this; }
        Checked c = check(inst("p.Box", "self").ret(Cls.BOX_T).body(retRef("this")));
        assertRejected(c, "p.Box#self()Lp/Box;", "ALIAS_RETURN");
    }

    @Test
    void aFieldOfAParameterReturnedIsAliasReturn() {
        // static int[] retFieldOfParam(Box o) { return o.w; }
        Checked c = check(g("retFieldOfParam").p("o", Cls.BOX_T).ret("[I").local("t", "[I").body(getF("t", "o", "p.Box", "w"), retRef("t")));
        assertRejected(c, "p.G#retFieldOfParam(Lp/Box;)[I", "ALIAS_RETURN");
    }

    @Test
    void aValueClassIsAValueSoItMayBeReturnedAndItsFieldsMayBeRead() {
        // static Pt retPt(Pt p) { return p; }   returns: value
        Checked c = check(g("retPt").p("p", Cls.PT_T).ret(Cls.PT_T).body(retRef("p")));
        assertEquals("value", T.accepted(c, "p.G#retPt(Lp/Pt;)Lp/Pt;").returns().kind());
        assertSummary(c, "p.G#retPt(Lp/Pt;)Lp/Pt;", List.of(), List.of());
        // static int valueField(Wrap w) { return w.pt.x; }   reads (P(0), .pt, .x): reads: [w]
        Checked d = check(g("valueField").p("w", Cls.WRAP_T).ret("I").local("t", Cls.PT_T).local("x", "I")
                .body(getF("t", "w", "p.Wrap", "pt"), getF("x", "t", "p.Pt", "x"), ret(v("x"))));
        assertSummary(d, "p.G#valueField(Lp/Wrap;)I", List.of("w"), List.of());
    }

    // ---- fresh-allocations: a new object moves into a field (example 11) -----------------------------------------------------------

    @Test
    void aFreshArrayMovesIntoAFieldOfThis() {
        // void resetW(int n) { this.w = new int[n]; }   writes: [this]
        Checked c = check(inst("p.Box", "resetW").p("n", "I").local("t", "[I")
                .body(newArr("t", "[I", v("n")), putF("this", "p.Box", "w", v("t")), retVoid()));
        assertSummary(c, "p.Box#resetW(I)V", List.of(), List.of("this"));
    }

    @Test
    void afterTheMoveTheLocalIsBoundToTheField() {
        // void resetWrite() { int[] t = new int[4]; this.w = t; t[0] = 1; }   after the move t is Ref((P(0), .w)); reads: [this], writes: [this]
        Checked c = check(inst("p.Box", "resetWrite").local("t", "[I")
                .body(newArr("t", "[I", n(4)), putF("this", "p.Box", "w", v("t")), put("t", n(0), n(1)), retVoid()));
        assertSummary(c, "p.Box#resetWrite()V", List.of("this"), List.of("this"));
    }

    @Test
    void theSameFreshArrayStoredIntoTwoFieldsIsAliasStore() {
        // static void moveTwice(Box a, Box b) { int[] t = new int[4]; a.w = t; b.w = t; }
        Checked c = check(g("moveTwice").p("a", Cls.BOX_T).p("b", Cls.BOX_T).local("t", "[I")
                .body(newArr("t", "[I", n(4)), putF("a", "p.Box", "w", v("t")), putF("b", "p.Box", "w", v("t")), retVoid()));
        assertRejected(c, "p.G#moveTwice(Lp/Box;Lp/Box;)V", "ALIAS_STORE");
    }

    @Test
    void aFreshArrayReturnedAfterItWasMovedIntoAFieldIsAliasReturn() {
        // int[] moveRet() { int[] t = new int[4]; this.w = t; return t; }
        Checked c = check(inst("p.Box", "moveRet").ret("[I").local("t", "[I")
                .body(newArr("t", "[I", n(4)), putF("this", "p.Box", "w", v("t")), retRef("t")));
        assertRejected(c, "p.Box#moveRet()[I", "ALIAS_RETURN");
    }

    @Test
    void aFreshObjectMovesIntoAFieldOnce() {
        // static void makeStore(Cell c) { Box t = new Box(); c.b = t; }   (the constructor's call is M4-T2b's)
        Checked c = check(g("makeStore").p("c", Cls.CELL_T).local("t", Cls.BOX_T).body(newObj("t", "p.Box"), putF("c", "p.Cell", "b", v("t")), retVoid()));
        assertSummary(c, "p.G#makeStore(Lp/Cell;)V", List.of(), List.of("c"));
    }

    @Test
    void aFreshObjectStoredIntoTwoFieldsIsAliasStore() {
        // static void makeTwice(Cell c, Cell d) { Box t = new Box(); c.b = t; d.b = t; }
        Checked c = check(g("makeTwice").p("c", Cls.CELL_T).p("d", Cls.CELL_T).local("t", Cls.BOX_T)
                .body(newObj("t", "p.Box"), putF("c", "p.Cell", "b", v("t")), putF("d", "p.Cell", "b", v("t")), retVoid()));
        assertRejected(c, "p.G#makeTwice(Lp/Cell;Lp/Cell;)V", "ALIAS_STORE");
    }

    @Test
    void theLocalOfAMovedObjectFollowsItIntoTheField() {
        // static void makeThenWrite(Cell c) { Box t = new Box(); c.b = t; t.x = 9; }   t is Ref((P(0), .b)) after the move
        Checked c = check(g("makeThenWrite").p("c", Cls.CELL_T).local("t", Cls.BOX_T)
                .body(newObj("t", "p.Box"), putF("c", "p.Cell", "b", v("t")), putF("t", "p.Box", "x", n(9)), retVoid()));
        assertSummary(c, "p.G#makeThenWrite(Lp/Cell;)V", List.of(), List.of("c"));
    }

    @Test
    void aFreshObjectReturnedIsFreshAndOneThatMovedIsAliasReturn() {
        // static Box make() { return new Box(); }   returns: fresh
        Checked c = check(g("make").ret(Cls.BOX_T).local("t", Cls.BOX_T).body(newObj("t", "p.Box"), retRef("t")));
        assertEquals("fresh", T.accepted(c, "p.G#make()Lp/Box;").returns().kind());
        // static Box makeMoveRet(Cell c) { Box t = new Box(); c.b = t; return t; }
        Checked d = check(g("makeMoveRet").p("c", Cls.CELL_T).ret(Cls.BOX_T).local("t", Cls.BOX_T)
                .body(newObj("t", "p.Box"), putF("c", "p.Cell", "b", v("t")), retRef("t")));
        assertRejected(d, "p.G#makeMoveRet(Lp/Cell;)Lp/Box;", "ALIAS_RETURN");
    }

    @Test
    void aPartOfAFreshObjectMayBeReturnedAsInM3() {
        // static int[] part() { Box t = new Box(); int[] u = t.w; return u; }   a path rooted at A(s) is not rooted at a parameter (decision "M4-T3a", item 10)
        Checked c = check(g("part").ret("[I").local("t", Cls.BOX_T).local("u", "[I").body(newObj("t", "p.Box"), getF("u", "t", "p.Box", "w"), retRef("u")));
        assertEquals("fresh", T.accepted(c, "p.G#part()[I").returns().kind());
    }

    // ---- access-paths and merge-paths through fields (example 12) -----------------------------------------------------------------

    @Test
    void aStoreIntoAFieldEndsThePathThroughIt() {
        // static void staleField(Box b) { int[] t = b.w; b.w = new int[2]; t[0] = 1; }
        Checked c = check(g("staleField").p("b", Cls.BOX_T).local("t", "[I").local("u", "[I")
                .body(getF("t", "b", "p.Box", "w"), newArr("u", "[I", n(2)), putF("b", "p.Box", "w", v("u")), put("t", n(0), n(1)), retVoid()));
        assertRejected(c, "p.G#staleField(Lp/Box;)V", "AMBIGUOUS_PATH");
    }

    @Test
    void aStoreIntoAnotherFieldLeavesThePathAlone() {
        // two fields are two slots: t = c.m; c.b = new Box(); r = t[0]; r[0] = 1 goes on through the path (P(0), .m, [0])
        Checked c = check(g("otherField").p("c", Cls.CELL_T).local("t", "[[I").local("u", Cls.BOX_T).local("r", "[I")
                .body(getF("t", "c", "p.Cell", "m"), newObj("u", "p.Box"), putF("c", "p.Cell", "b", v("u")), get("r", "t", n(0)), put("r", n(0), n(1)), retVoid()));
        assertSummary(c, "p.G#otherField(Lp/Cell;)V", List.of("c"), List.of("c"));
    }

    @Test
    void aStoreIntoTheSameFieldEndsAPathThatGoesBelowIt() {
        // t = c.m; c.m = new int[1][1]; r = t[0]: the move into .m covers (P(0), .m), so t is stale
        Checked c = check(g("sameField").p("c", Cls.CELL_T).local("t", "[[I").local("u", "[[I").local("r", "[I")
                .body(getF("t", "c", "p.Cell", "m"), T.newArrN("u", "[[I", n(1), n(1)), putF("c", "p.Cell", "m", v("u")), get("r", "t", n(0)), retVoid()));
        assertRejected(c, "p.G#sameField(Lp/Cell;)V", "AMBIGUOUS_PATH");
    }

    @Test
    void aCopyIntoAValueSlotEndsThePathThroughIt() {
        // static int staleValue(Wrap w, Pt p) { Pt t = w.pt; w.pt = p; return t.x; }   the copy covers (P(0), .pt): t names the old object, the model reads the new
        Checked c = check(g("staleValue").p("w", Cls.WRAP_T).p("p", Cls.PT_T).ret("I").local("t", Cls.PT_T).local("x", "I")
                .body(getF("t", "w", "p.Wrap", "pt"), putF("w", "p.Wrap", "pt", v("p")), at(7, getF("x", "t", "p.Pt", "x")), ret(v("x"))));
        assertRejected(c, "p.G#staleValue(Lp/Wrap;Lp/Pt;)I", "AMBIGUOUS_PATH@7");
        // a store into another field of the same object, a scalar one, ends nothing: two slots
        Checked d = check(g("otherSlot").p("w", Cls.WRAP_T).ret("I").local("t", Cls.PT_T).local("x", "I")
                .body(getF("t", "w", "p.Wrap", "pt"), putF("w", "p.Wrap", "n", n(1)), getF("x", "t", "p.Pt", "x"), ret(v("x"))));
        assertSummary(d, "p.G#otherSlot(Lp/Wrap;)I", List.of("w"), List.of("w"));
    }

    @Test
    void twoDifferentParametersFieldsAreTwoPaths() {
        // static void ambig(Box a, Box b, boolean c) { int[] t = c ? a.w : b.w; t[0] = 1; }   {(P(0), .w)} ⊔ {(P(1), .w)}
        Checked c = check(g("ambig").p("a", Cls.BOX_T).p("b", Cls.BOX_T).p("c", "Z").local("t", "[I")
                .body(iff(T.ne(v("c_c"), n(0)), T.seq(getF("t", "a", "p.Box", "w")), T.seq(getF("t", "b", "p.Box", "w"))), put("t", n(0), n(1)), retVoid()));
        assertRejected(c, "p.G#ambig(Lp/Box;Lp/Box;Z)V", "AMBIGUOUS_PATH");
    }

    @Test
    void theSameFieldOfTheSameObjectMeetingIsOnePath() {
        // t = c ? a.w : a.w; t[0] = 1: one path at the join
        Checked c = check(g("same").p("a", Cls.BOX_T).p("c", "Z").local("t", "[I")
                .body(iff(T.ne(v("c_c"), n(0)), T.seq(getF("t", "a", "p.Box", "w")), T.seq(getF("t", "a", "p.Box", "w"))), put("t", n(0), n(1)), retVoid()));
        assertSummary(c, "p.G#same(Lp/Box;Z)V", List.of("a"), List.of("a"));
    }

    @Test
    void anAssignmentToTheLocalOfABaseDoesNotEndAFieldPath() {
        // a field step has no expression, so no assignment to a local ends it: t = b.w; b = other; t[0] = 1 is the path (P(0), .w) still,
        // because the binding of the parameter's local is a root, not a local (section 4, "Paths")
        Checked c = check(g("rebind").p("b", Cls.BOX_T).p("o", Cls.BOX_T).local("t", "[I")
                .body(getF("t", "b", "p.Box", "w"), copy("b", "o"), put("t", n(0), n(1)), retVoid()));
        assertSummary(c, "p.G#rebind(Lp/Box;Lp/Box;)V", List.of("b"), List.of("b"));
    }

    @Test
    void aWriteOfTheFieldOfAnotherObjectThroughACopyOfTheParameterIsStillAWriteOfThatParameter() {
        // static void viaCopy(Box b) { Box u = b; u.x = 3; }   u := b, so the write is at (P(0), .x)
        Checked c = check(g("viaCopy").p("b", Cls.BOX_T).local("u", Cls.BOX_T).body(copy("u", "b"), putF("u", "p.Box", "x", n(3)), retVoid()));
        assertSummary(c, "p.G#viaCopy(Lp/Box;)V", List.of(), List.of("b"));
    }

    @Test
    void aFieldPathAndAnIndexPathNeverCover() {
        // the slot (P(0), .b) and the path (P(0), [0]) cannot be one place: an index step and a field step never equal
        PathStep field = PathStep.field("b");
        PathStep index = PathStep.index(n(0));
        Root p0 = Root.param(0);
        assertEquals(false, MethodAnalysis.covered(new Path(p0, List.of(field)), new Path(p0, List.of(index))));
        assertEquals(false, MethodAnalysis.covered(new Path(p0, List.of(index)), new Path(p0, List.of(field))));
        assertEquals(true, MethodAnalysis.covered(new Path(p0, List.of(field)), new Path(p0, List.of(field, index))));
        assertEquals(false, MethodAnalysis.covered(new Path(p0, List.of(field)), new Path(p0, List.of(PathStep.field("m")))));
        assertEquals(true, MethodAnalysis.covered(new Path(p0, List.of(PathStep.index(v("i")))), new Path(p0, List.of(PathStep.index(v("j"))))));
        assertEquals(false, MethodAnalysis.covered(new Path(p0, List.of(PathStep.index(n(0)))), new Path(p0, List.of(PathStep.index(n(1))))));
    }
}
