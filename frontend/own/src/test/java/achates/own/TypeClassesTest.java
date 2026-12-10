package achates.own;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The type classes of docs/ownership.md section 3, decided from the class records: value, owned and open; the least fixed point of the first two rules;
 * and the one place where the class condition is asked ({@link TypeClasses#plain}).
 */
@Tag("fast")
class TypeClassesTest {
    private static TypeClasses of(Ir.ClassRecord... cs) {
        return new TypeClasses(List.of(cs));
    }

    private static TypeClasses.Kind kindOf(TypeClasses t, Ir.ClassRecord c) {
        return t.kind(c.name());
    }

    @Test
    void theExampleClassesOfSection11HaveTheKindsThatTheTextGivesThem() {
        TypeClasses t = new TypeClasses(Cls.ALL);
        assertEquals(TypeClasses.Kind.OWNED, kindOf(t, Cls.BOX));
        assertEquals(TypeClasses.Kind.VALUE, kindOf(t, Cls.PT));
        assertEquals(TypeClasses.Kind.OWNED, kindOf(t, Cls.CELL));
        assertEquals(TypeClasses.Kind.OWNED, kindOf(t, Cls.WRAP));
        assertEquals(TypeClasses.Kind.VALUE, kindOf(t, Cls.SEG));
        assertEquals(TypeClasses.Kind.OWNED, kindOf(t, Cls.HOLD));
        assertEquals(TypeClasses.Kind.OPEN, kindOf(t, Cls.BASE));
        assertEquals(TypeClasses.Kind.OPEN, kindOf(t, Cls.BOXED));
        assertEquals(TypeClasses.Kind.OPEN, kindOf(t, Cls.NODE));
    }

    @Test
    void aClassWithNoFieldsIsAValueClassAndAClassWithNoRecordIsOpen() {
        TypeClasses t = of(T.finalCls("p.E"));
        assertEquals(TypeClasses.Kind.VALUE, t.kind("p.E"));
        assertEquals(TypeClasses.Kind.OPEN, t.kind("p.Unknown"));
        assertEquals(TypeClasses.Kind.OPEN, TypeClasses.NONE.kind("p.E"));
    }

    @Test
    void theValueFormatNameGuardPrecedesTheFixedPointIncludingContainingTypes() {
        for (String name : List.of("spec.module-info", "p.π", "p.8C", "p.C-name", "p.C\u0085", "p..C", ".C", "p.C.", "")) {
            for (Ir.ClassKind kind : List.of(Ir.ClassKind.FINAL, Ir.ClassKind.CLASS)) {
                Ir.ClassRecord bad = T.cls(name, kind, "java.lang.Object", T.fld("x", "I", true));
                Ir.ClassRecord container = T.finalCls("p.Container", T.fld("c", "L" + name.replace('.', '/') + ";", true));
                TypeClasses t = of(bad, container);
                assertFalse(t.plain(bad), name);
                assertEquals(TypeClasses.Kind.OPEN, t.kind(name), name);
                assertEquals(TypeClasses.Kind.OPEN, t.kind("p.Container"), name);
            }
        }
        for (String name : List.of("C", "_", "$", "p._$C012", "p.C$Nested", "a.b.C")) {
            assertEquals(TypeClasses.Kind.VALUE, of(T.finalCls(name)).kind(name), name);
            assertEquals(TypeClasses.Kind.OWNED, of(T.finalCls(name, T.fld("a", "[I", false))).kind(name), name);
        }
    }

    @Test
    void theClassConditionIsFinalWithObjectOrRecordOrAnUnextendedClassWithObject() {
        // every field is final and scalar, so only the class condition decides
        for (Ir.ClassKind k : Ir.ClassKind.values()) {
            for (String sup : List.of("java.lang.Object", "java.lang.Record", "java.lang.Number", "p.Other")) {
                Ir.ClassRecord c = T.cls("p.C", k, sup, T.fld("x", "I", true));
                boolean plain = (k == Ir.ClassKind.FINAL && (sup.equals("java.lang.Object") || sup.equals("java.lang.Record")))
                        || (k == Ir.ClassKind.CLASS && sup.equals("java.lang.Object"));
                assertEquals(plain, of(c).plain(c), k + " " + sup);
                assertEquals(plain ? TypeClasses.Kind.VALUE : TypeClasses.Kind.OPEN, of(c).kind("p.C"), k + " " + sup);
            }
        }
    }

    @Test
    void aValueClassNeedsEveryFieldFinalAndScalarOrAValueClass() {
        // a non-final scalar field makes the class owned, never a value class
        assertEquals(TypeClasses.Kind.OWNED, of(T.finalCls("p.C", T.fld("x", "I", false))).kind("p.C"));
        // a final field of an array type makes it owned
        assertEquals(TypeClasses.Kind.OWNED, of(T.finalCls("p.C", T.fld("a", "[I", true))).kind("p.C"));
        // a record whose components are scalars is a value class, and one with an array component is owned
        assertEquals(TypeClasses.Kind.VALUE, of(T.cls("p.R", Ir.ClassKind.FINAL, "java.lang.Record", T.fld("a", "I", true), T.fld("b", "J", true))).kind("p.R"));
        assertEquals(TypeClasses.Kind.OWNED, of(T.cls("p.R", Ir.ClassKind.FINAL, "java.lang.Record", T.fld("a", "[I", true))).kind("p.R"));
        // all six scalar types
        assertEquals(TypeClasses.Kind.VALUE, of(T.finalCls("p.S", T.fld("z", "Z", true), T.fld("b", "B", true), T.fld("s", "S", true), T.fld("c", "C", true),
                T.fld("i", "I", true), T.fld("j", "J", true))).kind("p.S"));
    }

    @Test
    void anOwnedClassNeedsFieldsOfAScalarAPrimitiveArrayOrAValueOrOwnedClass() {
        // a field of another type (a String, a boxed number, a float, an array of classes, an open class) makes the class open
        for (String type : List.of("Ljava/lang/String;", "Ljava/lang/Integer;", "F", "D", "[F", "[Lp/Pt;", "Lp/Base;", "Lp/Unknown;")) {
            TypeClasses t = of(T.finalCls("p.C", T.fld("f", type, false)), Cls.BASE, Cls.DERIVED, Cls.PT);
            assertEquals(TypeClasses.Kind.OPEN, t.kind("p.C"), type);
        }
        // an array of arrays of a primitive leaf, and a field of an owned or value class, are fine
        assertEquals(TypeClasses.Kind.OWNED, of(T.finalCls("p.C", T.fld("f", "[[J", false))).kind("p.C"));
        assertEquals(TypeClasses.Kind.OWNED, of(T.finalCls("p.C", T.fld("f", "Lp/Box;", false)), Cls.BOX).kind("p.C"));
        assertEquals(TypeClasses.Kind.OWNED, of(T.finalCls("p.C", T.fld("f", "Lp/Pt;", false)), Cls.PT).kind("p.C"));
        // a final field of a value class's type is rule 1's (the class is a value class), not rule 2's
        assertEquals(TypeClasses.Kind.VALUE, of(T.finalCls("p.C", T.fld("f", "Lp/Pt;", true)), Cls.PT).kind("p.C"));
    }

    @Test
    void theTwoRulesAreTheLeastFixedPointSoACycleOfFieldTypesIsOpen() {
        // a list node, and two classes that hold each other, are on a cycle: no finite tree has a non-null field of its own type
        TypeClasses t = of(T.finalCls("p.A", T.fld("b", "Lp/B;", false)), T.finalCls("p.B", T.fld("a", "Lp/A;", false)), Cls.NODE);
        assertEquals(TypeClasses.Kind.OPEN, t.kind("p.A"));
        assertEquals(TypeClasses.Kind.OPEN, t.kind("p.B"));
        assertEquals(TypeClasses.Kind.OPEN, t.kind("p.Node"));
        // a class that reaches a cycle is open too
        TypeClasses u = of(T.finalCls("p.Top", T.fld("n", "Lp/Node;", false)), Cls.NODE);
        assertEquals(TypeClasses.Kind.OPEN, u.kind("p.Top"));
    }

    @Test
    void theKindDoesNotDependOnTheOrderOfTheRecords() {
        // Seg's fields are Pt (a value class) and Hold's is Seg: the classes are classified in whatever order the records come in
        List<Ir.ClassRecord> all = new ArrayList<>(List.of(Cls.HOLD, Cls.SEG, Cls.PT, Cls.WRAP, Cls.CELL, Cls.BOX));
        for (int rot = 0; rot < all.size(); rot++) {
            List<Ir.ClassRecord> order = new ArrayList<>(all);
            java.util.Collections.rotate(order, rot);
            TypeClasses t = new TypeClasses(order);
            assertEquals(TypeClasses.Kind.VALUE, t.kind("p.Seg"), "rotation " + rot);
            assertEquals(TypeClasses.Kind.OWNED, t.kind("p.Hold"), "rotation " + rot);
            assertEquals(TypeClasses.Kind.VALUE, t.kind("p.Pt"), "rotation " + rot);
        }
        // a class whose field is a value class is a value class only if the field is final, whatever the order
        TypeClasses t = of(T.finalCls("p.Q", T.fld("pt", "Lp/Pt;", false)), Cls.PT);
        assertEquals(TypeClasses.Kind.OWNED, t.kind("p.Q"));
    }

    @Test
    void thePredicatesOnTypes() {
        TypeClasses t = new TypeClasses(Cls.ALL);
        Ir.Type box = Ir.Type.valueOf(Cls.BOX_T);
        Ir.Type pt = Ir.Type.valueOf(Cls.PT_T);
        Ir.Type base = Ir.Type.valueOf(Cls.BASE_T);
        Ir.Type arr = Ir.Type.valueOf("[[I");
        assertTrue(t.isTracked(box) && t.isTracked(arr));
        assertFalse(t.isTracked(pt) || t.isTracked(base) || t.isTracked(Ir.Type.I));
        assertTrue(t.isValueClass(pt) && !t.isValueClass(box) && !t.isValueClass(arr));
        assertTrue(t.isOwnedClass(box) && !t.isOwnedClass(pt));
        assertTrue(t.supported(box, false) && t.supported(pt, false) && t.supported(arr, false) && t.supported(Ir.Type.I, false));
        assertFalse(t.supported(base, false));
        assertFalse(t.supported(Ir.Type.V, false));
        assertTrue(t.supported(Ir.Type.V, true));
    }

    @Test
    void theFieldsOfAClassAndTheOnesAConstructorMustAssign() {
        TypeClasses t = new TypeClasses(Cls.ALL);
        assertEquals(Ir.Type.I, t.fieldType("p.Box", "x"));
        assertEquals(Ir.Type.valueOf("[I"), t.fieldType("p.Box", "w"));
        assertEquals(Ir.Type.valueOf(Cls.BOX_T), t.fieldType("p.Cell", "b"));
        // the fields of an array or class type, in the order of the record; a scalar field is not one
        assertEquals(List.of("w"), t.referenceFields("p.Box"));
        assertEquals(List.of("b", "m"), t.referenceFields("p.Cell"));
        assertEquals(List.of(), t.referenceFields("p.Pt"));
        assertEquals(List.of("pt"), t.referenceFields("p.Wrap"));
        assertEquals(List.of(), t.referenceFields("p.Unknown"));
    }

    @Test
    void aFieldThatTheRecordsDoNotHaveIsAnInternalErrorAndNotAVerdict() {
        TypeClasses t = new TypeClasses(Cls.ALL);
        org.junit.jupiter.api.Assertions.assertThrows(IllegalStateException.class, () -> t.fieldType("p.Box", "nope"));
        org.junit.jupiter.api.Assertions.assertThrows(IllegalStateException.class, () -> t.fieldType("p.Nope", "x"));
    }

    @Test
    void theClassFlowOfTwoDifferentClassTypesIsNotAKindOfClass() {
        // a descriptor is the identity of a class type: two of them are equal when their names are
        assertEquals(Ir.Type.valueOf(Cls.BOX_T), new Ir.ClassType("p.Box"));
        assertFalse(Set.of(Ir.Type.valueOf(Cls.BOX_T)).contains(Ir.Type.valueOf(Cls.PT_T)));
    }
}
