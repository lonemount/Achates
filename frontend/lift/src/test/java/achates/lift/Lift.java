package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** Helpers for reading what the lifter wrote. */
final class Lift {
    private Lift() {}

    /** Lifts one method; the document must be valid and no statement of it deeper than 64 (3.4, L13). */
    static Ir.Method method(Map<String, byte[]> classes, String id) throws Exception {
        return document(classes, id).methods().get(0);
    }

    /** The document for one entry, after the check of {@link Depth#assertBounded}. */
    static Ir.Document document(Map<String, byte[]> classes, String id) throws Exception {
        Ir.Document doc = Lifter.lift(ClassPath.ofClasses(classes), List.of(id), Ir.Compiler.javac);
        Depth.assertBounded(doc);
        return doc;
    }

    static Ir.Lifted lifted(Map<String, byte[]> classes, String id) throws Exception {
        Ir.Method m = method(classes, id);
        assertTrue(m instanceof Ir.Lifted, id + " should be lifted, got " + m);
        return (Ir.Lifted) m;
    }

    /** The reasons of a refused method, each as {@code CODE[:detail][@offset]}. */
    static List<String> reasons(Map<String, byte[]> classes, String id) throws Exception {
        Ir.Method m = method(classes, id);
        assertTrue(m instanceof Ir.Refused, id + " should be refused");
        List<String> out = new ArrayList<>();
        for (Ir.Reason r : ((Ir.Refused) m).reasons()) {
            out.add(r.code() + r.detail().map(d -> ":" + d).orElse("") + r.at().map(a -> "@" + a).orElse(""));
        }
        return out;
    }

    static void expectReasons(Map<String, byte[]> classes, String id, String... expected) throws Exception {
        assertEquals(List.of(expected), reasons(classes, id), id);
    }

    /** The body as one line: statements joined by "; ", expressions parenthesized. */
    static String show(Ir.Lifted m) {
        StringBuilder sb = new StringBuilder();
        for (Ir.Stmt s : m.body()) {
            if (sb.length() > 0) {
                sb.append("; ");
            }
            switch (s) {
                case Ir.Assign a -> sb.append(a.local()).append(" := ").append(show(a.value()));
                case Ir.CheckDivisor c -> sb.append("check.divisor(").append(show(c.divisor())).append(")");
                case Ir.Return r -> sb.append("return ").append(show(r.value()));
                case Ir.Throw t -> sb.append("throw ").append(t.className());
            }
        }
        return sb.toString();
    }

    static String show(Ir.Expr e) {
        return switch (e) {
            case Ir.Const c -> c.type() == Ir.Type.J ? c.value() + "L" : c.type() == Ir.Type.I ? c.value() : c.value() + ":" + c.type();
            case Ir.Test t -> "test(" + t.className() + ", " + show(t.arg()) + ")";
            case Ir.Load l -> show(l.place());
            case Ir.Unop u -> u.op() + "(" + show(u.arg()) + ")";
            case Ir.Conv c -> c.op() + "(" + show(c.arg()) + ")";
            case Ir.Binop b -> "(" + show(b.left()) + " " + symbol(b.op()) + " " + show(b.right()) + ")";
            case Ir.Alen a -> "alen(" + show(a.array()) + ")";
            case Ir.NewArray n -> "newarray(" + n.type() + ", " + show(n.length()) + ")";
            case Ir.MultiNewArray n -> "multianewarray(" + n.type() + ", " + n.lengths().stream().map(Lift::show).collect(java.util.stream.Collectors.joining(", ")) + ")";
            case Ir.New n -> "new " + n.className();
        };
    }

    /** A place: a local's name, {@code array[index]} or {@code base.field}. */
    static String show(Ir.Place p) {
        return switch (p) {
            case Ir.LocalPlace l -> l.name();
            case Ir.ElemPlace e -> show(e.array()) + "[" + show(e.index()) + "]";
            case Ir.StaticPlace s -> "static(" + s.key() + ")";
            case Ir.FieldPlace f -> show(f.base()) + "." + f.name();
        };
    }

    private static String symbol(Ir.BinOp op) {
        return switch (op) {
            case iadd, ladd -> "+";
            case isub, lsub -> "-";
            case imul, lmul -> "*";
            case idiv, ldiv -> "/";
            case irem, lrem -> "%";
            case iand, land -> "&";
            case ior, lor -> "|";
            case ixor, lxor -> "^";
            case ishl, lshl -> "<<";
            case ishr, lshr -> ">>";
            case iushr, lushr -> ">>>";
            case lcmp -> "<=>";
        };
    }

    /** The locals (other than parameters) as {@code name:type}, in order. */
    static List<String> locals(Ir.Lifted m) {
        return m.locals().stream().map(l -> l.name() + ":" + l.type()).toList();
    }
}
