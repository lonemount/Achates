package achates.ir;

import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.Deque;
import java.util.List;
import java.util.Optional;

/**
 * The canonical writer of {@code docs/ir-spec.md} section 9: fixed member order; the document, {@code methods}, each
 * method, each non-empty {@code params}, {@code locals}, {@code body}, {@code refused} and {@code outlines}, each
 * outline, and each {@code if}, {@code switch}, {@code loop} and {@code block} with its non-empty statement arrays
 * expanded, everything else compact; two-space indentation, one {@code \n} at the end. Equal documents give equal
 * bytes.
 */
public final class IrWriter {
    private final boolean projection;

    private IrWriter(boolean projection) { this.projection = projection; }

    /**
     * The canonical bytes (UTF-8) of a document.
     *
     * @throws IllegalArgumentException a string of the document holds an unpaired surrogate (section 9, rule 3)
     */
    public static byte[] write(Ir.Document doc) {
        return text(doc).getBytes(StandardCharsets.UTF_8);
    }

    /**
     * The canonical text of a document.
     *
     * @throws IllegalArgumentException a string of the document holds an unpaired surrogate (section 9, rule 3)
     */
    public static String text(Ir.Document doc) {
        return new IrWriter(false).document(doc);
    }

    /** Design m12-t1 section 7: canonical bytes with compiler, line and at absent. */
    public static byte[] projection(Ir.Document doc) {
        return projectionText(doc).getBytes(StandardCharsets.UTF_8);
    }

    /** The independently printed projection compared with Sem.Ir.canonical of the Lean term. */
    public static String projectionText(Ir.Document doc) {
        return new IrWriter(true).document(doc);
    }

    private String document(Ir.Document doc) {
        StringBuilder sb = new StringBuilder();
        sb.append("{\n  \"schema\": ");
        string(sb, Ir.SCHEMA);
        sb.append(",\n  \"methods\": ");
        expanded(sb, 1, doc.methods(), (b, m, d) -> method(b, m, d));
        if (!doc.classes().isEmpty()) {
            sb.append(",\n  \"classes\": ");
            expanded(sb, 1, doc.classes(), (b, c, d) -> classRecord(b, c, d));
        }
        if (!doc.constants().isEmpty()) {
            sb.append(",\n  \"constants\": [");
            for (int i = 0; i < doc.constants().size(); i++) {
                if (i > 0) { sb.append(','); }
                constant(sb, doc.constants().get(i));
            }
            sb.append(']');
        }
        sb.append("\n}\n");
        return sb.toString();
    }

    private interface Element<T> {
        void write(StringBuilder sb, T item, int depth);
    }

    private void fieldKey(StringBuilder sb, Ir.FieldKey key) {
        sb.append("\"class\":");
        string(sb, key.className());
        sb.append(",\"name\":");
        string(sb, key.name());
        sb.append(",\"type\":");
        string(sb, key.type().descriptor());
    }

    private void constant(StringBuilder sb, Ir.Constant constant) {
        sb.append('{');
        fieldKey(sb, constant.key());
        switch (constant) {
            case Ir.ScalarConstant s -> {
                sb.append(",\"value\":");
                string(sb, s.value());
            }
            case Ir.ArrayConstant a -> {
                sb.append(",\"root\":").append(a.root()).append(",\"arrays\":[");
                for (int i = 0; i < a.arrays().size(); i++) {
                    if (i > 0) { sb.append(','); }
                    Ir.ConstantArray node = a.arrays().get(i);
                    sb.append("{\"id\":").append(node.id()).append(",\"type\":");
                    string(sb, node.type().descriptor());
                    sb.append(",\"elements\":[");
                    for (int j = 0; j < node.elements().size(); j++) {
                        if (j > 0) { sb.append(','); }
                        switch (node.elements().get(j)) {
                            case Ir.ScalarElement e -> string(sb, e.value());
                            case Ir.ArrayElement e -> sb.append(e.id());
                        }
                    }
                    sb.append("]}");
                }
                sb.append(']');
            }
        }
        sb.append('}');
    }

    /** An array with each element on its own line, at {@code depth} + 1; empty arrays are {@code []}. */
    private <T> void expanded(StringBuilder sb, int depth, List<T> items, Element<T> element) {
        if (items.isEmpty()) {
            sb.append("[]");
            return;
        }
        sb.append("[\n");
        for (int i = 0; i < items.size(); i++) {
            indent(sb, depth + 1);
            element.write(sb, items.get(i), depth + 1);
            sb.append(i + 1 < items.size() ? ",\n" : "\n");
        }
        indent(sb, depth);
        sb.append(']');
    }

    private void indent(StringBuilder sb, int depth) {
        sb.append("  ".repeat(depth));
    }

    private void method(StringBuilder sb, Ir.Method m, int depth) {
        sb.append("{\n");
        indent(sb, depth + 1);
        sb.append("\"id\": ");
        string(sb, m.id());
        if (!projection) {
            sb.append(",\n");
            indent(sb, depth + 1);
            sb.append("\"compiler\": ");
            string(sb, m.compiler().name());
        }
        switch (m) {
            case Ir.Refused r -> {
                sb.append(",\n");
                indent(sb, depth + 1);
                sb.append("\"refused\": ");
                expanded(sb, depth + 1, r.reasons(), (b, x, dd) -> reason(b, x));
            }
            case Ir.Lifted l -> {
                sb.append(",\n");
                indent(sb, depth + 1);
                sb.append("\"params\": ");
                expanded(sb, depth + 1, l.params(), (b, x, dd) -> param(b, x));
                sb.append(",\n");
                indent(sb, depth + 1);
                sb.append("\"ret\": {\"type\":");
                string(sb, l.ret().type().descriptor());
                sb.append(",\"nullable\":").append(l.ret().nullable()).append(",\"unsigned\":").append(l.ret().unsigned()).append('}');
                sb.append(",\n");
                indent(sb, depth + 1);
                sb.append("\"locals\": ");
                expanded(sb, depth + 1, l.locals(), (b, x, dd) -> local(b, x));
                sb.append(",\n");
                indent(sb, depth + 1);
                sb.append("\"body\": ");
                statements(sb, depth + 1, l.code());
                if (!l.outlines().isEmpty()) {
                    sb.append(",\n");
                    indent(sb, depth + 1);
                    sb.append("\"outlines\": ");
                    expanded(sb, depth + 1, l.outlines(), (b, x, dd) -> {
                        b.append("{\n");
                        indent(b, dd + 1);
                        b.append("\"id\": ").append(x.id()).append(",\n");
                        indent(b, dd + 1);
                        b.append("\"body\": ");
                        statements(b, dd + 1, x.body());
                        b.append('\n');
                        indent(b, dd);
                        b.append('}');
                    });
                }
            }
        }
        sb.append('\n');
        indent(sb, depth);
        sb.append('}');
    }

    /** A class record: an expanded object whose {@code fields} are expanded when not empty and compact one by one (section 9, rule 5). */
    private void classRecord(StringBuilder sb, Ir.ClassRecord c, int depth) {
        sb.append("{\n");
        key(sb, depth + 1, "name");
        string(sb, c.name());
        sb.append(",\n");
        key(sb, depth + 1, "kind");
        string(sb, c.kind().json());
        sb.append(",\n");
        key(sb, depth + 1, "super");
        string(sb, c.superName());
        sb.append(",\n");
        key(sb, depth + 1, "fields");
        expanded(sb, depth + 1, c.fields(), (b, f, dd) -> {
            b.append("{\"name\":");
            string(b, f.name());
            b.append(",\"type\":");
            string(b, f.type());
            b.append(",\"final\":").append(f.isFinal()).append(",\"nullable\":").append(f.nullable()).append(",\"unsigned\":").append(f.unsigned()).append('}');
        });
        if (c.isSealed()) {
            sb.append(",\n");
            key(sb, depth + 1, "sealed");
            sb.append("true,\n");
            key(sb, depth + 1, "permitted");
            sb.append('[');
            for (int i = 0; i < c.permitted().size(); i++) {
                if (i > 0) sb.append(',');
                string(sb, c.permitted().get(i));
            }
            sb.append(']');
        }
        close(sb, depth);
    }

    private void param(StringBuilder sb, Ir.Param p) {
        sb.append("{\"name\":");
        string(sb, p.name());
        sb.append(",\"type\":");
        string(sb, p.type().descriptor());
        sb.append(",\"nullable\":").append(p.nullable()).append(",\"unsigned\":").append(p.unsigned());
        if (p.marker()) sb.append(",\"kind\":\"marker\"");
        sb.append('}');
    }

    private void local(StringBuilder sb, Ir.Local l) {
        sb.append("{\"name\":");
        string(sb, l.name());
        sb.append(",\"type\":");
        string(sb, l.type().descriptor());
        sb.append('}');
    }

    private void reason(StringBuilder sb, Ir.Reason r) {
        sb.append("{\"code\":");
        string(sb, r.code());
        r.detail().ifPresent(d -> {
            sb.append(",\"detail\":");
            string(sb, d);
        });
        if (!projection) {
            r.at().ifPresent(a -> sb.append(",\"at\":").append(a));
            r.line().ifPresent(l -> sb.append(",\"line\":").append(l));
        }
        sb.append('}');
    }

    /** An array of statements, expanded when it is not empty; {@code depth} is the indentation of the member that holds it. */
    private void statements(StringBuilder sb, int depth, List<Ir.Code> items) {
        expanded(sb, depth, items, this::stmt);
    }

    /** One statement whose first line is already indented; {@code depth} is the indentation of its closing bracket. */
    private void stmt(StringBuilder sb, Ir.Code s, int depth) {
        switch (s) {
            case Ir.If i -> {
                sb.append("{\n");
                key(sb, depth + 1, "k").append("\"if\",\n");
                key(sb, depth + 1, "cond");
                node(sb, i.cond());
                sb.append(",\n");
                key(sb, depth + 1, "then");
                statements(sb, depth + 1, i.then());
                sb.append(",\n");
                key(sb, depth + 1, "else");
                statements(sb, depth + 1, i.els());
                line(sb, i.line(), depth + 1);
                close(sb, depth);
            }
            case Ir.Switch w -> {
                sb.append("{\n");
                key(sb, depth + 1, "k").append("\"switch\",\n");
                key(sb, depth + 1, "selector");
                node(sb, w.selector());
                sb.append(",\n");
                key(sb, depth + 1, "cases");
                expanded(sb, depth + 1, w.cases(), (b, c, dd) -> {
                    b.append("{\n");
                    key(b, dd + 1, "keys").append('[');
                    for (int k = 0; k < c.keys().size(); k++) {
                        b.append(k == 0 ? "" : ",").append('"').append(c.keys().get(k)).append('"');
                    }
                    b.append("],\n");
                    key(b, dd + 1, "body");
                    statements(b, dd + 1, c.body());
                    close(b, dd);
                });
                sb.append(",\n");
                key(sb, depth + 1, "default");
                statements(sb, depth + 1, w.dflt());
                line(sb, w.line(), depth + 1);
                close(sb, depth);
            }
            case Ir.Loop l -> labelled(sb, "loop", l.id(), l.body(), depth);
            case Ir.Block b -> labelled(sb, "block", b.id(), b.body(), depth);
            case Ir.Assign a -> {
                sb.append("{\"k\":\"assign\",\"local\":");
                string(sb, a.local());
                sb.append(",\"value\":");
                node(sb, a.value());
                if (a.narrow()) sb.append(",\"narrow\":true");
                compactLine(sb, a.line());
            }
            case Ir.AssignCall a -> {
                sb.append("{\"k\":\"assign\",\"local\":");
                string(sb, a.local());
                sb.append(",\"value\":");
                node(sb, a.call());
                compactLine(sb, a.line());
            }
            case Ir.CheckDivisor c -> {
                sb.append("{\"k\":\"check.divisor\",\"divisor\":");
                node(sb, c.divisor());
                compactLine(sb, c.line());
            }
            case Ir.Return r -> {
                sb.append("{\"k\":\"return\",\"value\":");
                node(sb, r.value());
                compactLine(sb, r.line());
            }
            case Ir.ReturnVoid r -> {
                sb.append("{\"k\":\"return\"");
                compactLine(sb, r.line());
            }
            case Ir.Store s2 -> {
                sb.append("{\"k\":\"store\",\"place\":");
                node(sb, s2.place());
                sb.append(",\"value\":");
                node(sb, s2.value());
                compactLine(sb, s2.line());
            }
            case Ir.CheckNonNull c -> {
                sb.append("{\"k\":\"check.nonnull\",\"place\":");
                node(sb, c.place());
                compactLine(sb, c.line());
            }
            case Ir.CheckIndex c -> {
                sb.append("{\"k\":\"check.index\",\"array\":");
                node(sb, c.array());
                sb.append(",\"index\":");
                node(sb, c.index());
                compactLine(sb, c.line());
            }
            case Ir.CheckNewSize c -> {
                sb.append("{\"k\":\"check.newsize\",\"length\":");
                node(sb, c.length());
                compactLine(sb, c.line());
            }
            case Ir.Throw t -> {
                sb.append("{\"k\":\"throw\",\"class\":");
                string(sb, t.className());
                compactLine(sb, t.line());
            }
            case Ir.CallStmt c -> {
                node(sb, c.call());
                // the call node ends with its closing bracket; a statement's line goes before it
                if (!projection && c.line().isPresent()) {
                    sb.setLength(sb.length() - 1);
                    sb.append(",\"line\":").append(c.line().get()).append('}');
                }
            }
            case Ir.Break b -> sb.append("{\"k\":\"break\",\"target\":").append(b.target()).append('}');
            case Ir.Continue c -> sb.append("{\"k\":\"continue\",\"target\":").append(c.target()).append('}');
            case Ir.Outlined o -> sb.append("{\"k\":\"outlined\",\"outline\":").append(o.outline()).append('}');
        }
    }

    private void labelled(StringBuilder sb, String kind, int id, List<Ir.Code> body, int depth) {
        sb.append("{\n");
        key(sb, depth + 1, "k").append('"').append(kind).append("\",\n");
        key(sb, depth + 1, "id").append(id).append(",\n");
        key(sb, depth + 1, "body");
        statements(sb, depth + 1, body);
        close(sb, depth);
    }

    /** {@code <indent>"name": }, the start of a member of an expanded object. */
    private StringBuilder key(StringBuilder sb, int depth, String name) {
        indent(sb, depth);
        return sb.append('"').append(name).append("\": ");
    }

    private void line(StringBuilder sb, Optional<Integer> line, int depth) {
        if (!projection && line.isPresent()) {
            sb.append(",\n");
            key(sb, depth, "line").append(line.get());
        }
    }

    private void close(StringBuilder sb, int depth) {
        sb.append('\n');
        indent(sb, depth);
        sb.append('}');
    }

    private void compactLine(StringBuilder sb, Optional<Integer> line) {
        if (!projection) line.ifPresent(l -> sb.append(",\"line\":").append(l));
        sb.append('}');
    }

    /**
     * An expression, a condition or a call node, without recursion: the records of a tree built in memory can be any
     * depth (a valid document's are at most 64, but the writer is also what makes a too deep tree into text for the
     * validator to refuse), and a recursive walk overflows the stack. The work list holds the nodes still to write and
     * the text between them.
     */
    private void node(StringBuilder sb, Object root) {
        Deque<Object> work = new ArrayDeque<>();
        work.push(root);
        while (!work.isEmpty()) {
            Object item = work.pop();
            if (item instanceof String text) {
                sb.append(text);
                continue;
            }
            switch (item) {
                case Ir.Const c -> {
                    sb.append("{\"k\":\"const\",\"type\":");
                    string(sb, c.type().descriptor());
                    sb.append(",\"value\":");
                    string(sb, c.value());
                    sb.append('}');
                }
                case Ir.LocalPlace p -> {
                    sb.append("{\"k\":\"local\",\"name\":");
                    string(sb, p.name());
                    sb.append('}');
                }
                case Ir.ElemPlace e -> {
                    sb.append("{\"k\":\"elem\",\"array\":");
                    work.push("}");
                    work.push(e.index());
                    work.push(",\"index\":");
                    work.push(e.array());
                }
                case Ir.FieldPlace f -> {
                    sb.append("{\"k\":\"field\",\"base\":");
                    StringBuilder tail = new StringBuilder(",\"class\":");
                    string(tail, f.className());
                    tail.append(",\"name\":");
                    string(tail, f.name());
                    tail.append('}');
                    work.push(tail.toString());
                    work.push(f.base());
                }
                case Ir.StaticPlace s -> {
                    sb.append("{\"k\":\"static\",");
                    fieldKey(sb, s.key());
                    sb.append('}');
                }
                case Ir.New n -> {
                    sb.append("{\"k\":\"new\",\"class\":");
                    string(sb, n.className());
                    sb.append('}');
                }
                case Ir.Load l -> {
                    sb.append("{\"k\":\"load\",\"place\":");
                    work.push("}");
                    work.push(l.place());
                }
                case Ir.Alen a -> {
                    sb.append("{\"k\":\"alen\",\"array\":");
                    work.push("}");
                    work.push(a.array());
                }
                case Ir.NewArray n -> {
                    sb.append("{\"k\":\"newarray\",\"type\":");
                    string(sb, n.type().descriptor());
                    sb.append(",\"length\":");
                    work.push("}");
                    work.push(n.length());
                }
                case Ir.MultiNewArray n -> {
                    sb.append("{\"k\":\"multianewarray\",\"type\":");
                    string(sb, n.type().descriptor());
                    sb.append(",\"lengths\":[");
                    work.push("]}");
                    for (int i = n.lengths().size() - 1; i >= 0; i--) {
                        work.push(n.lengths().get(i));
                        if (i > 0) {
                            work.push(",");
                        }
                    }
                }
                case Ir.NullCmp n -> {
                    sb.append("{\"k\":\"nullcmp\",\"op\":\"").append(n.op().name()).append("\",\"arg\":");
                    work.push("}");
                    work.push(n.arg());
                }
                case Ir.Test t -> {
                    sb.append("{\"k\":\"test\",\"class\":");
                    string(sb, t.className());
                    sb.append(",\"arg\":");
                    work.push("}");
                    work.push(t.arg());
                }
                case Ir.Unop u -> {
                    sb.append("{\"k\":\"unop\",\"op\":\"").append(u.op().name()).append("\",\"arg\":");
                    work.push("}");
                    work.push(u.arg());
                }
                case Ir.Conv c -> {
                    sb.append("{\"k\":\"conv\",\"op\":\"").append(c.op().name()).append("\",\"arg\":");
                    work.push("}");
                    work.push(c.arg());
                }
                case Ir.Binop b -> {
                    sb.append("{\"k\":\"binop\",\"op\":\"").append(b.op().name()).append("\",\"left\":");
                    work.push("}");
                    work.push(b.right());
                    work.push(",\"right\":");
                    work.push(b.left());
                }
                case Ir.Cmp b -> {
                    sb.append("{\"k\":\"cmp\",\"op\":\"").append(b.op().name()).append("\",\"left\":");
                    work.push("}");
                    work.push(b.right());
                    work.push(",\"right\":");
                    work.push(b.left());
                }
                case Ir.Call c -> {
                    sb.append("{\"k\":\"call\",\"target\":");
                    string(sb, c.target());
                    sb.append(",\"args\":[");
                    work.push(c.dispatch().map(d -> "],\"dispatch\":\"" + d.name() + "\"}").orElse("]}"));
                    for (int i = c.args().size() - 1; i >= 0; i--) {
                        work.push(c.args().get(i));
                        if (i > 0) {
                            work.push(",");
                        }
                    }
                }
                default -> throw new IllegalStateException("not a node: " + item);
            }
        }
    }

    /**
     * A string as section 9 rule 3 writes it: escapes only for the quote, the backslash and U+0000-U+001F (as a u00xx
     * escape). A string with an unpaired surrogate cannot be written (the same rule): {@code String.getBytes} would give
     * it the bytes of {@code ?}, a document of another string, so this refuses it.
     *
     * @throws IllegalArgumentException the string holds an unpaired surrogate
     */
    static void string(StringBuilder sb, String s) {
        sb.append('"');
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (Character.isHighSurrogate(c) && i + 1 < s.length() && Character.isLowSurrogate(s.charAt(i + 1))) {
                sb.append(c).append(s.charAt(++i));
            } else if (Character.isSurrogate(c)) {
                throw new IllegalArgumentException("a string with an unpaired surrogate (\\u" + Integer.toHexString(c) + " at index " + i + ") cannot be written (docs/ir-spec.md section 9, rule 3)");
            } else if (c == '"') {
                sb.append("\\\"");
            } else if (c == '\\') {
                sb.append("\\\\");
            } else if (c < 0x20) {
                sb.append("\\u00").append(Character.forDigit(c >> 4, 16)).append(Character.forDigit(c & 15, 16));
            } else {
                sb.append(c);
            }
        }
        sb.append('"');
    }
}
