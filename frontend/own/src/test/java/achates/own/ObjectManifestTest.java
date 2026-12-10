package achates.own;

import static achates.own.T.assertRejected;
import static achates.own.T.ctor;
import static achates.own.T.g;
import static achates.own.T.getF;
import static achates.own.T.inst;
import static achates.own.T.n;
import static achates.own.T.newArr;
import static achates.own.T.newObj;
import static achates.own.T.putF;
import static achates.own.T.ret;
import static achates.own.T.retRef;
import static achates.own.T.retVoid;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * What M4 adds to the manifest (docs/ownership.md section 8): {@code this} among the parameters of {@code reads}, {@code writes} and the words of
 * {@code assumes}, the receiver of a constructor in none of them, {@code returns.kind} for an object and for a constructor, and the hazard
 * {@code narrow-field}. The form of the manifest is M3's: its members, their order and the bytes of the writer are pinned by {@code ManifestTest}, and
 * every manifest of M3 is unchanged (the 992 goldens).
 */
@Tag("fast")
class ObjectManifestTest {
    private static Checked check(T.M... ms) {
        return T.check(Cls.ALL, ms);
    }

    @Test
    void thisIsAReferenceParameterOfAnInstanceMethodAndComesFirst() {
        // int sum(int[] a) on Box: this and a are both reference parameters; the words are in the order of section 8
        Checked c = check(inst("p.Box", "dot").p("a", "[I").ret("I").local("t", "[I").local("x", "I").local("y", "I")
                .body(getF("t", "this", "p.Box", "w"), T.get("x", "t", n(0)), T.get("y", "a", n(0)), ret(T.add(v("x"), v("y")))));
        Manifest.Accepted e = T.accepted(c, "p.Box#dot([I)I");
        assertEquals(List.of("this", "a"), e.reads());
        assertEquals(List.of(), e.writes());
        assertEquals(List.of("nonnull(this)", "nonnull(a)", "unshared(this)", "unshared(a)", "disjoint(this, a)", "clinit_ok", "no_stack_overflow", "no_oom"), e.assumes());
        assertEquals("value", e.returns().kind());
    }

    @Test
    void theWordsOfThreeReferenceParametersAndTheNarrowOnes() {
        // static void f(Box b, int[] a, Pt p, boolean z, char c): disjoint(b, a), disjoint(b, p), disjoint(a, p); in_range(z), in_range(c)
        Checked c = check(g("f").p("b", Cls.BOX_T).p("a", "[I").p("p", Cls.PT_T).p("z", "Z").p("c", "C").body(retVoid()));
        Manifest.Accepted e = T.accepted(c, "p.G#f(Lp/Box;[ILp/Pt;ZC)V");
        assertEquals(List.of("nonnull(b)", "nonnull(a)", "nonnull(p)", "unshared(b)", "unshared(a)", "unshared(p)", "disjoint(b, a)", "disjoint(b, p)", "disjoint(a, p)",
                "in_range(z)", "in_range(c)", "clinit_ok", "no_stack_overflow", "no_oom"), e.assumes());
    }

    @Test
    void aConstructorsReceiverIsInNoListAndItsOwnWordsAreTheOtherParameters() {
        // Pt(int x, Wrap w) { this.x = x; this.y = x; w.pt = this; }: the receiver is the result; w is a reference parameter
        Checked c = check(ctor("p.Pt").p("x", "I").p("w", Cls.WRAP_T).body(putF("this", "p.Pt", "x", v("x")), putF("this", "p.Pt", "y", v("x")),
                putF("w", "p.Wrap", "pt", v("this")), retVoid()));
        Manifest.Accepted e = T.accepted(c, "p.Pt#<init>(ILp/Wrap;)V");
        assertEquals(List.of(), e.reads());
        assertEquals(List.of("w"), e.writes());
        assertEquals(List.of("w"), e.returns().updated());
        assertEquals("fresh", e.returns().kind());
        assertEquals(List.of("nonnull(w)", "unshared(w)", "clinit_ok", "no_stack_overflow", "no_oom"), e.assumes());
        assertTrue(e.lean().startsWith("p.Pt."), e.lean());
        assertEquals(List.of(), e.callees());
        // the fields of Pt are ints: no narrow-field in a constructor that writes them
        assertEquals(List.of(), e.hazards());
    }

    @Test
    void aMethodNamedInitThatHasNoReceiverIsNotAConstructor() {
        // the receiver is found by the count of the parameters, never by the name: a static method `<init>(Box)` writes its parameter, which is listed
        Checked c = check(g("<init>").p("b", Cls.BOX_T).body(putF("b", "p.Box", "x", n(1)), retVoid()));
        Manifest.Accepted e = T.accepted(c, "p.G#<init>(Lp/Box;)V");
        assertEquals(List.of("b"), e.writes());
        assertEquals("void", e.returns().kind());
        assertEquals(List.of("nonnull(b)", "unshared(b)", "clinit_ok", "no_stack_overflow", "no_oom"), e.assumes());
    }

    @Test
    void theReturnKindIsFreshForAnOwnedObjectAndAnArrayAndValueForAScalarAndAValueClass() {
        Checked c = check(
                g("mkBox").ret(Cls.BOX_T).local("t", Cls.BOX_T).body(newObj("t", "p.Box"), retRef("t")),
                g("mkArr").ret("[I").local("t", "[I").body(newArr("t", "[I", n(2)), retRef("t")),
                g("mkPt").ret(Cls.PT_T).local("t", Cls.PT_T).body(newObj("t", "p.Pt"), retRef("t")),
                g("mkInt").ret("I").body(ret(n(1))),
                g("nothing").body(retVoid()));
        assertEquals("fresh", T.accepted(c, "p.G#mkBox()Lp/Box;").returns().kind());
        assertEquals("fresh", T.accepted(c, "p.G#mkArr()[I").returns().kind());
        assertEquals("value", T.accepted(c, "p.G#mkPt()Lp/Pt;").returns().kind());
        assertEquals("value", T.accepted(c, "p.G#mkInt()I").returns().kind());
        assertEquals("void", T.accepted(c, "p.G#nothing()V").returns().kind());
    }

    @Test
    void aValueClassParameterIsInTheWordsAndInReadsAndNeverInWrites() {
        Checked c = check(g("readPt").p("p", Cls.PT_T).ret("I").local("a", "I").body(getF("a", "p", "p.Pt", "x"), ret(v("a"))));
        Manifest.Accepted e = T.accepted(c, "p.G#readPt(Lp/Pt;)I");
        assertEquals(List.of("p"), e.reads());
        assertEquals(List.of(), e.writes());
        assertEquals(List.of("nonnull(p)", "unshared(p)"), e.assumes().subList(0, 2));
    }

    @Test
    void aSummaryThatWritesAValueClassParameterIsADefectOfTheCheckerAndNeverAManifest() {
        // the analysis cannot make one (rule 4 refuses the store); the entry still looks, since a manifest that lists such a parameter would be false
        Ir.Document d = T.doc(Cls.ALL, g("readPt").p("p", Cls.PT_T).ret("I").local("a", "I").body(getF("a", "p", "p.Pt", "x"), ret(v("a"))));
        Ir.Lifted l = (Ir.Lifted) d.methods().get(0);
        TypeClasses classes = new TypeClasses(d.classes());
        Scan scan = Scan.of(l, Scan.typesOf(l), classes);
        java.util.SortedSet<Shape> writes = new java.util.TreeSet<>();
        writes.add(new Shape(0, List.of(new Shape.Field("x"))));
        MethodAnalysis.Judgement bogus = new MethodAnalysis.Judgement(java.util.Set.of(), new java.util.TreeSet<>(), writes, new java.util.TreeMap<>());
        IllegalStateException e = org.junit.jupiter.api.Assertions.assertThrows(IllegalStateException.class, () -> OwnChecker.entry(l, "p.G.readPt", scan, bogus, classes));
        assertTrue(e.getMessage().contains("value class"), e.getMessage());
        // the same summary on a parameter of an owned class is a write like another
        Ir.Document o = T.doc(Cls.ALL, g("setBox").p("b", Cls.BOX_T).body(putF("b", "p.Box", "x", n(1)), retVoid()));
        Ir.Lifted ol = (Ir.Lifted) o.methods().get(0);
        TypeClasses oc = new TypeClasses(o.classes());
        assertEquals(List.of("b"), OwnChecker.entry(ol, "p.G.setBox", Scan.of(ol, Scan.typesOf(ol), oc), new MethodAnalysis.Judgement(java.util.Set.of(), new java.util.TreeSet<>(), writes,
                new java.util.TreeMap<>()), oc).writes());
    }

    @Test
    void theHazardNarrowFieldIsAReadOrAWriteOfAFieldOfTypeZBSOrC() {
        // a class with one field of each narrow type and an int field
        Ir.ClassRecord n4 = T.finalCls("p.N", T.fld("z", "Z", false), T.fld("b", "B", false), T.fld("s", "S", false), T.fld("c", "C", false), T.fld("i", "I", false));
        List<Ir.ClassRecord> u = new ArrayList<>(Cls.ALL);
        u.add(n4);
        for (String f : List.of("z", "b", "s", "c")) {
            Checked rd = T.check(u, g("rd_" + f).p("o", "Lp/N;").ret("I").local("x", "I").body(getF("x", "o", "p.N", f), ret(v("x"))));
            assertEquals(List.of("narrow-field"), T.accepted(rd, "p.G#rd_" + f + "(Lp/N;)I").hazards(), "a read of " + f);
            Checked wr = T.check(u, g("wr_" + f).p("o", "Lp/N;").body(putF("o", "p.N", f, n(1)), retVoid()));
            assertEquals(List.of("narrow-field"), T.accepted(wr, "p.G#wr_" + f + "(Lp/N;)V").hazards(), "a write of " + f);
        }
        // an int field and a field of a class type are no such element
        Checked i = T.check(u, g("rd_i").p("o", "Lp/N;").ret("I").local("x", "I").body(getF("x", "o", "p.N", "i"), ret(v("x"))));
        assertEquals(List.of(), T.accepted(i, "p.G#rd_i(Lp/N;)I").hazards());
        Checked b = check(g("rd_b").p("c", Cls.CELL_T).local("x", Cls.BOX_T).body(getF("x", "c", "p.Cell", "b"), retVoid()));
        assertEquals(List.of(), T.accepted(b, "p.G#rd_b(Lp/Cell;)V").hazards());
    }

    @Test
    void narrowFieldComesAfterNarrowArrayInTheOrderOfTheHazards() {
        Ir.ClassRecord n1 = T.finalCls("p.N", T.fld("z", "Z", false));
        List<Ir.ClassRecord> u = new ArrayList<>(Cls.ALL);
        u.add(n1);
        Checked c = T.check(u, g("both").p("o", "Lp/N;").p("a", "[B").local("x", "I")
                .body(getF("x", "o", "p.N", "z"), T.get("x", "a", n(0)), T.put("a", n(0), T.bin(Ir.BinOp.ishl, v("x"), n(1))), retVoid()));
        assertEquals(List.of("shift", "narrow-array", "narrow-field"), T.accepted(c, "p.G#both(Lp/N;[B)V").hazards());
    }

    @Test
    void theHazardsAreReadFromTheIrWhateverTheStateOfTheAnalysis() {
        // a read of a narrow field in a dead arm is still a hazard flag (they are information for scan, no part of the claim)
        Ir.ClassRecord n1 = T.finalCls("p.N", T.fld("z", "Z", false));
        List<Ir.ClassRecord> u = new ArrayList<>(Cls.ALL);
        u.add(n1);
        Checked c = T.check(u, g("dead").p("o", "Lp/N;").local("x", "I").body(T.iff(T.nullIsNull("[I"), T.seq(getF("x", "o", "p.N", "z"))), retVoid()));
        assertEquals(List.of("narrow-field"), T.accepted(c, "p.G#dead(Lp/N;)V").hazards());
    }

    @Test
    void aMethodThatNamesAnOpenClassHasNoManifestEntryBeyondItsReasons() {
        Checked c = check(g("open").p("b", Cls.BASE_T).body(retVoid()));
        assertRejected(c, "p.G#open(Lp/Base;)V", "UNSUPPORTED_TYPE:Lp/Base;");
    }

    @Test
    void closedWorldIsNeverListedBeforeTheCallsOfM4() {
        Checked c = check(inst("p.Box", "get").ret("I").local("x", "I").body(getF("x", "this", "p.Box", "x"), ret(v("x"))));
        assertTrue(T.accepted(c, "p.Box#get()I").assumes().stream().noneMatch(w -> w.equals("closed_world")));
    }
}
