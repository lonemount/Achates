package achates.structure;

import achates.ir.Ir;
import java.util.List;

/**
 * A structured method as indented text, one statement to a line, for tests that assert the shape the structurer gave a compiler's
 * layout ({@code loop #0 {}, {@code if (a < b)}, {@code break #0}) and for a person who reads a failure.
 */
final class Show {
    private Show() {}

    static String method(Ir.Lifted m) {
        StringBuilder sb = new StringBuilder();
        body(sb, m.code(), 0);
        for (Ir.Outline o : m.outlines()) {
            sb.append("outline ").append(o.id()).append(" {\n");
            body(sb, o.body(), 1);
            sb.append("}\n");
        }
        return sb.toString();
    }

    private static void body(StringBuilder sb, List<Ir.Code> code, int depth) {
        for (Ir.Code c : code) {
            code(sb, c, depth);
        }
    }

    private static void line(StringBuilder sb, int depth, String text) {
        sb.append("  ".repeat(depth)).append(text).append('\n');
    }

    private static void code(StringBuilder sb, Ir.Code c, int depth) {
        switch (c) {
            case Ir.Assign a -> line(sb, depth, a.local() + " := " + expr(a.value()));
            case Ir.CheckDivisor d -> line(sb, depth, "check.divisor(" + expr(d.divisor()) + ")");
            case Ir.Return r -> line(sb, depth, "return " + expr(r.value()));
            case Ir.CallStmt k -> line(sb, depth, "call " + call(k.call()));
            case Ir.AssignCall a -> line(sb, depth, a.local() + " := call " + call(a.call()));
            case Ir.If i -> {
                line(sb, depth, "if " + cond(i.cond()) + " {");
                body(sb, i.then(), depth + 1);
                if (!i.els().isEmpty()) {
                    line(sb, depth, "} else {");
                    body(sb, i.els(), depth + 1);
                }
                line(sb, depth, "}");
            }
            case Ir.Switch s -> {
                line(sb, depth, "switch " + expr(s.selector()) + " {");
                for (Ir.Case k : s.cases()) {
                    line(sb, depth + 1, "case " + k.keys() + ":");
                    body(sb, k.body(), depth + 2);
                }
                line(sb, depth + 1, "default:");
                body(sb, s.dflt(), depth + 2);
                line(sb, depth, "}");
            }
            case Ir.Loop l -> {
                line(sb, depth, "loop #" + l.id() + " {");
                body(sb, l.body(), depth + 1);
                line(sb, depth, "}");
            }
            case Ir.Block b -> {
                line(sb, depth, "block #" + b.id() + " {");
                body(sb, b.body(), depth + 1);
                line(sb, depth, "}");
            }
            case Ir.Break b -> line(sb, depth, "break #" + b.target());
            case Ir.Continue k -> line(sb, depth, "continue #" + k.target());
            case Ir.Outlined o -> line(sb, depth, "outlined " + o.outline());
            default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (c));
        }
    }

    private static String call(Ir.Call c) {
        StringBuilder sb = new StringBuilder(c.target()).append('(');
        for (int i = 0; i < c.args().size(); i++) {
            sb.append(i > 0 ? ", " : "").append(expr(c.args().get(i)));
        }
        return sb.append(')').toString();
    }

    static String cond(Ir.Cond c) {
        Ir.Cmp m = (Ir.Cmp) c;
        String op = switch (m.op()) {
            case icmpeq -> "==";
            case icmpne -> "!=";
            case icmplt -> "<";
            case icmpge -> ">=";
            case icmpgt -> ">";
            case icmple -> "<=";
        };
        return "(" + expr(m.left()) + " " + op + " " + expr(m.right()) + ")";
    }

    static String expr(Ir.Expr e) {
        return switch (e) {
            case Ir.Const k -> k.value() + (k.type() == Ir.Type.J ? "L" : "");
            case Ir.Load l -> ((Ir.LocalPlace) l.place()).name();
            case Ir.Unop u -> u.op() + "(" + expr(u.arg()) + ")";
            case Ir.Binop b -> "(" + expr(b.left()) + " " + b.op() + " " + expr(b.right()) + ")";
            case Ir.Conv c -> c.op() + "(" + expr(c.arg()) + ")";
            default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (e));
        };
    }
}
