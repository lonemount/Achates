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
 * REVIEW M4-F2 (reviewer; not product code). A second reading of docs/ir-spec.md section 7 ("What the lifter and the structurer
 * report": step 1, the scan; step 2, unreachable code; step 3, the type rows of L22 and L30 to L37; step 4, the callees) and of 7.1
 * (the run set R of an implicit or listed entry with the closure, S0 and M*), written from the text and the JVMS, never from the
 * product's code. It reads the class files that `achates fixtures build` wrote for a fixture (javac and ECJ) and the fixture's
 * header (docs/fixture-format.md 4 and 8: the entries), derives the records of the run and every refused record's reasons (code,
 * detail, `at` from the bytes of the Code attribute, `line` by L10, the order of V-RSN-2), and requires the IR golden to hold
 * exactly those records, with exactly those reasons, and a body for every other one. It does not read the bodies (the second
 * emitters and the differential do).
 *
 * Usage: java Refusals2 <root> [fixture ...]   (default: every marked .java under tests/fixtures/public)
 *   -Dbuilt=<dir>     the output of `achates fixtures build` (default <root>/build/fixtures)
 *   -Dexpected=<dir>  the IR goldens (default <root>/tests/fixtures/expected/ir)
 *   -Dplant=1         also plant one error in copies of the goldens, in memory, and require each to be reported
 * Exit 0 when every document agrees. Lines: `ok `, `FAIL `, `undecided ` (a record this reader does not decide: none is expected).
 */
public final class Refusals2 {
    static final ObjectMapper JSON = new ObjectMapper();
    /** Another reading of one sentence, for the power check of run.sh: `sawRefused` (L38's STATIC_ARRAY_WRITE at step 1, on a method
     *  that step 1 refuses too: main's reading before M5-T2-f1's J6; it was `noSaw`, the row never reported, until J6 left the public
     *  corpus with no STATIC_ARRAY_WRITE at all, every one having been on a refused method), `assertModeled` (java.lang.AssertionError
     *  taken as a predefined class, L31/L35), `noCalleeUe` (7.1: no UNKNOWN_EXTERNAL for a callee that has a record and is not in M*).
     *  Each must disagree with the goldens. */
    static final String ALT = System.getProperty("alt", "");
    static Path root, built, expected;
    static int fails, docs, records, refusedRecords, liftedRecords, undecided, planted, plantsCaught;
    static final Map<String, Integer> fired = new TreeMap<>();

    public static void main(String[] a) throws Exception {
        root = Path.of(a[0]).toAbsolutePath();
        built = Path.of(System.getProperty("built", root.resolve("build/fixtures").toString())).toAbsolutePath();
        expected = Path.of(System.getProperty("expected", root.resolve("tests/fixtures/expected/ir").toString())).toAbsolutePath();
        boolean plant = System.getProperty("plant") != null;
        List<Path> fixtures = new ArrayList<>();
        for (int i = 1; i < a.length; i++) fixtures.add(Path.of(a[i]).toAbsolutePath());
        if (fixtures.isEmpty()) {
            try (Stream<Path> s = Files.walk(root.resolve("tests/fixtures/public"))) {
                s.filter(p -> p.toString().endsWith(".java")).filter(Refusals2::marked).sorted().forEach(fixtures::add);
            }
        }
        for (Path f : fixtures) {
            Header h = Header.read(f);
            String rel = root.resolve("tests/fixtures").relativize(f).toString();
            String stem = rel.substring(0, rel.length() - ".java".length());
            for (String c : h.compilers) {
                Path classes = built.resolve(c).resolve(stem);
                Path golden = expected.resolve(c).resolve(stem + ".ir.json");
                String what = rel + " (" + c + ")";
                if (!Files.isDirectory(classes)) { fail(what + ": no class files under " + classes + " (achates fixtures build first)"); continue; }
                if (!Files.isRegularFile(golden)) { fail(what + ": no IR golden " + golden); continue; }
                docs++;
                try {
                    Doc d = new Doc(what, World.of(classes), h);
                    JsonNode g = JSON.readTree(golden.toFile());
                    List<String> problems = d.compare(g);
                    String summary = d.summary();
                    if (problems.isEmpty()) System.out.println("ok   " + what + ": " + summary);
                    else { fail(what + ": " + problems.get(0)); for (String p : problems.subList(1, Math.min(problems.size(), 8))) System.out.println("     " + p); }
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
                + undecided + " undecided, " + fails + " failures");
        System.exit(fails == 0 && (!plant || plantsCaught == planted) ? 0 : 1);
    }

    static void fail(String s) { System.out.println("FAIL " + s); fails++; }

    static boolean marked(Path p) {
        try (var r = Files.newBufferedReader(p, StandardCharsets.UTF_8)) { return "// achates-fixture".equals(r.readLine()); }
        catch (IOException e) { return false; }
    }

    /** One error in a copy of the golden, in memory; the comparison must report each. */
    static void plants(Doc d, JsonNode g, String what) throws Exception {
        if (d.h.selectors().size() >= 2) {   // a method part left out of the header: 13.2 and the run set must both see it
            List<String> fewer = new ArrayList<>(d.h.selectors().subList(0, d.h.selectors().size() - 1));
            Doc e = new Doc(what, d.w, new Header(d.h.compilers(), fewer, d.h.witnessClasses()), false);
            planted++;
            if (!e.compare(g).isEmpty()) plantsCaught++;
            else fail(what + ": the plant 'a method part left out of the header' was not reported");
        }
        List<String[]> kinds = List.of(
                new String[]{"drop the last reason of a refused record", "drop"},
                new String[]{"an `at` moved by one", "at"},
                new String[]{"a `line` moved by one", "line"},
                new String[]{"a detail changed", "detail"},
                new String[]{"two reasons swapped", "swap"},
                new String[]{"a refused record given no reason list (a body)", "lift"},
                new String[]{"a record dropped", "record"});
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
        if (kind.equals("record")) { if (methods.size() < 2) return false; methods.remove(methods.size() - 1); return true; }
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
                    }
            }
        }
        return false;
    }

    // ------------------------------------------------------------------ the header (fixture-format 2 to 4, 8)

    record Part(String selector) {}

    record Header(List<String> compilers, List<String> selectors, Set<String> witnessClasses) {
        static Header read(Path f) throws IOException {
            List<String> compilers = new ArrayList<>(), selectors = new ArrayList<>();
            Set<String> witness = new HashSet<>();
            for (String line : Files.readAllLines(f, StandardCharsets.UTF_8)) {
                if (!line.startsWith("//")) break;
                String t = line.substring(2).trim();
                int colon = t.indexOf(':');
                if (colon < 0) continue;
                String key = t.substring(0, colon).trim(), value = t.substring(colon + 1).trim();
                switch (key) {
                    case "compilers" -> { for (String c : value.split(",")) compilers.add(c.trim()); }
                    case "method" -> selectors.add(value);
                    case "witness" -> { for (String w : value.split(",")) { String x = w.contains("=") ? w.substring(w.indexOf('=') + 1) : w; witness.add(x.trim()); } }
                    default -> { }
                }
            }
            return new Header(compilers, selectors, witness);
        }
    }

    // ------------------------------------------------------------------ the class files of the run (2.6)

    static final class World {
        final Map<String, ClassNode> analysed = new TreeMap<>();
        final Map<String, Map<String, int[]>> offsets = new HashMap<>();   // class -> name+desc -> offset of each instruction
        final Map<String, ClassNode> platformCache = new HashMap<>();
        final Map<String, byte[]> bytes = new TreeMap<>();   // M5-T1d reviewer step: the analysed classes' bytes, for the reading of L38
        String primaryPackage;
        private Statics5 statics;

        /** M5-T1d reviewer step: the reading of a static read by L38 and 2.7 (review/M1-S1/tools/Statics5.java), over the analysed classes of this run. */
        Statics5 statics() { if (statics == null) statics = new Statics5(bytes); return statics; }

        static World of(Path dir) throws IOException {
            World w = new World();
            try (Stream<Path> s = Files.walk(dir)) {
                for (Path p : s.filter(x -> x.toString().endsWith(".class")).sorted().toList()) {
                    byte[] b = Files.readAllBytes(p);
                    ClassNode cn = new ClassNode();
                    new ClassReader(b).accept(cn, 0);
                    w.analysed.put(cn.name, cn);
                    w.bytes.put(cn.name, b);
                    w.offsets.put(cn.name, RawCode.offsets(b));
                }
            }
            return w;
        }

        ClassNode platform(String internal) {
            if (analysed.containsKey(internal)) return null;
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

        boolean canBeWritten(String internal) {
            ClassNode n = analysed.get(internal);
            if (n == null) return false;
            if (!fits22Class(n.name) || (n.superName != null && !fits22Class(n.superName))) return false;
            Set<String> names = new HashSet<>();
            for (FieldNode f : n.fields) {
                if (!fits22Name(f.name) || !fits22Desc(f.desc)) return false;
                if ((f.access & Opcodes.ACC_STATIC) == 0 && !names.add(f.name)) return false;
            }
            // rule 4 of the class set: a class whose analysed superclass cannot be written cannot be written
            if (n.superName != null && analysed.containsKey(n.superName) && !canBeWritten(n.superName)) return false;
            return true;
        }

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

        /** JVMS 5.4.6 selection for a receiver of class c and the resolved method r. */
        Resolved select(String c, Resolved r) {
            if ((r.m.access & Opcodes.ACC_PRIVATE) != 0) return r;
            for (String x = c; x != null; ) {
                ClassNode n = get(x);
                if (n == null) return null;
                MethodNode m = declared(x, r.m.name, r.m.desc);
                if (m != null && (m.access & Opcodes.ACC_STATIC) == 0 && overrides(x, m, r)) return new Resolved(x, m);
                x = n.superName;
            }
            Resolved viaIface = resolve(c, r.m.name, r.m.desc, false);
            return viaIface != null && (viaIface.m.access & Opcodes.ACC_ABSTRACT) == 0 ? viaIface : null;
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

    // ------------------------------------------------------------------ one document

    static final class Doc {
        final String what; final World w; final Header h;
        final Map<String, String[]> methodsById = new LinkedHashMap<>();   // id -> {owner, name, desc}
        final List<String> entries = new ArrayList<>();
        final LinkedHashSet<String> run = new LinkedHashSet<>();
        final Map<String, List<Reason>> own = new HashMap<>();
        final Map<String, List<Call>> calls = new HashMap<>();
        final Map<String, List<Reason>> reasons = new LinkedHashMap<>();
        Set<String> mStar = new HashSet<>();
        final List<String> headerProblems = new ArrayList<>();
        final boolean counted;
        int undecidedHere;

        record Reason(String code, String detail, Integer at, Integer line) {
            String json() {
                StringBuilder b = new StringBuilder("{\"code\":\"" + code + "\"");
                if (detail != null) b.append(",\"detail\":").append(quote(detail));
                if (at != null) b.append(",\"at\":").append(at);
                if (line != null) b.append(",\"line\":").append(line);
                return b.append('}').toString();
            }
        }

        /** A call instruction of a method of the run and what 7.1 and L19, L33 to L35, L37, L39 say of it. */
        record Call(int at, Integer line, String calleeId, String callee, boolean linked, String decided, boolean narrowArgs) {}
        // decided: null (an ordinary call), "none" (no call: Object.<init> of this, a modeled exception's constructor),
        //          "UNRESOLVED_DISPATCH", "STEP1" (IDENTITY, INVOKEDYNAMIC of a record, an id that does not fit: a reason of step 1 already)
        // callee: the id of the callee when it has a record in R (an analysed method with code), else null

        Doc(String what, World w, Header h) throws Exception { this(what, w, h, true); }

        Doc(String what, World w, Header h, boolean counted) throws Exception {
            this.what = what; this.w = w; this.h = h; this.counted = counted;
            String primary = primaryClass();
            for (String sel : h.selectors) entries.add(resolveSelector(primary, sel));
            if (h.selectors.isEmpty()) {
                ClassNode p = w.analysed.get(primary);
                for (MethodNode m : p.methods) {
                    if (m.name.equals("<init>") || m.name.equals("<clinit>") || (m.access & (Opcodes.ACC_SYNTHETIC | Opcodes.ACC_BRIDGE)) != 0) continue;
                    if (m.name.equals("gen") && (m.access & Opcodes.ACC_STATIC) != 0 && m.desc.equals("(I)L" + primary + ";")) continue;
                    if (h.witnessClasses.contains(primary.substring(primary.lastIndexOf('/') + 1) + "#" + m.name)) continue;
                    entries.add(id(primary, m.name, m.desc));
                }
            }
            // docs/fixture-format.md 13.2: every method of the primary class but the constructors is judged
            Set<String> all = new TreeSet<>();
            for (MethodNode m : w.analysed.get(primary).methods)
                if (!m.name.equals("<init>") && !m.name.equals("<clinit>") && (m.access & (Opcodes.ACC_SYNTHETIC | Opcodes.ACC_BRIDGE)) == 0) all.add(id(primary, m.name, m.desc));
            if (!all.equals(new TreeSet<>(entries))) headerProblems.add("the judged methods " + new TreeSet<>(entries) + " are not every method of the primary class but the constructors " + all + " (fixture-format 13.2)");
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
            // S0 and M* (7.1)
            Set<String> s0 = new LinkedHashSet<>();
            for (String m : run) if (own.get(m).isEmpty()) s0.add(m);
            mStar = new LinkedHashSet<>(s0);
            boolean changed = true;
            while (changed) {
                changed = false;
                for (String m : new ArrayList<>(mStar)) {
                    for (Call c : calls.get(m)) {
                        if ("none".equals(c.decided)) continue;
                        boolean ok = c.decided == null && c.callee != null && mStar.contains(c.callee) && c.linked;
                        if (ok && c.narrowArgs && counted) { undecidedHere++; System.out.println("undecided " + what + ": " + m + " at " + c.at + ": L19 (d) not read here"); }
                        if (!ok) { mStar.remove(m); changed = true; break; }
                    }
                }
            }
            for (String m : run) {
                List<Reason> rs = new ArrayList<>(own.get(m));
                if (!mStar.contains(m)) {
                    for (Call c : calls.get(m)) {
                        if ("none".equals(c.decided) || "STEP1".equals(c.decided)) continue;
                        if ("UNRESOLVED_DISPATCH".equals(c.decided)) { rs.add(new Reason("UNRESOLVED_DISPATCH", null, c.at, c.line)); count("step4:UNRESOLVED_DISPATCH"); continue; }
                        boolean model = c.callee != null && mStar.contains(c.callee) && c.linked;
                        if (!model && ALT.equals("noCalleeUe") && c.callee != null) continue;
                        if (!model) {
                            rs.add(new Reason("UNKNOWN_EXTERNAL", c.calleeId, c.at, c.line));
                            count(c.callee == null ? "step4:UNKNOWN_EXTERNAL(no record)" : !c.linked ? "step4:UNKNOWN_EXTERNAL(not linked)" : "step4:UNKNOWN_EXTERNAL(not in M*)");
                        }
                    }
                }
                reasons.put(m, sortDedupe(rs));
            }
        }

        String primaryClass() {
            String stem = what.substring(0, what.indexOf(" (")).replaceAll("\\.java$", "");
            String simple = stem.substring(stem.lastIndexOf('/') + 1);
            for (String c : w.analysed.keySet()) if (c.equals(simple) || c.endsWith("/" + simple)) return c;
            throw new IllegalStateException("no primary class " + simple);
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
            // STATIC_ARRAY_WRITE (L38): the flow over the reachable instructions. Since M5-T2-f1's J6 its rows are step 3's, beside the type
            // rows, asked only of a method that steps 1 and 2 let through (section 7, step 3; L38 "Writes through statics"): the scan below
            // collects them in l38, and step 3 adds them. The reading `sawRefused` (the power check of run.sh) is main's before J6: the
            // rows at step 1, on every method, refused or not.
            List<Reason> l38 = new ArrayList<>();
            // ASM's frames are indexed over every node of the list (labels and line numbers too): taken here by real instruction
            Frame<S>[] sAll = new Analyzer<>(new Statics()).analyze(owner, mn);
            Frame<T>[] tAll = new Analyzer<T>(new Types(w, owner, mn, index)) {
                @Override protected Frame<T> newFrame(int nLocals, int nStack) { return new TFrame(nLocals, nStack); }
                @Override protected Frame<T> newFrame(Frame<? extends T> f) { return new TFrame(f); }
            }.analyze(owner, mn);
            @SuppressWarnings("unchecked") Frame<S>[] sframes = new Frame[insns.size()];
            @SuppressWarnings("unchecked") Frame<T>[] tframes = new Frame[insns.size()];
            for (int k = 0; k < insns.size(); k++) { int at = mn.instructions.indexOf(insns.get(k)); sframes[k] = sAll[at]; tframes[k] = tAll[at]; }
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
                        if (f != null && f.getStack(f.getStackSize() - 3).derives()) { l38.add(new Reason("STATIC_ARRAY_WRITE", null, at, line)); count("STATIC_ARRAY_WRITE"); }
                    }
                    case Opcodes.GETFIELD, Opcodes.PUTFIELD -> {
                        FieldInsnNode fi = (FieldInsnNode) i;
                        if (op == Opcodes.PUTFIELD) {
                            Frame<S> f = sframes[k];
                            if (f != null && f.getStack(f.getStackSize() - 2).derives()) { l38.add(new Reason("STATIC_ARRAY_WRITE", null, at, line)); count("STATIC_ARRAY_WRITE"); }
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
                        Call c = call(owner, mn, (MethodInsnNode) i, at, line, tframes[k]);
                        if ("STEP1".equals(c.decided)) {
                            MethodInsnNode mi = (MethodInsnNode) i;
                            String[] r = c.calleeId.startsWith("IDENTITY") ? new String[]{"IDENTITY", null}
                                    : c.calleeId.startsWith("INVOKEDYNAMIC") ? new String[]{"INVOKEDYNAMIC", null} : new String[]{"UNSUPPORTED_INSN", mn0};
                            add.accept(r);
                        }
                        cs.add(c);
                    }
                    case Opcodes.GETSTATIC -> {
                        // M5-T1d reviewer step: L38 decides a static read (D1 to D5; the generic row before M5): an unlinked read keeps the
                        // generic row, a stage before extraction gives its row, an extracted read gives the walk's rows or none (Statics5)
                        Statics5.Outcome so = w.statics().read(w.get(owner), (FieldInsnNode) i);
                        for (String[] row : so.rows()) add.accept(row);
                        count("getstatic:" + (so.kind == Statics5.Kind.EXTRACTED ? (so.reasons.isEmpty() ? "extracted" : String.join("+", so.reasons)) : so.text().replace(' ', '_')));
                    }
                    case Opcodes.INSTANCEOF, Opcodes.JSR, Opcodes.RET -> add.accept(new String[]{"UNSUPPORTED_INSN", mn0});
                    default -> {
                        if (!translated(op)) add.accept(new String[]{"UNSUPPORTED_INSN", mn0});
                    }
                }
            }
            if (ALT.equals("sawRefused")) step1.addAll(l38); // main's reading before J6: L38's rows at step 1, on a refused method too
            List<Reason> mine = new ArrayList<>(step1);
            // step 2: unreachable code, only if the scan found nothing
            if (mine.isEmpty()) {
                for (int k = 0; k < insns.size(); k++) if (tframes[k] == null) {
                    mine.add(new Reason("UNSUPPORTED_INSN", Printer.OPCODES[insns.get(k).getOpcode()].toLowerCase(), offs[k], lines.get(insns.get(k))));
                    count("step2:unreachable");
                    break;
                }
            }
            // step 3: the type rows, and beside them L38's row (J6), only if steps 1 and 2 found nothing
            if (mine.isEmpty()) {
                mine.addAll(typeRows(owner, mn, insns, offs, lines, leaders, tframes));
                if (!ALT.equals("sawRefused")) mine.addAll(l38);
            }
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
            return n instanceof MethodInsnNode m && m.getOpcode() == Opcodes.INVOKESPECIAL && m.name.equals("<init>")
                    && m.desc.equals("(Ljava/lang/String;)V") && w.isThrowable(m.owner);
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
        Call call(String caller, MethodNode mn, MethodInsnNode mi, int at, Integer line, Frame<T> f) {
            String cid = id(mi.owner, mi.name, mi.desc);
            boolean narrow = false;
            for (Type t : Type.getArgumentTypes(mi.desc)) if ("ZBSC".indexOf(t.getDescriptor().charAt(0)) >= 0 && t.getSort() != Type.ARRAY) narrow = true;
            int op = mi.getOpcode();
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
                    World.Resolved s = w.select(c.name, r);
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
            List<String> problems = new ArrayList<>(headerProblems);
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
