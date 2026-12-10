package achates.own;

import achates.ir.Ir;
import java.util.function.Consumer;

/**
 * Reads of the expressions of the IR that the checker needs ({@code docs/ownership.md} sections 4 and 5). An expression has depth at most 64
 * (V-SYN-4), so these recurse at most that far.
 */
final class Exprs {
    private Exprs() {}

    /**
     * The name of the local that {@code p} is: V-ELEM-1 makes the array operand of an {@code elem}, an {@code alen}, a {@code check.index} and a
     * {@code check.nonnull} a local place, and V-FIELD-1 makes the {@code base} of a {@code field} one, so this is an internal error and not a verdict on a
     * document that the reader let through.
     */
    static String local(Ir.Place p) {
        if (p instanceof Ir.LocalPlace l) {
            return l.name();
        }
        throw new IllegalStateException("an array operand or a field base that is not a local (V-ELEM-1, V-FIELD-1): " + p);
    }

    /** Calls {@code f} with the local of each {@code alen} in {@code e}, in the order of the text. */
    static void forEachAlen(Ir.Expr e, Consumer<String> f) {
        switch (e) {
            case Ir.Test t -> forEachAlen(t.arg(), f);
            case Ir.Const c -> { }
            case Ir.Load l -> {
                // the index of an element is an expression; the base of a field is a local, and a field has no expression
                if (l.place() instanceof Ir.ElemPlace p) {
                    forEachAlen(p.index(), f);
                }
            }
            case Ir.Unop u -> forEachAlen(u.arg(), f);
            case Ir.Binop b -> {
                forEachAlen(b.left(), f);
                forEachAlen(b.right(), f);
            }
            case Ir.Conv c -> forEachAlen(c.arg(), f);
            case Ir.Alen a -> f.accept(local(a.array()));
            case Ir.NewArray n -> forEachAlen(n.length(), f);
            case Ir.MultiNewArray m -> m.lengths().forEach(x -> forEachAlen(x, f));
            case Ir.New n -> { }
        }
    }

    /**
     * Whether {@code e} mentions the local {@code x}: it names it in a {@code load}, or as the {@code array} of an {@code alen}
     * ({@code docs/ownership.md} section 4, event 1).
     */
    static boolean mentions(Ir.Expr e, String x) {
        return switch (e) {
            case Ir.Test t -> mentions(t.arg(), x);
            case Ir.Const c -> false;
            case Ir.Load l -> mentionsPlace(l.place(), x);
            case Ir.Unop u -> mentions(u.arg(), x);
            case Ir.Binop b -> mentions(b.left(), x) || mentions(b.right(), x);
            case Ir.Conv c -> mentions(c.arg(), x);
            case Ir.Alen a -> mentionsPlace(a.array(), x);
            case Ir.NewArray n -> mentions(n.length(), x);
            case Ir.MultiNewArray m -> m.lengths().stream().anyMatch(y -> mentions(y, x));
            case Ir.New n -> false;
        };
    }

    private static boolean mentionsPlace(Ir.Place p, String x) {
        return switch (p) {
            case Ir.StaticPlace s -> false;
            case Ir.LocalPlace l -> l.name().equals(x);
            case Ir.ElemPlace e -> mentionsPlace(e.array(), x) || mentions(e.index(), x);
            case Ir.FieldPlace f -> mentionsPlace(f.base(), x);
        };
    }

    /** {@code e} written compactly, for messages: {@code i}, {@code len(a)}, {@code 3}, {@code (i iadd 1)}. */
    static String show(Ir.Expr e) {
        return switch (e) {
            case Ir.Test t -> "test(" + t.className() + ", " + show(t.arg()) + ")";
            case Ir.Const c -> c.value();
            case Ir.Load l -> showPlace(l.place());
            case Ir.Unop u -> "(" + u.op() + " " + show(u.arg()) + ")";
            case Ir.Binop b -> "(" + show(b.left()) + " " + b.op() + " " + show(b.right()) + ")";
            case Ir.Conv c -> "(" + c.op() + " " + show(c.arg()) + ")";
            case Ir.Alen a -> "len(" + showPlace(a.array()) + ")";
            case Ir.NewArray n -> "new " + n.type() + "(" + show(n.length()) + ")";
            case Ir.MultiNewArray m -> "new " + m.type() + m.lengths().stream().map(Exprs::show).toList();
            case Ir.New n -> "new " + n.className();
        };
    }

    private static String showPlace(Ir.Place p) {
        return switch (p) {
            case Ir.StaticPlace s -> "static(" + s.key() + ")";
            case Ir.LocalPlace l -> l.name();
            case Ir.ElemPlace e -> showPlace(e.array()) + "[" + show(e.index()) + "]";
            case Ir.FieldPlace f -> showPlace(f.base()) + "." + f.name();
        };
    }
}
