package achates.own;

import static achates.own.T.copy;
import static achates.own.T.ctor;
import static achates.own.T.g;
import static achates.own.T.get;
import static achates.own.T.getF;
import static achates.own.T.n;
import static achates.own.T.newArr;
import static achates.own.T.put;
import static achates.own.T.putF;
import static achates.own.T.ret;
import static achates.own.T.retVoid;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertEquals;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The summary of docs/ownership.md section 5.1 as the analysis of one method finds it: the sets {@code R} and {@code W} of shapes (a parameter position
 * and steps in which every index is {@code [*]}), the ones that M4-T2b's call sites use and that the manifest's {@code reads} and {@code writes} are
 * made of by parameter. The shapes are those that the examples of section 11 give for the methods that need no call.
 */
@Tag("fast")
class ShapesTest {
    private static MethodAnalysis.Judgement judge(T.M m) {
        Ir.Document d = T.doc(Cls.ALL, m);
        Ir.Lifted l = (Ir.Lifted) d.methods().get(0);
        Map<String, Ir.Type> types = Scan.typesOf(l);
        TypeClasses classes = new TypeClasses(d.classes());
        return MethodAnalysis.judge(l, types, Scan.of(l, types, classes).allocations, classes);
    }

    private static List<String> names(java.util.Set<Shape> shapes) {
        List<String> out = new ArrayList<>();
        shapes.forEach(s -> out.add(s.toString()));
        return out;
    }

    @Test
    void fillReadsTheArrayAndWritesItsElements() {
        // static void fill(int[] a, int v) { a[0] = v; }   R = {a}, W = {a[*]}   (the check.index reads the array itself)
        MethodAnalysis.Judgement j = judge(g("fill").p("a", "[I").p("v", "I").body(put("a", n(0), v("v")), retVoid()));
        assertEquals(List.of("P0"), names(j.readShapes()));
        assertEquals(List.of("P0[*]"), names(j.writeShapes()));
    }

    @Test
    void copyWritesTheFirstAndReadsBothAndTheSecondsElements() {
        // static void copy(int[] a, int[] b) { a[0] = b[0]; }   W = {a[*]}, R = {a, b, b[*]}
        MethodAnalysis.Judgement j = judge(g("copy").p("a", "[I").p("b", "[I").local("x", "I").body(get("x", "b", n(0)), put("a", n(0), v("x")), retVoid()));
        assertEquals(List.of("P0", "P1", "P1[*]"), names(j.readShapes()));
        assertEquals(List.of("P0[*]"), names(j.writeShapes()));
    }

    @Test
    void aWriteOfAScalarOfARowIsTwoStepsDeepAndAReplacementOfARowIsOne() {
        // static void setLeaf(int[][] m) { int[] t = m[0]; t[0] = 7; }   W = {m[*][*]}, R = {m, m[*]}
        MethodAnalysis.Judgement leaf = judge(g("setLeaf").p("m", "[[I").local("t", "[I").body(get("t", "m", n(0)), put("t", n(0), n(7)), retVoid()));
        assertEquals(List.of("P0", "P0[*]"), names(leaf.readShapes()));
        assertEquals(List.of("P0[*][*]"), names(leaf.writeShapes()));
        // static void resetRow(int[][] m) { m[0] = new int[2]; }   W = {m[*]}, R = {m}
        MethodAnalysis.Judgement row = judge(g("resetRow").p("m", "[[I").local("t", "[I").body(newArr("t", "[I", n(2)), T.putRow("m", n(0), "t"), retVoid()));
        assertEquals(List.of("P0"), names(row.readShapes()));
        assertEquals(List.of("P0[*]"), names(row.writeShapes()));
    }

    @Test
    void aFieldIsAStepOfAShapeAndAnIndexIsAStar() {
        // static void writeX(Box b, int[] a) { b.x = 1; int v = a[0]; }   W = {b.x}, R = {a, a[*]}
        MethodAnalysis.Judgement j = judge(g("writeX").p("b", Cls.BOX_T).p("a", "[I").local("x", "I").body(putF("b", "p.Box", "x", n(1)), get("x", "a", n(0)), retVoid()));
        assertEquals(List.of("P0.x"), names(j.writeShapes()));
        assertEquals(List.of("P1", "P1[*]"), names(j.readShapes()));
        // static void writeBoth(Box b, int[] a) { b.x = 1; a[0] = 2; }   W = {b.x, a[*]}, R = {a}
        MethodAnalysis.Judgement w = judge(g("writeBoth").p("b", Cls.BOX_T).p("a", "[I").body(putF("b", "p.Box", "x", n(1)), put("a", n(0), n(2)), retVoid()));
        assertEquals(List.of("P0.x", "P1[*]"), names(w.writeShapes()));
        assertEquals(List.of("P1"), names(w.readShapes()));
        // static int readBoth(Box b, int[] a) { return b.x + a[0]; }   W = {}, R = {b.x, a, a[*]}
        MethodAnalysis.Judgement r = judge(g("readBoth").p("b", Cls.BOX_T).p("a", "[I").ret("I").local("p", "I").local("q", "I")
                .body(getF("p", "b", "p.Box", "x"), get("q", "a", n(0)), ret(T.add(v("p"), v("q")))));
        assertEquals(List.of(), names(r.writeShapes()));
        assertEquals(List.of("P0.x", "P1", "P1[*]"), names(r.readShapes()));
    }

    @Test
    void aWriteThroughAFieldOfAFieldIsTheWholePath() {
        // static void nested(Cell c) { c.b.x = 5; }   R = {c.b}, W = {c.b.x}
        MethodAnalysis.Judgement j = judge(g("nested").p("c", Cls.CELL_T).local("t", Cls.BOX_T).body(getF("t", "c", "p.Cell", "b"), putF("t", "p.Box", "x", n(5)), retVoid()));
        assertEquals(List.of("P0.b"), names(j.readShapes()));
        assertEquals(List.of("P0.b.x"), names(j.writeShapes()));
        assertEquals(java.util.TreeSet.class, j.writeShapes().getClass());
    }

    @Test
    void aMoveWritesTheSlotAndACopyDoes() {
        // void resetW(int n) { this.w = new int[n]; }   W = {this.w}
        MethodAnalysis.Judgement move = judge(T.inst("p.Box", "resetW").p("n", "I").local("t", "[I").body(newArr("t", "[I", v("n")), putF("this", "p.Box", "w", v("t")), retVoid()));
        assertEquals(List.of("P0.w"), names(move.writeShapes()));
        assertEquals(List.of(), names(move.readShapes()));
        // static void setPt(Wrap w, Pt p) { w.pt = p; }   W = {w.pt}
        MethodAnalysis.Judgement copy = judge(g("setPt").p("w", Cls.WRAP_T).p("p", Cls.PT_T).body(putF("w", "p.Wrap", "pt", v("p")), retVoid()));
        assertEquals(List.of("P0.pt"), names(copy.writeShapes()));
    }

    @Test
    void aWriteThroughACopyOfAParameterIsAWriteOfTheParametersShape() {
        // static void viaCopy(Box b) { Box u = b; u.x = 3; }
        MethodAnalysis.Judgement j = judge(g("viaCopy").p("b", Cls.BOX_T).local("u", Cls.BOX_T).body(copy("u", "b"), putF("u", "p.Box", "x", n(3)), retVoid()));
        assertEquals(List.of("P0.x"), names(j.writeShapes()));
    }

    @Test
    void theReceiverOfAConstructorHasShapesAndIsInNoList() {
        // Box(int x, int n) { this.x = x; this.w = new int[n]; }   W = {this.x, this.w}: shapes at position 0, and the manifest drops the parameter
        Ir.Document d = T.doc(Cls.ALL, ctor("p.Box").p("x", "I").p("n", "I").local("t", "[I")
                .body(putF("this", "p.Box", "x", v("x")), newArr("t", "[I", v("n")), putF("this", "p.Box", "w", v("t")), retVoid()));
        Ir.Lifted l = (Ir.Lifted) d.methods().get(0);
        Map<String, Ir.Type> types = Scan.typesOf(l);
        TypeClasses classes = new TypeClasses(d.classes());
        MethodAnalysis.Judgement j = MethodAnalysis.judge(l, types, Scan.of(l, types, classes).allocations, classes);
        assertEquals(List.of("P0.w", "P0.x"), names(j.writeShapes()));
        assertEquals(java.util.TreeSet.class.getSimpleName(), j.writes().getClass().getSimpleName());
        Manifest.Accepted e = T.accepted(T.check(d), "p.Box#<init>(II)V");
        assertEquals(List.of(), e.writes());
    }
}
