import achates.value.ClassTable;
import achates.value.Datum;
import achates.value.Json;
import achates.value.Outcome;
import achates.value.Value;
import achates.value.ValueCodec;
import achates.value.ValueFormatException;
import achates.value.ValueType;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Reviewer's judge for M4-T15a (README.md): the product codec (frontend/value) on the tables and lines of tools/codec2.py.
 *
 * <p>{@code cases <tables.tsv> <cases.tsv>} prints, in the format of codec2.py's expected.txt, which classes of each table are codable
 * ({@code ClassTable.refusal}) and each case's verdict: {@code OK <canonical line>} or {@code ERR <id>}; anything else that the codec
 * throws is {@code CRASH <class>}.
 *
 * <p>{@code depth} builds data of growing depth (chains of objects, arrays in fields, in args, ok and post) and checks section 9's
 * sentence: a writer that would write a value deeper than a reader accepts fails rather than write the line. For each it writes the datum
 * with an unbounded writer of its own, gives the text to the codec's reader and the datum to the codec's writer, and prints one line;
 * the writer must throw exactly when the reader says {@code syntax}, and write the same text otherwise.
 */
public final class CodecJudge {
    private CodecJudge() {}

    public static void main(String[] args) throws Exception {
        StringBuilder out = new StringBuilder();
        int bad = switch (args[0]) {
            case "cases" -> cases(Path.of(args[1]), Path.of(args[2]), out);
            case "depth" -> depth(out);
            default -> throw new IllegalArgumentException(args[0]);
        };
        System.out.print(out);
        System.out.flush();
        System.exit(bad == 0 ? 0 : 1);
    }

    // ---- cases -----------------------------------------------------------------------------------------------------

    static ClassTable table(String json) throws ValueFormatException {
        List<ClassTable.Layout> layouts = new ArrayList<>();
        for (Json.Node c : ((Json.Arr) Json.parse(json)).items()) {
            Map<String, Json.Node> m = ((Json.Obj) c).members();
            List<ClassTable.FieldDecl> fields = new ArrayList<>();
            for (Json.Node f : ((Json.Arr) m.get("fields")).items()) {
                Map<String, Json.Node> fm = ((Json.Obj) f).members();
                fields.add(new ClassTable.FieldDecl(((Json.Str) fm.get("name")).value(), ((Json.Str) fm.get("type")).value()));
            }
            layouts.add(new ClassTable.Layout(((Json.Str) m.get("name")).value(), ClassTable.Kind.byId(((Json.Str) m.get("kind")).value()), fields));
        }
        return new ClassTable(layouts);
    }

    static List<String> names(String json) throws ValueFormatException {
        List<String> out = new ArrayList<>();
        for (Json.Node c : ((Json.Arr) Json.parse(json)).items()) {
            out.add(((Json.Str) ((Json.Obj) c).members().get("name")).value());
        }
        return out;
    }

    static int cases(Path tablesFile, Path casesFile, StringBuilder out) throws Exception {
        Map<String, ClassTable> tables = new HashMap<>();
        Map<String, List<String>> order = new HashMap<>();
        for (String l : Files.readAllLines(tablesFile)) {
            if (l.isEmpty()) {
                continue;
            }
            String[] p = l.split("\t", 2);
            tables.put(p[0], table(p[1]));
            order.put(p[0], names(p[1]));
        }
        String last = null;
        for (String l : Files.readAllLines(casesFile)) {
            if (l.isEmpty()) {
                continue;
            }
            String[] p = l.split("\t", -1);
            String cid = p[0];
            String tid = p[1];
            ClassTable t = tables.get(tid);
            if (!tid.equals(last)) {
                for (String n : order.get(tid)) {
                    out.append("table ").append(tid).append(' ').append(n.isEmpty() ? "<empty>" : n).append(' ')
                            .append(t.refusal(n).isEmpty() ? "codable" : "refused").append('\n');
                }
                last = tid;
            }
            String line = ((Json.Str) Json.parse(p[6])).value(); // the line is a JSON string in the file: it can hold a tab
            out.append("case ").append(cid).append(' ').append(verdict(t, p[2], p[3], p[4], p[5], line)).append('\n');
        }
        return 0;
    }

    static String verdict(ClassTable t, String dir, String params, String ret, String post, String line) {
        try {
            List<ValueType> ps = ValueCodec.parseTypes(params, t);
            if (dir.equals("in")) {
                return "OK " + ValueCodec.encodeInput(ValueCodec.decodeInput(line, ps, t));
            }
            ValueType r = null;
            if (!ret.equals("V")) {
                List<ValueType> rs = ValueCodec.parseTypes(ret, t);
                if (rs.size() != 1) {
                    return "ERR unsupported-type";
                }
                r = rs.get(0);
            }
            return "OK " + ValueCodec.encodeOutcome(ValueCodec.decodeOutcome(line, r, ValueCodec.parseTypes(post, t), t));
        } catch (ValueFormatException e) {
            return "ERR " + e.code().id();
        } catch (RuntimeException | StackOverflowError e) {
            return "CRASH " + e.getClass().getName();
        }
    }

    // ---- depth -----------------------------------------------------------------------------------------------------

    static final String V = "{\"v\":\"achates-value/0.1\"";

    /** The unbounded writer: section 9's canonical text, with no limit. */
    static void write(StringBuilder sb, Datum d) {
        switch (d) {
            case Value.Bool b -> sb.append(b.value());
            case Value.Int i -> sb.append(i.value());
            case Value.Long l -> sb.append('"').append(l.value()).append('"');
            case Datum.Null n -> sb.append("null");
            case Datum.Arr a -> {
                sb.append('[');
                for (int k = 0; k < a.elements().size(); k++) {
                    if (k > 0) {
                        sb.append(',');
                    }
                    write(sb, a.elements().get(k));
                }
                sb.append(']');
            }
            case Datum.Obj o -> {
                sb.append('{');
                for (int k = 0; k < o.members().size(); k++) {
                    if (k > 0) {
                        sb.append(',');
                    }
                    sb.append('"').append(o.members().get(k).name()).append("\":");
                    write(sb, o.members().get(k).value());
                }
                sb.append('}');
            }
        }
    }

    static String text(Datum d) {
        StringBuilder sb = new StringBuilder();
        write(sb, d);
        return sb.toString();
    }

    /** p.Node {v: I, next: Lp/Node;}, p.Link {next: Lp/Link;, end: Lp/Empty;}, p.Empty {}, p.Grid {g: [[I, n: Lp/Grid;}. */
    static ClassTable depthTable() {
        return new ClassTable(List.of(
                new ClassTable.Layout("p.Node", ClassTable.Kind.FINAL, List.of(new ClassTable.FieldDecl("v", "I"), new ClassTable.FieldDecl("next", "Lp/Node;"))),
                new ClassTable.Layout("p.Link", ClassTable.Kind.CLASS, List.of(new ClassTable.FieldDecl("next", "Lp/Link;"), new ClassTable.FieldDecl("end", "Lp/Empty;"))),
                new ClassTable.Layout("p.Empty", ClassTable.Kind.FINAL, List.of()),
                new ClassTable.Layout("p.Grid", ClassTable.Kind.FINAL, List.of(new ClassTable.FieldDecl("g", "[[I"), new ClassTable.FieldDecl("n", "Lp/Grid;")))));
    }

    /** A chain of k objects of the shape; the last one's link is null and its other field as the shape says. */
    static Datum chain(String shape, int k) {
        Datum d = Datum.NULL;
        for (int i = k; i >= 1; i--) {
            boolean last = i == k;
            d = switch (shape) {
                case "node" -> obj("v", new Value.Int(i), "next", d);
                case "link-empty" -> obj("next", d, "end", last ? new Datum.Obj(List.of()) : Datum.NULL);
                case "link-null" -> obj("next", d, "end", Datum.NULL);
                case "grid" -> obj("g", last ? new Datum.Arr(List.of(new Datum.Arr(List.of(new Value.Int(7))))) : Datum.NULL, "n", d);
                case "grid-emptyrow" -> obj("g", last ? new Datum.Arr(List.of(new Datum.Arr(List.of()))) : Datum.NULL, "n", d);
                default -> throw new IllegalArgumentException(shape);
            };
        }
        return d;
    }

    static Datum obj(String a, Datum x, String b, Datum y) {
        return new Datum.Obj(List.of(new Datum.Obj.Member(a, x), new Datum.Obj.Member(b, y)));
    }

    static int depth(StringBuilder out) {
        ClassTable t = depthTable();
        int bad = 0;
        Map<String, ValueType> types = Map.of("node", new ValueType.Obj("p.Node"), "link-empty", new ValueType.Obj("p.Link"),
                "link-null", new ValueType.Obj("p.Link"), "grid", new ValueType.Obj("p.Grid"), "grid-emptyrow", new ValueType.Obj("p.Grid"));
        for (String shape : List.of("node", "link-empty", "link-null", "grid", "grid-emptyrow")) {
            ValueType ty = types.get(shape);
            for (String where : List.of("args", "ok", "post")) {
                int lastFit = -1;
                int firstRefused = -1;
                for (int k = 1; k <= 36; k++) {
                    Datum d = chain(shape, k);
                    String mine = switch (where) {
                        case "args" -> V + ",\"args\":[" + text(d) + "]}";
                        case "ok" -> V + ",\"ok\":" + text(d) + ",\"post\":[]}";
                        default -> V + ",\"ok\":null,\"post\":[" + text(d) + "]}";
                    };
                    String written;
                    try {
                        written = switch (where) {
                            case "args" -> ValueCodec.encodeInput(List.of(d));
                            case "ok" -> ValueCodec.encodeOutcome(new Outcome.Ok(d, List.of()));
                            default -> ValueCodec.encodeOutcome(new Outcome.Ok(null, List.of(d)));
                        };
                    } catch (IllegalArgumentException e) {
                        written = null;
                    }
                    String read;
                    try {
                        switch (where) {
                            case "args" -> ValueCodec.decodeInput(mine, List.of(ty), t);
                            case "ok" -> ValueCodec.decodeOutcome(mine, ty, List.of(), t);
                            default -> ValueCodec.decodeOutcome(mine, null, List.of(ty), t);
                        }
                        read = "ok";
                    } catch (ValueFormatException e) {
                        read = e.code().id();
                    }
                    boolean agree = written == null ? read.equals("syntax") : written.equals(mine) && read.equals("ok");
                    if (!agree) {
                        out.append("FAIL depth ").append(shape).append(' ').append(where).append(" k=").append(k).append(": writer ")
                                .append(written == null ? "throws" : written.equals(mine) ? "writes the line" : "writes another line")
                                .append(", reader ").append(read).append('\n');
                        bad++;
                    }
                    if (read.equals("ok")) {
                        lastFit = k;
                    } else if (firstRefused < 0) {
                        firstRefused = k;
                    }
                }
                out.append("depth ").append(shape).append(' ').append(where).append(" deepest chain read=").append(lastFit)
                        .append(" first refused=").append(firstRefused).append('\n');
            }
        }
        return bad;
    }
}
