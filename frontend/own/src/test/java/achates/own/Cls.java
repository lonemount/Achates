package achates.own;

import achates.ir.Ir;
import java.util.List;

/**
 * The classes of the examples of {@code docs/ownership.md} section 11 ("The examples of M4"), as class records of the IR, for the tests of objects.
 * {@link T#doc} gives a document the records that its methods reach and no others (V-CLS-2).
 */
final class Cls {
    private Cls() {}

    /** An owned class: {@code final class Box { int x; int[] w; }}. */
    static final Ir.ClassRecord BOX = T.finalCls("p.Box", T.fld("x", "I", false), T.fld("w", "[I", false));
    /** A value class: {@code final class Pt { final int x; final int y; }}. */
    static final Ir.ClassRecord PT = T.finalCls("p.Pt", T.fld("x", "I", true), T.fld("y", "I", true));
    /** Owned: a field of an owned class and an array of rows. */
    static final Ir.ClassRecord CELL = T.finalCls("p.Cell", T.fld("b", "Lp/Box;", false), T.fld("m", "[[I", false), T.fld("k", "I", false));
    /** Owned: a field of a value class's type, not final. */
    static final Ir.ClassRecord WRAP = T.finalCls("p.Wrap", T.fld("pt", "Lp/Pt;", false), T.fld("n", "I", false));
    /** A value class with fields of a value class. */
    static final Ir.ClassRecord SEG = T.finalCls("p.Seg", T.fld("a", "Lp/Pt;", true), T.fld("b", "Lp/Pt;", true));
    /** Owned: a field of the type of a value class that has fields of a value class. */
    static final Ir.ClassRecord HOLD = T.finalCls("p.Hold", T.fld("s", "Lp/Seg;", false), T.fld("n", "I", false));
    /** Open: a record extends it. */
    static final Ir.ClassRecord BASE = T.cls("p.Base", Ir.ClassKind.CLASS, "java.lang.Object", T.fld("v", "I", false));
    /** Open: another superclass, whose fields are not modeled. */
    static final Ir.ClassRecord DERIVED = T.cls("p.Derived", Ir.ClassKind.FINAL, "p.Base", T.fld("d", "I", false));
    /** Open: a field of another type. */
    static final Ir.ClassRecord BOXED = T.finalCls("p.Boxed", T.fld("v", "Ljava/lang/Integer;", true));
    /** Open: a cycle of field types. */
    static final Ir.ClassRecord NODE = T.finalCls("p.Node", T.fld("next", "Lp/Node;", false), T.fld("v", "I", false));

    static final List<Ir.ClassRecord> ALL = List.of(BOX, PT, CELL, WRAP, SEG, HOLD, BASE, DERIVED, BOXED, NODE);

    static final String BOX_T = "Lp/Box;";
    static final String PT_T = "Lp/Pt;";
    static final String CELL_T = "Lp/Cell;";
    static final String WRAP_T = "Lp/Wrap;";
    static final String SEG_T = "Lp/Seg;";
    static final String HOLD_T = "Lp/Hold;";
    static final String BASE_T = "Lp/Base;";
}
