package achates.own;

import static achates.own.T.assertRejected;
import static achates.own.T.assertSummary;
import static achates.own.T.at;
import static achates.own.T.copy;
import static achates.own.T.g;
import static achates.own.T.getF;
import static achates.own.T.iff;
import static achates.own.T.n;
import static achates.own.T.newObj;
import static achates.own.T.putF;
import static achates.own.T.ret;
import static achates.own.T.retRef;
import static achates.own.T.retVoid;
import static achates.own.T.set;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertEquals;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The rule {@code type-classes} (docs/ownership.md section 6; example 13 of section 11, and "Class flow" of section 3): value classes, owned classes
 * and arrays are types; a class that is open is {@code UNSUPPORTED_TYPE:<descriptor>}, once for each distinct descriptor and with no line; a value of one
 * class that flows into a place of another is {@code UNSUPPORTED_TYPE:<descriptor of the place>} at the statement.
 */
@Tag("fast")
class TypeRulesTest {
    private static Checked check(T.M... ms) {
        return T.check(Cls.ALL, ms);
    }

    // ---- accepts (example 13) --------------------------------------------------------------------------------------------------

    @Test
    void aValueClassIsReadAsAParameter() {
        // static int sumPt(Pt p) { return p.x + p.y; }   reads: [p]
        Checked c = check(g("sumPt").p("p", Cls.PT_T).ret("I").local("a", "I").local("b", "I")
                .body(getF("a", "p", "p.Pt", "x"), getF("b", "p", "p.Pt", "y"), ret(T.add(v("a"), v("b")))));
        assertSummary(c, "p.G#sumPt(Lp/Pt;)I", List.of("p"), List.of());
        assertEquals(List.of("nonnull(p)", "unshared(p)", "clinit_ok", "no_stack_overflow", "no_oom"), T.accepted(c, "p.G#sumPt(Lp/Pt;)I").assumes());
    }

    @Test
    void aValueIsCopiedIntoAFieldAndMayBeStoredMoreThanOnce() {
        // static void setPt(Wrap w, Pt p) { w.pt = p; }   the copy of a value; writes: [w]
        Checked c = check(g("setPt").p("w", Cls.WRAP_T).p("p", Cls.PT_T).body(putF("w", "p.Wrap", "pt", v("p")), retVoid()));
        assertSummary(c, "p.G#setPt(Lp/Wrap;Lp/Pt;)V", List.of(), List.of("w"));
        // static void setPtTwice(Wrap w, Wrap u, Pt p) { w.pt = p; u.pt = p; }   p is stored twice, a value is shared freely; writes: [w, u]
        Checked d = check(g("setPtTwice").p("w", Cls.WRAP_T).p("u", Cls.WRAP_T).p("p", Cls.PT_T)
                .body(putF("w", "p.Wrap", "pt", v("p")), putF("u", "p.Wrap", "pt", v("p")), retVoid()));
        assertSummary(d, "p.G#setPtTwice(Lp/Wrap;Lp/Wrap;Lp/Pt;)V", List.of(), List.of("w", "u"));
    }

    @Test
    void theFieldOfAValueClassThatTheCopyHoldsIsStillAValue() {
        // static int through(Wrap w, Seg s) : reads of Seg's fields, a Pt of a Seg
        Checked c = check(g("through").p("s", Cls.SEG_T).ret("I").local("a", Cls.PT_T).local("x", "I")
                .body(getF("a", "s", "p.Seg", "a"), getF("x", "a", "p.Pt", "x"), ret(v("x"))));
        assertSummary(c, "p.G#through(Lp/Seg;)I", List.of("s"), List.of());
    }

    // ---- rejects: an open class (example 13) -------------------------------------------------------------------------------------

    @Test
    void aNonFinalClassThatARecordExtendsIsUnsupportedType() {
        // static int useBase(Base b) { return b.v; }
        Checked c = check(g("useBase").p("b", Cls.BASE_T).ret("I").local("x", "I").body(getF("x", "b", "p.Base", "v"), ret(v("x"))));
        assertRejected(c, "p.G#useBase(Lp/Base;)I", "UNSUPPORTED_TYPE:Lp/Base;");
    }

    @Test
    void aClassWithAFieldOfAnotherTypeIsUnsupportedType() {
        // static int useBoxed(Boxed b) { return 0; }
        Checked c = check(g("useBoxed").p("b", "Lp/Boxed;").ret("I").body(ret(n(0))));
        assertRejected(c, "p.G#useBoxed(Lp/Boxed;)I", "UNSUPPORTED_TYPE:Lp/Boxed;");
    }

    @Test
    void aClassOnACycleOfFieldTypesIsUnsupportedType() {
        // static int useNode(Node n) { return 0; }
        Checked c = check(g("useNode").p("n", "Lp/Node;").ret("I").body(ret(n(0))));
        assertRejected(c, "p.G#useNode(Lp/Node;)I", "UNSUPPORTED_TYPE:Lp/Node;");
    }

    @Test
    void aLocalOfAnOpenClassIsUnsupportedTypeAndSoIsAResultAndAConst() {
        // static int newBase() { Base t = new Base(); return 0; }   the local's type
        Checked c = check(g("newBase").ret("I").local("t", Cls.BASE_T).body(newObj("t", "p.Base"), ret(n(0))));
        assertRejected(c, "p.G#newBase()I", "UNSUPPORTED_TYPE:Lp/Base;");
        // static Base res() { return null; }   the result's type
        Checked d = check(g("res").ret(Cls.BASE_T).body(ret(T.nulC(Cls.BASE_T))));
        assertRejected(d, "p.G#res()Lp/Base;", "UNSUPPORTED_TYPE:Lp/Base;");
        // a const of an open class's type, and nothing else of that type: `if (null-of-Base == null)`
        Checked e = check(g("onlyConst").ret("I").body(iff(T.nullIsNull(Cls.BASE_T), T.seq(ret(n(1)))), ret(n(0))));
        assertRejected(e, "p.G#onlyConst()I", "UNSUPPORTED_TYPE:Lp/Base;");
    }

    @Test
    void anInterfaceAndAnAbstractClassAreOpen() {
        List<Ir.ClassRecord> u = new ArrayList<>(Cls.ALL);
        u.add(T.cls("p.Shape", Ir.ClassKind.INTERFACE, "java.lang.Object"));
        u.add(T.cls("p.Abs", Ir.ClassKind.ABSTRACT, "java.lang.Object"));
        Checked c = T.check(u, g("shape").p("s", "Lp/Shape;").p("a", "Lp/Abs;").ret("I").body(ret(n(0))));
        assertRejected(c, "p.G#shape(Lp/Shape;Lp/Abs;)I", "UNSUPPORTED_TYPE:Lp/Abs;", "UNSUPPORTED_TYPE:Lp/Shape;");
    }

    @Test
    void aClassWithAnotherSuperclassIsOpenWhateverItsFields() {
        List<Ir.ClassRecord> u = new ArrayList<>(Cls.ALL);
        u.add(T.cls("p.Sub", Ir.ClassKind.FINAL, "p.Base", T.fld("y", "I", true)));
        Checked c = T.check(u, g("sub").p("s", "Lp/Sub;").ret("I").body(ret(n(0))));
        assertRejected(c, "p.G#sub(Lp/Sub;)I", "UNSUPPORTED_TYPE:Lp/Sub;");
    }

    @Test
    void severalOpenClassesGiveOneReasonEachAndNoneHasALine() {
        // static int two(Base a, Boxed b, Base c): one reason for each distinct descriptor
        Checked c = check(g("two").p("a", Cls.BASE_T).p("b", "Lp/Boxed;").p("c", Cls.BASE_T).ret("I").body(at(7, ret(n(0)))));
        assertRejected(c, "p.G#two(Lp/Base;Lp/Boxed;Lp/Base;)I", "UNSUPPORTED_TYPE:Lp/Base;", "UNSUPPORTED_TYPE:Lp/Boxed;");
    }

    @Test
    void aMethodThatNamesNoOpenClassIsNotJudgedByTheClassesOfOthers() {
        // the three classes are decided from the records alone, so a method that does not name Base is not touched by it being open
        Checked c = check(g("fine").p("b", Cls.BOX_T).ret("I").body(ret(n(0))), g("bad").p("a", Cls.BASE_T).ret("I").body(ret(n(0))));
        T.accepted(c, "p.G#fine(Lp/Box;)I");
        assertRejected(c, "p.G#bad(Lp/Base;)I", "UNSUPPORTED_TYPE:Lp/Base;");
    }

    // ---- class flow (section 3) -----------------------------------------------------------------------------------------------

    @Test
    void aCopyOfOneClassIntoALocalOfAnotherIsUnsupportedTypeWithTheDescriptorOfThePlace() {
        // Cell x = (a Box): `assign x (load b)`   the IR takes any class type where a class type is expected
        Checked c = check(g("flowCopy").p("b", Cls.BOX_T).local("x", Cls.CELL_T).body(at(4, copy("x", "b")), retVoid()));
        assertRejected(c, "p.G#flowCopy(Lp/Box;)V", "UNSUPPORTED_TYPE:Lp/Cell;@4");
    }

    @Test
    void aFieldReadIntoALocalOfAnotherClassIsUnsupportedType() {
        // Cell x = c.b   (the field's type is Box)
        Checked c = check(g("flowRead").p("c", Cls.CELL_T).local("x", Cls.CELL_T).body(at(4, getF("x", "c", "p.Cell", "b")), retVoid()));
        assertRejected(c, "p.G#flowRead(Lp/Cell;)V", "UNSUPPORTED_TYPE:Lp/Cell;@4");
    }

    @Test
    void aStoreOfOneClassIntoAFieldOfAnotherIsUnsupportedType() {
        // c.b = (a fresh Cell): the field's type is Box
        Checked c = check(g("flowStore").p("c", Cls.CELL_T).local("d", Cls.CELL_T).body(newObj("d", "p.Cell"), at(4, putF("c", "p.Cell", "b", v("d"))), retVoid()));
        assertRejected(c, "p.G#flowStore(Lp/Cell;)V", "UNSUPPORTED_TYPE:Lp/Box;@4");
    }

    @Test
    void aReturnOfOneClassFromAMethodOfAnotherIsUnsupportedType() {
        Checked c = check(g("flowReturn").ret(Cls.BOX_T).local("c", Cls.CELL_T).body(newObj("c", "p.Cell"), at(4, retRef("c"))));
        assertRejected(c, "p.G#flowReturn()Lp/Box;", "UNSUPPORTED_TYPE:Lp/Box;@4");
    }

    @Test
    void aNewOfOneClassIntoALocalOfAnotherIsUnsupportedType() {
        Checked c = check(g("flowNew").local("x", Cls.CELL_T).body(at(4, newObj("x", "p.Box")), retVoid()));
        assertRejected(c, "p.G#flowNew()V", "UNSUPPORTED_TYPE:Lp/Cell;@4");
    }

    @Test
    void sameClassFlowsAndNullFlowsAnywhere() {
        Checked c = check(g("same").p("b", Cls.BOX_T).local("x", Cls.BOX_T).body(copy("x", "b"), retVoid()));
        T.accepted(c, "p.G#same(Lp/Box;)V");
        // a null has no class: `Cell x = (null of Box)` is no flow of a class
        Checked d = check(g("nullFlows").local("x", Cls.CELL_T).body(set("x", T.nulC(Cls.BOX_T)), retVoid()));
        T.accepted(d, "p.G#nullFlows()V");
    }
}
