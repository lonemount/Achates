import achates.ir.Ir;
import achates.ir.IrLeanWriter;
import achates.ir.IrWriter;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.List;
import java.util.Locale;
import java.util.Optional;
import java.util.function.Function;

/**
 * C2-T1s review: the documents at the bounds of the IR's Lean-term writer (decision "C2-T1r", item 1).
 *
 *   Docs write <dir> <name>...   for each name: <name>.ir.json (the canonical bytes, IrWriter.write), <name>.Ir.lean (the writer's
 *                                 text for those bytes' digest) and <name>.want (what each list of the document holds, in order,
 *                                 computed here from the records and never from the writer's text)
 *   Docs names                    every name `write` knows, with its class: `pin` (every list within the bound: the text is the
 *                                 one main's writer wrote, expected/within.sha256) or `cut` (some list above it), and its
 *                                 tier: `gate`, or `deep` (run.sh --deep only)
 *   Docs levels <dir> [gate]      RecordWriter.records called alone (by reflection: it is private) for every kind at
 *                                 the part-name bounds, with entries of 256 nodes so that one entry is one part; `gate`
 *                                 leaves out the lists of 65,535 entries and more, but for one of 65,537 part names
 *   Docs empty                    the writer on a document without a method: refused, V-DOC-2
 *
 * A name is a family and a size: m<n> (n refused methods), k<n> (one method that reads n constants), c<n> (n classes without fields, named by the
 * parameters of ceil(n / 255) methods), r<n> (n classes: p.Root, whose n - 1 fields have the other classes as
 * their types, reached by rule 3 of the class set), s<n> (one method of n statements, each of its own value), e<n> (the same,
 * every statement but the return equal), l<n> (one method of n locals, each assigned once), o<n> (one method of n outlines),
 * n<n> (names that imitate the writer's part names), and the packages' documents g<n> and p<n> (tools/packages.py).
 * C2-T1zc (decision "C2-T1zb": every generated test input within the sizes real code reaches): no document here has a method
 * list (statements, locals, outlines) of more than 600 entries; the lists of 65,536 and 65,537 statements, locals and outlines
 * (k, s, e, l, o and the package q300), which no class file can hold, are gone. The second level of part names is `Docs levels`.
 */
public final class Docs {
    private static final Optional<Integer> NO_LINE = Optional.empty();
    private static final Ir.Ret VOID = new Ir.Ret(Ir.Type.V, false, false);

    public static void main(String[] args) throws Exception {
        switch (args[0]) {
            case "write" -> {
                Path dir = Path.of(args[1]);
                Files.createDirectories(dir);
                for (int i = 2; i < args.length; i++) write(dir, args[i]);
            }
            case "names" -> NAMES.forEach(System.out::println);
            case "levels" -> levels(Path.of(args[1]), args.length > 2 && args[2].equals("gate"));
            case "empty" -> {
                try {
                    IrLeanWriter.text(new Ir.Document(List.of()), "0".repeat(64));
                    System.out.println("FAIL empty: the writer wrote a document without a method");
                    System.exit(1);
                } catch (IllegalArgumentException e) {
                    boolean rule = e.getMessage().contains("V-DOC-2");
                    System.out.println((rule ? "ok" : "FAIL") + " empty: " + e.getMessage());
                    if (!rule) System.exit(1);
                }
            }
            default -> throw new IllegalArgumentException(args[0]);
        }
    }

    /**
     * The sizes the review asks for: 0, 1, LIMIT - 1, LIMIT, LIMIT + 1, and LIMIT * LIMIT and LIMIT * LIMIT + 1 for the lists
     * of a document (its methods, classes and fields), which are not sizes of a method.
     */
    private static final List<String> NAMES = List.of(
            "m1\tpin\tgate", "m255\tpin\tgate", "m256\tpin\tgate", "m257\tcut\tgate", "m600\tcut\tgate",
            "m65536\tcut\tdeep", "m65537\tcut\tgate", "k0\tpin\tgate", "k1\tpin\tgate", "k255\tpin\tgate",
            "k256\tpin\tgate", "k257\tcut\tgate", "k600\tcut\tgate",
            "c0\tpin\tgate", "c1\tpin\tgate", "c255\tpin\tgate", "c256\tpin\tgate", "c257\tpin\tgate",
            "c600\tpin\tgate", "r2\tpin\tgate", "r128\tpin\tgate", "r129\tpin\tgate", "r257\tpin\tgate",
            "r65536\tpin\tdeep", "r65537\tcut\tdeep", "r65538\tcut\tdeep", "s1\tpin\tgate", "s256\tpin\tgate",
            "s257\tpin\tgate", "e600\tpin\tgate",
            "l255\tpin\tgate", "l257\tpin\tgate", "o257\tpin\tgate",
            "n300\tcut\tgate");

    private static String index(int i) {
        return String.format(Locale.ROOT, "%05d", i);
    }

    private static Ir.Method lifted(String id, List<Ir.Param> params, List<Ir.Local> locals, List<Ir.Code> code,
            List<Ir.Outline> outlines) {
        var body = new ArrayList<>(code);
        body.add(new Ir.ReturnVoid(NO_LINE));
        return new Ir.Lifted(id, Ir.Compiler.javac, params, VOID, locals, body, outlines);
    }

    private static Ir.Method refused(String id) {
        return new Ir.Refused(id, Ir.Compiler.javac,
                List.of(new Ir.Reason("FLOAT", Optional.of("F"), Optional.empty(), Optional.empty())));
    }

    /** What a list of the document holds, in order: `<list>\t<key>` lines. */
    private static final class Want {
        final StringBuilder text = new StringBuilder();
        void add(String list, String key) { text.append(list).append('\t').append(key).append('\n'); }
        void none(String list) { text.append(list).append("\t-\n"); }
    }

    static Ir.Document document(String name, Want want) {
        char family = name.charAt(0);
        int n = Integer.parseInt(name.substring(1));
        var methods = new ArrayList<Ir.Method>();
        var classes = new ArrayList<Ir.ClassRecord>();
        var constants = new ArrayList<Ir.Constant>();
        switch (family) {
            case 'm' -> {
                for (int i = 0; i < n; i++) methods.add(refused("p.T#m" + index(i) + "()V"));
            }
            case 'k' -> {
                var reads = new ArrayList<Ir.Code>();
                for (int i = 0; i < n; i++) {
                    var key = new Ir.FieldKey("p.T", "f" + index(i), Ir.Type.I);
                    constants.add(new Ir.ScalarConstant(key, Integer.toString(i)));
                    reads.add(new Ir.Assign("x", new Ir.Load(new Ir.StaticPlace(key)), NO_LINE));
                }
                methods.add(lifted("p.T#m()V", List.of(), n == 0 ? List.of() : List.of(new Ir.Local("x", Ir.Type.I)), reads, List.of()));
            }
            case 'c' -> {
                // A local has to be assigned, so the classes are named by parameters, at most 255 a method.
                for (int from = 0; from < n; from += 255) {
                    var params = new ArrayList<Ir.Param>();
                    var descriptor = new StringBuilder();
                    for (int i = from; i < Math.min(n, from + 255); i++) {
                        classes.add(new Ir.ClassRecord("p.C" + index(i), Ir.ClassKind.FINAL, "java.lang.Object", List.of()));
                        params.add(new Ir.Param("c" + index(i), new Ir.ClassType("p.C" + index(i)), false, false));
                        descriptor.append("Lp/C").append(index(i)).append(';');
                    }
                    methods.add(lifted("p.T#m" + index(from) + "(" + descriptor + ")V", params, List.of(), List.of(), List.of()));
                }
                if (n == 0) methods.add(lifted("p.T#m()V", List.of(), List.of(), List.of(), List.of()));
            }
            case 'r' -> {
                var fields = new ArrayList<Ir.FieldRecord>();
                for (int i = 0; i < n - 1; i++) {
                    classes.add(new Ir.ClassRecord("p.C" + index(i), Ir.ClassKind.FINAL, "java.lang.Object", List.of()));
                    fields.add(new Ir.FieldRecord("f" + index(i), "Lp/C" + index(i) + ";", true, false, false));
                    want.add("fields", "f" + index(i));
                }
                if (n == 1) want.none("fields");
                classes.add(new Ir.ClassRecord("p.Root", Ir.ClassKind.FINAL, "java.lang.Object", fields));
                methods.add(lifted("p.Root#m(Lp/Root;)V", List.of(new Ir.Param("x", new Ir.ClassType("p.Root"), false, false)),
                        List.of(), List.of(), List.of()));
            }
            case 's', 'e' -> {
                var code = new ArrayList<Ir.Code>();
                for (int i = 0; i < n - 1; i++) {
                    String value = family == 's' ? Integer.toString(i) : "7";
                    code.add(new Ir.Assign("x", new Ir.Const(Ir.Type.I, value), NO_LINE));
                    want.add("body", value);
                }
                want.add("body", "return");
                methods.add(lifted("p.T#m()V", List.of(), n == 1 ? List.of() : List.of(new Ir.Local("x", Ir.Type.I)), code, List.of()));
            }
            case 'l' -> {
                var locals = new ArrayList<Ir.Local>();
                var code = new ArrayList<Ir.Code>();
                for (int i = 0; i < n; i++) {
                    locals.add(new Ir.Local("v" + index(i), Ir.Type.I));
                    code.add(new Ir.Assign("v" + index(i), new Ir.Const(Ir.Type.I, Integer.toString(i)), NO_LINE));
                    want.add("locals", "v" + index(i));
                }
                methods.add(lifted("p.T#m()V", List.of(), locals, code, List.of()));
            }
            case 'o' -> {
                var outlines = new ArrayList<Ir.Outline>();
                var code = new ArrayList<Ir.Code>();
                for (int i = 0; i < n; i++) {
                    outlines.add(new Ir.Outline(i, List.of(new Ir.Assign("x", new Ir.Const(Ir.Type.I, Integer.toString(i)), NO_LINE))));
                    code.add(new Ir.Outlined(i));
                    want.add("outlines", Integer.toString(i));
                }
                methods.add(lifted("p.T#m()V", List.of(), List.of(new Ir.Local("x", Ir.Type.I)), code, outlines));
            }
            case 'n' -> {
                // Names that imitate the writer's own: classes called as its keys and as its part names, each with n fields
                // (so each has parts of its own), n refused methods of the class `methods`, n constants of the class `constants`.
                var own = new ArrayList<>(List.of("classes", "classesclassespart0", "constants", "constantsconstantspart0", "doc",
                        "method0", "methods", "methodsmethodspart0", "part0", "sha256"));
                var params = new ArrayList<Ir.Param>();
                var descriptor = new StringBuilder();
                for (String c : own) {
                    var fields = new ArrayList<Ir.FieldRecord>();
                    for (int i = 0; i < n; i++) fields.add(new Ir.FieldRecord("part" + index(i), "I", true, false, false));
                    classes.add(new Ir.ClassRecord(c, Ir.ClassKind.FINAL, "java.lang.Object", fields));
                    params.add(new Ir.Param("x" + params.size(), new Ir.ClassType(c), false, false));
                    descriptor.append('L').append(c).append(';');
                }
                methods.add(lifted("classes#classespart0(" + descriptor + ")V", params, List.of(), List.of(), List.of()));
                var reads = new ArrayList<Ir.Code>();
                for (int i = 0; i < n; i++) {
                    var key = new Ir.FieldKey("constants", "constantspart" + index(i), Ir.Type.I);
                    constants.add(new Ir.ScalarConstant(key, Integer.toString(i)));
                    reads.add(new Ir.Assign("x", new Ir.Load(new Ir.StaticPlace(key)), NO_LINE));
                }
                methods.add(lifted("constants#constantspart0()V", List.of(), List.of(new Ir.Local("x", Ir.Type.I)), reads, List.of()));
                for (int i = 0; i < n; i++) methods.add(refused("methods#methodspart" + index(i) + "()V"));
            }
            case 'g' -> {
                // The gate's package: n - 1 refused methods and one accepted method; no class, no constant.
                for (int i = 0; i < n - 1; i++) methods.add(refused("p.E#a" + index(i) + "()V"));
                methods.add(new Ir.Lifted("p.E#value(I)I", Ir.Compiler.javac,
                        List.of(new Ir.Param("x", Ir.Type.I, false, false)), new Ir.Ret(Ir.Type.I, false, false),
                        List.of(), List.of(new Ir.Return(new Ir.Load(new Ir.LocalPlace("x")), NO_LINE)), List.of()));
            }
            case 'p' -> {
                // The package's document: n methods, 286 classes, 300 constants. Three methods are lifted, the others refused.
                // Of the lifted ones the checker accepts only p.E#value(I)I: the two that name the classes and read the constants
                // return an array parameter (ALIAS_RETURN), so the package has one theorem and its cost is one small method's.
                Ir.Type ints = new Ir.ArrayType(Ir.Type.I);
                Ir.Ret array = new Ir.Ret(ints, false, false);
                Ir.Code leak = new Ir.Return(new Ir.Load(new Ir.LocalPlace("a")), NO_LINE);
                for (int i = 0; i < n - 3; i++) methods.add(refused("p.E#a" + index(i) + "()V"));
                // 26 roots of 10 fields each: a class of 86 fields is refused by the check (type.head) and one of 299 is not built
                // (Types.lean); both are outside this review and under its observations.
                var roots = new ArrayList<Ir.ClassRecord>();
                var params = new ArrayList<Ir.Param>();
                var descriptor = new StringBuilder();
                for (int r = 0; r < 26; r++) {
                    var fields = new ArrayList<Ir.FieldRecord>();
                    for (int i = r * 10; i < (r + 1) * 10; i++) {
                        classes.add(new Ir.ClassRecord("p.C" + index(i), Ir.ClassKind.FINAL, "java.lang.Object", List.of()));
                        fields.add(new Ir.FieldRecord("f" + index(i), "Lp/C" + index(i) + ";", true, false, false));
                    }
                    String root = "p.R" + index(r);
                    roots.add(new Ir.ClassRecord(root, Ir.ClassKind.FINAL, "java.lang.Object", fields));
                    params.add(new Ir.Param("r" + r, new Ir.ClassType(root), false, false));
                    descriptor.append("Lp/R").append(index(r)).append(';');
                }
                classes.addAll(roots);
                params.add(new Ir.Param("a", ints, false, false));
                var reads = new ArrayList<Ir.Code>();
                for (int i = 0; i < 300; i++) {
                    var key = new Ir.FieldKey("p.K", "f" + index(i), Ir.Type.I);
                    constants.add(new Ir.ScalarConstant(key, Integer.toString(i)));
                    reads.add(new Ir.Assign("x", new Ir.Load(new Ir.StaticPlace(key)), NO_LINE));
                }
                reads.add(leak);
                methods.add(new Ir.Lifted("p.E#consts([I)[I", Ir.Compiler.javac, List.of(new Ir.Param("a", ints, false, false)), array,
                        List.of(new Ir.Local("x", Ir.Type.I)), reads, List.of()));
                methods.add(new Ir.Lifted("p.E#roots(" + descriptor + "[I)[I", Ir.Compiler.javac, params, array,
                        List.of(), List.of(leak), List.of()));
                methods.add(new Ir.Lifted("p.E#value(I)I", Ir.Compiler.javac,
                        List.of(new Ir.Param("x", Ir.Type.I, false, false)), new Ir.Ret(Ir.Type.I, false, false),
                        List.of(), List.of(new Ir.Return(new Ir.Load(new Ir.LocalPlace("x")), NO_LINE)), List.of()));
            }
            default -> throw new IllegalArgumentException(name);
        }
        for (Ir.Method m : methods) want.add("methods", m.id());
        if (classes.isEmpty()) want.none("classes");
        for (Ir.ClassRecord c : classes) want.add("classes", c.name());
        if (constants.isEmpty()) want.none("constants");
        for (Ir.Constant c : constants) want.add("constants", c.key().name());
        return new Ir.Document(methods, classes, constants);
    }

    private static void write(Path dir, String name) throws Exception {
        var want = new Want();
        Ir.Document doc = document(name, want);
        byte[] bytes = IrWriter.write(doc);
        Files.write(dir.resolve(name + ".ir.json"), bytes);
        String digest = HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes));
        Files.writeString(dir.resolve(name + ".Ir.lean"), IrLeanWriter.text(doc, digest));
        Files.writeString(dir.resolve(name + ".want"), want.text);
    }

    /**
     * RecordWriter.records alone. Entry i is the text `e<i>` of `nodes` nodes, so with 256 nodes a part holds one entry and the
     * count of entries is the count of part names. Writes <dir>/<kind>-<nodes>-<count>.lean: the writer's definitions, then
     * the line `root := <term>`.
     */
    private static void levels(Path dir, boolean gate) throws Exception {
        Files.createDirectories(dir);
        Class<?> writer = Class.forName("achates.ir.IrLeanWriter$RecordWriter");
        Class<?> kindType = Class.forName("achates.ir.IrLeanWriter$Kind");
        Class<?> termType = Class.forName("achates.ir.IrLeanWriter$Term");
        Class<?> listType = Class.forName("achates.ir.IrLeanWriter$RecordList");
        Constructor<?> newWriter = writer.getDeclaredConstructor(StringBuilder.class, String.class);
        Constructor<?> newTerm = termType.getDeclaredConstructor(String.class, int.class);
        Method records = writer.getDeclaredMethod("records", kindType, List.class, Function.class);
        Method term = listType.getDeclaredMethod("term");
        Method text = termType.getDeclaredMethod("text");
        var limit = writer.getDeclaredField("LIMIT");
        for (var x : List.of(newWriter, newTerm, records, term, text)) x.setAccessible(true);
        limit.setAccessible(true);
        if (limit.getInt(null) != 256) throw new IllegalStateException("LIMIT is not 256");
        int square = 256 * 256;
        for (Object kind : kindType.getEnumConstants()) {
            // One node an entry: the cut of the list itself. 256 nodes an entry: the cut of the lists of part names.
            int[][] shapes = kind.toString().equals("methods")
                    ? new int[][] {{1, 0}, {1, 1}, {1, 255}, {1, 256}, {1, 257}, {1, square}, {1, square + 1},
                            {256, 1}, {256, 2}, {256, 255}, {256, 256}, {256, 257}, {256, 511}, {256, 512}, {256, 513},
                            {256, square - 1}, {256, square}, {256, square + 1}, {256, 2 * square}, {256, 2 * square + 1},
                            {129, 257}, {128, 513}, {255, 257}}
                    : new int[][] {{1, 257}, {256, 256}, {256, 257}, {256, square}, {256, square + 1}};
            for (int[] shape : shapes) {
                int nodes = shape[0], count = shape[1];
                if (gate && count >= square - 1 && !(kind.toString().equals("methods") && nodes == 256 && count == square + 1)) continue;
                var entries = new ArrayList<Integer>(count);
                for (int i = 0; i < count; i++) entries.add(i);
                StringBuilder out = new StringBuilder();
                Function<Integer, Object> make = i -> {
                    try {
                        return newTerm.newInstance("e" + i, nodes);
                    } catch (ReflectiveOperationException e) {
                        throw new IllegalStateException(e);
                    }
                };
                Object list = records.invoke(newWriter.newInstance(out, "KEY"), kind, entries, make);
                out.append("\nroot := ").append((String) text.invoke(term.invoke(list))).append('\n');
                Files.writeString(dir.resolve(kind + "-" + nodes + "-" + count + ".lean"), out, StandardCharsets.UTF_8);
            }
        }
    }
}
