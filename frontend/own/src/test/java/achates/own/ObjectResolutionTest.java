package achates.own;

import static achates.own.T.assertRejected;
import static achates.own.T.at;
import static achates.own.T.copy;
import static achates.own.T.ctor;
import static achates.own.T.g;
import static achates.own.T.get;
import static achates.own.T.getF;
import static achates.own.T.n;
import static achates.own.T.newArr;
import static achates.own.T.newObj;
import static achates.own.T.put;
import static achates.own.T.putF;
import static achates.own.T.retVoid;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * What the emitter reads for objects (docs/ownership.md section 9): a {@code new} is an allocation with a root, a store of a fresh object into a field is
 * a move of that root, a store of a value-class object is a copy, and a path goes through fields. Also the receiver of a constructor, which is a
 * parameter of the analysis like another: it can be rebound, and the constructor's {@code DA} follows the path {@code (P(0))} and nothing else.
 */
@Tag("fast")
class ObjectResolutionTest {
    private static final StmtAddr BODY = StmtAddr.list(-1);

    private static MethodResolution resolution(Checked c, String id) {
        MethodResolution r = c.resolutions().get(id);
        assertTrue(r != null, id + " has no resolution");
        return r;
    }

    private static Checked check(T.M... ms) {
        return T.check(Cls.ALL, ms);
    }

    @Test
    void aNewIsAnAllocationAndTheStoreIntoAFieldMovesItsRoot() {
        // body: [0] t = new Box [1] nonnull c [2] c.b = t [3] return
        Checked c = check(g("makeStore").p("c", Cls.CELL_T).local("t", Cls.BOX_T).body(newObj("t", "p.Box"), putF("c", "p.Cell", "b", v("t")), retVoid()));
        MethodResolution r = resolution(c, "p.G#makeStore(Lp/Cell;)V");
        assertEquals(Optional.of(Root.alloc(0)), r.at(BODY.at(0)).orElseThrow().allocates());
        StatementFacts store = r.at(BODY.at(2)).orElseThrow();
        assertEquals(Optional.of(Root.alloc(0)), store.moves());
        assertFalse(store.copies());
        assertEquals(new Bound.Ref(new Path(Root.alloc(0), List.of())), store.use("t").orElseThrow());
        assertEquals(new Bound.Ref(new Path(Root.param(0), List.of())), store.use("c").orElseThrow());
    }

    @Test
    void theStoreOfAValueClassObjectIsACopyAndMovesNothing() {
        // static void setPt(Wrap w, Pt p) { w.pt = p; }
        Checked c = check(g("setPt").p("w", Cls.WRAP_T).p("p", Cls.PT_T).body(putF("w", "p.Wrap", "pt", v("p")), retVoid()));
        StatementFacts store = resolution(c, "p.G#setPt(Lp/Wrap;Lp/Pt;)V").at(BODY.at(1)).orElseThrow();
        assertTrue(store.copies());
        assertEquals(Optional.empty(), store.moves());
        assertEquals(new Bound.Ref(new Path(Root.param(1), List.of())), store.use("p").orElseThrow());
    }

    @Test
    void aPathGoesThroughAFieldAndThenAnIndex() {
        // int[] t = this.w; t[0] = 1:  body: [0] nonnull this [1] t = this.w [2] nonnull t [3] check.index t 0 [4] t[0] = 1
        Checked c = check(T.inst("p.Box", "poke").local("t", "[I").body(getF("t", "this", "p.Box", "w"), put("t", n(0), n(1)), retVoid()));
        MethodResolution r = resolution(c, "p.Box#poke()V");
        Bound b = r.at(BODY.at(4)).orElseThrow().use("t").orElseThrow();
        assertEquals(new Bound.Ref(new Path(Root.param(0), List.of(PathStep.field("w")))), b);
        assertEquals(new Bound.Ref(new Path(Root.param(0), List.of())), r.at(BODY.at(1)).orElseThrow().use("this").orElseThrow());
    }

    @Test
    void stepsIsTheAccessorOfM3AndRefusesAPathThroughAField() {
        // a consumer that knows arrays only (the reviewer's tools of M3 read `steps()` as index expressions) gets them, and a path with a field is not theirs
        Path rows = new Path(Root.param(0), List.of(PathStep.index(n(0)), PathStep.index(v("i"))));
        assertEquals(List.of(n(0), v("i")), rows.steps());
        Path viaField = new Path(Root.param(0), List.of(PathStep.field("m"), PathStep.index(n(0))));
        IllegalStateException e = org.junit.jupiter.api.Assertions.assertThrows(IllegalStateException.class, viaField::steps);
        assertTrue(e.getMessage().contains("goes through the field m") && e.getMessage().contains("parts()"), e.getMessage());
        assertEquals(List.of(PathStep.field("m"), PathStep.index(n(0))), viaField.parts());
        assertEquals(List.of(), new Path(Root.alloc(1), List.of()).steps());
    }

    @Test
    void aRowOfAFieldIsAFieldStepThenAnIndexStep() {
        // static void deep(Cell c) { int[] r = c.m[0]; r[0] = 1; }   (the row is read through a local that holds the field)
        Checked c = check(g("deep").p("c", Cls.CELL_T).local("t", "[[I").local("r", "[I").body(getF("t", "c", "p.Cell", "m"), get("r", "t", n(0)), put("r", n(0), n(1)), retVoid()));
        MethodResolution res = resolution(c, "p.G#deep(Lp/Cell;)V");
        // the store: body [0] nonnull c [1] t = c.m [2] nonnull t [3] check.index t 0 [4] r = t[0] [5] nonnull r [6] check.index r 0 [7] r[0] = 1
        Bound b = res.at(BODY.at(7)).orElseThrow().use("r").orElseThrow();
        assertEquals(new Bound.Ref(new Path(Root.param(0), List.of(PathStep.field("m"), PathStep.index(n(0))))), b);
    }

    @Test
    void theLocalOfAMovedObjectIsBoundToTheFieldAfterTheMove() {
        // Box t = new Box(); c.b = t; t.x = 9:  after the move t is Ref((P(0), .b))
        Checked c = check(g("makeThenWrite").p("c", Cls.CELL_T).local("t", Cls.BOX_T)
                .body(newObj("t", "p.Box"), putF("c", "p.Cell", "b", v("t")), putF("t", "p.Box", "x", n(9)), retVoid()));
        MethodResolution r = resolution(c, "p.G#makeThenWrite(Lp/Cell;)V");
        // body: [0] t = new [1] nonnull c [2] c.b = t [3] nonnull t [4] t.x = 9 [5] return
        assertEquals(new Bound.Ref(new Path(Root.param(0), List.of(PathStep.field("b")))), r.at(BODY.at(4)).orElseThrow().use("t").orElseThrow());
    }

    @Test
    void aStatementInTheUnreachableStateHasNoEntry() {
        // static void dead(Box b) { Box t = null; t.x = 1; }   body: [0] t = null [1] nonnull t [2] nonnull t [3] t.x = 1: the first check is certain to throw
        Checked c = check(g("dead").p("b", Cls.BOX_T).local("t", Cls.BOX_T).body(T.setNull("t", Cls.BOX_T), putF("t", "p.Box", "x", n(1)), retVoid()));
        MethodResolution r = resolution(c, "p.G#dead(Lp/Box;)V");
        assertTrue(r.at(BODY.at(1)).isPresent(), "the check that throws is reached");
        assertEquals(Optional.empty(), r.at(BODY.at(2)));
        assertEquals(Optional.empty(), r.at(BODY.at(3)));
    }

    // ---- the receiver of a constructor is a root that can be rebound, and DA follows the path (P(0)) only ------------------------------

    @Test
    void aReceiverThatIsAssignedAnotherObjectIsNotTheReceiverAnyMore() {
        // Box(Box o, int n): `this = o; this.w = new int[n]` stores into o, and the object that is being built keeps w unset
        Checked c = T.check(Cls.ALL, ctor("p.Box").p("o", Cls.BOX_T).p("n", "I").local("t", "[I")
                .body(copy("this", "o"), newArr("t", "[I", v("n")), putF("this", "p.Box", "w", v("t")), at(8, retVoid())));
        assertRejected(c, "p.Box#<init>(Lp/Box;I)V", "NULLABLE_FIELD@8");
    }

    @Test
    void aValueClassConstructorWhoseThisIsReboundWritesAFieldOfAnotherInstance() {
        // Pt(Pt o) { this = o; this.x = 1; … }: the store goes through o, which is not the receiver (rule 4)
        Checked c = T.check(Cls.ALL, ctor("p.Pt").p("o", Cls.PT_T).body(copy("this", "o"), at(4, putF("this", "p.Pt", "x", n(1))), retVoid()));
        assertRejected(c, "p.Pt#<init>(Lp/Pt;)V", "NULLABLE_FIELD@4");
    }

    @Test
    void aReceiverCopiedToALocalIsTheSamePathWhetherItIsReadThroughOneNameOrTheOther() {
        // Box u = this; u.w = new int[n]; this.w is then in DA (the path is (P(0)) for both names)
        Checked c = T.check(Cls.ALL, ctor("p.Box").p("n", "I").local("u", Cls.BOX_T).local("t", "[I").local("s", "[I")
                .body(copy("u", "this"), newArr("t", "[I", v("n")), putF("u", "p.Box", "w", v("t")), getF("s", "this", "p.Box", "w"), retVoid()));
        T.accepted(c, "p.Box#<init>(I)V");
    }
}
