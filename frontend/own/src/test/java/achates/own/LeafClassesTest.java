package achates.own;

import static achates.own.T.*;
import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The leaf rule and both closed_world triggers, from ownership sections 3 and 8 and example 21. */
@Tag("fast")
class LeafClassesTest {
    private static final Ir.ClassRecord CTR = leaf("p.Ctr", fld("n", "I", false));
    private static final Ir.ClassRecord PT = leaf("p.LPt", fld("x", "I", true));
    private static final Ir.ClassRecord FRAME = finalCls("p.Frame", fld("c", "Lp/Ctr;", false), fld("k", "I", false));
    private static final Ir.ClassRecord OUTER = finalCls("p.Outer", fld("f", "Lp/Frame;", false), fld("z", "I", false));
    private static final Ir.ClassRecord SEG = finalCls("p.LSeg", fld("p", "Lp/LPt;", true));
    private static final Ir.ClassRecord WRAP = finalCls("p.LWrap", fld("p", "Lp/LPt;", false));
    private static final List<Ir.ClassRecord> CLASSES = List.of(CTR, PT, FRAME, OUTER, SEG, WRAP);

    private static Ir.ClassRecord leaf(String name, Ir.FieldRecord... fields) {
        return cls(name, Ir.ClassKind.CLASS, "java.lang.Object", fields);
    }

    private static Checked check(M... methods) {
        return T.check(CLASSES, methods);
    }

    private static void needsWord(Checked c, M m) {
        assertEquals(1, accepted(c, m.id()).assumes().stream().filter("closed_world"::equals).count(), m.id());
    }

    @Test
    void leafClassesUseTheSameFieldRulesAsFinalClasses() {
        Ir.ClassRecord empty = leaf("p.Empty");
        Ir.ClassRecord arrays = leaf("p.Arrays", fld("a", "[[I", true));
        Ir.ClassRecord value = leaf("p.Value", fld("p", "Lp/LPt;", true));
        Ir.ClassRecord owned = leaf("p.Owned", fld("p", "Lp/LPt;", false));
        TypeClasses types = new TypeClasses(List.of(PT, empty, arrays, value, owned));
        for (Ir.ClassRecord c : List.of(PT, empty, value)) {
            assertEquals(TypeClasses.Kind.VALUE, types.kind(c.name()));
            assertTrue(types.isLeaf(c.name()));
            assertFalse(types.isTracked(new Ir.ClassType(c.name())));
        }
        for (Ir.ClassRecord c : List.of(arrays, owned)) {
            assertEquals(TypeClasses.Kind.OWNED, types.kind(c.name()));
            assertTrue(types.isTracked(new Ir.ClassType(c.name())));
        }
    }

    @Test
    void everySubclassRecordMakesTheBaseOpenEvenWhenNoMethodNamesTheSubclass() {
        M use = g("useCtr").p("c", "Lp/Ctr;").ret("I").local("n", "I")
                .body(getF("n", "c", "p.Ctr", "n"), ret(v("n")));
        for (Ir.ClassKind kind : Ir.ClassKind.values()) {
            // Anonymous and local classes are records too; their spelling and their kind do not excuse the superclass edge.
            Ir.ClassRecord sub = cls("p.Ctr$1", kind, "p.Ctr");
            Ir.Document d = doc(List.of(CTR, sub), use);
            assertEquals(List.of("p.Ctr", "p.Ctr$1"), d.classes().stream().map(Ir.ClassRecord::name).toList());
            assertFalse(new TypeClasses(d.classes()).isLeaf("p.Ctr"));
            assertRejected(T.check(d), use.id(), "UNSUPPORTED_TYPE:Lp/Ctr;");
        }
        needsWord(check(use), use); // the same method and base, in a document with no analysed subclass
    }

    @Test
    void inheritanceAbstractInterfacesOtherSuperclassesAndFieldCyclesRemainOpen() {
        for (Ir.ClassKind kind : Ir.ClassKind.values()) {
            for (String sup : List.of("java.lang.Object", "java.lang.Record", "java.lang.Number", "p.Base")) {
                Ir.ClassRecord c = cls("p.C", kind, sup, fld("v", "I", true));
                boolean supported = (kind == Ir.ClassKind.FINAL && Set.of("java.lang.Object", "java.lang.Record").contains(sup))
                        || (kind == Ir.ClassKind.CLASS && sup.equals("java.lang.Object"));
                assertEquals(supported ? TypeClasses.Kind.VALUE : TypeClasses.Kind.OPEN, new TypeClasses(List.of(c)).kind(c.name()));
            }
        }
        Ir.ClassRecord boxed = leaf("p.Boxed", fld("b", "Ljava/lang/Integer;", true));
        Ir.ClassRecord node = leaf("p.Node", fld("next", "Lp/Node;", false));
        Ir.ClassRecord a = leaf("p.A", fld("b", "Lp/B;", true));
        Ir.ClassRecord b = leaf("p.B", fld("a", "Lp/A;", true));
        TypeClasses types = new TypeClasses(List.of(boxed, node, a, b));
        for (Ir.ClassRecord c : List.of(boxed, node, a, b)) {
            assertTrue(types.isLeaf(c.name()));
            assertEquals(TypeClasses.Kind.OPEN, types.kind(c.name()));
        }
        assertFalse(types.namesLeaf(Set.of("p.Missing")));
        // Field closure terminates even on a cycle of final classes, which names no leaf.
        assertFalse(new TypeClasses(List.of(Cls.NODE)).namesLeaf(Set.of("p.Node")));
    }

    @Test
    void borrowedLeafObjectsHaveFootprintAssumptionsAndCannotEscape() {
        M write = g("write").p("a", "Lp/Ctr;").p("b", "Lp/Ctr;")
                .body(putF("a", "p.Ctr", "n", n(1)), putF("b", "p.Ctr", "n", n(2)), retVoid());
        M escape = g("escape").p("a", "Lp/Ctr;").ret("Lp/Ctr;").body(ret(v("a")));
        M store = g("store").p("f", "Lp/Frame;").p("a", "Lp/Ctr;")
                .body(putF("f", "p.Frame", "c", v("a")), retVoid());
        Checked c = check(write, escape, store);
        assertEquals(List.of("a", "b"), accepted(c, write.id()).writes());
        assertEquals(List.of("nonnull(a)", "nonnull(b)", "unshared(a)", "unshared(b)", "disjoint(a, b)",
                "clinit_ok", "closed_world", "no_stack_overflow", "no_oom"), accepted(c, write.id()).assumes());
        assertRejected(c, escape.id(), "ALIAS_RETURN");
        assertRejected(c, store.id(), "ALIAS_STORE");
    }

    @Test
    void leafValueObjectsCanBeReturnedAndCopiedAndFreshOwnedObjectsCanBeMoved() {
        M value = g("value").p("p", "Lp/LPt;").ret("Lp/LPt;").body(ret(v("p")));
        M copy = g("copyValue").p("w", "Lp/LWrap;").p("p", "Lp/LPt;")
                .body(putF("w", "p.LWrap", "p", v("p")), putF("w", "p.LWrap", "p", v("p")), retVoid());
        M move = g("move").p("f", "Lp/Frame;").local("c", "Lp/Ctr;")
                .body(newObj("c", "p.Ctr"), putF("f", "p.Frame", "c", v("c")), retVoid());
        Checked c = check(value, copy, move);
        assertEquals("value", accepted(c, value.id()).returns().kind());
        needsWord(c, value);
        assertEquals(List.of("w"), accepted(c, copy.id()).writes());
        needsWord(c, copy);
        assertEquals(List.of("f"), accepted(c, move.id()).writes());
        needsWord(c, move);
    }

    @Test
    void leafValueConstructorsKeepTheDefiniteAssignmentAndNoWriteAfterLeaveRules() {
        M incomplete = ctor("p.LSeg").body(retVoid());
        M complete = ctor("p.LSeg").p("p", "Lp/LPt;").body(putF("this", "p.LSeg", "p", v("p")), retVoid());
        M leave = ctor("p.LPt").p("w", "Lp/LWrap;").body(
                putF("w", "p.LWrap", "p", v("this")), at(7, putF("this", "p.LPt", "x", n(1))), retVoid());
        // Separate documents keep constructor overload naming (M4-T4a/T4b) out of this rule test.
        assertRejected(check(incomplete), incomplete.id(), "NULLABLE_FIELD");
        needsWord(check(complete), complete);
        assertRejected(check(leave), leave.id(), "NULLABLE_FIELD@7");
    }

    @Test
    void leafConstructorsAndInstanceMethodsListTheWordEvenWithoutAChaCall() {
        M ownedCtor = ctor("p.Ctr").p("v", "I").body(putF("this", "p.Ctr", "n", v("v")), retVoid());
        M valueCtor = ctor("p.LPt").p("v", "I").body(putF("this", "p.LPt", "x", v("v")), retVoid());
        M read = inst("p.Ctr", "read").ret("I").local("v", "I")
                .body(getF("v", "this", "p.Ctr", "n"), ret(v("v")));
        Checked c = check(ownedCtor, valueCtor, read);
        for (M m : List.of(ownedCtor, valueCtor)) {
            assertEquals(List.of("clinit_ok", "closed_world", "no_stack_overflow", "no_oom"), accepted(c, m.id()).assumes());
            assertEquals("fresh", accepted(c, m.id()).returns().kind());
            assertEquals(List.of(), accepted(c, m.id()).writes());
        }
        needsWord(c, read);
    }

    @Test
    void aLeafParameterLocalResultOrNewTriggersTheWord() {
        M param = g("unusedParam").p("c", "Lp/Ctr;").ret("I").body(ret(n(0)));
        M local = g("localNull").local("c", "Lp/Ctr;").ret("I").body(setNull("c", "Lp/Ctr;"), ret(n(0)));
        M result = g("result").ret("Lp/Ctr;").local("c", "Lp/Ctr;").body(newObj("c", "p.Ctr"), ret(v("c")));
        M freshValue = g("freshValue").ret("Lp/LPt;").local("p", "Lp/LPt;").body(newObj("p", "p.LPt"), ret(v("p")));
        Checked c = check(param, local, result, freshValue);
        for (M m : List.of(param, local, result, freshValue)) {
            needsWord(c, m);
        }
        assertEquals("fresh", accepted(c, result.id()).returns().kind());
        assertEquals("value", accepted(c, freshValue.id()).returns().kind());
    }

    @Test
    void fieldClosureCountsUntouchedFieldsAtEveryDepthIncludingThroughValueClasses() {
        M frame = g("frameK").p("f", "Lp/Frame;").ret("I").local("v", "I")
                .body(getF("v", "f", "p.Frame", "k"), ret(v("v")));
        M outer = g("outerZ").p("o", "Lp/Outer;").ret("I").local("v", "I")
                .body(getF("v", "o", "p.Outer", "z"), ret(v("v")));
        M valueChain = g("valueChain").p("s", "Lp/LSeg;").ret("I").body(ret(n(0)));
        Checked c = check(frame, outer, valueChain);
        for (M m : List.of(frame, outer, valueChain)) {
            needsWord(c, m);
        }
        assertEquals(List.of("o"), accepted(c, outer.id()).reads());
        assertEquals(List.of(), accepted(c, valueChain.id()).reads());
    }

    @Test
    void scalarStaticMethodsFinalChainsAndConstTypesAloneDoNotTriggerTheWord() {
        M scalar = g("scalar").ret("I").body(ret(n(0)));
        M ownClass = M.of("p.Ctr", "staticMethod").ret("I").body(ret(n(0)));
        M constant = g("constant").ret("I").body(iff(nullIsNull("Lp/Ctr;"), seq(ret(n(1)))), ret(n(0)));
        M finalChain = g("finalChain").p("s", Cls.SEG_T).ret("I").body(ret(n(0)));
        M unrelated = g("unrelatedLeaf").p("c", "Lp/Ctr;").ret("I").body(ret(n(0)));
        List<Ir.ClassRecord> records = new ArrayList<>(CLASSES);
        records.addAll(Cls.ALL);
        Checked c = T.check(records, scalar, ownClass, constant, finalChain, unrelated);
        for (M m : List.of(scalar, ownClass, constant, finalChain)) {
            assertFalse(accepted(c, m.id()).assumes().contains("closed_world"), m.id());
        }
        needsWord(c, unrelated);
    }

    @Test
    void exactAndChaCallsOfALeafClassBothListTheWordOnce() {
        M read = inst("p.Ctr", "read").ret("I").local("v", "I").body(getF("v", "this", "p.Ctr", "n"), ret(v("v")));
        M exact = g("exact").p("c", "Lp/Ctr;").ret("I").local("v", "I")
                .body(nonnull("c"), setInstanceCall("v", read.id(), Ir.Dispatch.exact, v("c")), ret(v("v")));
        M cha = g("cha").p("c", "Lp/Ctr;").ret("I").local("v", "I")
                .body(nonnull("c"), setInstanceCall("v", read.id(), Ir.Dispatch.cha, v("c")), ret(v("v")));
        Checked c = check(read, exact, cha);
        assertEquals(accepted(c, exact.id()).assumes(), accepted(c, cha.id()).assumes());
        needsWord(c, cha);
    }

    @Test
    void leafNamesPropagateThroughDeepStaticCallsAndRecursiveComponents() {
        M inside = g("inside").ret("I").local("c", "Lp/Ctr;").body(newObj("c", "p.Ctr"), ret(n(0)));
        M a = g("a").p("n", "I").ret("I").local("v", "I");
        M b = g("b").p("n", "I").ret("I").local("v", "I");
        a.body(iff(eq(v("n"), n(0)), seq(setCall("v", inside.id()), ret(v("v")))),
                setCall("v", b.id(), sub(v("n"), n(1))), ret(v("v")));
        b.body(setCall("v", a.id(), v("n")), ret(v("v")));
        M top = g("top").ret("I").local("v", "I").body(setCall("v", b.id(), n(0)), ret(v("v")));
        Checked c = check(inside, a, b, top);
        for (M m : List.of(inside, a, b, top)) {
            needsWord(c, m);
        }
    }

    @Test
    void deadCallsAndCallsInOutlinesStillPropagateLeafNames() {
        M inside = g("inside").ret("I").local("c", "Lp/Ctr;").body(setNull("c", "Lp/Ctr;"), ret(n(0)));
        M dead = g("dead").ret("I").local("a", "[I").local("v", "I")
                .body(setNull("a", "[I"), nonnull("a"), setCall("v", inside.id()), ret(v("v")));
        M arm = g("deadArm").ret("I").local("v", "I")
                .body(iff(nullIsNotNull("[I"), seq(setCall("v", inside.id()))), ret(n(0)));
        M outline = g("outline").ret("I").local("v", "I")
                .body(outlined(0), ret(v("v"))).outline(0, setCall("v", inside.id()));
        Checked c = check(inside, dead, arm, outline);
        for (M m : List.of(dead, arm, outline)) {
            needsWord(c, m);
        }
    }

    @Test
    void scanCollectsNewsInEveryCodeContainerAndOutlinesWithoutCountingConstTypes() {
        M m = g("scan").local("c", "Lp/Ctr;").body(
                iff(nullIsNull("Lp/LPt;"), seq(newObj("c", "p.Ctr"))),
                sw(n(0), List.of(kase(seq(newObj("c", "p.Ctr")), 0)), seq(newObj("c", "p.Ctr"))),
                retVoid()).outline(0, newObj("c", "p.Ctr"));
        Ir.Lifted l = m.build();
        Scan s = Scan.of(l, Scan.typesOf(l), new TypeClasses(CLASSES));
        assertEquals(Set.of("p.Ctr"), s.namedClasses);
        assertEquals(Set.of(new Ir.ClassType("p.LPt")), s.constClasses);
    }
}
