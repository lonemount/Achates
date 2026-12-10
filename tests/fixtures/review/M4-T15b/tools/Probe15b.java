package achates.cli;

import achates.diff.DiffInputs;
import achates.ir.Ir;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import achates.ir.JsonTree;
import achates.jvmrun.HeapMonitor;
import achates.jvmrun.JvmRunException;
import achates.jvmrun.JvmRunner;
import achates.jvmrun.RunShape;
import achates.own.OwnChecker;
import achates.own.TypeClasses;
import achates.value.Datum;
import achates.value.ValueCodec;
import achates.value.ValueType;
import achates.verify.Profile;
import achates.verify.ScalarType;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Random;
import java.util.Set;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * The review of M4-T15b (docs/reviews/M4-T15b.md). Compiled into the package achates.cli, against the CLI's install, so that it reaches
 * {@code HarnessShapes}, the one place where the harness takes its classes from the checker. Every expectation below is read off the text:
 * docs/ownership.md section 3 (type classes), docs/promise/same-behavior.md 3.1 item 4 and 3.4, docs/testing.md 2.2 (the four rules), PLAN
 * section 9.2, docs/fixture-format.md 9.1 (the input builder and the hook rule), docs/value-format.md sections 5, 6 and 13, and
 * plan/M4-tasks.md, M4-T15b (check (5) at a call). None is the product's output copied.
 *
 * <pre>
 *   api &lt;classsets.jsonl&gt;     the trusted API: OwnChecker.classify against the second reading of the M4-T16c set (leaf16.py), surface, snapshots
 *   run &lt;classes&gt;              the harness through JvmRunner and HarnessShapes: the monitor's four rules over objects, receivers, constructors,
 *                               the input builder and its hook rule, materialization; and jvm-run --ir through the CLI
 *   overlap                     check (5) of HeapMonitor (the probe classes on this JVM's class path)
 * </pre>
 * Prints a line for each failure and a last line {@code Probe15b <mode>: <n> checks, <f> failures}; exit 1 when a check failed.
 */
public final class Probe15b {
    private static int checks;
    private static int failures;
    private static boolean verbose = System.getProperty("verbose") != null;

    private static void check(String name, boolean ok, String why) {
        checks++;
        if (!ok) {
            failures++;
            System.out.println("FAIL " + name + ": " + why);
        } else if (verbose) {
            System.out.println("ok   " + name);
        }
    }

    public static void main(String[] args) throws Exception {
        String mode = args[0];
        switch (mode) {
            case "api" -> api(Path.of(args[1]));
            case "run" -> run(Path.of(args[1]));
            case "overlap" -> overlap();
            default -> throw new IllegalArgumentException(mode);
        }
        System.out.println("Probe15b " + mode + ": " + checks + " checks, " + failures + " failures");
        System.exit(failures == 0 ? 0 : 1);
    }

    // ---- records and documents ---------------------------------------------------------------------------------------------------

    static Ir.FieldRecord f(String name, String type, boolean isFinal) {
        return new Ir.FieldRecord(name, type, isFinal, false, false);
    }

    static Ir.ClassRecord cls(String name, String kind, String sup, Ir.FieldRecord... fields) {
        return new Ir.ClassRecord(name, Ir.ClassKind.of(kind).orElseThrow(), sup, List.of(fields));
    }

    static final String OBJ = "java.lang.Object";
    static final String REC = "java.lang.Record";

    /** The class records of the package rv, as the lifter writes them (ir-spec 2.6: declared instance fields in class-file order). */
    static List<Ir.ClassRecord> rvWorld() {
        return List.of(
                cls("rv.Box", "final", OBJ, f("arr", "[I", false), f("x", "I", false)),
                cls("rv.Calls", "final", OBJ),
                cls("rv.Cell", "class", OBJ, f("v", "I", false)),
                cls("rv.Hold", "final", OBJ, f("box", "Lrv/Box;", false), f("p", "Lrv/P;", false), f("c", "Lrv/Cell;", false),
                        f("i", "Lrv/Imm;", false), f("q", "Lrv/Q;", false), f("r", "Lrv/R;", false)),
                cls("rv.Imm", "class", OBJ, f("v", "I", true)),
                cls("rv.M", "final", OBJ),
                cls("rv.P", "final", OBJ, f("x", "I", true)),
                cls("rv.Q", "final", OBJ, f("x", "I", true)),
                cls("rv.R", "final", REC, f("a", "I", true), f("b", "I", true)),
                cls("rv.RN", "final", REC, f("a", "I", true)),
                cls("rv.Two", "final", OBJ, f("u", "[I", false), f("w", "[I", false), f("c1", "Lrv/Cell;", false), f("c2", "Lrv/Cell;", false)),
                cls("rv.Wrap", "final", OBJ, f("w", "[I", false)));
    }

    /** The class records of the package rg. No record extends GA, GH or GLeaf: they are leaf classes, and their hooks' subclasses are outside. */
    static List<Ir.ClassRecord> rgWorld() {
        return List.of(
                cls("rg.D1", "final", OBJ, f("d", "Lrg/D2;", false)),
                cls("rg.D2", "final", OBJ, f("d", "Lrg/D3;", false)),
                cls("rg.D3", "final", OBJ, f("v", "I", false)),
                cls("rg.DFlat", "final", OBJ, f("z", "Z", false), f("b", "B", false), f("s", "S", false), f("c", "C", false), f("i", "I", false),
                        f("j", "J", false), f("w", "[I", false), f("g", "[[J", false), f("v", "Lrg/GV;", false), f("leaf", "Lrg/GLeaf;", false)),
                cls("rg.DNoCtor", "final", OBJ, f("v", "I", false)),
                cls("rg.GA", "class", OBJ, f("v", "I", false)),
                cls("rg.GF", "final", OBJ, f("leaf", "Lrg/GLeaf;", false)),
                cls("rg.GH", "class", OBJ, f("v", "I", false)),
                cls("rg.GLeaf", "class", OBJ, f("v", "I", false)),
                cls("rg.GM", "final", OBJ),
                cls("rg.GNondet", "final", OBJ, f("n", "I", false)),
                cls("rg.GNull", "final", OBJ, f("v", "I", false)),
                cls("rg.GNullField", "final", OBJ, f("c", "Lrg/GLeaf;", false)),
                cls("rg.GNullThenAnon", "final", OBJ, f("a", "Lrg/GLeaf;", false), f("b", "Lrg/GLeaf;", false)),
                cls("rg.GOk", "final", OBJ, f("w", "[I", false), f("n", "I", false)),
                cls("rg.GSame", "final", OBJ, f("n", "I", false)),
                cls("rg.GShare", "final", OBJ, f("w", "[I", false)),
                cls("rg.GStatic", "final", OBJ, f("w", "[I", false)),
                cls("rg.GV", "final", OBJ, f("k", "I", true)),
                cls("rg.GValShare", "final", OBJ, f("a", "Lrg/GV;", false), f("b", "Lrg/GV;", false), f("n", "I", false)),
                cls("rg.GWrongSig", "final", OBJ, f("v", "I", false)),
                cls("rg.RA", "final", REC, f("w", "[I", true)),
                cls("rg.RB", "final", REC, f("w", "[I", true)));
    }

    /** The parameter descriptors of a method id, in order. */
    static List<String> descriptors(String id) {
        String d = id.substring(id.indexOf('(') + 1, id.indexOf(')'));
        List<String> out = new ArrayList<>();
        int i = 0;
        while (i < d.length()) {
            int j = i;
            while (d.charAt(j) == '[') j++;
            if (d.charAt(j) == 'L') j = d.indexOf(';', j);
            out.add(d.substring(i, j + 1));
            i = j + 1;
        }
        return out;
    }

    /** A lifted record for the id: a receiver first when {@code receiver} (instance methods and constructors), a body that is only a return. */
    static Ir.Lifted lifted(String id, boolean receiver) {
        String owner = id.substring(0, id.indexOf('#'));
        List<Ir.Param> params = new ArrayList<>();
        if (receiver) params.add(new Ir.Param("this", Ir.Type.of("L" + owner.replace('.', '/') + ";").orElseThrow(), false, false));
        int k = 0;
        for (String d : descriptors(id)) params.add(new Ir.Param("p" + k++, Ir.Type.of(d).orElseThrow(), false, false));
        Ir.Type ret = Ir.Type.of(id.substring(id.indexOf(')') + 1)).orElseThrow();
        // HarnessShapes reads the signature and the class records only; the CLI's documents (validated) use void methods
        List<Ir.Code> body = ret == Ir.Type.V ? List.of(new Ir.ReturnVoid(Optional.empty()))
                : List.of(new Ir.Return(new Ir.Const(Ir.Type.I, "0"), Optional.empty()));
        return new Ir.Lifted(id, Ir.Compiler.javac, params, new Ir.Ret(ret, false, false), List.of(), body);
    }

    static RunShape shape(List<Ir.ClassRecord> world, String id, boolean receiver) throws Exception {
        Ir.Lifted m = lifted(id, receiver);
        return HarnessShapes.of(new Ir.Document(List.of(m), world), m);
    }

    // ---- api: the trusted change --------------------------------------------------------------------------------------------------

    static TypeClasses.Kind kindOf(String s) {
        return switch (s) {
            case "value" -> TypeClasses.Kind.VALUE;
            case "owned" -> TypeClasses.Kind.OWNED;
            case "open" -> TypeClasses.Kind.OPEN;
            default -> throw new IllegalArgumentException(s);
        };
    }

    static void api(Path classsets) throws Exception {
        // 1. the surface: a final class, no public constructor and no public field, kind(String) the one public query, Kind's three values
        Class<?> tc = TypeClasses.class;
        check("api.final", Modifier.isPublic(tc.getModifiers()) && Modifier.isFinal(tc.getModifiers()), "TypeClasses is not a public final class");
        check("api.no-constructor", tc.getConstructors().length == 0, "a public constructor: " + Arrays.toString(tc.getConstructors()));
        check("api.no-field", tc.getFields().length == 0, "public fields: " + Arrays.toString(tc.getFields()));
        var publics = new TreeSet<String>();
        for (Method m : tc.getMethods()) if (m.getDeclaringClass() == tc) publics.add(m.getName() + Arrays.toString(m.getParameterTypes()));
        check("api.queries", publics.equals(Set.of("kind[class java.lang.String]")), "public queries " + publics);
        check("api.kinds", Arrays.toString(TypeClasses.Kind.values()).equals("[VALUE, OWNED, OPEN]"), Arrays.toString(TypeClasses.Kind.values()));
        Method classify = OwnChecker.class.getMethod("classify", List.class);
        check("api.classify", Modifier.isStatic(classify.getModifiers()) && classify.getReturnType() == TypeClasses.class, classify.toString());
        check("api.serializable", !java.io.Serializable.class.isAssignableFrom(tc) && !Cloneable.class.isAssignableFrom(tc), "a copy route");

        // 2. hand cases (ownership.md section 3), each name with its type class
        apiCase("dims", List.of(
                cls("p.A", "final", OBJ, f("a", "[".repeat(255) + "I", false)),
                cls("p.B", "final", OBJ, f("a", "[".repeat(256) + "I", false)),
                cls("p.C", "final", OBJ, f("a", "[[[J", true)),
                cls("p.D", "final", OBJ, f("a", "[F", false)),
                cls("p.E", "final", OBJ, f("a", "[Lp/C;", false)),
                cls("p.F", "final", OBJ, f("a", "D", true)),
                cls("p.G", "final", OBJ, f("a", "Ljava/lang/String;", true))),
                Map.of("p.A", "owned", "p.B", "open", "p.C", "owned", "p.D", "open", "p.E", "open", "p.F", "open", "p.G", "open"));
        apiCase("supers", List.of(
                cls("p.A", "final", REC, f("x", "I", true)),
                cls("p.B", "class", REC, f("x", "I", true)),
                cls("p.C", "final", "p.A"),
                cls("p.D", "final", "java.lang.Number"),
                cls("p.E", "abstract", OBJ),
                cls("p.F", "interface", OBJ),
                cls("p.G", "class", OBJ),
                cls("p.H", "class", OBJ, f("x", "I", false)),
                cls("p.I", "final", "p.H")),
                Map.of("p.A", "value", "p.B", "open", "p.C", "open", "p.D", "open", "p.E", "open", "p.F", "open", "p.G", "value", "p.H", "open",
                        "p.I", "open"));
        apiCase("fixpoint", List.of(
                cls("p.A", "final", OBJ, f("b", "Lp/B;", true)),
                cls("p.B", "class", OBJ, f("c", "Lp/C;", true)),
                cls("p.C", "final", OBJ, f("x", "J", true)),
                cls("p.D", "final", OBJ, f("e", "Lp/E;", true)),
                cls("p.E", "final", OBJ, f("x", "I", false)),
                cls("p.F", "final", OBJ, f("g", "Lp/G;", false)),
                cls("p.G", "final", OBJ, f("f", "Lp/F;", false)),
                cls("p.H", "final", OBJ, f("h", "Lp/H;", true)),
                cls("p.I", "final", OBJ, f("a", "Lp/A;", false), f("n", "Lp/Nowhere;", false)),
                cls("p.O$In", "final", OBJ, f("d", "Lp/D;", true), f("w", "[Z", true))),
                Map.of("p.A", "value", "p.B", "value", "p.C", "value", "p.D", "owned", "p.E", "owned", "p.F", "open", "p.G", "open", "p.H", "open",
                        "p.I", "open", "p.O$In", "owned"));
        // an absent name and the other spellings of a present one are open (the query takes binary names)
        TypeClasses one = OwnChecker.classify(List.of(cls("p.O$In", "final", OBJ, f("x", "I", true))));
        for (String n : List.of("p.Absent", "Lp/O$In;", "p/O$In", "p.O.In", "p.O$In ", "P.O$In", "")) {
            check("api.spelling[" + n + "]", one.kind(n) == TypeClasses.Kind.OPEN, n + " is " + one.kind(n));
        }
        check("api.spelling[binary]", one.kind("p.O$In") == TypeClasses.Kind.VALUE, "p.O$In is " + one.kind("p.O$In"));
        // duplicates are refused in every position, equal or not
        Ir.ClassRecord v = cls("p.C", "final", OBJ, f("x", "I", true));
        Ir.ClassRecord o = cls("p.C", "final", OBJ, f("x", "I", false));
        Ir.ClassRecord other = cls("p.D", "final", OBJ);
        for (List<Ir.ClassRecord> list : List.of(List.of(v, o), List.of(o, v), List.of(v, v), List.of(v, other, o), List.of(other, o, other))) {
            boolean refused;
            try {
                OwnChecker.classify(list);
                refused = false;
            } catch (IllegalArgumentException e) {
                refused = true;
            }
            check("api.duplicate" + list.stream().map(c -> c.name() + (c.fields().isEmpty() ? "" : c.fields().get(0).isFinal() ? "v" : "o")).toList(), refused,
                    "classify took two records of one name");
        }
        // a snapshot: the caller's list may change afterwards, and another classify does not touch it
        List<Ir.ClassRecord> live = new ArrayList<>(List.of(v, cls("p.L", "class", OBJ, f("x", "I", false))));
        TypeClasses first = OwnChecker.classify(live);
        live.add(cls("p.Sub", "final", "p.L"));
        live.set(0, o);
        TypeClasses second = OwnChecker.classify(live);
        check("api.snapshot.first", first.kind("p.C") == TypeClasses.Kind.VALUE && first.kind("p.L") == TypeClasses.Kind.OWNED,
                "first snapshot " + first.kind("p.C") + "/" + first.kind("p.L"));
        check("api.snapshot.second", second.kind("p.C") == TypeClasses.Kind.OWNED && second.kind("p.L") == TypeClasses.Kind.OPEN,
                "second snapshot " + second.kind("p.C") + "/" + second.kind("p.L"));
        check("api.snapshot.distinct", first != second && OwnChecker.classify(live) != second, "classify returned a shared object");

        // 3. random class sets: the second reading (leaf16.py), every order of the list, the list changed after the call
        Random rnd = new Random(20261006);
        int sets = 0;
        int byKind[] = new int[3];
        for (String line : Files.readAllLines(classsets, StandardCharsets.UTF_8)) {
            if (line.isBlank()) continue;
            sets++;
            var top = (JsonTree.Obj) JsonTree.parse(line.getBytes(StandardCharsets.UTF_8));
            List<Ir.ClassRecord> records = new ArrayList<>();
            for (JsonTree.Node n : ((JsonTree.Arr) top.members().get("classes")).items()) {
                var c = ((JsonTree.Obj) n).members();
                List<Ir.FieldRecord> fs = new ArrayList<>();
                for (JsonTree.Node fn : ((JsonTree.Arr) c.get("fields")).items()) {
                    var fm = ((JsonTree.Obj) fn).members();
                    fs.add(f(str(fm.get("name")), str(fm.get("type")), ((JsonTree.Bool) fm.get("final")).value()));
                }
                records.add(new Ir.ClassRecord(str(c.get("name")), Ir.ClassKind.of(str(c.get("kind"))).orElseThrow(), str(c.get("super")), fs));
            }
            Map<String, TypeClasses.Kind> want = new LinkedHashMap<>();
            ((JsonTree.Obj) top.members().get("kinds")).members().forEach((k, x) -> want.put(k, kindOf(str(x))));
            String tag = "random[" + sets + "]";
            TypeClasses got = OwnChecker.classify(records);
            for (var e : want.entrySet()) {
                byKind[e.getValue().ordinal()]++;
                check(tag + " " + e.getKey(), got.kind(e.getKey()) == e.getValue(), "classify says " + got.kind(e.getKey()) + ", the reading " + e.getValue()
                        + " in " + line);
            }
            for (int p = 0; p < 2; p++) {
                List<Ir.ClassRecord> shuffled = new ArrayList<>(records);
                Collections.shuffle(shuffled, rnd);
                TypeClasses again = OwnChecker.classify(shuffled);
                Collections.shuffle(shuffled, rnd);
                if (!shuffled.isEmpty()) shuffled.subList(0, (shuffled.size() + 1) / 2).clear();
                shuffled.add(cls("p.Late", "final", OBJ));
                boolean same = true;
                for (var e : want.entrySet()) same &= again.kind(e.getKey()) == e.getValue();
                check(tag + " order " + p, same, "another order of the records (or a change of the list after the call) changed an answer: " + line);
            }
        }
        check("api.random.count", sets >= 100 && byKind[0] > 0 && byKind[1] > 0 && byKind[2] > 0, sets + " sets, by kind " + Arrays.toString(byKind));
        System.out.println("api: " + sets + " random class sets; names value/owned/open: " + Arrays.toString(byKind));
    }

    static String str(JsonTree.Node n) {
        return ((JsonTree.Str) n).value();
    }

    static void apiCase(String name, List<Ir.ClassRecord> records, Map<String, String> want) {
        for (int turn = 0; turn < 3; turn++) {
            List<Ir.ClassRecord> list = new ArrayList<>(records);
            Collections.rotate(list, turn * 3);
            TypeClasses got = OwnChecker.classify(list);
            for (var e : new java.util.TreeMap<>(want).entrySet()) {
                check("api." + name + "." + e.getKey() + "." + turn, got.kind(e.getKey()) == kindOf(e.getValue()), e.getKey() + " is " + got.kind(e.getKey())
                        + ", the text says " + e.getValue());
            }
        }
    }

    // ---- run: the harness ---------------------------------------------------------------------------------------------------------

    record MP(String name, String id, List<Integer> writes, String args, String ok, Set<Integer> rules) {}

    static final String V = "{\"v\":\"achates-value/0.1\",";
    static final String BOX1 = "{\"arr\":[1,2],\"x\":3}";
    static final String BOX2 = "{\"arr\":[4,5,6],\"x\":7}";
    static final String HOLD1 = "{\"box\":{\"arr\":[1,2],\"x\":3},\"p\":{\"x\":4},\"c\":{\"v\":5},\"i\":{\"v\":6},\"q\":{\"x\":7},\"r\":{\"a\":8,\"b\":9}}";
    static final String HOLD2 = "{\"box\":{\"arr\":[10],\"x\":11},\"p\":{\"x\":12},\"c\":{\"v\":13},\"i\":{\"v\":14},\"q\":{\"x\":15},\"r\":{\"a\":16,\"b\":17}}";
    static final String TWO1 = "{\"u\":[1],\"w\":[2,3],\"c1\":{\"v\":4},\"c2\":{\"v\":5}}";

    static String hold(String box, String p, String c, String i, String q, String r) {
        return "{\"box\":" + box + ",\"p\":" + p + ",\"c\":" + c + ",\"i\":" + i + ",\"q\":" + q + ",\"r\":" + r + "}";
    }

    static String okLine(String result, String... post) {
        return V + "\"ok\":" + result + ",\"post\":[" + String.join(",", post) + "]}";
    }

    /**
     * The monitor probes. Each says the outcome line (exact) and the rules of testing.md 2.2 that must report (exactly that set): (1) every
     * footprint a tree, the arguments' and the result's pairwise disjoint; (2) nothing in them became reachable from a static of the method's
     * class; (3) the result's footprint not reachable at entry from an argument or a static; (4) an unwritten parameter equals its entry value.
     * A footprint holds arrays and objects of owned classes, leaf ones included (assumptions.md section 1); value objects are in none and may be
     * shared; "equal" compares fields, never identity and never a class's equals (same-behavior.md section 2).
     */
    static List<MP> monitorProbes() {
        String hold1BoxShared = hold("{\"arr\":[10],\"x\":11}", "{\"x\":4}", "{\"v\":5}", "{\"v\":6}", "{\"x\":7}", "{\"a\":8,\"b\":9}");
        return List.of(
                // rule 1: an owned object, array or leaf object shared between two arguments; value objects shared are no violation
                new MP("share-array", "rv.M#shareArr(Lrv/Box;Lrv/Box;)V", List.of(0), BOX1 + "," + BOX2, okLine("null", "{\"arr\":[4,5,6],\"x\":3}"), Set.of(1)),
                new MP("share-owned", "rv.M#shareBox(Lrv/Hold;Lrv/Hold;)V", List.of(0), HOLD1 + "," + HOLD2, okLine("null", hold1BoxShared), Set.of(1)),
                new MP("share-leaf", "rv.M#shareCell(Lrv/Hold;Lrv/Hold;)V", List.of(0), HOLD1 + "," + HOLD2,
                        okLine("null", hold(BOX1, "{\"x\":4}", "{\"v\":13}", "{\"v\":6}", "{\"x\":7}", "{\"a\":8,\"b\":9}")), Set.of(1)),
                new MP("share-value", "rv.M#shareP(Lrv/Hold;Lrv/Hold;)V", List.of(0), HOLD1 + "," + HOLD2,
                        okLine("null", hold(BOX1, "{\"x\":12}", "{\"v\":5}", "{\"v\":6}", "{\"x\":7}", "{\"a\":8,\"b\":9}")), Set.of()),
                new MP("share-leaf-value", "rv.M#shareImm(Lrv/Hold;Lrv/Hold;)V", List.of(0), HOLD1 + "," + HOLD2,
                        okLine("null", hold(BOX1, "{\"x\":4}", "{\"v\":5}", "{\"v\":14}", "{\"x\":7}", "{\"a\":8,\"b\":9}")), Set.of()),
                new MP("share-record", "rv.M#shareR(Lrv/Hold;Lrv/Hold;)V", List.of(0), HOLD1 + "," + HOLD2,
                        okLine("null", hold(BOX1, "{\"x\":4}", "{\"v\":5}", "{\"v\":6}", "{\"x\":7}", "{\"a\":16,\"b\":17}")), Set.of()),
                new MP("tree-array", "rv.M#twoPaths(Lrv/Two;)V", List.of(0), TWO1,
                        okLine("null", "{\"u\":[2,3],\"w\":[2,3],\"c1\":{\"v\":4},\"c2\":{\"v\":5}}"), Set.of(1)),
                new MP("tree-leaf", "rv.M#cellTwice(Lrv/Two;)V", List.of(0), TWO1,
                        okLine("null", "{\"u\":[1],\"w\":[2,3],\"c1\":{\"v\":4},\"c2\":{\"v\":4}}"), Set.of(1)),
                // rule 2: a static of the method's class reaches the footprint after the call (by the object's class at run time)
                new MP("static-owned", "rv.M#keep(Lrv/Box;)V", List.of(), BOX1, okLine("null"), Set.of(2)),
                new MP("static-object-field", "rv.M#keepAny(Lrv/Hold;)V", List.of(), HOLD1, okLine("null"), Set.of(2)),
                new MP("static-value", "rv.M#keepP(Lrv/Hold;)V", List.of(), HOLD1, okLine("null"), Set.of()),
                new MP("static-slot", "rv.M#slot(Lrv/Hold;)V", List.of(), HOLD1, okLine("null"), Set.of(2)),
                // rule 3 (and 1): the result is part of an argument's footprint, or was a static's at entry
                new MP("leak-array", "rv.M#leakArr(Lrv/Box;)[I", List.of(), BOX1, okLine("[1,2]"), Set.of(1, 3)),
                new MP("leak-leaf", "rv.M#leakCell(Lrv/Hold;)Lrv/Cell;", List.of(), HOLD1, okLine("{\"v\":5}"), Set.of(1, 3)),
                new MP("leak-value", "rv.M#leakP(Lrv/Hold;)Lrv/P;", List.of(), HOLD1, okLine("{\"x\":4}"), Set.of()),
                new MP("result-static", "rv.M#fromStatic()Lrv/Box;", List.of(), "", okLine("{\"arr\":[0,0],\"x\":0}"), Set.of(3)),
                new MP("result-fresh", "rv.M#fresh(Lrv/Box;)Lrv/Box;", List.of(), BOX1, okLine("{\"arr\":[0,0],\"x\":3}"), Set.of()),
                // rule 4: an unwritten parameter, compared by its fields at every level
                new MP("unwritten-scalar", "rv.M#bump(Lrv/Box;)V", List.of(), BOX1, okLine("null"), Set.of(4)),
                new MP("written-scalar", "rv.M#bump(Lrv/Box;)V", List.of(0), BOX1, okLine("null", "{\"arr\":[1,2],\"x\":4}"), Set.of()),
                new MP("unwritten-value-swap", "rv.M#swapP(Lrv/Hold;)V", List.of(), HOLD1, okLine("null"), Set.of(4)),
                new MP("unwritten-value-equal", "rv.M#sameP(Lrv/Hold;)V", List.of(), HOLD1, okLine("null"), Set.of()),
                new MP("unwritten-value-equals-lies", "rv.M#swapQ(Lrv/Hold;)V", List.of(), HOLD1, okLine("null"), Set.of(4)),
                new MP("unwritten-record-swap", "rv.M#swapR(Lrv/Hold;)V", List.of(), HOLD1, okLine("null"), Set.of(4)),
                new MP("unwritten-record-equal", "rv.M#sameR(Lrv/Hold;)V", List.of(), HOLD1, okLine("null"), Set.of()),
                new MP("unwritten-leaf", "rv.M#cellWrite(Lrv/Hold;)V", List.of(), HOLD1, okLine("null"), Set.of(4)),
                new MP("unwritten-nested-array", "rv.M#arrWrite(Lrv/Hold;)V", List.of(), HOLD1, okLine("null"), Set.of(4)),
                new MP("mixed-read", "rv.M#sum(Lrv/Hold;Lrv/Box;I)I", List.of(), HOLD1 + "," + BOX2 + ",5", okLine("15"), Set.of()),
                // receivers: args[0], written like any parameter (value-format.md 5 and 6)
                new MP("receiver-share", "rv.Box#absorb(Lrv/Box;)V", List.of(0), BOX1 + "," + BOX2, okLine("null", "{\"arr\":[4,5,6],\"x\":3}"), Set.of(1)),
                new MP("receiver-read", "rv.Box#get()I", List.of(), BOX1, okLine("3"), Set.of()),
                new MP("receiver-unwritten", "rv.Box#inc()V", List.of(), BOX1, okLine("null"), Set.of(4)),
                new MP("receiver-written", "rv.Box#inc()V", List.of(0), BOX1, okLine("null", "{\"arr\":[1,2],\"x\":4}"), Set.of()),
                new MP("receiver-returned", "rv.Box#self()Lrv/Box;", List.of(), BOX1, okLine(BOX1), Set.of(1, 3)),
                new MP("receiver-two-posts", "rv.Box#moveTo(Lrv/Box;)V", List.of(0, 1), BOX1 + "," + BOX2,
                        okLine("null", "{\"arr\":[1,2],\"x\":0}", "{\"arr\":[4,5,6],\"x\":3}"), Set.of()),
                new MP("receiver-leaf", "rv.Cell#set(I)V", List.of(0), "{\"v\":1},9", okLine("null", "{\"v\":9}"), Set.of()),
                new MP("receiver-value", "rv.P#plus(I)I", List.of(), "{\"x\":4},5", okLine("9"), Set.of()),
                // constructors: the declared parameters only, the constructed object the result (same-behavior.md 3.4)
                new MP("ctor-keeps-arg", "rv.Wrap#<init>([I)V", List.of(), "[1,2]", okLine("{\"w\":[1,2]}"), Set.of(1, 3)),
                new MP("ctor-copies", "rv.Wrap#<init>([II)V", List.of(), "[1,2],3", okLine("{\"w\":[1,2]}"), Set.of()),
                new MP("ctor-static", "rv.Wrap#<init>(Z)V", List.of(), "true", okLine("{\"w\":[0]}"), Set.of(2)),
                new MP("ctor-keeps-field", "rv.Wrap#<init>(Lrv/Box;)V", List.of(), BOX1, okLine("{\"w\":[1,2]}"), Set.of(1, 3)),
                new MP("ctor-writes-param", "rv.Wrap#<init>([IZ)V", List.of(0), "[1,2],false", okLine("{\"w\":[1]}", "[9,2]"), Set.of()),
                new MP("ctor-unwritten-param", "rv.Wrap#<init>([IZ)V", List.of(), "[1,2],false", okLine("{\"w\":[1]}"), Set.of(4)),
                new MP("record-input", "rv.RN#get(Lrv/RN;)I", List.of(), "{\"a\":2}", okLine("2"), Set.of()));
    }

    static final Pattern RULE = Pattern.compile("rule (\\d+):");

    static Set<Integer> rules(String violations) {
        Set<Integer> out = new TreeSet<>();
        Matcher m = RULE.matcher(violations);
        while (m.find()) out.add(Integer.parseInt(m.group(1)));
        return out;
    }

    static boolean receiver(String id) {
        return !id.contains("#") ? false : !id.substring(0, id.indexOf('#')).equals("rv.M") && !id.startsWith("rv.RN#") && !id.startsWith("rg.GM#");
    }

    static void run(Path classes) throws Exception {
        List<Path> cp = List.of(classes);
        List<Ir.ClassRecord> rv = rvWorld();
        try (JvmRunner runner = new JvmRunner(null)) {
            for (MP p : monitorProbes()) {
                String tag = "monitor." + p.name();
                try {
                    RunShape s = shape(rv, p.id(), receiver(p.id()));
                    JvmRunner.Result r = runner.run(cp, null, p.id(), p.writes(), List.of(V + "\"args\":[" + p.args() + "]}"), 10_000, true, s);
                    check(tag + ".outcome", r.lines().get(0).equals(p.ok()), "outcome " + r.lines().get(0) + ", want " + p.ok());
                    check(tag + ".rules", rules(r.violations().get(0)).equals(p.rules()), "rules " + rules(r.violations().get(0)) + " ("
                            + r.violations().get(0) + "), want " + p.rules());
                } catch (Exception e) {
                    check(tag, false, "threw " + e);
                }
            }
            // a line that a constructor that changes its argument cannot build: a harness error, never a run of another input
            try {
                RunShape s = shape(rv, "rv.RN#get(Lrv/RN;)I", false);
                var r = runner.run(cp, null, "rv.RN#get(Lrv/RN;)I", List.of(), List.of(V + "\"args\":[{\"a\":-1}]}"), 10_000, true, s);
                check("materialize.normalized", false, "ran: " + r.lines());
            } catch (JvmRunException e) {
                check("materialize.normalized", true, "");
            }
            // the shape of a method: the checker's classes of the whole document; a record that extends a leaf class makes it open
            List<Ir.ClassRecord> withSub = new ArrayList<>(rv);
            withSub.add(cls("rv.CellSub", "final", "rv.Cell"));
            try {
                shape(withSub, "rv.Cell#set(I)V", true);
                check("shape.subclass-record", false, "a method of rv.Cell has a shape although a record extends rv.Cell");
            } catch (achates.value.ValueFormatException e) {
                check("shape.subclass-record", true, "");
            }
            RunShape owned = shape(rv, "rv.M#bump(Lrv/Box;)V", false);
            String wire = new String(java.util.Base64.getDecoder().decode(owned.wire()), StandardCharsets.ISO_8859_1);
            check("shape.static", !owned.instance(), "a static method read as an instance method");
            check("shape.instance", shape(rv, "rv.Box#inc()V", true).instance(), "an instance method read as static");
            check("shape.ctor", shape(rv, "rv.Wrap#<init>([I)V", true).instance(), "a constructor's IR record has its receiver first");
            // DiffInputs: an object parameter with no admissible candidate is an error, not a method with no rows
            try {
                var lines = DiffInputs.lines("rg.GM#ok(Lrg/GOk;)I", List.of(new ValueType.Obj("rg.GOk")), Profile.QUICK, 1, List.of(), List.of(),
                        DiffInputs.ArrayOptions.NONE, Map.of(0, List.of()));
                check("diffinputs.no-candidate", false, lines.size() + " lines");
            } catch (IllegalArgumentException e) {
                check("diffinputs.no-candidate", true, "");
            }
            // the manifest's writes as input indices: a constructor's receiver is the result (never an index), its first declared parameter is 0;
            // an instance method's receiver is 0 (value-format.md 5 and 6)
            Ir.Lifted ctor = lifted("rv.Wrap#<init>([IZ)V", true);
            Ir.Lifted move = lifted("rv.Box#moveTo(Lrv/Box;)V", true);
            Ir.Lifted share = lifted("rv.M#shareArr(Lrv/Box;Lrv/Box;)V", false);
            String manifest = "{\"methods\":[{\"id\":\"" + ctor.id() + "\",\"writes\":[\"this\",\"p0\"]},{\"id\":\"" + move.id()
                    + "\",\"writes\":[\"this\",\"p0\"]},{\"id\":\"" + share.id() + "\",\"writes\":[\"p1\"]}]}";
            var shapes = DiffUnits.shapes(manifest, new Ir.Document(List.of(ctor, move, share), rv), List.of(ctor.id(), move.id(), share.id()));
            check("writes.ctor", shapes.get(ctor.id()).writes().equals(List.of(0)), "constructor writes " + shapes.get(ctor.id()).writes());
            check("writes.instance", shapes.get(move.id()).writes().equals(List.of(0, 1)), "instance writes " + shapes.get(move.id()).writes());
            check("writes.static", shapes.get(share.id()).writes().equals(List.of(1)), "static writes " + shapes.get(share.id()).writes());
            generation(runner, cp);
            // F1: the cost of the harness does not grow with a static primitive array the method never reads; each call within the default timeout
            // (-Dnocost: the plants leave it out, so that a plant is seen by its own checks)
            for (boolean heap : System.getProperty("nocost") != null ? List.<Boolean>of() : List.of(false, true)) {
                var r = runner.run(cp, null, "rb.Big#id(I)I", List.of(), List.of(V + "\"args\":[5]}"), JvmRunner.DEFAULT_TIMEOUT_MS, heap, RunShape.STATIC);
                check("cost.static-array" + (heap ? ".heap-check" : ""), r.lines().get(0).equals(okLine("5")), "the call of rb.Big#id(I)I gave "
                        + r.lines().get(0) + " (a class with a static int[" + (1 << 22) + "])");
            }
            // F2 (round 2): nor with a static reference array whose elements are null (or of a class outside every footprint): such an element
            // is no footprint object and leads nowhere, so the walk has nothing to record for it
            for (boolean heap : System.getProperty("nocost") != null ? List.<Boolean>of() : List.of(false, true)) {
                var r = runner.run(cp, null, "rb.BigRefs#id(I)I", List.of(), List.of(V + "\"args\":[5]}"), JvmRunner.DEFAULT_TIMEOUT_MS, heap,
                        RunShape.STATIC);
                check("cost.static-ref-arrays" + (heap ? ".heap-check" : ""), r.lines().get(0).equals(okLine("5")), "the call of rb.BigRefs#id(I)I gave "
                        + r.lines().get(0) + " (a class with a static String[" + (1 << 22) + "] and a static Object[" + (1 << 22) + "], all null)");
            }
            // F3 (round 2): without the monitor, a call whose inputs are all scalars does not walk the statics: no input can be reachable from
            // one. (Under the monitor rule 2 walks them, and main times out on rb.Rows as well: not judged.)
            if (System.getProperty("nocost") == null) {
                try {
                    var r = runner.run(cp, null, "rb.Rows#id(I)I", List.of(), List.of(V + "\"args\":[5]}"), JvmRunner.DEFAULT_TIMEOUT_MS, false,
                            RunShape.STATIC);
                    check("cost.static-rows", r.lines().get(0).equals(okLine("5")), "the call of rb.Rows#id(I)I without the monitor gave "
                            + r.lines().get(0) + " (a class with a static int[" + (1 << 22) + "][0])");
                } catch (JvmRunException e) {
                    check("cost.static-rows", false, "the call of rb.Rows#id(I)I without the monitor: " + e.getMessage());
                }
            }
            // F4 (round 3): nor when the only tracked input is an array the worker decoded from its line: no fixture code has seen it, so no
            // static can reach it (fixture-format.md 9.1 checks hook inputs against statics). (Under the monitor: not judged, as for F3.)
            if (System.getProperty("nocost") == null) {
                try {
                    var r = runner.run(cp, null, "rb.RowsArg#len([I)I", List.of(), List.of(V + "\"args\":[[1,2,3]]}"), JvmRunner.DEFAULT_TIMEOUT_MS,
                            false, RunShape.STATIC);
                    check("cost.static-rows-array", r.lines().get(0).equals(okLine("3")), "the call of rb.RowsArg#len([I)I without the monitor gave "
                            + r.lines().get(0) + " (a class with a static int[" + (1 << 22) + "][0], one int[] input)");
                } catch (JvmRunException e) {
                    check("cost.static-rows-array", false, "the call of rb.RowsArg#len([I)I without the monitor: " + e.getMessage());
                }
            }
        }
        cli(classes);
    }

    // ---- the input builder (fixture-format.md 9.1) ----------------------------------------------------------------------------------

    sealed interface G permits Line, Skip, Error {}
    record Line(String args) implements G {}
    record Skip() implements G {}
    record Error(String why) implements G {}

    /**
     * M12-S4: the error is the exact-class rule's own (docs/fixture-format.md 9.1, "Exact runtime classes": "A hook's root must have
     * getClass() == C.class, and each object reached through a field must have the field's declared class itself ... A violation is a
     * fixture error"), naming the declared class. An object of another class is refused a second time further on, by the coding of the
     * object ("is not a codable class of the table"), so "an error" alone does not tell whether the rule ran: the plant no-class-check
     * was seen by no check once its text was re-cut to the product's `exact(object, declared)` (dce37c612, M6).
     */
    static boolean classError(G g, String declared) {
        return g instanceof Error e && e.why().contains("expected declared class " + declared + ", got ");
    }

    static G gen(JvmRunner runner, List<Path> cp, RunShape s, String cls, int seed) {
        try {
            Optional<Datum> d = runner.objectInput(cp, null, s, new ValueType.Obj(cls), seed);
            return d.isEmpty() ? new Skip() : new Line(ValueCodec.encodeInput(List.of(d.get())));
        } catch (Exception e) {
            if (verbose) System.out.println("     (" + cls + " seed " + seed + ": " + e + ")");
            return new Error(String.valueOf(e));
        }
    }

    static String args(String datum) {
        return V + "\"args\":[" + datum + "]}";
    }

    static void generation(JvmRunner runner, List<Path> cp) throws Exception {
        List<Ir.ClassRecord> rg = rgWorld();
        RunShape s = shape(rg, "rg.GM#ok(Lrg/GOk;)I", false);
        // the hook, fresh and deterministic: its own values, in seed order
        for (int seed = 0; seed < 4; seed++) {
            G g = gen(runner, cp, s, "rg.GOk", seed);
            String want = args("{\"w\":[" + seed + "," + (seed + 1) + "],\"n\":" + (seed * 10) + "}");
            check("gen.hook." + seed, g instanceof Line l && l.args().equals(want), g + ", want " + want);
            if (g instanceof Line l) {
                var r = runner.run(cp, null, "rg.GM#ok(Lrg/GOk;)I", List.of(), List.of(l.args()), 10_000, true, s);
                check("gen.hook.call." + seed, r.lines().get(0).equals(okLine(String.valueOf(seed * 11))) && r.violations().get(0).isEmpty(),
                        r.lines() + " " + r.violations());
            }
        }
        // the class rule: a subclass at the root, in a field (after a null field too) or a hidden class is a fixture error
        check("gen.anonymous-root", classError(gen(runner, cp, s, "rg.GA", 0), "rg.GA"), "an object of an anonymous subclass was taken, or not refused by the exact-class rule");
        check("gen.anonymous-field", classError(gen(runner, cp, s, "rg.GF", 0), "rg.GLeaf"), "an anonymous subclass in a field was taken, or not refused by the exact-class rule");
        check("gen.hidden", classError(gen(runner, cp, s, "rg.GH", 0), "rg.GH"), "an object of a hidden class was taken, or not refused by the exact-class rule");
        check("gen.null-then-anonymous", classError(gen(runner, cp, s, "rg.GNullThenAnon", 0), "rg.GLeaf"), "the subclass after a null field was not seen by the exact-class rule");
        check("gen.null-root", gen(runner, cp, s, "rg.GNull", 0) instanceof Error, "a hook that returned null");
        // nonnull at every depth: an input with a null field is not run (skipped), the others are
        check("gen.null-field.0", gen(runner, cp, s, "rg.GNullField", 0) instanceof Skip, "an input with a null field");
        G odd = gen(runner, cp, s, "rg.GNullField", 1);
        check("gen.null-field.1", odd instanceof Line l && l.args().equals(args("{\"c\":{\"v\":1}}")), odd.toString());
        // freshness: no mutable state shared with an earlier result, no static of the class reaching it, never the same object
        check("gen.share.0", gen(runner, cp, s, "rg.GShare", 0) instanceof Line, "the first result");
        check("gen.share.1", gen(runner, cp, s, "rg.GShare", 1) instanceof Error, "a result that shares an array with an earlier one");
        check("gen.static", gen(runner, cp, s, "rg.GStatic", 0) instanceof Error, "a result that a static field of its class reaches");
        check("gen.same.0", gen(runner, cp, s, "rg.GSame", 0) instanceof Line, "the first result");
        check("gen.same.1", gen(runner, cp, s, "rg.GSame", 1) instanceof Error, "the same object again");
        // value objects may be shared, within a result and between results
        for (int seed = 0; seed < 2; seed++) {
            G g = gen(runner, cp, s, "rg.GValShare", seed);
            String want = args("{\"a\":{\"k\":7},\"b\":{\"k\":7},\"n\":" + seed + "}");
            check("gen.value-shared." + seed, g instanceof Line l && l.args().equals(want), g + ", want " + want);
            if (g instanceof Line l) {
                var r = runner.run(cp, null, "rg.GM#vals(Lrg/GValShare;)I", List.of(), List.of(l.args()), 10_000, true,
                        shape(rg, "rg.GM#vals(Lrg/GValShare;)I", false));
                check("gen.value-shared.call." + seed, r.lines().get(0).equals(okLine(String.valueOf(14 + seed))) && r.violations().get(0).isEmpty(),
                        r.lines() + " " + r.violations());
            }
        }
        // a hook that is not deterministic: the call's object is not the line the model reads, a harness error
        G nd = gen(runner, cp, s, "rg.GNondet", 0);
        check("gen.nondet.line", nd instanceof Line, nd.toString());
        if (nd instanceof Line l) {
            try {
                var r = runner.run(cp, null, "rg.GM#nondet(Lrg/GNondet;)I", List.of(), List.of(l.args()), 10_000, true,
                        shape(rg, "rg.GM#nondet(Lrg/GNondet;)I", false));
                check("gen.nondet.call", false, "ran: " + r.lines());
            } catch (JvmRunException e) {
                check("gen.nondet.call", true, "");
            }
        }
        // records: a hook builds one; without a hook there is no constructor without parameters, so neither rule builds it
        for (int seed = 0; seed < 3; seed++) {
            G g = gen(runner, cp, s, "rg.RB", seed);
            check("gen.record-hook." + seed, g instanceof Line l && l.args().equals(args("{\"w\":[" + seed + "]}")), g.toString());
            if (g instanceof Line l) {
                var r = runner.run(cp, null, "rg.GM#recs(Lrg/RB;)I", List.of(), List.of(l.args()), 10_000, true, shape(rg, "rg.GM#recs(Lrg/RB;)I", false));
                check("gen.record-hook.call." + seed, r.lines().get(0).equals(okLine(String.valueOf(seed))) && r.violations().get(0).isEmpty(),
                        r.lines() + " " + r.violations());
            }
        }
        check("gen.record-no-hook", gen(runner, cp, s, "rg.RA", 0) instanceof Error, "a record with no hook and no constructor without parameters");
        check("gen.neither", gen(runner, cp, s, "rg.DNoCtor", 0) instanceof Error, "a class with neither rule");
        // a gen that is not static C gen(int) is no hook: the default builder
        G ws = gen(runner, cp, s, "rg.GWrongSig", 0);
        check("gen.not-a-hook", ws instanceof Line, ws.toString());
        // the default builder: nonnull at every depth (three classes deep), lengths 1, 2, 4, 8, scalars from the edge values of their type
        for (int seed = 0; seed < 3; seed++) {
            G g = gen(runner, cp, s, "rg.D1", seed);
            check("gen.default-depth3." + seed, g instanceof Line l && l.args().matches(Pattern.quote(V + "\"args\":[{\"d\":{\"d\":{\"v\":") + "-?\\d+\\}\\}\\}\\]\\}"),
                    g.toString());
            if (g instanceof Line l) {
                var r = runner.run(cp, null, "rg.GM#deep(Lrg/D1;)I", List.of(), List.of(l.args()), 10_000, true, shape(rg, "rg.GM#deep(Lrg/D1;)I", false));
                check("gen.default-depth3.call." + seed, r.lines().get(0).startsWith(V + "\"ok\":") && r.violations().get(0).isEmpty(), r.lines().toString());
            }
        }
        for (int seed = 0; seed < 8; seed++) {
            G g = gen(runner, cp, s, "rg.DFlat", seed);
            String why = flatProblem(g);
            check("gen.default-fields." + seed, why == null, why + " in " + g);
        }
    }

    /** What is wrong with a default-built DFlat (fixture-format.md 9.1, "Default builder"), or null. */
    static String flatProblem(G g) throws Exception {
        if (!(g instanceof Line l)) return "not built";
        var top = (JsonTree.Obj) JsonTree.parse(l.args().getBytes(StandardCharsets.UTF_8));
        var o = ((JsonTree.Obj) ((JsonTree.Arr) top.members().get("args")).items().get(0)).members();
        Map<String, Character> scalars = new LinkedHashMap<>();
        scalars.put("b", 'B');
        scalars.put("s", 'S');
        scalars.put("c", 'C');
        scalars.put("i", 'I');
        scalars.put("j", 'J');
        for (var e : scalars.entrySet()) {
            long x = number(o.get(e.getKey()));
            if (Arrays.stream(ScalarType.ofDescriptor(e.getValue()).edges()).noneMatch(y -> y == x)) return e.getKey() + " = " + x + " is no edge value";
        }
        if (!(o.get("z") instanceof JsonTree.Bool)) return "z is not a boolean";
        Set<Integer> lengths = Set.of(1, 2, 4, 8);
        var w = (JsonTree.Arr) o.get("w");
        if (!lengths.contains(w.items().size())) return "w has length " + w.items().size();
        for (var x : w.items()) {
            long v = number(x);
            if (Arrays.stream(ScalarType.ofDescriptor('I').edges()).noneMatch(y -> y == v)) return "w holds " + v;
        }
        if (!(o.get("g") instanceof JsonTree.Arr gg) || !lengths.contains(gg.items().size())) return "g is " + o.get("g");
        for (var row : gg.items()) {
            if (!(row instanceof JsonTree.Arr r) || !lengths.contains(r.items().size())) return "a row of g is " + row;
        }
        if (!(o.get("v") instanceof JsonTree.Obj)) return "v is not an object";
        if (!(o.get("leaf") instanceof JsonTree.Obj)) return "leaf is not an object";
        return null;
    }

    static long number(JsonTree.Node n) {
        return n instanceof JsonTree.Int i ? i.value().longValueExact() : Long.parseLong(((JsonTree.Str) n).value());
    }

    // ---- the CLI: jvm-run --ir ------------------------------------------------------------------------------------------------------

    static void cli(Path classes) throws Exception {
        Path dir = Files.createTempDirectory(classes.getParent(), "cli");
        List<Ir.ClassRecord> world = List.of(
                cls("rv.Box", "final", OBJ, f("arr", "[I", false), f("x", "I", false)),
                cls("rv.Wrap", "final", OBJ, f("w", "[I", false)));
        Ir.Lifted inc = lifted("rv.Box#inc()V", true);
        Ir.Lifted ctor = lifted("rv.Wrap#<init>([I)V", true);
        Path ir = dir.resolve("ir.json");
        Files.write(ir, IrWriter.write(new Ir.Document(List.of(inc, ctor), world)));
        check("cli.valid-document", IrValidator.validate(Files.readAllBytes(ir)).isEmpty(), IrValidator.validate(Files.readAllBytes(ir)).toString());
        Path in = dir.resolve("in.ndjson");
        Files.writeString(in, V + "\"args\":[" + BOX1 + "]}\n");
        String[] r = jvmRun(classes, ir, in, inc.id(), "--writes", "0", "--heap-check");
        check("cli.receiver", r[0].equals("0") && r[1].equals(okLine("null", "{\"arr\":[1,2],\"x\":4}") + "\n"), Arrays.toString(r));
        Files.writeString(in, V + "\"args\":[[1,2]]}\n");
        r = jvmRun(classes, ir, in, ctor.id(), "--heap-check");
        check("cli.ctor-violation", r[0].equals("3") && r[1].equals(okLine("{\"w\":[1,2]}") + "\n") && rules(r[2]).equals(Set.of(1, 3)), Arrays.toString(r));
        // the subclass record: rv.Cell is open, its method is not run (nothing on standard output, a non-zero exit)
        Ir.Lifted set = lifted("rv.Cell#set(I)V", true);
        Path ir2 = dir.resolve("ir2.json");
        Files.write(ir2, IrWriter.write(new Ir.Document(List.of(set), List.of(cls("rv.Cell", "class", OBJ, f("v", "I", false)),
                cls("rv.CellSub", "final", "rv.Cell")))));
        check("cli.valid-document-2", IrValidator.validate(Files.readAllBytes(ir2)).isEmpty(), IrValidator.validate(Files.readAllBytes(ir2)).toString());
        Files.writeString(in, V + "\"args\":[{\"v\":1},9]}\n");
        r = jvmRun(classes, ir2, in, set.id(), "--writes", "0", "--heap-check");
        check("cli.open-class", !r[0].equals("0") && r[1].isEmpty(), Arrays.toString(r));
    }

    static String[] jvmRun(Path classes, Path ir, Path in, String id, String... more) {
        var out = new StringWriter();
        var err = new StringWriter();
        var command = Main.commandLine();
        command.setOut(new PrintWriter(out, true));
        command.setErr(new PrintWriter(err, true));
        List<String> argv = new ArrayList<>(List.of("jvm-run", "--classpath", classes.toString(), "--method", id, "--ir", ir.toString(), "--inputs",
                in.toString(), "--no-cache"));
        argv.addAll(List.of(more));
        int code = command.execute(argv.toArray(String[]::new));
        return new String[] {String.valueOf(code), out.toString(), err.toString()};
    }

    // ---- overlap: check (5) -----------------------------------------------------------------------------------------------------

    static final Map<String, Method> CALLS = new HashMap<>();

    static Object call(String name, Object... args) throws Exception {
        Method m = CALLS.get(name);
        if (m == null) {
            for (Method x : Class.forName("rv.Calls").getDeclaredMethods()) if (x.getName().equals(name)) m = x;
            m.setAccessible(true);
            CALLS.put(name, m);
        }
        try {
            return m.invoke(null, args);
        } catch (java.lang.reflect.InvocationTargetException e) {
            throw (Exception) e.getCause();
        }
    }

    /** One call under check (5): open at entry with the call's arguments, the callee, close at return or throw; the findings. */
    static List<String> overlapCall(Set<Class<?>> owned, String callee, Object... args) throws Exception {
        var token = HeapMonitor.callEntry(args, owned);
        try {
            call(callee, args);
        } catch (IllegalStateException e) {
            // a throw closes the check as a return does
        }
        return token.after();
    }

    static void overlap() throws Exception {
        // the checker's owned classes of the rv world, as the harness takes them (OwnChecker.classify), loaded here
        TypeClasses kinds = OwnChecker.classify(rvWorld());
        Set<Class<?>> owned = new java.util.HashSet<>();
        for (Ir.ClassRecord c : rvWorld()) if (kinds.kind(c.name()) == TypeClasses.Kind.OWNED) owned.add(Class.forName(c.name()));
        check("overlap.owned-set", owned.equals(Set.of(Class.forName("rv.Box"), Class.forName("rv.Cell"), Class.forName("rv.Hold"), Class.forName("rv.Two"),
                Class.forName("rv.Wrap"))), "the checker's owned classes of rv: " + owned);
        Object a = call("box", 1);
        Object b = call("box", 2);
        // plan/M4-tasks.md, M4-T15b, "Tests": one object twice to a writer (violation) and to a reader (none)
        check("overlap.same-written", !overlapCall(owned, "writeFirst", a, a).isEmpty(), "no violation");
        check("overlap.same-read", overlapCall(owned, "readBoth", a, a).isEmpty(), "a violation for a read");
        check("overlap.callee-callee", !overlapCall(owned, "outer", a, a).isEmpty(), "the write in a callee's callee");
        // an object and its array: the callee writes the array (violation) or only a scalar of the object (none)
        Object arr = call("arrOf", a);
        check("overlap.interior-array", !overlapCall(owned, "writeArr", a, arr).isEmpty(), "the shared array was written");
        check("overlap.interior-scalar", overlapCall(owned, "writeBoxX", a, arr).isEmpty(), "the object is not in the overlap");
        check("overlap.distinct", overlapCall(owned, "writeFirst", a, b).isEmpty(), "two distinct objects");
        // a leaf class with a mutable field is owned (decision M4-leaf); a value object is in no footprint
        Object c = call("cell", 1);
        check("overlap.leaf", !overlapCall(owned, "writeCell", c, c).isEmpty(), "a leaf object passed twice and written");
        Object p = call("p", 3);
        check("overlap.value", overlapCall(owned, "readP", p, p).isEmpty(), "a value object");
        // primitives by value, references by identity
        check("overlap.restored", overlapCall(owned, "restore", a, a).isEmpty(), "a write undone before the return");
        check("overlap.identity", !overlapCall(owned, "reclone", a, a).isEmpty(), "a field that refers to an equal copy");
        check("overlap.throw", !overlapCall(owned, "writeThrow", a, a).isEmpty(), "a throw closes the check");
        // reachable from two or more arguments: twice from one argument is no overlap
        Object t = call("twoSharingCell");
        check("overlap.one-argument", overlapCall(owned, "writeC1", t).isEmpty(), "an object reached twice from one argument");
        // rows of a matrix: the shared row written (violation), another row written (none)
        int[][] m = (int[][]) call("matrix");
        check("overlap.row-shared", !overlapCall(owned, "writeRow0", m, m[0]).isEmpty(), "the shared row");
        check("overlap.row-other", overlapCall(owned, "writeRow1", m, m[0]).isEmpty(), "a row of one argument only");
        // nested checks: each call its own token
        var outer = HeapMonitor.callEntry(new Object[] {a, b}, owned);
        var inner = HeapMonitor.callEntry(new Object[] {a, a}, owned);
        call("writeFirst", a, a);
        check("overlap.nested.inner", !inner.after().isEmpty(), "the inner call shares its arguments");
        check("overlap.nested.outer", outer.after().isEmpty(), "the outer call's arguments are distinct");
    }
}
