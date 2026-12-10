import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.InsnList;
import org.objectweb.asm.tree.IntInsnNode;
import org.objectweb.asm.tree.JumpInsnNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.LineNumberNode;
import org.objectweb.asm.tree.LookupSwitchInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.MultiANewArrayInsnNode;
import org.objectweb.asm.tree.TableSwitchInsnNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.tree.VarInsnNode;
import org.objectweb.asm.tree.analysis.Analyzer;
import org.objectweb.asm.tree.analysis.AnalyzerException;
import org.objectweb.asm.tree.analysis.Frame;
import org.objectweb.asm.tree.analysis.Interpreter;
import org.objectweb.asm.tree.analysis.SourceInterpreter;
import org.objectweb.asm.tree.analysis.SourceValue;
import org.objectweb.asm.tree.analysis.Value;
import org.objectweb.asm.util.Printer;

import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.stream.Stream;

/**
 * REVIEW M5-F4 (reviewer; not product code). A second reading of docs/ir-spec.md section 7 (step 1, the scan; step 2, unreachable
 * code; step 3, the type rows of L22 and L30 to L37; step 4, the callees), of 7.1 (the run set R of the header's entries with the
 * closure, S0 and M*), of L19 (d) by 3.2.3, and of 2.6 (the words, a class that cannot be written with its upward rule, the class set
 * and its records), written from the text and the JVMS, never from the product's code. Grown from review/M4-F2's Refusals2 (which
 * reads Java programs only): this one reads `.java`, `.kt` and `.asm` fixtures, L29's three Kotlin calls, every superclass and
 * superinterface of a class whose selection L34 step 2 computes (decision "M5-F4, review round 1: F1 and F2", item 1: whether or not
 * the selection reads it), the replacement of a control character in a `detail` (section 7), and the `classes` member.
 *
 * Golden mode: for each fixture and each compiler of its header it reads the class files that `achates fixtures build` wrote and the
 * header's entries (docs/fixture-format.md 4 and 8), derives the records of the run, each refused record's reasons (code, detail,
 * `at` from the bytes of the Code attribute, `line` by L10, the order of V-RSN-2) and the class records, and requires the IR golden to
 * hold exactly those records, those reasons, a body for every other record, and those class records byte for byte. It then judges
 * each header part against the same reading: an ACCEPT part is a record this reading lifts, a REJECT part one it refuses with the
 * part's codes and details (fixture-format 3.2). It does not read the bodies (the second emitters and the differential do).
 *
 * Usage: java Refusals5 <root> <fixture>...
 *        java Refusals5 --probe <classes dir> <compiler> <document> <id>...   (the product's document of those entries, this reading)
 *   -Dbuilt=<dir>     the output of `achates fixtures build` (default <root>/build/fixtures)
 *   -Dexpected=<dir>  the IR goldens (default <root>/tests/fixtures/expected/ir)
 *   -Dplant=1         also plant one error in copies of the goldens, in memory, and require each to be reported
 *   -Dalt=<reading>   another reading of one sentence (run.sh's power check): noTaint, downTaint, noFffd, ldcModeledOnly, selectReads
 * Exit 0 when every document agrees. Lines: `ok `, `FAIL `, `undecided ` (a record this reader does not decide: none is expected).
 */
public final class Refusals5 {
    static final ObjectMapper JSON = new ObjectMapper();
    /** Another reading of one sentence, for the power check of run.sh. Each must disagree with the goldens:
     *  `noTaint` (2.6: no class is taken as one that cannot be written because a class that cannot be written names it as `super`),
     *  `downTaint` (review/M4-F2's reading: a class whose analysed superclass cannot be written cannot be written, and no upward rule),
     *  `noFffd` (section 7: a control character of a `detail` is written as it is), `ldcModeledOnly` (L29: an `ldc` of a String is a
     *  text entry only before the `(String)V` constructor of a modeled exception class), `selectReads` (L34 step 2 and 2.6 as they were
     *  before decision "M5-F4, review round 1: F1 and F2": only a superclass or superinterface "that the selection reads" counts). */
    static final String ALT = System.getProperty("alt", "");
    static Path root, built, expected;
    static int fails, docs, records, refusedRecords, liftedRecords, undecided, planted, plantsCaught, parts;
    static final Map<String, Integer> fired = new TreeMap<>();

    public static void main(String[] a) throws Exception {
        if (a.length > 0 && a[0].equals("--probe")) { probe(a); return; }
        root = Path.of(a[0]).toAbsolutePath();
        built = Path.of(System.getProperty("built", root.resolve("build/fixtures").toString())).toAbsolutePath();
        expected = Path.of(System.getProperty("expected", root.resolve("tests/fixtures/expected/ir").toString())).toAbsolutePath();
        boolean plant = System.getProperty("plant") != null;
        List<Path> fixtures = new ArrayList<>();
        for (int i = 1; i < a.length; i++) fixtures.add(root.resolve(a[i]).toAbsolutePath());
        for (Path f : fixtures) {
            String rel = root.resolve("tests/fixtures").relativize(f).toString();
            String ext = rel.substring(rel.lastIndexOf('.'));
            String stem = rel.substring(0, rel.length() - ext.length());
            Header h = Header.read(f);
            for (String c : h.compilers) {
                Path classes = built.resolve(c).resolve(stem);
                Path golden = expected.resolve(c).resolve(stem + ".ir.json");
                String what = rel + " (" + c + ")";
                if (!Files.isDirectory(classes)) { fail(what + ": no class files under " + classes + " (achates fixtures build first)"); continue; }
                if (!Files.isRegularFile(golden)) { fail(what + ": no IR golden " + golden); continue; }
                docs++;
                try {
                    World w = World.of(classes, c);
                    Doc d = new Doc(what, w, h, primaryClass(f, ext, stem, w), true);
                    JsonNode g = JSON.readTree(golden.toFile());
                    List<String> problems = d.compare(g);
                    String summary = d.summary();
                    if (problems.isEmpty()) System.out.println("ok   " + what + ": " + summary);
                    else for (String p : problems) fail(what + ": " + p);
                    for (String p : d.headerCheck()) fail(what + ": the header: " + p);
                    if (plant) plants(d, g, what);
                } catch (Exception | Error e) {
                    fail(what + ": " + e);
                    if (System.getProperty("trace") != null) e.printStackTrace(System.out);
                }
            }
        }
        StringBuilder rows = new StringBuilder();
        for (var e : fired.entrySet()) rows.append(rows.length() == 0 ? "" : ", ").append(e.getKey()).append(' ').append(e.getValue());
        System.out.println("rows that fired: " + rows);
        if (plant) System.out.println(plantsCaught + " of " + planted + " planted goldens reported");
        System.out.println(docs + " documents judged, " + records + " records (" + refusedRecords + " refused, " + liftedRecords + " lifted), "
                + parts + " header parts, " + undecided + " undecided, " + fails + " failures");
        System.exit(fails == 0 && (!plant || plantsCaught == planted) ? 0 : 1);
    }

    /** The product's document of the given entries (`achates extract --closure`) against this reading: one line per record. */
    static void probe(String[] a) throws Exception {
        Path classes = Path.of(a[1]);
        String compiler = a[2];
        JsonNode g = JSON.readTree(Path.of(a[3]).toFile());
        List<String> ids = new ArrayList<>(Arrays.asList(a).subList(4, a.length));
        World w = World.of(classes, compiler);
        Doc d = new Doc("probe", w, new Header(List.of(compiler), List.of(), Set.of()), null, ids, true);
        Map<String, JsonNode> byId = new LinkedHashMap<>();
        for (JsonNode m : g.get("methods")) byId.put(m.get("id").asText(), m);
        for (var e : d.reasons.entrySet()) {
            JsonNode m = byId.get(e.getKey());
            String mine = e.getValue().isEmpty() ? "lifted" : "refused " + e.getValue().stream().map(Doc.Reason::json).toList();
            String theirs = m == null ? "absent" : !m.has("refused") ? "lifted" : "refused " + Doc.canonList(m.get("refused"));
            System.out.println((mine.equals(theirs) ? "same   " : "differ ") + e.getKey() + ": the text " + mine + "; the product " + theirs);
        }
        for (String id : byId.keySet()) if (!d.reasons.containsKey(id)) System.out.println("differ " + id + ": the text has no such record; the product has one");
    }

    static void fail(String s) { System.out.println("FAIL " + s); fails++; }

    /** docs/fixture-format.md section 8: `.java` the class named after the file; `.kt` that class if the build has it, else the facade
     *  `<Name>Kt`; `.asm` the class of the first `.class` directive. */
    static String primaryClass(Path f, String ext, String stem, World w) throws IOException {
        String simple = stem.substring(stem.lastIndexOf('/') + 1);
        if (ext.equals(".asm")) {
            for (String line : Files.readAllLines(f, StandardCharsets.UTF_8)) {
                String t = line.strip();
                if (!t.startsWith(".class")) continue;
                String[] tok = t.split("\\s+");
                int end = tok.length;
                for (int i = 1; i < tok.length; i++) if (tok[i].startsWith(";")) { end = i; break; }
                return tok[end - 2];
            }
            throw new IllegalStateException("no .class in " + f);
        }
        for (String c : w.analysed.keySet()) if (c.endsWith("/" + simple) || c.equals(simple)) return c;
        if (ext.equals(".kt")) for (String c : w.analysed.keySet()) if (c.endsWith("/" + simple + "Kt") || c.equals(simple + "Kt")) return c;
        throw new IllegalStateException("no primary class " + simple);
    }

    /** One error in a copy of the golden, in memory; the comparison must report each. */
    static void plants(Doc d, JsonNode g, String what) throws Exception {
        List<String[]> kinds = List.of(
                new String[]{"drop the last reason of a refused record", "drop"},
                new String[]{"an `at` moved by one", "at"},
                new String[]{"a `line` moved by one", "line"},
                new String[]{"a detail changed", "detail"},
                new String[]{"two reasons swapped", "swap"},
                new String[]{"a refused record given no reason list (a body)", "lift"},
                new String[]{"a record dropped", "record"},
                new String[]{"a U+FFFD of a detail written as the control character U+0085", "fffd"},
                new String[]{"a class record dropped", "class"},
                new String[]{"a field's `final` flipped", "final"},
                new String[]{"a class record's `kind` changed", "kind"},
                new String[]{"a class record's `super` changed", "super"});
        for (String[] k : kinds) {
            JsonNode copy = g.deepCopy();
            if (!plantOne(copy, k[1])) continue;
            planted++;
            if (!d.compare(copy).isEmpty()) plantsCaught++;
            else fail(what + ": the plant '" + k[0] + "' was not reported");
        }
    }

    static boolean plantOne(JsonNode doc, String kind) {
        var methods = (com.fasterxml.jackson.databind.node.ArrayNode) doc.get("methods");
        var classes = (com.fasterxml.jackson.databind.node.ArrayNode) doc.get("classes");
        switch (kind) {
            case "record": if (methods.size() < 2) return false; methods.remove(methods.size() - 1); return true;
            case "class": if (classes == null || classes.isEmpty()) return false; classes.remove(classes.size() - 1); return true;
            case "kind": case "super": case "final":
                if (classes == null) return false;
                for (JsonNode c : classes) {
                    var co = (com.fasterxml.jackson.databind.node.ObjectNode) c;
                    if (kind.equals("kind")) { co.put("kind", c.get("kind").asText().equals("final") ? "class" : "final"); return true; }
                    if (kind.equals("super")) { co.put("super", c.get("super").asText() + "x"); return true; }
                    for (JsonNode f : c.get("fields")) { ((com.fasterxml.jackson.databind.node.ObjectNode) f).put("final", !f.get("final").asBoolean()); return true; }
                }
                return false;
            default:
        }
        for (JsonNode m : methods) {
            if (!m.has("refused")) continue;
            var rs = (com.fasterxml.jackson.databind.node.ArrayNode) m.get("refused");
            var obj = (com.fasterxml.jackson.databind.node.ObjectNode) m;
            switch (kind) {
                case "drop": if (rs.size() < 2) continue; rs.remove(rs.size() - 1); return true;
                case "swap": if (rs.size() < 2) continue; { JsonNode x = rs.get(0); rs.set(0, rs.get(1)); rs.set(1, x); } return true;
                case "lift": obj.remove("refused"); return true;
                default:
                    for (JsonNode r : rs) {
                        var ro = (com.fasterxml.jackson.databind.node.ObjectNode) r;
                        if (kind.equals("at") && r.has("at")) { ro.put("at", r.get("at").asInt() + 1); return true; }
                        if (kind.equals("line") && r.has("line")) { ro.put("line", r.get("line").asInt() + 1); return true; }
                        if (kind.equals("detail") && r.has("detail")) { ro.put("detail", r.get("detail").asText() + "x"); return true; }
                        if (kind.equals("fffd") && r.has("detail") && r.get("detail").asText().contains("�")) { ro.put("detail", r.get("detail").asText().replace('�', '\u0085')); return true; }
                    }
            }
        }
        return false;
    }

    // ------------------------------------------------------------------ the header (fixture-format 2 to 4, 8)

    /** A part of the header after the merge of section 4: its selector (null: the file part's implicit entry), verdict and reasons. */
    record Part(String selector, String verdict, List<String> reasons) {}

    record Header(List<String> compilers, List<String> selectors, Set<String> witnessClasses, List<Part> parts) {
        Header(List<String> compilers, List<String> selectors, Set<String> witnessClasses) { this(compilers, selectors, witnessClasses, List.of()); }

        static Header read(Path f) throws IOException {
            List<String> compilers = new ArrayList<>(), selectors = new ArrayList<>();
            Set<String> witness = new HashSet<>();
            List<Map<String, String>> raw = new ArrayList<>();
            Map<String, String> filePart = new HashMap<>();
            Map<String, String> cur = filePart;
            boolean first = true;
            for (String line : Files.readAllLines(f, StandardCharsets.UTF_8)) {
                if (!line.startsWith("//")) break;
                if (first) { first = false; continue; }   // `// achates-fixture`
                String t = line.substring(2).trim();
                int colon = t.indexOf(':');
                if (colon < 0) continue;
                String key = t.substring(0, colon).trim(), value = t.substring(colon + 1).trim();
                switch (key) {
                    case "compilers" -> { for (String c : value.split(",")) compilers.add(c.trim()); }
                    case "method" -> { selectors.add(value); cur = new HashMap<>(); cur.put("method", value); raw.add(cur); }
                    case "witness" -> { for (String w : value.split(",")) { String x = w.contains("=") ? w.substring(w.indexOf('=') + 1) : w; witness.add(x.trim()); } }
                    default -> cur.put(key, value);
                }
            }
            List<Part> parts = new ArrayList<>();
            if (raw.isEmpty()) parts.add(new Part(null, filePart.get("verdict"), reasonsOf(filePart.get("reason"))));
            for (Map<String, String> p : raw) {
                String v = p.getOrDefault("verdict", filePart.get("verdict"));
                String r = p.containsKey("reason") ? p.get("reason") : filePart.get("reason");
                parts.add(new Part(p.get("method"), v, reasonsOf(r)));
            }
            return new Header(compilers, selectors, witness, parts);
        }

        static List<String> reasonsOf(String r) {
            List<String> out = new ArrayList<>();
            if (r == null) return out;
            for (String x : r.split(", ")) out.add(x.trim());
            return out;
        }
    }
    // ------------------------------------------------------------------ the class files of the run (2.6)

    static final class World {
        final Map<String, ClassNode> analysed = new TreeMap<>();
        final Map<String, Map<String, int[]>> offsets = new HashMap<>();   // class -> name+desc -> offset of each instruction
        final Map<String, ClassNode> platformCache = new HashMap<>();
        String primaryPackage;

        String compiler;
        /** The analysed classes that cannot be written (2.6): the least set closed upwards, computed once. */
        Set<String> unwritable;

        static World of(Path dir, String compiler) throws IOException {
            World w = new World();
            w.compiler = compiler;
            try (Stream<Path> s = Files.walk(dir)) {
                for (Path p : s.filter(x -> x.toString().endsWith(".class")).sorted().toList()) {
                    byte[] b = Files.readAllBytes(p);
                    ClassNode cn = new ClassNode();
                    new ClassReader(b).accept(cn, 0);
                    w.analysed.put(cn.name, cn);
                    w.offsets.put(cn.name, RawCode.offsets(b));
                }
            }
            w.unwritable = w.unwritable();
            return w;
        }

        /** A platform class (2.6): the JDK's, and for kotlinc the pinned Kotlin standard library's (on this reader's class path). */
        ClassNode platform(String internal) {
            if (analysed.containsKey(internal)) return null;
            if (internal.startsWith("kotlin/") && !"kotlinc".equals(compiler)) return null;
            return platformCache.computeIfAbsent(internal, n -> {
                try (InputStream in = ClassLoader.getSystemResourceAsStream(n + ".class")) {
                    if (in == null) return null;
                    ClassNode cn = new ClassNode();
                    new ClassReader(in.readAllBytes()).accept(cn, 0);
                    return cn;
                } catch (IOException e) { return null; }
            });
        }

        ClassNode get(String internal) { ClassNode c = analysed.get(internal); return c != null ? c : platform(internal); }
        boolean isAnalysed(String internal) { return analysed.containsKey(internal); }
        boolean isPlatform(String internal) { return !analysed.containsKey(internal) && platform(internal) != null; }

        boolean isThrowable(String internal) {
            Set<String> seen = new HashSet<>();
            for (String c = internal; c != null && seen.add(c); ) {
                if (c.equals("java/lang/Throwable")) return true;
                ClassNode n = get(c);
                if (n == null) return false;
                c = n.superName;
            }
            return false;
        }

        /** 2.6, "A class that cannot be written": its name, its superclass's name, or a field's name or descriptor holds a character
         *  that 2.2 forbids or an unpaired surrogate, or two instance fields have one name; and (the first bullet) an analysed class that
         *  such a class names as its `super`, and so on up its superclasses. */
        Set<String> unwritable() {
            Set<String> out = new TreeSet<>();
            for (ClassNode n : analysed.values()) if (ownlyUnwritable(n)) out.add(n.name);
            if (ALT.equals("noTaint")) return out;
            if (ALT.equals("downTaint")) {   // review/M4-F2's reading: down the chain, and nothing up it
                boolean changed = true;
                while (changed) {
                    changed = false;
                    for (ClassNode n : analysed.values())
                        if (!out.contains(n.name) && n.superName != null && out.contains(n.superName)) { out.add(n.name); changed = true; }
                }
                return out;
            }
            List<String> todo = new ArrayList<>(out);
            while (!todo.isEmpty()) {
                ClassNode n = analysed.get(todo.remove(0));
                if (n != null && n.superName != null && analysed.containsKey(n.superName) && out.add(n.superName)) todo.add(n.superName);
            }
            return out;
        }

        static boolean ownlyUnwritable(ClassNode n) {
            if (!fits22Class(n.name) || (n.superName != null && !fits22Class(n.superName))) return true;
            Set<String> names = new HashSet<>();
            for (FieldNode f : n.fields) {
                if (!fits22Name(f.name) || !fits22Desc(f.desc)) return true;
                if ((f.access & Opcodes.ACC_STATIC) == 0 && !names.add(f.name)) return true;
            }
            return false;
        }

        boolean canBeWritten(String internal) { return analysed.containsKey(internal) && !unwritable.contains(internal); }

        boolean objectClass(String internal) { return isAnalysed(internal) && canBeWritten(internal) && !isThrowable(internal); }

        static final Set<String> PREDEFINED = Set.of("java/lang/Throwable", "java/lang/Exception", "java/lang/RuntimeException",
                "java/lang/NullPointerException", "java/lang/ArithmeticException", "java/lang/IndexOutOfBoundsException",
                "java/lang/ArrayIndexOutOfBoundsException", "java/lang/NegativeArraySizeException", "java/lang/ArrayStoreException",
                "java/lang/IllegalArgumentException", "java/lang/IllegalStateException", "java/lang/UnsupportedOperationException");

        /** 2.6 modeled exception class, read for the programs at hand: a predefined class, or an analysed throwable class whose chain
         *  through analysed writable classes with trivial constructors reaches a predefined one (L35's two conditions are checked
         *  for the shapes javac and ECJ write: no fillInStackTrace, constructors ()V and (String)V calling the superclass's). */
        boolean modeled(String internal) {
            if (PREDEFINED.contains(internal)) return true;
            if (ALT.equals("assertModeled") && internal.equals("java/lang/AssertionError")) return true;
            Set<String> seen = new HashSet<>();
            for (String c = internal; c != null && seen.add(c); ) {
                if (PREDEFINED.contains(c)) return internal.replace('/', '.').matches("[A-Za-z_$][A-Za-z0-9_$]*(\\.[A-Za-z_$][A-Za-z0-9_$]*)*");
                ClassNode n = analysed.get(c);
                if (n == null || !canBeWritten(c) || !isThrowable(c)) return false;
                for (MethodNode m : n.methods) {
                    if (m.name.equals("fillInStackTrace") && m.desc.equals("()Ljava/lang/Throwable;")) return false;
                    if (m.name.equals("<init>") && !trivialCtor(n, m)) return false;
                }
                c = n.superName;
            }
            return false;
        }

        boolean trivialCtor(ClassNode n, MethodNode m) {
            if (!m.desc.equals("()V") && !m.desc.equals("(Ljava/lang/String;)V")) return false;
            List<AbstractInsnNode> code = new ArrayList<>();
            for (AbstractInsnNode i : m.instructions) if (i.getOpcode() >= 0) code.add(i);
            int k = 0;
            if (k >= code.size() || !(code.get(k) instanceof VarInsnNode v0) || v0.getOpcode() != Opcodes.ALOAD || v0.var != 0) return false;
            k++;
            String want = "()V";
            if (k < code.size() && code.get(k) instanceof VarInsnNode v1 && v1.getOpcode() == Opcodes.ALOAD && v1.var == 1 && m.desc.equals("(Ljava/lang/String;)V")) { k++; want = "(Ljava/lang/String;)V"; }
            else if (k < code.size() && code.get(k) instanceof LdcInsnNode l && l.cst instanceof String) { k++; want = "(Ljava/lang/String;)V"; }
            if (k >= code.size() || !(code.get(k) instanceof MethodInsnNode call) || call.getOpcode() != Opcodes.INVOKESPECIAL
                    || !call.owner.equals(n.superName) || !call.name.equals("<init>") || !call.desc.equals(want) || call.itf) return false;
            k++;
            return k == code.size() - 1 && code.get(k).getOpcode() == Opcodes.RETURN;
        }

        String pkg(String internal) { int i = internal.lastIndexOf('/'); return i < 0 ? "" : internal.substring(0, i); }

        boolean classAccessible(String target, String from) {
            ClassNode n = get(target);
            if (n == null) return false;
            return (n.access & Opcodes.ACC_PUBLIC) != 0 || pkg(target).equals(pkg(from));
        }

        MethodNode declared(String owner, String name, String desc) {
            ClassNode n = get(owner);
            if (n == null) return null;
            for (MethodNode m : n.methods) if (m.name.equals(name) && m.desc.equals(desc)) return m;
            return null;
        }

        record Resolved(String owner, MethodNode m) {}

        /** JVMS 5.4.3.3 / 5.4.3.4 over the class files of the run: the class, its superclasses, then the superinterfaces. */
        Resolved resolve(String owner, String name, String desc, boolean itf) {
            ClassNode o = get(owner);
            if (o == null) return null;
            if (!itf) {
                for (String c = owner; c != null; ) {
                    ClassNode n = get(c);
                    if (n == null) return null;
                    MethodNode m = declared(c, name, desc);
                    if (m != null) return new Resolved(c, m);
                    c = n.superName;
                }
            } else {
                MethodNode m = declared(owner, name, desc);
                if (m != null) return new Resolved(owner, m);
                MethodNode om = declared("java/lang/Object", name, desc);
                if (om != null && (om.access & Opcodes.ACC_PUBLIC) != 0 && (om.access & Opcodes.ACC_STATIC) == 0) return new Resolved("java/lang/Object", om);
            }
            // maximally-specific superinterface methods (one non-abstract, else any)
            List<Resolved> found = new ArrayList<>();
            Set<String> seen = new HashSet<>();
            List<String> todo = new ArrayList<>();
            for (String c = owner; c != null; ) { ClassNode n = get(c); if (n == null) break; todo.addAll(n.interfaces); c = n.superName; }
            while (!todo.isEmpty()) {
                String i = todo.remove(0);
                if (!seen.add(i)) continue;
                ClassNode n = get(i);
                if (n == null) continue;
                MethodNode m = declared(i, name, desc);
                if (m != null && (m.access & (Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC)) == 0) found.add(new Resolved(i, m));
                todo.addAll(n.interfaces);
            }
            for (Resolved r : found) if ((r.m.access & Opcodes.ACC_ABSTRACT) == 0) return r;
            return found.isEmpty() ? null : found.get(0);
        }

        boolean isSubclassOrSame(String c, String owner) {
            Set<String> seen = new HashSet<>();
            for (String x = c; x != null && seen.add(x); ) {
                if (x.equals(owner)) return true;
                ClassNode n = get(x);
                if (n == null) return false;
                x = n.superName;
            }
            return false;
        }

        boolean implementsIface(String c, String iface) {
            Set<String> seen = new HashSet<>();
            List<String> todo = new ArrayList<>(List.of(c));
            while (!todo.isEmpty()) {
                String x = todo.remove(0);
                if (!seen.add(x)) continue;
                if (x.equals(iface)) return true;
                ClassNode n = get(x);
                if (n == null) continue;
                if (n.superName != null) todo.add(n.superName);
                todo.addAll(n.interfaces);
            }
            return false;
        }

        /** JVMS 5.4.6 selection for a receiver of class c and the resolved method r; `reads` gets every class or interface that the
         *  selection reads: c and its superclasses up to the one that declares an overrider, and, only when none does, every
         *  superinterface of them, direct or not (the maximally-specific superinterface methods, 5.4.3.3). */
        Resolved select(String c, Resolved r, Set<String> reads) {
            if ((r.m.access & Opcodes.ACC_PRIVATE) != 0) return r;
            for (String x = c; x != null; ) {
                reads.add(x);
                ClassNode n = get(x);
                if (n == null) return null;
                MethodNode m = declared(x, r.m.name, r.m.desc);
                if (m != null && (m.access & Opcodes.ACC_STATIC) == 0 && overrides(x, m, r)) return new Resolved(x, m);
                x = n.superName;
            }
            List<Resolved> cands = new ArrayList<>();
            for (String i : superinterfaces(c)) {
                reads.add(i);
                MethodNode m = declared(i, r.m.name, r.m.desc);
                if (m != null && (m.access & (Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC)) == 0) cands.add(new Resolved(i, m));
            }
            List<Resolved> maximal = new ArrayList<>();
            for (Resolved x : cands) {
                boolean shadowed = false;
                for (Resolved y : cands) if (!y.owner().equals(x.owner()) && superinterfaces(y.owner()).contains(x.owner())) shadowed = true;
                if (!shadowed) maximal.add(x);
            }
            List<Resolved> concrete = maximal.stream().filter(x -> (x.m().access & Opcodes.ACC_ABSTRACT) == 0).toList();
            return concrete.size() == 1 ? concrete.get(0) : null;
        }

        /** Every superinterface, direct or not, of c and of its superclasses. */
        Set<String> superinterfaces(String c) {
            Set<String> out = new LinkedHashSet<>();
            List<String> todo = new ArrayList<>();
            Set<String> seenClasses = new HashSet<>();
            for (String x = c; x != null && seenClasses.add(x); ) { ClassNode n = get(x); if (n == null) break; todo.addAll(n.interfaces); x = n.superName; }
            while (!todo.isEmpty()) {
                String i = todo.remove(0);
                if (!out.add(i)) continue;
                ClassNode n = get(i);
                if (n != null) todo.addAll(n.interfaces);
            }
            return out;
        }

        /** L34 step 2 and 2.6 since decision "M5-F4, review round 1: F1 and F2", item 1: c and every superclass and every superinterface
         *  of c, direct or not, whether or not the selection reads it (-Dalt=selectReads takes `reads` of {@link #select} instead). */
        Set<String> allSupers(String c) {
            Set<String> out = new LinkedHashSet<>();
            Set<String> seen = new HashSet<>();
            for (String x = c; x != null && seen.add(x); ) { out.add(x); ClassNode n = get(x); if (n == null) break; x = n.superName; }
            out.addAll(superinterfaces(c));
            return out;
        }

        boolean overrides(String cls, MethodNode m, Resolved r) {
            if (cls.equals(r.owner)) return true;
            if ((m.access & Opcodes.ACC_PRIVATE) != 0) return false;
            if ((r.m.access & (Opcodes.ACC_PUBLIC | Opcodes.ACC_PROTECTED)) != 0) return true;
            return pkg(cls).equals(pkg(r.owner));
        }
    }

    // 2.2
    static boolean fits22Name(String s) {
        if (s.isEmpty()) return false;
        for (int i = 0; i < s.length(); ) {
            int cp = s.codePointAt(i);
            if (cp <= 0x20 || cp == 0x7f || ".;[/#()<>\"\\".indexOf(cp) >= 0) return false;
            if (Character.isSurrogate(s.charAt(i)) && cp < 0x10000) return false;
            i += Character.charCount(cp);
        }
        return true;
    }
    static boolean fits22Class(String internal) { for (String p : internal.split("/", -1)) if (!fits22Name(p)) return false; return true; }
    static boolean fits22Desc(String desc) {
        for (int i = 0; i < desc.length(); i++) if (desc.charAt(i) == 'L') {
            int e = desc.indexOf(';', i);
            if (e < 0 || !fits22Class(desc.substring(i + 1, e))) return false;
            i = e;
        }
        return true;
    }
    static boolean idFits(String owner, String name, String desc) {
        return fits22Class(owner) && (name.equals("<init>") || name.equals("<clinit>") || fits22Name(name)) && fits22Desc(desc);
    }
    static String id(String owner, String name, String desc) { return owner.replace('/', '.') + "#" + name + desc; }

    // ------------------------------------------------------------------ offsets of the instructions (from the Code attribute's bytes)

    static final class RawCode {
        static Map<String, int[]> offsets(byte[] b) throws IOException {
            DataInputStream in = new DataInputStream(new java.io.ByteArrayInputStream(b));
            in.readInt(); in.readUnsignedShort(); in.readUnsignedShort();
            int n = in.readUnsignedShort();
            String[] utf = new String[n];
            for (int i = 1; i < n; i++) {
                int tag = in.readUnsignedByte();
                switch (tag) {
                    case 1 -> utf[i] = in.readUTF();
                    case 3, 4 -> in.readInt();
                    case 5, 6 -> { in.readLong(); i++; }
                    case 7, 8, 16, 19, 20 -> in.readUnsignedShort();
                    case 9, 10, 11, 12, 17, 18 -> in.readInt();
                    case 15 -> { in.readUnsignedByte(); in.readUnsignedShort(); }
                    default -> throw new IOException("constant pool tag " + tag);
                }
            }
            in.readUnsignedShort(); in.readUnsignedShort(); in.readUnsignedShort();
            int ifs = in.readUnsignedShort();
            for (int i = 0; i < ifs; i++) in.readUnsignedShort();
            int fields = in.readUnsignedShort();
            for (int i = 0; i < fields; i++) { in.readUnsignedShort(); in.readUnsignedShort(); in.readUnsignedShort(); skipAttrs(in); }
            Map<String, int[]> out = new HashMap<>();
            int methods = in.readUnsignedShort();
            for (int i = 0; i < methods; i++) {
                in.readUnsignedShort();
                String name = utf[in.readUnsignedShort()], desc = utf[in.readUnsignedShort()];
                int attrs = in.readUnsignedShort();
                for (int k = 0; k < attrs; k++) {
                    String an = utf[in.readUnsignedShort()];
                    int len = in.readInt();
                    byte[] body = in.readNBytes(len);
                    if (an.equals("Code")) out.put(name + desc, walk(body));
                }
            }
            return out;
        }

        static void skipAttrs(DataInputStream in) throws IOException {
            int n = in.readUnsignedShort();
            for (int i = 0; i < n; i++) { in.readUnsignedShort(); in.skipNBytes(in.readInt()); }
        }

        static int[] walk(byte[] attr) {
            int codeLen = ((attr[4] & 0xff) << 24) | ((attr[5] & 0xff) << 16) | ((attr[6] & 0xff) << 8) | (attr[7] & 0xff);
            byte[] code = Arrays.copyOfRange(attr, 8, 8 + codeLen);
            List<Integer> offs = new ArrayList<>();
            int pc = 0;
            while (pc < code.length) {
                offs.add(pc);
                int op = code[pc] & 0xff;
                pc += length(code, pc, op);
            }
            return offs.stream().mapToInt(Integer::intValue).toArray();
        }

        static int u4(byte[] c, int i) { return ((c[i] & 0xff) << 24) | ((c[i + 1] & 0xff) << 16) | ((c[i + 2] & 0xff) << 8) | (c[i + 3] & 0xff); }

        static int length(byte[] c, int pc, int op) {
            switch (op) {
                case 0xaa: { int p = (pc + 4) & ~3; int lo = u4(c, p + 4), hi = u4(c, p + 8); return p - pc + 12 + 4 * (hi - lo + 1); }
                case 0xab: { int p = (pc + 4) & ~3; int np = u4(c, p + 4); return p - pc + 8 + 8 * np; }
                case 0xc4: return (c[pc + 1] & 0xff) == 0x84 ? 6 : 4;
                default:
            }
            if (op == 0x10 || op == 0x12 || op == 0xbc || (op >= 0x15 && op <= 0x19) || (op >= 0x36 && op <= 0x3a) || op == 0xa9) return 2;
            if (op == 0x11 || op == 0x13 || op == 0x14 || op == 0x84 || (op >= 0x99 && op <= 0xa8) || (op >= 0xb2 && op <= 0xb8)
                    || op == 0xbb || op == 0xbd || op == 0xc0 || op == 0xc1 || op == 0xc6 || op == 0xc7) return 3;
            if (op == 0xc5) return 4;
            if (op == 0xb9 || op == 0xba || op == 0xc8 || op == 0xc9) return 5;
            return 1;
        }
    }

    // ------------------------------------------------------------------ the types of the analysis (L22, L30), for the type rows

    /** k: I J F D NULL ARR CLS OTHER EXNU EXN RET EMPTY; d: the descriptor or class; newAt: the `new` of an exception entry; isThis. */
    record T(String k, String d, int newAt, boolean isThis) implements Value {
        public int getSize() { return k.equals("J") || k.equals("D") ? 2 : 1; }
        boolean ref() { return switch (k) { case "NULL", "ARR", "CLS", "OTHER", "EXNU", "EXN" -> true; default -> false; }; }
        static T of(String k) { return new T(k, null, -1, false); }
        static T of(String k, String d) { return new T(k, d, -1, false); }
    }

    static final class Types extends Interpreter<T> {
        final World w; final MethodNode method; final String owner; final Map<AbstractInsnNode, Integer> index;
        Types(World w, String owner, MethodNode m, Map<AbstractInsnNode, Integer> index) { super(Opcodes.ASM9); this.w = w; this.owner = owner; this.method = m; this.index = index; }

        T ofType(Type t) {
            if (t == null) return T.of("EMPTY");
            return switch (t.getSort()) {
                case Type.VOID -> null;
                case Type.BOOLEAN, Type.CHAR, Type.BYTE, Type.SHORT, Type.INT -> T.of("I");
                case Type.LONG -> T.of("J");
                case Type.FLOAT -> T.of("F");
                case Type.DOUBLE -> T.of("D");
                case Type.ARRAY -> "ZBCSIJ".indexOf(t.getElementType().getDescriptor().charAt(0)) >= 0 && t.getElementType().getSort() != Type.OBJECT
                        ? T.of("ARR", t.getDescriptor()) : T.of("OTHER", t.getDescriptor());
                case Type.OBJECT -> w.objectClass(t.getInternalName()) ? T.of("CLS", t.getInternalName()) : T.of("OTHER", t.getInternalName());
                default -> T.of("OTHER");
            };
        }

        @Override public T newValue(Type t) { return ofType(t); }
        @Override public T newParameterValue(boolean isInstanceMethod, int local, Type t) {
            T v = ofType(t);
            if (isInstanceMethod && local == 0) return new T(v.k(), v.d(), -1, true);
            return v;
        }
        @Override public T newEmptyValue(int local) { return T.of("EMPTY"); }
        @Override public T newExceptionValue(org.objectweb.asm.tree.TryCatchBlockNode t, Frame<T> f, Type type) { return T.of("OTHER"); }

        @Override public T newOperation(AbstractInsnNode insn) {
            switch (insn.getOpcode()) {
                case Opcodes.ACONST_NULL: return T.of("NULL");
                case Opcodes.ICONST_M1: case Opcodes.ICONST_0: case Opcodes.ICONST_1: case Opcodes.ICONST_2: case Opcodes.ICONST_3:
                case Opcodes.ICONST_4: case Opcodes.ICONST_5: case Opcodes.BIPUSH: case Opcodes.SIPUSH: return T.of("I");
                case Opcodes.LCONST_0: case Opcodes.LCONST_1: return T.of("J");
                case Opcodes.FCONST_0: case Opcodes.FCONST_1: case Opcodes.FCONST_2: return T.of("F");
                case Opcodes.DCONST_0: case Opcodes.DCONST_1: return T.of("D");
                case Opcodes.LDC: {
                    Object c = ((LdcInsnNode) insn).cst;
                    if (c instanceof Integer) return T.of("I");
                    if (c instanceof Long) return T.of("J");
                    if (c instanceof Float) return T.of("F");
                    if (c instanceof Double) return T.of("D");
                    return T.of("OTHER", "ldc");
                }
                case Opcodes.JSR: return T.of("RET");
                case Opcodes.GETSTATIC: return ofType(Type.getType(((FieldInsnNode) insn).desc));
                case Opcodes.NEW: {
                    String c = ((TypeInsnNode) insn).desc;
                    if (w.isThrowable(c) && w.modeled(c)) return new T("EXNU", c, index.getOrDefault(insn, -1), false);
                    return w.objectClass(c) ? T.of("CLS", c) : T.of("OTHER", c);
                }
                default: throw new IllegalStateException("newOperation " + insn.getOpcode());
            }
        }

        @Override public T copyOperation(AbstractInsnNode insn, T v) { return v; }

        @Override public T unaryOperation(AbstractInsnNode insn, T v) {
            switch (insn.getOpcode()) {
                case Opcodes.INEG: case Opcodes.IINC: case Opcodes.L2I: case Opcodes.F2I: case Opcodes.D2I: case Opcodes.I2B: case Opcodes.I2C:
                case Opcodes.I2S: case Opcodes.ARRAYLENGTH: case Opcodes.INSTANCEOF: return T.of("I");
                case Opcodes.LNEG: case Opcodes.I2L: case Opcodes.F2L: case Opcodes.D2L: return T.of("J");
                case Opcodes.FNEG: case Opcodes.I2F: case Opcodes.L2F: case Opcodes.D2F: return T.of("F");
                case Opcodes.DNEG: case Opcodes.I2D: case Opcodes.L2D: case Opcodes.F2D: return T.of("D");
                case Opcodes.IFEQ: case Opcodes.IFNE: case Opcodes.IFLT: case Opcodes.IFGE: case Opcodes.IFGT: case Opcodes.IFLE:
                case Opcodes.TABLESWITCH: case Opcodes.LOOKUPSWITCH: case Opcodes.IRETURN: case Opcodes.LRETURN: case Opcodes.FRETURN:
                case Opcodes.DRETURN: case Opcodes.ARETURN: case Opcodes.PUTSTATIC: case Opcodes.ATHROW: case Opcodes.MONITORENTER:
                case Opcodes.MONITOREXIT: case Opcodes.IFNULL: case Opcodes.IFNONNULL: return null;
                case Opcodes.GETFIELD: return ofType(Type.getType(((FieldInsnNode) insn).desc));
                case Opcodes.NEWARRAY: {
                    int t = ((IntInsnNode) insn).operand;
                    return switch (t) {
                        case Opcodes.T_BOOLEAN -> T.of("ARR", "[Z"); case Opcodes.T_CHAR -> T.of("ARR", "[C"); case Opcodes.T_BYTE -> T.of("ARR", "[B");
                        case Opcodes.T_SHORT -> T.of("ARR", "[S"); case Opcodes.T_INT -> T.of("ARR", "[I"); case Opcodes.T_LONG -> T.of("ARR", "[J");
                        default -> T.of("OTHER");
                    };
                }
                case Opcodes.ANEWARRAY: return T.of("OTHER");
                case Opcodes.CHECKCAST: return v;   // L36: the entry stays as it is
                default: throw new IllegalStateException("unary " + insn.getOpcode());
            }
        }

        @Override public T binaryOperation(AbstractInsnNode insn, T a, T b) {
            switch (insn.getOpcode()) {
                case Opcodes.IALOAD: case Opcodes.BALOAD: case Opcodes.CALOAD: case Opcodes.SALOAD: case Opcodes.IADD: case Opcodes.ISUB:
                case Opcodes.IMUL: case Opcodes.IDIV: case Opcodes.IREM: case Opcodes.ISHL: case Opcodes.ISHR: case Opcodes.IUSHR:
                case Opcodes.IAND: case Opcodes.IOR: case Opcodes.IXOR: case Opcodes.LCMP: case Opcodes.FCMPL: case Opcodes.FCMPG:
                case Opcodes.DCMPL: case Opcodes.DCMPG: return T.of("I");
                case Opcodes.LALOAD: case Opcodes.LADD: case Opcodes.LSUB: case Opcodes.LMUL: case Opcodes.LDIV: case Opcodes.LREM:
                case Opcodes.LSHL: case Opcodes.LSHR: case Opcodes.LUSHR: case Opcodes.LAND: case Opcodes.LOR: case Opcodes.LXOR: return T.of("J");
                case Opcodes.FALOAD: case Opcodes.FADD: case Opcodes.FSUB: case Opcodes.FMUL: case Opcodes.FDIV: case Opcodes.FREM: return T.of("F");
                case Opcodes.DALOAD: case Opcodes.DADD: case Opcodes.DSUB: case Opcodes.DMUL: case Opcodes.DDIV: case Opcodes.DREM: return T.of("D");
                case Opcodes.AALOAD: {
                    if (a.k().equals("ARR") && a.d().startsWith("[[")) {
                        String e = a.d().substring(1);
                        return T.of("ARR", e);
                    }
                    return T.of("OTHER");
                }
                case Opcodes.IF_ICMPEQ: case Opcodes.IF_ICMPNE: case Opcodes.IF_ICMPLT: case Opcodes.IF_ICMPGE: case Opcodes.IF_ICMPGT:
                case Opcodes.IF_ICMPLE: case Opcodes.IF_ACMPEQ: case Opcodes.IF_ACMPNE: case Opcodes.PUTFIELD: return null;
                default: throw new IllegalStateException("binary " + insn.getOpcode());
            }
        }

        @Override public T ternaryOperation(AbstractInsnNode insn, T a, T b, T c) { return null; }

        @Override public T naryOperation(AbstractInsnNode insn, List<? extends T> values) {
            int op = insn.getOpcode();
            if (op == Opcodes.MULTIANEWARRAY) return ofType(Type.getType(((MultiANewArrayInsnNode) insn).desc));
            if (op == Opcodes.INVOKEDYNAMIC) return ofType(Type.getReturnType(((org.objectweb.asm.tree.InvokeDynamicInsnNode) insn).desc));
            return ofType(Type.getReturnType(((MethodInsnNode) insn).desc));
        }

        @Override public void returnOperation(AbstractInsnNode insn, T value, T expected) { }

        @Override public T merge(T a, T b) {
            if (a.equals(b)) return a;
            if (a.k().equals(b.k()) && Objects.equals(a.d(), b.d()) && a.newAt() == b.newAt()) return new T(a.k(), a.d(), a.newAt(), a.isThis() && b.isThis());
            if (a.k().equals("NULL") && b.ref()) return b;
            if (b.k().equals("NULL") && a.ref()) return a;
            if (a.ref() && b.ref()) return T.of("OTHER", "merge");
            return T.of("EMPTY");
        }
    }

    /** Initializes every copy of an exception entry at its constructor (L35), as a verifier does for uninitialized(o). */
    static final class TFrame extends Frame<T> {
        TFrame(int locals, int stack) { super(locals, stack); }
        TFrame(Frame<? extends T> f) { super(f); }
        @Override public void execute(AbstractInsnNode insn, Interpreter<T> interp) throws AnalyzerException {
            T receiver = null;
            if (insn.getOpcode() == Opcodes.INVOKESPECIAL && ((MethodInsnNode) insn).name.equals("<init>")) {
                int args = Type.getArgumentTypes(((MethodInsnNode) insn).desc).length;
                receiver = getStack(getStackSize() - args - 1);
            }
            super.execute(insn, interp);
            if (receiver != null && receiver.k().equals("EXNU")) {
                MethodInsnNode m = (MethodInsnNode) insn;
                boolean modeledCtor = (m.desc.equals("()V") || m.desc.equals("(Ljava/lang/String;)V")) && m.owner.equals(receiver.d());
                if (modeledCtor) {
                    T init = new T("EXN", receiver.d(), receiver.newAt(), false);
                    for (int i = 0; i < getLocals(); i++) if (getLocal(i).equals(receiver)) setLocal(i, init);
                    for (int i = 0; i < getStackSize(); i++) if (getStack(i).equals(receiver)) setStack(i, init);
                }
            }
        }
    }

    // ------------------------------------------------------------------ L38's flow: what derives from a static

    record S(int size, boolean derives) implements Value { public int getSize() { return size; } }

    static final class Statics extends Interpreter<S> {
        Statics() { super(Opcodes.ASM9); }
        static S of(Type t, boolean d) { return t == null ? new S(1, false) : t.getSort() == Type.VOID ? null : new S(t.getSize(), d); }
        static boolean refDesc(String d) { return d.startsWith("[") || d.startsWith("L"); }
        @Override public S newValue(Type t) { return of(t, false); }
        @Override public S newOperation(AbstractInsnNode insn) {
            return switch (insn.getOpcode()) {
                case Opcodes.LCONST_0, Opcodes.LCONST_1, Opcodes.DCONST_0, Opcodes.DCONST_1 -> new S(2, false);
                case Opcodes.LDC -> new S(((LdcInsnNode) insn).cst instanceof Long || ((LdcInsnNode) insn).cst instanceof Double ? 2 : 1, false);
                case Opcodes.GETSTATIC -> new S(Type.getType(((FieldInsnNode) insn).desc).getSize(), refDesc(((FieldInsnNode) insn).desc));
                default -> new S(1, false);
            };
        }
        @Override public S copyOperation(AbstractInsnNode insn, S v) { return v; }
        @Override public S unaryOperation(AbstractInsnNode insn, S v) {
            return switch (insn.getOpcode()) {
                case Opcodes.CHECKCAST -> v;
                case Opcodes.GETFIELD -> new S(Type.getType(((FieldInsnNode) insn).desc).getSize(), v.derives() && refDesc(((FieldInsnNode) insn).desc));
                case Opcodes.LNEG, Opcodes.DNEG, Opcodes.I2L, Opcodes.I2D, Opcodes.L2D, Opcodes.F2L, Opcodes.F2D, Opcodes.D2L -> new S(2, false);
                case Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE, Opcodes.TABLESWITCH, Opcodes.LOOKUPSWITCH,
                     Opcodes.IRETURN, Opcodes.LRETURN, Opcodes.FRETURN, Opcodes.DRETURN, Opcodes.ARETURN, Opcodes.PUTSTATIC, Opcodes.ATHROW,
                     Opcodes.MONITORENTER, Opcodes.MONITOREXIT, Opcodes.IFNULL, Opcodes.IFNONNULL -> null;
                default -> new S(1, false);
            };
        }
        @Override public S binaryOperation(AbstractInsnNode insn, S a, S b) {
            return switch (insn.getOpcode()) {
                case Opcodes.AALOAD -> new S(1, a.derives());
                case Opcodes.LALOAD, Opcodes.DALOAD, Opcodes.LADD, Opcodes.LSUB, Opcodes.LMUL, Opcodes.LDIV, Opcodes.LREM, Opcodes.LSHL,
                     Opcodes.LSHR, Opcodes.LUSHR, Opcodes.LAND, Opcodes.LOR, Opcodes.LXOR, Opcodes.DADD, Opcodes.DSUB, Opcodes.DMUL,
                     Opcodes.DDIV, Opcodes.DREM -> new S(2, false);
                case Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE,
                     Opcodes.IF_ACMPEQ, Opcodes.IF_ACMPNE, Opcodes.PUTFIELD -> null;
                default -> new S(1, false);
            };
        }
        @Override public S ternaryOperation(AbstractInsnNode insn, S a, S b, S c) { return null; }
        @Override public S naryOperation(AbstractInsnNode insn, List<? extends S> v) {
            String desc = insn instanceof MethodInsnNode m ? m.desc : insn instanceof MultiANewArrayInsnNode ? null : ((org.objectweb.asm.tree.InvokeDynamicInsnNode) insn).desc;
            return desc == null ? new S(1, false) : of(Type.getReturnType(desc), false);
        }
        @Override public void returnOperation(AbstractInsnNode insn, S v, S e) { }
        @Override public S merge(S a, S b) {
            if (a.size() != b.size()) return new S(1, false);
            return a.derives() || !b.derives() ? a : b;
        }
    }

    // ------------------------------------------------------------------ 3.2.3 on the caller's block form (L19 (d))

    /**
     * Whether the IR shows an argument in range of `Z`, `B`, `S` or `C` (3.2.3), read from the caller's bytecode with the forms of the
     * block form: a value that enters a block on its stack is the stack variable of its position (L15), assigned at every flush into
     * that position in the method; a value made in the block is the expression of the instruction that made it; a load of a slot is
     * the local of the slot (L1), a T-local when every assignment of it in the method is in range (the largest such set: a variable
     * met again is assumed a member); a call's result and a heap read are a temporary assigned once (rules 6 and 7). Copies through
     * `dup` are followed; any other copy (`swap`, `dup_x1`, ...) is a form this reader does not decide (`undecided`).
     */
    static final class Ranges {
        final String mid; final MethodNode mn; final List<AbstractInsnNode> insns; final Map<AbstractInsnNode, Integer> index;
        final Set<AbstractInsnNode> leaders; final Frame<SourceValue>[] src; final Frame<T>[] types; final int[] blockOf;
        final Map<Integer, Character> narrowParams = new HashMap<>();
        final Set<Integer> intParams = new HashSet<>();

        Ranges(String mid, MethodNode mn, List<AbstractInsnNode> insns, Map<AbstractInsnNode, Integer> index, Set<AbstractInsnNode> leaders,
               Frame<SourceValue>[] src, Frame<T>[] types) {
            this.mid = mid; this.mn = mn; this.insns = insns; this.index = index; this.leaders = leaders; this.src = src; this.types = types;
            blockOf = new int[insns.size()];
            int cur = 0;
            for (int k = 0; k < insns.size(); k++) { if (leaders.contains(insns.get(k))) cur = k; blockOf[k] = cur; }
            int slot = (mn.access & Opcodes.ACC_STATIC) != 0 ? 0 : 1;
            for (Type t : Type.getArgumentTypes(mn.desc)) {
                char c = t.getDescriptor().charAt(0);
                if ("ZBSC".indexOf(c) >= 0) narrowParams.put(slot, c);
                else if (c == 'I') intParams.add(slot);
                slot += t.getSize();
            }
        }

        static boolean nested(char inner, char outer) {
            return inner == 'Z' || inner == outer || (inner == 'B' && outer == 'S');
        }

        static boolean constIn(long v, char t) {
            return switch (t) { case 'Z' -> v >= 0 && v <= 1; case 'B' -> v >= -128 && v <= 127; case 'S' -> v >= -32768 && v <= 32767; default -> v >= 0 && v <= 65535; };
        }

        /** L19 (d) for the call at k: every argument for a parameter of type Z, B, S or C is in range of it. */
        boolean argsInRange(int k, String desc) {
            Type[] ps = Type.getArgumentTypes(desc);
            Frame<SourceValue> f = src[k];
            if (f == null) return true;   // unreachable: step 2 refuses the method
            int base = f.getStackSize() - ps.length;
            for (int i = 0; i < ps.length; i++) {
                char c = ps[i].getDescriptor().charAt(0);
                if ("ZBSC".indexOf(c) < 0) continue;
                if (!valueInRange(k, base + i, c, new HashSet<>())) return false;
            }
            return true;
        }

        /** The value at stack position pos of the frame before instruction k. */
        boolean valueInRange(int k, int pos, char t, Set<String> assumed) {
            SourceValue v = src[k].getStack(pos);
            int lead = blockOf[k];
            if (v.insns.size() == 1) {
                int p = index.get(v.insns.iterator().next());
                if (p >= lead && p < k && blockOf[p] == lead) return exprInRange(p, t, assumed);
            }
            return stackVarInRange(pos, t, assumed);
        }

        /** The constant of the operand at pos before k, when its expression is a `const` (made in the block), else null. */
        Long constOf(int k, int pos) {
            SourceValue v = src[k].getStack(pos);
            if (v.insns.size() != 1) return null;
            int p = index.get(v.insns.iterator().next());
            if (!(p >= blockOf[k] && p < k && blockOf[p] == blockOf[k])) return null;
            AbstractInsnNode i = insns.get(p);
            int op = i.getOpcode();
            if (op >= Opcodes.ICONST_M1 && op <= Opcodes.ICONST_5) return (long) (op - Opcodes.ICONST_0);
            if (op == Opcodes.BIPUSH || op == Opcodes.SIPUSH) return (long) ((IntInsnNode) i).operand;
            if (op == Opcodes.LDC && ((LdcInsnNode) i).cst instanceof Integer n) return (long) n;
            return null;
        }

        boolean stackVarInRange(int pos, char t, Set<String> assumed) {
            if (!assumed.add("s" + pos)) return true;
            for (int l = 0; l < insns.size(); l++) {
                if (!leaders.contains(insns.get(l)) || src[l] == null || src[l].getStackSize() <= pos) continue;
                if (types[l] == null || !types[l].getStack(pos).k().equals("I")) continue;   // s<pos> of type I only
                for (AbstractInsnNode p : src[l].getStack(pos).insns) if (!exprInRange(index.get(p), t, assumed)) return false;
            }
            return true;
        }

        boolean localInRange(int var, char t, Set<String> assumed) {
            if (intParams.contains(var)) return false;          // an I parameter is no T-local
            if (!assumed.add("l" + var)) return true;
            Character np = narrowParams.get(var);
            if (np != null && !nested(np, t)) return false;     // L7's copy: its first assignment is ofBool, ofByte, ofShort or ofChar
            for (int k = 0; k < insns.size(); k++) {
                AbstractInsnNode i = insns.get(k);
                if (i.getOpcode() == Opcodes.IINC && ((org.objectweb.asm.tree.IincInsnNode) i).var == var) return false;
                if (i.getOpcode() == Opcodes.ISTORE && ((VarInsnNode) i).var == var && src[k] != null
                        && !valueInRange(k, src[k].getStackSize() - 1, t, assumed)) return false;
            }
            return true;
        }

        boolean exprInRange(int p, char t, Set<String> assumed) {
            AbstractInsnNode i = insns.get(p);
            int op = i.getOpcode();
            Frame<SourceValue> before = src[p];
            if (op >= Opcodes.ICONST_M1 && op <= Opcodes.ICONST_5) return constIn(op - Opcodes.ICONST_0, t);
            switch (op) {
                case Opcodes.BIPUSH, Opcodes.SIPUSH: return constIn(((IntInsnNode) i).operand, t);
                case Opcodes.LDC: return ((LdcInsnNode) i).cst instanceof Integer n && constIn(n, t);
                case Opcodes.I2B: return t == 'B' || t == 'S';
                case Opcodes.I2S: return t == 'S';
                case Opcodes.I2C: return t == 'C';
                case Opcodes.IAND: case Opcodes.IOR: case Opcodes.IXOR: {
                    int top = before.getStackSize() - 1;
                    if (op == Opcodes.IAND) for (int q : new int[]{top - 1, top}) {
                        Long c = constOf(p, q);
                        if (c != null && c >= 0 && constIn(c, t)) return true;
                    }
                    return valueInRange(p, top - 1, t, assumed) && valueInRange(p, top, t, assumed);
                }
                case Opcodes.ILOAD: return localInRange(((VarInsnNode) i).var, t, assumed);
                case Opcodes.INVOKESTATIC: case Opcodes.INVOKEVIRTUAL: case Opcodes.INVOKEINTERFACE: case Opcodes.INVOKESPECIAL: {
                    char r = Type.getReturnType(((MethodInsnNode) i).desc).getDescriptor().charAt(0);
                    return "ZBSC".indexOf(r) >= 0 && nested(r, t);
                }
                case Opcodes.GETFIELD: {
                    String d = ((FieldInsnNode) i).desc;
                    return d.length() == 1 && "ZBSC".indexOf(d.charAt(0)) >= 0 && nested(d.charAt(0), t);
                }
                case Opcodes.BALOAD: case Opcodes.CALOAD: case Opcodes.SALOAD: {
                    T arr = types[p] == null ? null : types[p].getStack(types[p].getStackSize() - 2);
                    return arr != null && arr.k().equals("ARR") && arr.d().length() == 2 && nested(arr.d().charAt(1), t);
                }
                case Opcodes.DUP: return valueInRange(p, before.getStackSize() - 1, t, assumed);
                case Opcodes.DUP_X1: case Opcodes.DUP_X2: case Opcodes.DUP2: case Opcodes.DUP2_X1: case Opcodes.DUP2_X2: case Opcodes.SWAP:
                    undecided++;
                    System.out.println("undecided " + mid + ": a narrow argument copied by " + Printer.OPCODES[op].toLowerCase());
                    return false;
                default: return false;   // 3.2.3: no other form is in range
            }
        }
    }

    // ------------------------------------------------------------------ one document

    static final class Doc {
        final String what; final World w; final Header h; final String primary;
        final Map<String, String[]> methodsById = new LinkedHashMap<>();   // id -> {owner, name, desc}
        final List<String> entries = new ArrayList<>();
        final Map<Part, String> partIds = new LinkedHashMap<>();
        final LinkedHashSet<String> run = new LinkedHashSet<>();
        final Map<String, List<Reason>> own = new HashMap<>();
        final Map<String, List<Call>> calls = new HashMap<>();
        final Map<String, List<Reason>> reasons = new LinkedHashMap<>();
        Set<String> mStar = new HashSet<>();
        final boolean counted;
        int undecidedHere;
        Ranges rg;

        record Reason(String code, String detail, Integer at, Integer line) {
            /** Section 7: each control character (U+0000 to U+001F, U+007F to U+009F) and each unpaired surrogate of a `detail` is
             *  written as U+FFFD. */
            Reason {
                if (detail != null && !ALT.equals("noFffd")) {
                    StringBuilder b = new StringBuilder();
                    for (int i = 0; i < detail.length(); ) {
                        int cp = detail.codePointAt(i);
                        boolean lone = Character.isSurrogate(detail.charAt(i)) && cp < 0x10000;
                        b.appendCodePoint(lone || cp <= 0x1f || (cp >= 0x7f && cp <= 0x9f) ? 0xfffd : cp);
                        i += lone ? 1 : Character.charCount(cp);
                    }
                    detail = b.toString();
                }
            }

            String json() {
                StringBuilder b = new StringBuilder("{\"code\":\"" + code + "\"");
                if (detail != null) b.append(",\"detail\":").append(quote(detail));
                if (at != null) b.append(",\"at\":").append(at);
                if (line != null) b.append(",\"line\":").append(line);
                return b.append('}').toString();
            }
        }

        /** A call instruction of a method of the run and what 7.1 and L19, L33 to L35, L37, L39 say of it; `dOk`: L19 (d), every
         *  argument for a parameter of type Z, B, S or C is in range (3.2.3) on the caller's block form. */
        record Call(int at, Integer line, String calleeId, String callee, boolean linked, String decided, boolean dOk) {}
        // decided: null (an ordinary call), "none" (no call: Object.<init> of this, a modeled exception's constructor, L29's calls),
        //          "UNRESOLVED_DISPATCH", "STEP1" (IDENTITY, INVOKEDYNAMIC of a record, an id that does not fit: a reason of step 1 already)
        // callee: the id of the callee when it has a record in R (an analysed method with code), else null

        Doc(String what, World w, Header h, String primary, boolean counted) throws Exception { this(what, w, h, primary, null, counted); }

        Doc(String what, World w, Header h, String primary, List<String> givenEntries, boolean counted) throws Exception {
            this.what = what; this.w = w; this.h = h; this.counted = counted; this.primary = primary;
            if (givenEntries != null) entries.addAll(givenEntries);
            else for (Part p : h.parts) {
                if (p.selector() != null) { String id = resolveSelector(primary, p.selector()); entries.add(id); partIds.put(p, id); continue; }
                ClassNode pc = w.analysed.get(primary);
                for (MethodNode m : pc.methods) {   // the implicit entry (fixture-format 4)
                    if (m.name.equals("<init>") || m.name.equals("<clinit>") || (m.access & (Opcodes.ACC_SYNTHETIC | Opcodes.ACC_BRIDGE)) != 0) continue;
                    if (m.name.equals("gen") && (m.access & Opcodes.ACC_STATIC) != 0 && m.desc.equals("(I)L" + primary + ";")) continue;
                    if (h.witnessClasses.contains(primary.substring(primary.lastIndexOf('/') + 1) + "#" + m.name)) continue;
                    String id = id(primary, m.name, m.desc);
                    entries.add(id);
                    partIds.put(new Part(m.name + m.desc, p.verdict(), p.reasons()), id);
                }
            }
            // R: the entries and the closure of 7.1, found by the scan of step 1 in every method of R
            List<String> todo = new ArrayList<>(entries);
            while (!todo.isEmpty()) {
                String m = todo.remove(0);
                if (!run.add(m)) continue;
                String[] o = split(m);
                MethodNode mn = w.declared(o[0], o[1], o[2]);
                if (mn == null || mn.instructions.size() == 0) throw new IllegalStateException("no code for " + m);
                methodsById.put(m, o);
                analyse(m, o[0], mn);
                for (Call c : calls.get(m)) if (c.callee != null && !run.contains(c.callee)) todo.add(c.callee);
            }
            // S0 and M* (7.1); L19 (d) only for a caller of S0 (steps 1 to 3 gave no reason)
            Set<String> s0 = new LinkedHashSet<>();
            for (String m : run) if (own.get(m).isEmpty()) s0.add(m);
            mStar = new LinkedHashSet<>(s0);
            boolean changed = true;
            while (changed) {
                changed = false;
                for (String m : new ArrayList<>(mStar)) {
                    for (Call c : calls.get(m)) {
                        if ("none".equals(c.decided)) continue;
                        boolean ok = c.decided == null && c.callee != null && mStar.contains(c.callee) && c.linked && c.dOk;
                        if (!ok) { mStar.remove(m); changed = true; break; }
                    }
                }
            }
            for (String m : run) {
                List<Reason> rs = new ArrayList<>(own.get(m));
                boolean judgedByD = own.get(m).isEmpty();
                if (!mStar.contains(m)) {
                    for (Call c : calls.get(m)) {
                        if ("none".equals(c.decided) || "STEP1".equals(c.decided)) continue;
                        if ("UNRESOLVED_DISPATCH".equals(c.decided)) { rs.add(new Reason("UNRESOLVED_DISPATCH", null, c.at, c.line)); count("step4:UNRESOLVED_DISPATCH"); continue; }
                        boolean model = c.callee != null && mStar.contains(c.callee) && c.linked && (!judgedByD || c.dOk);
                        if (!model) {
                            rs.add(new Reason("UNKNOWN_EXTERNAL", c.calleeId, c.at, c.line));
                            count(c.callee == null ? "step4:UNKNOWN_EXTERNAL(no record)" : !c.linked ? "step4:UNKNOWN_EXTERNAL(not linked)"
                                    : !(!judgedByD || c.dOk) ? "step4:UNKNOWN_EXTERNAL(L19 (d))" : "step4:UNKNOWN_EXTERNAL(not in M*)");
                        }
                    }
                }
                reasons.put(m, sortDedupe(rs));
            }
        }

        String resolveSelector(String primary, String sel) {
            String cls = primary, s = sel;
            if (sel.contains("#")) {
                String c = sel.substring(0, sel.indexOf('#'));
                s = sel.substring(sel.indexOf('#') + 1);
                cls = c.contains(".") ? c.replace('.', '/') : w.pkg(primary) + "/" + c;
            }
            ClassNode n = w.analysed.get(cls);
            if (s.contains("(")) {
                String name = s.substring(0, s.indexOf('(')), desc = s.substring(s.indexOf('('));
                for (MethodNode m : n.methods) if (m.name.equals(name) && m.desc.equals(desc)) return id(cls, name, desc);
                throw new IllegalStateException("selector " + sel + " matches nothing");
            }
            String bare = s;
            List<MethodNode> ms = n.methods.stream().filter(m -> m.name.equals(bare)).toList();
            if (ms.size() != 1) throw new IllegalStateException("selector " + sel + " matches " + ms.size());
            return id(cls, ms.get(0).name, ms.get(0).desc);
        }

        static String[] split(String id) {
            int h = id.indexOf('#'), p = id.indexOf('(', h);
            return new String[]{id.substring(0, h).replace('.', '/'), id.substring(h + 1, p), id.substring(p)};
        }

        void count(String row) { if (counted) fired.merge(row, 1, Integer::sum); }

        /** Steps 1 to 3 (the method's own reasons) and the calls of step 4, for one method of R. */
        void analyse(String mid, String owner, MethodNode mn) throws AnalyzerException {
            List<AbstractInsnNode> insns = new ArrayList<>();
            Map<AbstractInsnNode, Integer> index = new HashMap<>();
            for (AbstractInsnNode i : mn.instructions) if (i.getOpcode() >= 0) { index.put(i, insns.size()); insns.add(i); }
            int[] offs = w.offsets.get(owner).get(mn.name + mn.desc);
            if (offs == null || offs.length != insns.size()) throw new IllegalStateException(mid + ": " + insns.size() + " instructions, " + (offs == null ? 0 : offs.length) + " offsets");
            Map<AbstractInsnNode, Integer> lines = new HashMap<>();
            Integer cur = null;
            for (AbstractInsnNode i : mn.instructions) {
                if (i instanceof LineNumberNode l) cur = l.line == 0 ? null : l.line;
                else if (i.getOpcode() >= 0) lines.put(i, cur);
            }
            boolean ctor = mn.name.equals("<init>");
            List<Reason> step1 = new ArrayList<>();
            List<Call> cs = new ArrayList<>();
            // the rows of the method itself
            Type[] args = Type.getArgumentTypes(mn.desc);
            List<Type> sig = new ArrayList<>(Arrays.asList(args));
            sig.add(Type.getReturnType(mn.desc));
            for (Type t : sig) {
                String d = t.getDescriptor();
                if (t.getSort() == Type.VOID) continue;
                String leaf = t.getSort() == Type.ARRAY ? t.getElementType().getDescriptor() : d;
                if (leaf.equals("F") || leaf.equals("D")) { step1.add(new Reason("FLOAT", d, null, null)); count("FLOAT:<param/return>"); }
                else if (t.getSort() == Type.OBJECT && !w.objectClass(t.getInternalName())) { step1.add(new Reason("UNSUPPORTED_TYPE", d, null, null)); count("UNSUPPORTED_TYPE:<param/return>"); }
                else if (t.getSort() == Type.ARRAY && t.getElementType().getSort() == Type.OBJECT) { step1.add(new Reason("UNSUPPORTED_TYPE", d, null, null)); count("UNSUPPORTED_TYPE:<param/return>"); }
            }
            if ((mn.access & Opcodes.ACC_STATIC) == 0 && !w.objectClass(owner)) { step1.add(new Reason("UNSUPPORTED_TYPE", "L" + owner + ";", null, null)); count("UNSUPPORTED_TYPE:<this>"); }
            if ((mn.access & Opcodes.ACC_SYNCHRONIZED) != 0) { step1.add(new Reason("MONITOR", null, null, null)); count("MONITOR"); }
            if (!mn.tryCatchBlocks.isEmpty()) {
                // handler_pc of the first entry in class-file order
                AbstractInsnNode h0 = mn.tryCatchBlocks.get(0).handler;
                while (h0.getOpcode() < 0) h0 = h0.getNext();
                step1.add(new Reason("EXCEPTION_HANDLER", null, offs[index.get(h0)], lines.get(h0)));
                count("EXCEPTION_HANDLER");
            }
            // leaders of L14, for the text entries of L29/L35 ("the next instruction in the same block")
            Set<AbstractInsnNode> leaders = leaders(mn, insns);
            // STATIC_ARRAY_WRITE (L38): the flow over the reachable instructions
            // ASM's frames are indexed over every node of the list (labels and line numbers too): taken here by real instruction
            Frame<S>[] sAll = new Analyzer<>(new Statics()).analyze(owner, mn);
            Frame<T>[] tAll = new Analyzer<T>(new Types(w, owner, mn, index)) {
                @Override protected Frame<T> newFrame(int nLocals, int nStack) { return new TFrame(nLocals, nStack); }
                @Override protected Frame<T> newFrame(Frame<? extends T> f) { return new TFrame(f); }
            }.analyze(owner, mn);
            @SuppressWarnings("unchecked") Frame<S>[] sframes = new Frame[insns.size()];
            @SuppressWarnings("unchecked") Frame<T>[] tframes = new Frame[insns.size()];
            for (int k = 0; k < insns.size(); k++) { int at = mn.instructions.indexOf(insns.get(k)); sframes[k] = sAll[at]; tframes[k] = tAll[at]; }
            Frame<SourceValue>[] vAll = new Analyzer<>(new SourceInterpreter()).analyze(owner, mn);
            @SuppressWarnings("unchecked") Frame<SourceValue>[] vframes = new Frame[insns.size()];
            for (int k = 0; k < insns.size(); k++) vframes[k] = vAll[mn.instructions.indexOf(insns.get(k))];
            rg = new Ranges(mid, mn, insns, index, leaders, vframes, tframes);
            for (int k = 0; k < insns.size(); k++) {
                AbstractInsnNode i = insns.get(k);
                int op = i.getOpcode(), at = offs[k];
                Integer line = lines.get(i);
                String mn0 = Printer.OPCODES[op].toLowerCase();
                java.util.function.Consumer<String[]> add = r -> { step1.add(new Reason(r[0], r[1], at, line)); count(r[0] + (r[1] == null || r[0].equals("UNKNOWN_EXTERNAL") ? "" : ":" + r[1])); };
                switch (op) {
                    case Opcodes.MONITORENTER, Opcodes.MONITOREXIT -> add.accept(new String[]{"MONITOR", null});
                    case Opcodes.INVOKEDYNAMIC -> add.accept(new String[]{"INVOKEDYNAMIC", null});
                    case Opcodes.FCONST_0, Opcodes.FCONST_1, Opcodes.FCONST_2, Opcodes.DCONST_0, Opcodes.DCONST_1, Opcodes.FLOAD, Opcodes.DLOAD,
                         Opcodes.FSTORE, Opcodes.DSTORE, Opcodes.FALOAD, Opcodes.DALOAD, Opcodes.FASTORE, Opcodes.DASTORE, Opcodes.FADD, Opcodes.DADD,
                         Opcodes.FSUB, Opcodes.DSUB, Opcodes.FMUL, Opcodes.DMUL, Opcodes.FDIV, Opcodes.DDIV, Opcodes.FREM, Opcodes.DREM, Opcodes.FNEG,
                         Opcodes.DNEG, Opcodes.I2F, Opcodes.I2D, Opcodes.L2F, Opcodes.L2D, Opcodes.F2I, Opcodes.F2L, Opcodes.F2D, Opcodes.D2I,
                         Opcodes.D2L, Opcodes.D2F, Opcodes.FCMPL, Opcodes.FCMPG, Opcodes.DCMPL, Opcodes.DCMPG, Opcodes.FRETURN, Opcodes.DRETURN ->
                            add.accept(new String[]{"FLOAT", mn0});
                    case Opcodes.LDC -> {
                        Object c = ((LdcInsnNode) i).cst;
                        if (c instanceof Float || c instanceof Double) add.accept(new String[]{"FLOAT", "ldc"});
                        else if (c instanceof String) { if (!textEntry(k, insns, leaders)) add.accept(new String[]{"UNSUPPORTED_INSN", "ldc"}); }
                        else if (!(c instanceof Integer) && !(c instanceof Long)) add.accept(new String[]{"UNSUPPORTED_INSN", "ldc"});
                    }
                    case Opcodes.NEWARRAY -> {
                        int t = ((IntInsnNode) i).operand;
                        if (t == Opcodes.T_FLOAT || t == Opcodes.T_DOUBLE) add.accept(new String[]{"FLOAT", "newarray"});
                    }
                    case Opcodes.ANEWARRAY -> add.accept(new String[]{"NULL_ELEMENTS", null});
                    case Opcodes.MULTIANEWARRAY -> {
                        MultiANewArrayInsnNode ma = (MultiANewArrayInsnNode) i;
                        Type t = Type.getType(ma.desc);
                        String leaf = t.getElementType().getDescriptor();
                        if (leaf.equals("F") || leaf.equals("D")) add.accept(new String[]{"FLOAT", "multianewarray"});
                        if (ma.dims < t.getDimensions()) add.accept(new String[]{"NULL_ELEMENTS", null});
                        if (t.getElementType().getSort() == Type.OBJECT) add.accept(new String[]{"UNSUPPORTED_TYPE", ma.desc});
                    }
                    case Opcodes.PUTSTATIC -> add.accept(mn.name.equals("<clinit>") ? new String[]{"UNSUPPORTED_INSN", "putstatic"} : new String[]{"MUTABLE_STATIC", null});
                    case Opcodes.IASTORE, Opcodes.LASTORE, Opcodes.BASTORE, Opcodes.CASTORE, Opcodes.SASTORE, Opcodes.AASTORE -> {
                        Frame<S> f = sframes[k];
                        if (f != null && f.getStack(f.getStackSize() - 3).derives() && !ALT.equals("noSaw")) add.accept(new String[]{"STATIC_ARRAY_WRITE", null});
                    }
                    case Opcodes.GETFIELD, Opcodes.PUTFIELD -> {
                        FieldInsnNode fi = (FieldInsnNode) i;
                        if (op == Opcodes.PUTFIELD) {
                            Frame<S> f = sframes[k];
                            if (f != null && f.getStack(f.getStackSize() - 2).derives() && !ALT.equals("noSaw")) add.accept(new String[]{"STATIC_ARRAY_WRITE", null});
                        }
                        Type ft = Type.getType(fi.desc);
                        String leaf = ft.getSort() == Type.ARRAY ? ft.getElementType().getDescriptor() : fi.desc;
                        if (leaf.equals("F") || leaf.equals("D")) add.accept(new String[]{"FLOAT", fi.desc});
                        else if ((ft.getSort() == Type.OBJECT && !w.objectClass(ft.getInternalName())) || (ft.getSort() == Type.ARRAY && ft.getElementType().getSort() == Type.OBJECT))
                            add.accept(new String[]{"UNSUPPORTED_TYPE", fi.desc});
                        else if (!fieldLinked(owner, mn, fi)) add.accept(new String[]{"UNSUPPORTED_INSN", mn0});
                    }
                    case Opcodes.NEW -> {
                        String c = ((TypeInsnNode) i).desc;
                        ClassNode cn = w.get(c);
                        boolean accessible = cn != null && w.classAccessible(c, owner);
                        boolean concrete = cn != null && (cn.access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_INTERFACE)) == 0;
                        if (w.objectClass(c) && concrete && accessible) { }
                        else if (w.isThrowable(c) && w.modeled(c) && concrete && accessible) { }
                        else if (w.isAnalysed(c) && w.canBeWritten(c) && w.isThrowable(c) && !w.modeled(c)) add.accept(new String[]{"UNSUPPORTED_TYPE", "L" + c + ";"});
                        else add.accept(new String[]{"UNSUPPORTED_INSN", "new"});
                    }
                    case Opcodes.INVOKESTATIC, Opcodes.INVOKEVIRTUAL, Opcodes.INVOKEINTERFACE, Opcodes.INVOKESPECIAL -> {
                        Call c = call(owner, mn, (MethodInsnNode) i, at, line, tframes[k], k);
                        if ("STEP1".equals(c.decided)) {
                            MethodInsnNode mi = (MethodInsnNode) i;
                            String[] r = c.calleeId.startsWith("IDENTITY") ? new String[]{"IDENTITY", null}
                                    : c.calleeId.startsWith("INVOKEDYNAMIC") ? new String[]{"INVOKEDYNAMIC", null} : new String[]{"UNSUPPORTED_INSN", mn0};
                            add.accept(r);
                        }
                        cs.add(c);
                    }
                    case Opcodes.GETSTATIC, Opcodes.INSTANCEOF, Opcodes.JSR, Opcodes.RET -> add.accept(new String[]{"UNSUPPORTED_INSN", mn0});
                    default -> {
                        if (!translated(op)) add.accept(new String[]{"UNSUPPORTED_INSN", mn0});
                    }
                }
            }
            List<Reason> mine = new ArrayList<>(step1);
            // step 2: unreachable code, only if the scan found nothing
            if (mine.isEmpty()) {
                for (int k = 0; k < insns.size(); k++) if (tframes[k] == null) {
                    mine.add(new Reason("UNSUPPORTED_INSN", Printer.OPCODES[insns.get(k).getOpcode()].toLowerCase(), offs[k], lines.get(insns.get(k))));
                    count("step2:unreachable");
                    break;
                }
            }
            // step 3: the type rows, only if steps 1 and 2 found nothing
            if (mine.isEmpty()) mine.addAll(typeRows(owner, mn, insns, offs, lines, leaders, tframes));
            own.put(mid, mine);
            calls.put(mid, cs);
        }

        boolean translated(int op) {
            if (op >= Opcodes.ICONST_M1 && op <= Opcodes.SIPUSH) return true;
            return switch (op) {
                case Opcodes.NOP, Opcodes.ACONST_NULL, Opcodes.LCONST_0, Opcodes.LCONST_1, Opcodes.ILOAD, Opcodes.LLOAD, Opcodes.ALOAD,
                     Opcodes.ISTORE, Opcodes.LSTORE, Opcodes.ASTORE, Opcodes.IINC, Opcodes.IADD, Opcodes.LADD, Opcodes.ISUB, Opcodes.LSUB,
                     Opcodes.IMUL, Opcodes.LMUL, Opcodes.IDIV, Opcodes.LDIV, Opcodes.IREM, Opcodes.LREM, Opcodes.INEG, Opcodes.LNEG,
                     Opcodes.ISHL, Opcodes.LSHL, Opcodes.ISHR, Opcodes.LSHR, Opcodes.IUSHR, Opcodes.LUSHR, Opcodes.IAND, Opcodes.LAND,
                     Opcodes.IOR, Opcodes.LOR, Opcodes.IXOR, Opcodes.LXOR, Opcodes.I2L, Opcodes.L2I, Opcodes.I2B, Opcodes.I2C, Opcodes.I2S,
                     Opcodes.IALOAD, Opcodes.LALOAD, Opcodes.BALOAD, Opcodes.CALOAD, Opcodes.SALOAD, Opcodes.AALOAD, Opcodes.IASTORE,
                     Opcodes.LASTORE, Opcodes.BASTORE, Opcodes.CASTORE, Opcodes.SASTORE, Opcodes.AASTORE, Opcodes.ARRAYLENGTH,
                     Opcodes.NEWARRAY, Opcodes.MULTIANEWARRAY, Opcodes.POP, Opcodes.POP2, Opcodes.DUP, Opcodes.DUP_X1, Opcodes.DUP_X2,
                     Opcodes.DUP2, Opcodes.DUP2_X1, Opcodes.DUP2_X2, Opcodes.SWAP, Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE,
                     Opcodes.IFGT, Opcodes.IFLE, Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT,
                     Opcodes.IF_ICMPLE, Opcodes.IFNULL, Opcodes.IFNONNULL, Opcodes.LCMP, Opcodes.GOTO, Opcodes.TABLESWITCH, Opcodes.LOOKUPSWITCH,
                     Opcodes.IRETURN, Opcodes.LRETURN, Opcodes.ARETURN, Opcodes.RETURN, Opcodes.ATHROW, Opcodes.CHECKCAST, Opcodes.IF_ACMPEQ,
                     Opcodes.IF_ACMPNE -> true;
                default -> false;
            };
        }

        Set<AbstractInsnNode> leaders(MethodNode mn, List<AbstractInsnNode> insns) {
            Set<AbstractInsnNode> l = new HashSet<>();
            if (!insns.isEmpty()) l.add(insns.get(0));
            for (int k = 0; k < insns.size(); k++) {
                AbstractInsnNode i = insns.get(k);
                List<LabelNode> targets = new ArrayList<>();
                if (i instanceof JumpInsnNode j) targets.add(j.label);
                if (i instanceof TableSwitchInsnNode t) { targets.addAll(t.labels); targets.add(t.dflt); }
                if (i instanceof LookupSwitchInsnNode t) { targets.addAll(t.labels); targets.add(t.dflt); }
                for (LabelNode t : targets) l.add(real(t));
                int op = i.getOpcode();
                boolean ends = i instanceof JumpInsnNode || i instanceof TableSwitchInsnNode || i instanceof LookupSwitchInsnNode
                        || (op >= Opcodes.IRETURN && op <= Opcodes.RETURN) || op == Opcodes.ATHROW;
                if (ends && k + 1 < insns.size()) l.add(insns.get(k + 1));
            }
            return l;
        }

        static AbstractInsnNode real(AbstractInsnNode n) { while (n != null && n.getOpcode() < 0) n = n.getNext(); return n; }

        /** L29/L35: an `ldc` of a String whose next instruction in the same block is the `invokespecial` of an exception class's
         *  constructor `(Ljava/lang/String;)V` (Kotlin's Intrinsics of L29 are not read here: these are Java programs). */
        boolean textEntry(int k, List<AbstractInsnNode> insns, Set<AbstractInsnNode> leaders) {
            if (k + 1 >= insns.size()) return false;
            AbstractInsnNode n = insns.get(k + 1);
            if (leaders.contains(n)) return false;
            if (n instanceof MethodInsnNode m && m.getOpcode() == Opcodes.INVOKESTATIC && kotlinCheck(m) && !m.name.equals("checkNotNull")) return true;
            return n instanceof MethodInsnNode m && m.getOpcode() == Opcodes.INVOKESPECIAL && m.name.equals("<init>")
                    && m.desc.equals("(Ljava/lang/String;)V") && w.isThrowable(m.owner) && (!ALT.equals("ldcModeledOnly") || w.modeled(m.owner));
        }

        /** L29: one of the three functions of the pinned Kotlin standard library (a platform class), with its descriptor. */
        boolean kotlinCheck(MethodInsnNode m) {
            if (!m.owner.equals("kotlin/jvm/internal/Intrinsics") || !w.isPlatform(m.owner)) return false;
            return (m.name.equals("checkNotNullParameter") && m.desc.equals("(Ljava/lang/Object;Ljava/lang/String;)V"))
                    || (m.name.equals("checkNotNull") && m.desc.equals("(Ljava/lang/Object;)V"))
                    || (m.name.equals("checkNotNullExpressionValue") && m.desc.equals("(Ljava/lang/Object;Ljava/lang/String;)V"));
        }

        boolean fieldLinked(String caller, MethodNode mn, FieldInsnNode fi) {
            if (!w.objectClass(fi.owner)) return false;
            for (String c = fi.owner; c != null; ) {
                ClassNode n = w.get(c);
                if (n == null) return false;
                for (FieldNode f : n.fields) if (f.name.equals(fi.name) && f.desc.equals(fi.desc)) {
                    if ((f.access & Opcodes.ACC_STATIC) != 0 || !w.isAnalysed(c) || !w.canBeWritten(c)) return false;
                    boolean acc = (f.access & Opcodes.ACC_PUBLIC) != 0
                            || ((f.access & Opcodes.ACC_PRIVATE) == 0 && w.pkg(c).equals(w.pkg(caller)))
                            || ((f.access & Opcodes.ACC_PRIVATE) != 0 && c.equals(caller));
                    if (!acc) return false;
                    if (fi.getOpcode() == Opcodes.PUTFIELD && (f.access & Opcodes.ACC_FINAL) != 0 && !(mn.name.equals("<init>") && c.equals(caller))) return false;
                    return true;
                }
                c = n.superName;   // (superinterfaces hold no instance fields)
            }
            return false;
        }

        boolean methodAccessible(String caller, String owner, MethodNode m) {
            if ((m.access & Opcodes.ACC_PUBLIC) != 0) return w.classAccessible(owner, caller);
            if ((m.access & Opcodes.ACC_PRIVATE) != 0) return owner.equals(caller);
            return w.pkg(owner).equals(w.pkg(caller));
        }

        /** A call instruction: its callee (L19, L33, L34, L35, L37, L39) and whether it is linked. */
        Call call(String caller, MethodNode mn, MethodInsnNode mi, int at, Integer line, Frame<T> f, int k) {
            String cid = id(mi.owner, mi.name, mi.desc);
            boolean narrow = rg.argsInRange(k, mi.desc);   // L19 (d), 3.2.3
            int op = mi.getOpcode();
            if (op == Opcodes.INVOKESTATIC && kotlinCheck(mi)) return new Call(at, line, cid, null, true, "none", true);   // L29
            if (op == Opcodes.INVOKESTATIC) {
                if (!idFits(mi.owner, mi.name, mi.desc) || mi.name.equals("<init>") || mi.name.equals("<clinit>")) return new Call(at, line, "insn", null, false, "STEP1", false);
                if (mi.owner.equals("java/lang/System") && mi.name.equals("identityHashCode") && mi.desc.equals("(Ljava/lang/Object;)I") && w.isPlatform(mi.owner))
                    return new Call(at, line, "IDENTITY", null, false, "STEP1", false);
                MethodNode target = w.isAnalysed(mi.owner) ? w.declared(mi.owner, mi.name, mi.desc) : null;
                boolean record = target != null && (target.access & Opcodes.ACC_STATIC) != 0 && target.instructions.size() > 0;
                ClassNode o = w.get(mi.owner);
                boolean linked = record && o != null && mi.itf == ((o.access & Opcodes.ACC_INTERFACE) != 0) && w.classAccessible(mi.owner, caller)
                        && methodAccessible(caller, mi.owner, target);
                return new Call(at, line, cid, record ? cid : null, linked, null, narrow);
            }
            if (!idFits(mi.owner, mi.name, mi.desc)) return new Call(at, line, "insn", null, false, "STEP1", false);
            if (mi.name.equals("<init>")) {
                T recv = f == null ? null : f.getStack(f.getStackSize() - Type.getArgumentTypes(mi.desc).length - 1);
                if ((mi.owner.equals("java/lang/Object") || mi.owner.equals("java/lang/Record")) && mi.desc.equals("()V") && !mi.itf
                        && mn.name.equals("<init>") && w.objectClass(caller) && recv != null && recv.isThis())
                    return new Call(at, line, cid, null, true, "none", false);
                if (recv != null && recv.k().equals("EXNU")) {
                    ClassNode e = w.get(mi.owner);
                    MethodNode ctor = w.declared(mi.owner, "<init>", mi.desc);
                    boolean ok = (mi.desc.equals("()V") || mi.desc.equals("(Ljava/lang/String;)V")) && mi.owner.equals(recv.d()) && w.modeled(mi.owner)
                            && !mi.itf && ctor != null && w.classAccessible(mi.owner, caller) && methodAccessible(caller, mi.owner, ctor);
                    return ok ? new Call(at, line, cid, null, true, "none", false) : new Call(at, line, cid, null, false, null, false);
                }
                if (w.objectClass(mi.owner)) {
                    MethodNode ctor = w.declared(mi.owner, "<init>", mi.desc);
                    boolean record = ctor != null && ctor.instructions.size() > 0;
                    boolean linked = record && !mi.itf && w.classAccessible(mi.owner, caller) && methodAccessible(caller, mi.owner, ctor);
                    return new Call(at, line, cid, record ? cid : null, linked, null, narrow);
                }
                return new Call(at, line, cid, null, false, null, narrow);
            }
            // L34
            ClassNode ownerNode = w.get(mi.owner);
            if (ownerNode == null) return new Call(at, line, cid, null, false, null, narrow);
            boolean ownerItf = (ownerNode.access & Opcodes.ACC_INTERFACE) != 0;
            World.Resolved r = w.resolve(mi.owner, mi.name, mi.desc, ownerItf);
            if (r == null) return new Call(at, line, cid, null, false, null, narrow);
            if (r.owner().equals("java/lang/Object") && r.m().name.equals("hashCode") && r.m().desc.equals("()I"))
                return new Call(at, line, "IDENTITY", null, false, "STEP1", false);
            ClassNode rc = w.get(r.owner());
            if (rc != null && "java/lang/Record".equals(rc.superName)) {
                for (AbstractInsnNode x : r.m().instructions) if (x.getOpcode() == Opcodes.INVOKEDYNAMIC) return new Call(at, line, "INVOKEDYNAMIC", null, false, "STEP1", false);
            }
            String resolvedId = id(r.owner(), r.m().name, r.m().desc);
            boolean linkedBase = mi.itf == ownerItf && w.classAccessible(mi.owner, caller) && methodAccessible(caller, r.owner(), r.m())
                    && (r.m().access & Opcodes.ACC_STATIC) == 0;
            if (op == Opcodes.INVOKESPECIAL) {
                World.Resolved target = r;
                if (!mi.owner.equals(caller) && w.analysed.get(caller) != null && mi.owner.equals(w.analysed.get(caller).superName)) {
                    for (String c = w.analysed.get(caller).superName; c != null; ) {
                        MethodNode m = w.declared(c, mi.name, mi.desc);
                        if (m != null) { target = new World.Resolved(c, m); break; }
                        ClassNode n = w.get(c); c = n == null ? null : n.superName;
                    }
                }
                if (w.isPlatform(target.owner())) return new Call(at, line, id(target.owner(), target.m().name, target.m().desc), null, false, null, narrow);
                String tid = id(target.owner(), target.m().name, target.m().desc);
                boolean record = target.m().instructions.size() > 0;
                return new Call(at, line, tid, record ? tid : null, linkedBase && record, null, narrow);
            }
            if (w.isPlatform(r.owner())) return new Call(at, line, resolvedId, null, false, null, narrow);
            boolean exact = (r.m().access & (Opcodes.ACC_PRIVATE | Opcodes.ACC_FINAL)) != 0 || (ownerNode.access & Opcodes.ACC_FINAL) != 0;
            World.Resolved target;
            if (exact) target = r;
            else {
                Set<String> sel = new TreeSet<>();
                World.Resolved one = null;
                for (ClassNode c : w.analysed.values()) {
                    if ((c.access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_INTERFACE)) != 0) continue;
                    boolean sub = ownerItf ? w.implementsIface(c.name, mi.owner) : w.isSubclassOrSame(c.name, mi.owner);
                    if (!sub) continue;
                    if (!w.canBeWritten(c.name)) return new Call(at, line, cid, null, false, "UNRESOLVED_DISPATCH", false);
                    Set<String> reads = new LinkedHashSet<>();
                    World.Resolved s = w.select(c.name, r, reads);
                    Set<String> counted = ALT.equals("selectReads") ? reads : w.allSupers(c.name);
                    for (String x : counted) if (w.isAnalysed(x) && !w.canBeWritten(x)) return new Call(at, line, cid, null, false, "UNRESOLVED_DISPATCH", false);
                    if (s != null) { sel.add(id(s.owner(), s.m().name, s.m().desc)); one = s; }
                }
                if (sel.size() != 1) return new Call(at, line, cid, null, false, "UNRESOLVED_DISPATCH", false);
                target = one;
            }
            if (w.isPlatform(target.owner())) return new Call(at, line, id(target.owner(), target.m().name, target.m().desc), null, false, null, narrow);
            String tid = id(target.owner(), target.m().name, target.m().desc);
            boolean record = target.m().instructions.size() > 0;
            boolean linked = linkedBase && record;
            if (op == Opcodes.INVOKEINTERFACE && linked) {
                T recv = f == null ? null : f.getStack(f.getStackSize() - Type.getArgumentTypes(mi.desc).length - 1);
                linked = recv != null && recv.k().equals("CLS") && w.implementsIface(recv.d(), mi.owner);
            }
            return new Call(at, line, tid, record ? tid : null, linked, null, narrow);
        }

        /** Step 3's type rows (section 7), on the analysis of L22 and L30. */
        List<Reason> typeRows(String owner, MethodNode mn, List<AbstractInsnNode> insns, int[] offs, Map<AbstractInsnNode, Integer> lines,
                              Set<AbstractInsnNode> leaders, Frame<T>[] fr) {
            List<Reason> out = new ArrayList<>();
            Map<AbstractInsnNode, Integer> index = new HashMap<>();
            for (int k = 0; k < insns.size(); k++) index.put(insns.get(k), k);
            java.util.function.BiConsumer<Integer, String[]> add = (k, r) -> {
                out.add(new Reason(r[0], r[1], offs[k], lines.get(insns.get(k))));
                count("step3:" + r[0] + (r[1] == null ? "" : ":" + r[1]));
            };
            // the array types of each slot in the method (row: astore of null)
            Map<Integer, Set<String>> slotArrays = new HashMap<>();
            for (int k = 0; k < insns.size(); k++) {
                Frame<T> f = fr[k];
                if (f == null) continue;
                for (int s = 0; s < f.getLocals(); s++) if (f.getLocal(s).k().equals("ARR")) slotArrays.computeIfAbsent(s, x -> new HashSet<>()).add(f.getLocal(s).d());
                if (insns.get(k).getOpcode() == Opcodes.ASTORE && f.getStack(f.getStackSize() - 1).k().equals("ARR"))
                    slotArrays.computeIfAbsent(((VarInsnNode) insns.get(k)).var, x -> new HashSet<>()).add(f.getStack(f.getStackSize() - 1).d());
            }
            for (int k = 0; k < insns.size(); k++) {
                Frame<T> f = fr[k];
                if (f == null) continue;
                AbstractInsnNode i = insns.get(k);
                int op = i.getOpcode();
                String mnem = Printer.OPCODES[op].toLowerCase();
                int top = f.getStackSize();
                // a block's entry stack
                if (leaders.contains(i)) {
                    for (int s = 0; s < top; s++) {
                        String kd = f.getStack(s).k();
                        if (!(kd.equals("I") || kd.equals("J") || kd.equals("ARR") || kd.equals("CLS") || kd.equals("NULL"))) { add.accept(k, new String[]{"UNSUPPORTED_INSN", mnem}); break; }
                    }
                }
                // an exception entry used by something other than dup, its constructor, athrow or pop
                int pops = pops(i, f);
                for (int s = top - pops; s < top; s++) {
                    T v = f.getStack(s);
                    if (!v.k().startsWith("EXN")) continue;
                    boolean ctorOfIt = op == Opcodes.INVOKESPECIAL && ((MethodInsnNode) i).name.equals("<init>") && s == top - pops;
                    if (!(op == Opcodes.DUP || op == Opcodes.ATHROW || op == Opcodes.POP || ctorOfIt)) { add.accept(k, new String[]{"UNSUPPORTED_INSN", mnem}); break; }
                }
                switch (op) {
                    case Opcodes.ALOAD -> { if (f.getLocal(((VarInsnNode) i).var).k().equals("OTHER")) add.accept(k, new String[]{"UNSUPPORTED_INSN", "aload"}); }
                    case Opcodes.AALOAD -> { if (f.getStack(top - 2).k().equals("NULL")) add.accept(k, new String[]{"UNSUPPORTED_INSN", "aaload"}); }
                    case Opcodes.AASTORE -> {
                        T arr = f.getStack(top - 3), v = f.getStack(top - 1);
                        if (arr.k().equals("NULL")) add.accept(k, new String[]{"UNSUPPORTED_INSN", "aastore"});
                        else if (!v.k().equals("NULL") && !(arr.k().equals("ARR") && v.k().equals("ARR") && arr.d().substring(1).equals(v.d())))
                            add.accept(k, new String[]{"UNSUPPORTED_INSN", "aastore"});
                    }
                    case Opcodes.ASTORE -> {
                        if (f.getStack(top - 1).k().equals("NULL") && slotArrays.getOrDefault(((VarInsnNode) i).var, Set.of()).size() >= 2)
                            add.accept(k, new String[]{"UNSUPPORTED_INSN", "astore"});
                    }
                    case Opcodes.ATHROW -> { if (!f.getStack(top - 1).k().equals("EXN")) add.accept(k, new String[]{"UNSUPPORTED_INSN", "athrow"}); }
                    case Opcodes.CHECKCAST -> { if (!castCannotThrow(owner, f.getStack(top - 1), ((TypeInsnNode) i).desc)) add.accept(k, new String[]{"UNSUPPORTED_INSN", "checkcast"}); }
                    case Opcodes.IF_ACMPEQ, Opcodes.IF_ACMPNE -> {
                        if (!f.getStack(top - 1).k().equals("NULL") && !f.getStack(top - 2).k().equals("NULL")) add.accept(k, new String[]{"IDENTITY", null});
                    }
                    default -> { }
                }
                // a block's end: an exception entry on the stack, or a null whose successors give two array types
                boolean last = k + 1 >= insns.size() || leaders.contains(insns.get(k + 1));
                if (last) {
                    Frame<T> after = afterFrame(i, f);
                    if (after != null) {
                        for (int s = 0; s < after.getStackSize(); s++) if (after.getStack(s).k().startsWith("EXN")) { add.accept(k, new String[]{"UNSUPPORTED_INSN", mnem}); break; }
                        for (int s = 0; s < after.getStackSize(); s++) {
                            if (!after.getStack(s).k().equals("NULL")) continue;
                            Set<String> kinds = new HashSet<>();
                            for (AbstractInsnNode succ : successors(i, k, insns)) {
                                Frame<T> sf = fr[index.get(succ)];
                                if (sf != null && s < sf.getStackSize() && sf.getStack(s).k().equals("ARR")) kinds.add(sf.getStack(s).d());
                            }
                            if (kinds.size() >= 2) { add.accept(k, new String[]{"UNSUPPORTED_INSN", mnem}); break; }
                        }
                    }
                }
            }
            return out;
        }

        Frame<T> afterFrame(AbstractInsnNode i, Frame<T> f) {
            int op = i.getOpcode();
            if ((op >= Opcodes.IRETURN && op <= Opcodes.RETURN) || op == Opcodes.ATHROW) return null;
            try {
                TFrame g = new TFrame(f);
                g.execute(i, new Types(w, "", null, Map.of()));
                return g;
            } catch (Exception e) { return null; }
        }

        List<AbstractInsnNode> successors(AbstractInsnNode i, int k, List<AbstractInsnNode> insns) {
            List<AbstractInsnNode> s = new ArrayList<>();
            if (i instanceof JumpInsnNode j) { s.add(real(j.label)); if (i.getOpcode() != Opcodes.GOTO && k + 1 < insns.size()) s.add(insns.get(k + 1)); }
            else if (i instanceof TableSwitchInsnNode t) { for (LabelNode l : t.labels) s.add(real(l)); s.add(real(t.dflt)); }
            else if (i instanceof LookupSwitchInsnNode t) { for (LabelNode l : t.labels) s.add(real(l)); s.add(real(t.dflt)); }
            else if (k + 1 < insns.size()) s.add(insns.get(k + 1));
            return s;
        }

        int pops(AbstractInsnNode i, Frame<T> f) {
            int op = i.getOpcode();
            if (i instanceof MethodInsnNode m) return Type.getArgumentTypes(m.desc).length + (op == Opcodes.INVOKESTATIC ? 0 : 1);
            return switch (op) {
                case Opcodes.ASTORE, Opcodes.POP, Opcodes.ATHROW, Opcodes.ARETURN, Opcodes.IFNULL, Opcodes.IFNONNULL, Opcodes.CHECKCAST,
                     Opcodes.GETFIELD, Opcodes.ARRAYLENGTH, Opcodes.INSTANCEOF, Opcodes.DUP, Opcodes.MONITORENTER, Opcodes.MONITOREXIT, Opcodes.PUTSTATIC -> 1;
                case Opcodes.PUTFIELD, Opcodes.IF_ACMPEQ, Opcodes.IF_ACMPNE, Opcodes.SWAP, Opcodes.DUP_X1, Opcodes.DUP2, Opcodes.AALOAD, Opcodes.POP2 -> 2;
                case Opcodes.AASTORE, Opcodes.DUP_X2, Opcodes.DUP2_X1 -> 3;
                case Opcodes.DUP2_X2 -> 4;
                default -> 0;
            };
        }

        boolean castCannotThrow(String caller, T x, String t) {
            if (x.k().equals("NULL")) return true;
            if (x.k().equals("CLS")) {
                if (!w.classAccessible(t, caller)) return false;
                if (w.isSubclassOrSame(x.d(), t) || w.implementsIface(x.d(), t)) {
                    ClassNode xc = w.get(x.d());
                    if (xc != null && (xc.access & Opcodes.ACC_INTERFACE) != 0) return t.equals("java/lang/Object");
                    return true;
                }
                return false;
            }
            if (x.k().equals("ARR")) {
                if (t.equals(x.d()) || t.equals("java/lang/Object") || t.equals("java/lang/Cloneable") || t.equals("java/io/Serializable")) return true;
                return t.startsWith("[") && t.equals("[Ljava/lang/Object;") && x.d().startsWith("[[");
            }
            return false;
        }

        static List<Reason> sortDedupe(List<Reason> rs) {
            Map<String, Reason> by = new LinkedHashMap<>();
            for (Reason r : rs) by.putIfAbsent(r.code + "\u0000" + r.detail + "\u0000" + r.at, r);
            List<Reason> out = new ArrayList<>(by.values());
            out.sort((a, b) -> {
                if ((a.at == null) != (b.at == null)) return a.at == null ? -1 : 1;
                if (a.at != null && !a.at.equals(b.at)) return Integer.compare(a.at, b.at);
                int c = Arrays.compare(a.code.getBytes(StandardCharsets.UTF_8), b.code.getBytes(StandardCharsets.UTF_8));
                if (c != 0) return c;
                if ((a.detail == null) != (b.detail == null)) return a.detail == null ? -1 : 1;
                return a.detail == null ? 0 : Arrays.compare(a.detail.getBytes(StandardCharsets.UTF_8), b.detail.getBytes(StandardCharsets.UTF_8));
            });
            return out;
        }

        /** The golden against this reading: the same records, each refused one with exactly these reasons, each other one lifted. */
        List<String> compare(JsonNode g) {
            List<String> problems = new ArrayList<>(classProblems(g));
            Map<String, JsonNode> byId = new LinkedHashMap<>();
            for (JsonNode m : g.get("methods")) byId.put(m.get("id").asText(), m);
            if (!byId.keySet().equals(new HashSet<>(reasons.keySet()) )) {
                Set<String> extra = new TreeSet<>(byId.keySet()); extra.removeAll(reasons.keySet());
                Set<String> missing = new TreeSet<>(reasons.keySet()); missing.removeAll(byId.keySet());
                problems.add("the records are not the run set of 7.1: golden only " + extra + ", reading only " + missing);
            }
            for (var e : reasons.entrySet()) {
                JsonNode m = byId.get(e.getKey());
                if (m == null) continue;
                List<String> want = e.getValue().stream().map(Reason::json).toList();
                List<String> got = new ArrayList<>();
                if (m.has("refused")) for (JsonNode r : m.get("refused")) got.add(canon(r));
                if (want.isEmpty() && m.has("refused")) problems.add(e.getKey() + ": refused " + got + ", this reading lifts it");
                else if (!want.isEmpty() && !m.has("refused")) problems.add(e.getKey() + ": lifted, this reading refuses it with " + want);
                else if (!want.equals(got)) problems.add(e.getKey() + ": reasons " + got + ", this reading " + want);
            }
            return problems;
        }

        /** 2.6: the class set of the document (rules 1 to 4; rule 1 read from the golden's lifted records) and its records, byte for
         *  byte as JSON (members in order, records in the order of the UTF-8 bytes of their names). */
        List<String> classProblems(JsonNode g) {
            Set<String> set = new TreeSet<>();
            java.util.function.Consumer<String> add = c -> { if (c != null && w.isAnalysed(c) && w.canBeWritten(c)) set.add(c); };
            for (JsonNode m : g.get("methods")) {
                if (m.has("refused")) continue;
                if (!m.has("params") || !m.has("ret") || !m.has("locals") || !m.has("body"))
                    return List.of(m.get("id").asText() + ": a record with neither `refused` nor a body (2.3, 2.4)");
                for (JsonNode x : m.get("params")) add.accept(classOf(x.get("type").asText()));
                add.accept(classOf(m.get("ret").get("type").asText()));
                for (JsonNode x : m.get("locals")) add.accept(classOf(x.get("type").asText()));
                walkRule1(m.get("body"), add);
                if (m.has("outlines")) for (JsonNode o : m.get("outlines")) walkRule1(o.get("body"), add);
            }
            boolean changed = true;
            while (changed) {
                int before = set.size();
                for (String c : new ArrayList<>(set)) {
                    ClassNode n = w.analysed.get(c);
                    if (n.superName != null) add.accept(n.superName);                                                     // rule 2
                    for (FieldNode f : n.fields) if ((f.access & Opcodes.ACC_STATIC) == 0) {                                     // rule 3
                        String fc = classOf(f.desc);
                        if (fc != null && w.objectClass(fc)) add.accept(fc);
                    }
                    if (w.objectClass(c) && kind(n).equals("class"))                                                       // rule 4
                        for (ClassNode x : w.analysed.values()) if (c.equals(x.superName)) add.accept(x.name);
                }
                changed = set.size() != before;
            }
            List<String> names = new ArrayList<>();
            for (String c : set) names.add(c.replace('/', '.'));
            names.sort((x, y) -> Arrays.compare(x.getBytes(StandardCharsets.UTF_8), y.getBytes(StandardCharsets.UTF_8)));
            var want = JSON.createArrayNode();
            for (String name : names) {
                ClassNode n = w.analysed.get(name.replace('.', '/'));
                var r = JSON.createObjectNode();
                r.put("name", name);
                r.put("kind", kind(n));
                r.put("super", (n.superName == null ? "java/lang/Object" : n.superName).replace('/', '.'));
                var fs = r.putArray("fields");
                for (FieldNode f : n.fields) {
                    if ((f.access & Opcodes.ACC_STATIC) != 0) continue;
                    var fo = fs.addObject();
                    fo.put("name", f.name); fo.put("type", f.desc); fo.put("final", (f.access & Opcodes.ACC_FINAL) != 0);
                    fo.put("nullable", false); fo.put("unsigned", false);
                }
                want.add(r);
            }
            JsonNode got = g.get("classes");
            String ws = want.toString(), gs = got == null ? "(absent)" : got.toString();
            if (want.isEmpty() ? got == null : ws.equals(gs)) return List.of();
            return List.of("the class records " + gs + ", this reading of 2.6 " + (want.isEmpty() ? "(absent)" : ws));
        }

        static String kind(ClassNode n) {
            if ((n.access & Opcodes.ACC_INTERFACE) != 0) return "interface";
            if ((n.access & Opcodes.ACC_ABSTRACT) != 0) return "abstract";
            if ((n.access & Opcodes.ACC_FINAL) != 0) return "final";
            return "class";
        }

        static String classOf(String desc) { return desc.startsWith("L") && desc.endsWith(";") ? desc.substring(1, desc.length() - 1) : null; }

        /** Rule 1 inside a body: the type of a `const`, the class of a `field` place, of a `new` and of a `throw` (binary names). */
        static void walkRule1(JsonNode n, java.util.function.Consumer<String> add) {
            if (n == null) return;
            if (n.isArray()) { for (JsonNode x : n) walkRule1(x, add); return; }
            if (!n.isObject()) return;
            String k = n.has("k") ? n.get("k").asText() : "";
            if (k.equals("const")) add.accept(classOf(n.get("type").asText()));
            if ((k.equals("field") || k.equals("new") || k.equals("throw")) && n.has("class")) add.accept(n.get("class").asText().replace('.', '/'));
            n.elements().forEachRemaining(x -> walkRule1(x, add));
        }

        /** Each header part against this reading: ACCEPT is a record it lifts; REJECT one it refuses with the part's codes and details
         *  (fixture-format 3.2: the codes as a set; a code listed with details has exactly those details). */
        List<String> headerCheck() {
            List<String> out = new ArrayList<>();
            for (var e : partIds.entrySet()) {
                Part p = e.getKey();
                String id = e.getValue();
                if (counted) parts++;
                List<Reason> rs = reasons.get(id);
                if ("ACCEPT".equals(p.verdict())) {
                    if (!rs.isEmpty()) out.add(id + ": ACCEPT, and this reading refuses it with " + rs.stream().map(Reason::json).toList());
                    continue;
                }
                if (rs.isEmpty()) { out.add(id + ": REJECT " + p.reasons() + ", and this reading lifts it"); continue; }
                Set<String> codes = new TreeSet<>(), hcodes = new TreeSet<>();
                Map<String, Set<String>> details = new TreeMap<>(), hdetails = new TreeMap<>();
                for (Reason r : rs) { codes.add(r.code()); details.computeIfAbsent(r.code(), x -> new TreeSet<>()).add(r.detail() == null ? "" : r.detail()); }
                for (String x : p.reasons()) {
                    int c = x.indexOf(':');
                    String code = c < 0 ? x : x.substring(0, c);
                    hcodes.add(code);
                    if (c >= 0) hdetails.computeIfAbsent(code, y -> new TreeSet<>()).add(x.substring(c + 1));
                }
                if (!codes.equals(hcodes)) { out.add(id + ": REJECT " + p.reasons() + ", and this reading's codes are " + codes); continue; }
                for (var d : hdetails.entrySet())
                    if (!d.getValue().equals(details.get(d.getKey())))
                        out.add(id + ": REJECT " + p.reasons() + ", and this reading's details of " + d.getKey() + " are " + details.get(d.getKey()));
            }
            return out;
        }

        static List<String> canonList(JsonNode rs) { List<String> out = new ArrayList<>(); for (JsonNode r : rs) out.add(canon(r)); return out; }

        static String canon(JsonNode r) {
            StringBuilder b = new StringBuilder("{\"code\":\"" + r.get("code").asText() + "\"");
            if (r.has("detail")) b.append(",\"detail\":").append(quote(r.get("detail").asText()));
            if (r.has("at")) b.append(",\"at\":").append(r.get("at").asInt());
            if (r.has("line")) b.append(",\"line\":").append(r.get("line").asInt());
            List<String> keys = new ArrayList<>();
            r.fieldNames().forEachRemaining(keys::add);
            keys.removeAll(List.of("code", "detail", "at", "line"));
            if (!keys.isEmpty()) b.append(",\"?\":\"").append(keys).append('"');
            return b.append('}').toString();
        }

        static String quote(String s) {
            try { return JSON.writeValueAsString(s); } catch (Exception e) { throw new IllegalStateException(e); }
        }

        String summary() {
            int ref = 0, lif = 0;
            for (var e : reasons.entrySet()) { if (e.getValue().isEmpty()) lif++; else ref++; }
            records += reasons.size(); refusedRecords += ref; liftedRecords += lif; undecided += undecidedHere;
            return reasons.size() + " records (" + ref + " refused, " + lif + " lifted), the reasons of section 7 byte for byte";
        }
    }
}
