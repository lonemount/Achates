package achates.ir;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.List;
import java.util.Optional;
import java.util.function.Function;

/**
 * The validated document as Sem.Ir data (m12-t1 sections 1 and 7; ir-spec sections 1–3 and 9).
 * The term omits only compiler, line and at; schema is fixed by its type. Its supplied digest names
 * the full input file, including metadata. No emitter or ownership resolution is read here.
 */
public final class IrLeanWriter {
    private IrLeanWriter() {}

    /** Digest for callers with a document rather than the original input-file bytes. */
    public static String canonicalSha256(Ir.Document doc) {
        return sha256(IrWriter.write(doc));
    }

    /** Writes Ir.doc and Ir.sha256. Invalid documents are refused before any term is returned. */
    public static String text(Ir.Document doc, String irSha256) {
        if (irSha256 == null || !irSha256.matches("[0-9a-f]{64}")) {
            throw new IllegalArgumentException("IR digest must be 64 lower-case hex digits");
        }
        byte[] bytes = IrWriter.write(doc);
        List<IrError> errors = IrValidator.validate(bytes);
        if (!errors.isEmpty()) throw new IllegalArgumentException("invalid IR: " + errors.getFirst());
        StringBuilder out = new StringBuilder("import AchatesExec.Sem\n\n"
                + "-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.\n"
                + "set_option maxRecDepth 16384\n\nnamespace Ir\n");
        // Separate definitions bound the elaborator's work per method rather than per document.
        for (int i = 0; i < doc.methods().size(); i++) {
            Ir.Method m = doc.methods().get(i);
            String record = new RecordWriter(out, identity(m.id())).methodRecord(m);
            out.append("\ndef «#method").append(i).append("» : _root_.Sem.Ir.MethodRecord :=\n  ")
                    .append(record).append('\n');
        }
        // Bound elaboration per constant node as well as per method. Key-derived names
        // preserve these exact blocks when the CLI packs several documents together.
        for (Ir.Constant c : doc.constants()) {
            if (c instanceof Ir.ArrayConstant a) {
                for (Ir.ConstantArray n : a.arrays()) {
                    out.append("\ndef ").append(nodeName(c, n.id())).append(" : _root_.Sem.Ir.ConstantArray :=\n  ")
                            .append(constantNode(n)).append('\n');
                }
            }
            out.append("\ndef ").append(constantName(c)).append(" : _root_.Sem.Ir.Constant :=\n  ")
                    .append(constant(c)).append('\n');
        }
        String classes = new RecordWriter(out, "classes").records(Kind.classes, doc.classes(), c ->
                new RecordWriter(out, identity(c.name())).classRecord(c)).term().text();
        var methodNames = new ArrayList<String>();
        for (int i = 0; i < doc.methods().size(); i++) {
            methodNames.add("«#method" + i + "»");
        }
        String methods = new RecordWriter(out, "methods").records(Kind.methods, methodNames,
                name -> new Term(name, 1)).term().text();
        String constants = new RecordWriter(out, "constants").records(Kind.constants, doc.constants(),
                c -> new Term(constantName(c), 1)).term().text();
        out.append("\ndef doc : _root_.Sem.Ir.Doc := {\n  methods := ").append(methods)
                .append("\n  classes := ").append(classes)
                .append("\n  constants := ").append(constants)
                .append("\n}\n\ndef sha256 : _root_.String := ").append(string(irSha256))
                .append("\n\nend Ir\n");
        return out.toString();
    }

    private static String sha256(byte[] bytes) {
        try {
            return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes));
        } catch (NoSuchAlgorithmException e) {
            // SHA-256 is mandatory in Java SE; failure cannot be represented as another digest.
            throw new IllegalStateException("mandatory SHA-256 unavailable", e);
        }
    }

    private static <T> String list(List<T> xs, Function<T, String> write) {
        return "[" + String.join(", ", xs.stream().map(write).toList()) + "]";
    }

    private static <T> String constantList(List<T> xs, Function<T, String> write) {
        if (xs.size() <= 128) return list(xs, write);
        var chunks = new java.util.ArrayList<String>();
        for (int start = 0; start < xs.size(); start += 128) {
            chunks.add(list(xs.subList(start, Math.min(xs.size(), start + 128)), write));
        }
        return "(_root_.List.flatten [" + String.join(", ", chunks) + "])";
    }

    private static <T> String option(Optional<T> x, Function<T, String> write) {
        return x.map(v -> "(some " + write.apply(v) + ")").orElse("none");
    }

    /** Lean string syntax, not JSON escaping; preserve every Unicode scalar (IR section 9 rule 3). */
    private static String string(String s) {
        StringBuilder out = new StringBuilder("\"");
        StringBuilder folded = new StringBuilder(s.length());
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            folded.append(c >= 'A' && c <= 'Z' ? (char) (c + ('a' - 'A')) : c);
        }
        String low = folded.toString();
        boolean hexLetter = false;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            boolean reserved = false;
            for (String word : List.of("sorry", "axiom", "unsafe", "implemented_by")) {
                if (low.startsWith(word, i)) reserved = true;
            }
            boolean escapeAscii = hexLetter && (c >= 'a' && c <= 'z' || c >= 'A' && c <= 'Z');
            hexLetter = false;
            if (c == '"' || c == '\\') out.append('\\').append(c);
            else if (c < 32 || c == 127 || reserved || escapeAscii) {
                out.append("\\x").append(Character.forDigit(c >> 4, 16)).append(Character.forDigit(c & 15, 16));
                hexLetter = (c & 15) >= 10;
            } else if (c == '\u0130' || c == '\u0131' || c == '\u017f' || c == '\u212a') {
                // The executable keyword scan folds these characters to ASCII; keep the string's value.
                out.append("\\u");
                for (int shift = 12; shift >= 0; shift -= 4) out.append(Character.forDigit((c >> shift) & 15, 16));
                hexLetter = (c & 15) >= 10;
            } else out.append(c);
        }
        return out.append('"').toString();
    }

    private static String ty(Ir.Type t) {
        return switch (t) {
            case Ir.Prim p -> "." + p.name();
            case Ir.ArrayType a -> "(.arr " + ty(a.element()) + ")";
            case Ir.ClassType c -> "(.cls " + string(c.name()) + ")";
        };
    }

    // Unsupported field descriptors remain strings, rather than silently becoming supported types.
    private static String fieldTy(String descriptor) {
        return Ir.Type.of(descriptor).map(IrLeanWriter::ty).orElseGet(() -> "(.other " + string(descriptor) + ")");
    }

    private static String constant(Ir.Constant c) {
        String key = string(c.key().className()) + " " + string(c.key().name()) + " " + ty(c.key().type());
        return switch (c) {
            case Ir.ScalarConstant s -> "(.scalar " + key + " " + string(s.value()) + ")";
            case Ir.ArrayConstant a -> "(.array " + key + " " + a.root() + " "
                    + constantList(a.arrays(), n -> nodeName(c, n.id())) + ")";
        };
    }

    private static String constantName(Ir.Constant c) {
        var key = c.key();
        String identity = key.className() + "\0" + key.name() + "\0" + key.type().descriptor();
        // A digest collision declares the same name twice and fails elaboration.
        return "«#constant" + sha256(identity.getBytes(java.nio.charset.StandardCharsets.UTF_8)) + "»";
    }

    private static String nodeName(Ir.Constant c, int id) {
        String name = constantName(c);
        return name.substring(0, name.length() - 1) + "node" + id + "»";
    }

    private static String constantNode(Ir.ConstantArray n) {
        return "{ id := " + n.id() + ", ty := " + ty(n.type()) + ", elements := " + constantList(n.elements(), e -> switch (e) {
            case Ir.ScalarElement s -> "(.scalar " + string(s.value()) + ")";
            case Ir.ArrayElement r -> "(.ref " + r.id() + ")";
        }) + " }";
    }

    private static String place(Ir.Place p) {
        return switch (p) {
            case Ir.LocalPlace l -> "(.local " + string(l.name()) + ")";
            case Ir.ElemPlace e -> "(.elem " + place(e.array()) + " " + expr(e.index()) + ")";
            case Ir.FieldPlace f -> "(.field " + place(f.base()) + " " + string(f.className()) + " " + string(f.name()) + ")";
            case Ir.StaticPlace s -> "(.static " + string(s.key().className()) + " " + string(s.key().name()) + " " + ty(s.key().type()) + ")";
        };
    }

    private static String call(Ir.Call c) {
        return "(.call " + string(c.target()) + " " + list(c.args(), IrLeanWriter::expr)
                + " " + option(c.dispatch(), d -> string(d.name())) + ")";
    }

    private static String expr(Ir.Expr e) {
        return switch (e) {
            case Ir.Const c -> "(.const " + ty(c.type()) + " " + string(c.value()) + ")";
            case Ir.Load l -> "(.load " + place(l.place()) + ")";
            case Ir.Unop u -> "(.unop " + string(u.op().name()) + " " + expr(u.arg()) + ")";
            case Ir.Binop b -> "(.binop " + string(b.op().name()) + " " + expr(b.left()) + " " + expr(b.right()) + ")";
            case Ir.Conv c -> "(.conv " + string(c.op().name()) + " " + expr(c.arg()) + ")";
            case Ir.Alen a -> "(.alen " + place(a.array()) + ")";
            case Ir.Test t -> "(.test " + string(t.className()) + " " + expr(t.arg()) + ")";
            case Ir.New n -> "(.new " + string(n.className()) + ")";
            case Ir.NewArray n -> "(.newarray " + ty(n.type()) + " " + expr(n.length()) + ")";
            case Ir.MultiNewArray n -> "(.multianewarray " + ty(n.type()) + " " + list(n.lengths(), IrLeanWriter::expr) + ")";
        };
    }

    private static String cond(Ir.Cond c) {
        return switch (c) {
            case Ir.Cmp x -> "(.cmp " + string(x.op().name()) + " " + expr(x.left()) + " " + expr(x.right()) + ")";
            case Ir.NullCmp x -> "(.nullcmp " + string(x.op().name()) + " " + expr(x.arg()) + ")";
        };
    }

    private static String stmt(Ir.Code s, Function<List<Ir.Code>, String> body) {
        return switch (s) {
            case Ir.Assign a -> "(.assign " + string(a.local()) + " " + expr(a.value()) + " " + a.narrow() + ")";
            case Ir.AssignCall a -> "(.assign " + string(a.local()) + " " + call(a.call()) + ")";
            case Ir.Store x -> "(.store " + place(x.place()) + " " + expr(x.value()) + ")";
            case Ir.CheckDivisor x -> "(.checkDivisor " + expr(x.divisor()) + ")";
            case Ir.CheckNonNull x -> "(.checkNonnull " + place(x.place()) + ")";
            case Ir.CheckIndex x -> "(.checkIndex " + place(x.array()) + " " + expr(x.index()) + ")";
            case Ir.CheckNewSize x -> "(.checkNewsize " + expr(x.length()) + ")";
            case Ir.Return x -> "(.ret (some " + expr(x.value()) + "))";
            case Ir.ReturnVoid x -> "(.ret none)";
            case Ir.Throw x -> "(.throw " + string(x.className()) + ")";
            case Ir.CallStmt x -> call(x.call());
            case Ir.If x -> "(.ite " + cond(x.cond()) + " " + body.apply(x.then()) + " " + body.apply(x.els()) + ")";
            case Ir.Switch x -> throw new IllegalStateException("switch records are written by RecordWriter");
            case Ir.Loop x -> "(.loop " + x.id() + " " + body.apply(x.body()) + ")";
            case Ir.Block x -> "(.block " + x.id() + " " + body.apply(x.body()) + ")";
            case Ir.Break x -> "(.brk " + x.target() + ")";
            case Ir.Continue x -> "(.cont " + x.target() + ")";
            case Ir.Outlined x -> "(.outlined " + x.outline() + ")";
        };
    }

    private static String identity(String key) {
        return sha256(key.getBytes(java.nio.charset.StandardCharsets.UTF_8));
    }

    /** Only the six record kinds of review F4 count; references and case keys count zero. */
    private record Term(String text, int nodes) {}
    private record RecordList(Kind kind, Term term) {}

    private enum Kind {
        statements("_root_.Sem.Ir.Stmt"),
        cases("(_root_.List _root_.String × _root_.List _root_.Sem.Ir.Stmt)"),
        outlines("_root_.Sem.Ir.Outline"),
        locals("_root_.Sem.Ir.Local"),
        fields("_root_.Sem.Ir.Field"),
        classes("_root_.Sem.Ir.Class"),
        methods("_root_.Sem.Ir.MethodRecord"),
        constants("_root_.Sem.Ir.Constant");

        final String type;
        Kind(String type) { this.type = type; }
    }

    /** One inline bound for every record list and for all the lists within a parent record. */
    private static final class RecordWriter {
        private static final int LIMIT = 256;
        private final StringBuilder out;
        private final String key;
        private int next;

        RecordWriter(StringBuilder out, String key) {
            this.out = out;
            this.key = key;
        }

        String methodRecord(Ir.Method m) {
            return switch (m) {
                case Ir.Refused r -> "(.refused " + string(r.id()) + " " + list(r.reasons(), x ->
                        "{ code := " + string(x.code()) + ", detail := " + option(x.detail(), IrLeanWriter::string) + " }") + ")";
                case Ir.Lifted l -> record(0, List.of(
                        records(Kind.locals, l.locals(), x -> new Term(
                                "{ name := " + string(x.name()) + ", ty := " + ty(x.type()) + " }", 1)),
                        body(l.code()),
                        records(Kind.outlines, l.outlines(), x -> record(1, List.of(body(x.body())), ts ->
                                "{ id := " + x.id() + ", body := " + ts.getFirst() + " }"))), ts ->
                        "(.lifted { id := " + string(l.id())
                        + ", params := " + list(l.params(), p -> "{ name := " + string(p.name()) + ", ty := " + ty(p.type())
                            + ", nullable := " + p.nullable() + ", unsigned := " + p.unsigned()
                            + ", kind := ." + (p.marker() ? "marker" : "ordinary") + " }")
                        + ", ret := { ty := " + ty(l.ret().type()) + ", nullable := " + l.ret().nullable()
                            + ", unsigned := " + l.ret().unsigned() + " }"
                        + ", locals := " + ts.get(0) + ", body := " + ts.get(1)
                        + ", outlines := " + ts.get(2) + " })").text();
            };
        }

        Term classRecord(Ir.ClassRecord c) {
            return record(1, List.of(records(Kind.fields, c.fields(), f -> new Term(
                    "{ name := " + string(f.name()) + ", ty := " + fieldTy(f.type())
                    + ", isFinal := " + f.isFinal() + ", nullable := " + f.nullable() + ", unsigned := " + f.unsigned() + " }", 1))), ts ->
                    "{ name := " + string(c.name()) + ", kind := " + string(c.kind().json()) + ", super := " + string(c.superName())
                    + ", fields := " + ts.getFirst()
                    + ", «sealed» := " + (c.isSealed() ? "(some " + list(c.permitted(), IrLeanWriter::string) + ")" : "none") + " }");
        }

        private Term statement(Ir.Code s) {
            if (s instanceof Ir.Switch x) {
                return record(1, List.of(records(Kind.cases, x.cases(), c -> record(1, List.of(body(c.body())), ts ->
                        "(" + list(c.keys(), k -> string(k.toString())) + ", " + ts.getFirst() + ")")), body(x.dflt())), ts ->
                        "(.switch " + expr(x.selector()) + " " + ts.get(0) + " " + ts.get(1) + ")");
            }
            var bodies = new ArrayList<RecordList>();
            switch (s) {
                case Ir.If x -> { bodies.add(body(x.then())); bodies.add(body(x.els())); }
                case Ir.Loop x -> bodies.add(body(x.body()));
                case Ir.Block x -> bodies.add(body(x.body()));
                default -> { }
            }
            return record(1, bodies, ts -> {
                var it = ts.iterator();
                return stmt(s, ignored -> it.next());
            });
        }

        private RecordList body(List<Ir.Code> code) {
            return records(Kind.statements, code, this::statement);
        }

        private Term record(int ownNodes, List<RecordList> children, Function<List<String>, String> write) {
            var terms = new ArrayList<Term>();
            children.forEach(c -> terms.add(c.term()));
            int count = ownNodes + nodes(terms);
            // A record's children share the bound, even when each child list fits by itself.
            for (int i = 0; count > LIMIT; i++) {
                Term t = terms.get(i);
                if (t.nodes() > 0) {
                    terms.set(i, new Term(define(children.get(i).kind(), t.text()), 0));
                    count -= t.nodes();
                }
            }
            return new Term(write.apply(terms.stream().map(Term::text).toList()), count);
        }

        private <T> RecordList records(Kind kind, List<T> xs, Function<T, Term> write) {
            List<Term> terms = xs.stream().map(write).toList();
            int count = nodes(terms);
            if (count <= LIMIT) return new RecordList(kind, new Term(list(terms, Term::text), count));
            var names = new ArrayList<String>();
            int start = 0, size = 0;
            for (int i = 0; i < terms.size(); i++) {
                int n = terms.get(i).nodes();
                if (size + n > LIMIT) {
                    names.add(define(kind, list(terms.subList(start, i), Term::text)));
                    start = i;
                    size = 0;
                }
                size += n;
            }
            names.add(define(kind, list(terms.subList(start, terms.size()), Term::text)));
            // References count as entries too. Bound each level before writing its parent;
            // the root stays inline, preserving the existing output when it already fits.
            while (names.size() > LIMIT) {
                var parents = new ArrayList<String>();
                for (int i = 0; i < names.size(); i += LIMIT) {
                    parents.add(define(kind, "(_root_.List.flatten "
                            + list(names.subList(i, Math.min(names.size(), i + LIMIT)), Function.identity()) + ")"));
                }
                names = parents;
            }
            return new RecordList(kind, new Term(names.size() == 1 ? names.getFirst()
                    : "(_root_.List.flatten [" + String.join(", ", names) + "])", 0));
        }

        private static int nodes(List<Term> terms) {
            return terms.stream().mapToInt(Term::nodes).sum();
        }

        private String define(Kind kind, String text) {
            String name = "«#" + kind + key + "part" + next++ + "»";
            out.append("\ndef ").append(name).append(" : _root_.List ").append(kind.type).append(" :=\n  ")
                    .append(text).append('\n');
            return name;
        }
    }
}
