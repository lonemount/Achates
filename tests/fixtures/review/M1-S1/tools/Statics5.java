import java.io.ByteArrayInputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.lang.invoke.MethodHandles;
import java.lang.reflect.Array;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.FieldNode;

/**
 * M5-T1d reviewer step: the reviewer's reading of a {@code getstatic} by docs/ir-spec.md L38 (L38.1 to L38.5) and 2.7, written from the
 * text alone, for the readers that pin the refusals of static reads (review/M1-S1's Goldens, review/M4-F2's Refusals2). Before M5 every
 * {@code getstatic} was the generic row {@code UNSUPPORTED_INSN:getstatic}; L38 links a read to the declared field of an analysed class
 * (D1), judges the class and the field (D2), the initializers' grammar on the raw bytes (D3), the class-file version and the extraction
 * of the fixed batch in a loader that holds D alone on a fresh thread (D4), and the value walk with its attribution of nulls and sharing
 * (D5, 2.7). The stages are decided in L38.5's order and the first failed stage gives the reason.
 *
 * <p>M6-T3b reviewer step (2026-10-21), from M6-T3a's text alone: L38.3's companion production (KD2) and L38.4's loader of N(D). An
 * initializer may hold, once among all of D's {@code <clinit>} methods, the five consecutive instructions {@code new C; dup; aconst_null;
 * invokespecial C.<init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V; putstatic D.f:LC;} (none but {@code new C} a branch target),
 * with C an analysed class other than D that is final, no interface, directly under Object, with no superinterface, no field, no
 * {@code <clinit>} and exactly the two constructors of the text's code (local 0 loaded in its short, long or {@code wide} form, no
 * handler); a C of major version 50 is {@code VERIFIER_CHOICE} as D is; and the loader defines D and C from their bytes before any
 * delegation, D first, every other name the platform's or not found.
 *
 * <p>{@link #read} gives, for one {@code getstatic} of a reader class, an {@link Outcome}:
 * <ul>
 *   <li>{@code UNLINKED}: L38.1 does not link it ({@code UNSUPPORTED_INSN:getstatic}; the owner is not analysed, declares no field of the
 *       name and descriptor, or the access of L19 (b) and (c) fails);
 *   <li>{@code REFUSED}: a stage before extraction refuses it with its code ({@code MUTABLE_STATIC}, {@code FLOAT:<descriptor>},
 *       {@code UNSUPPORTED_TYPE:<descriptor>}, {@code CLINIT_SIDE_EFFECT}; since M5-T1-f1, {@code VERIFIER_CHOICE} for a D of major
 *       version 50, L38.4's version refusal);
 *   <li>{@code EXTRACTED}: the batch of D was read: {@link Outcome#reasons} are the walk's reasons for F ({@code NULL_ELEMENTS},
 *       {@code CLINIT_SIDE_EFFECT}, both, or none), and {@link Outcome#record} the record of 2.7 when there are none.
 * </ul>
 * A {@code VirtualMachineError} in extraction is thrown on (a failure of the reading, as of the tool: L38.4), never an outcome.
 *
 * <p>The class file is read twice: by ASM for the names and flags, and raw for what ASM normalizes away (L38.3: {@code wide}, the
 * encoding of {@code ldc}, the pool tag of its operand). Nothing here reads the tool.
 */
public final class Statics5 {
    static final int ELEMENT_BOUND = 1024;   // L38.3, N
    static final long STACK_BYTES = 8L << 20;   // L38.4, 8 MiB

    public enum Kind { UNLINKED, REFUSED, EXTRACTED }

    public static final class Outcome {
        public final Kind kind;
        public final String code, detail;             // REFUSED
        public final List<String> reasons;            // EXTRACTED: the walk's, in V-RSN-2's order of the codes
        public final Map<String, Object> record;      // EXTRACTED without reasons: the record of 2.7
        Outcome(Kind kind, String code, String detail, List<String> reasons, Map<String, Object> record) {
            this.kind = kind; this.code = code; this.detail = detail; this.reasons = reasons; this.record = record;
        }
        static Outcome unlinked() { return new Outcome(Kind.UNLINKED, "UNSUPPORTED_INSN", "getstatic", List.of(), null); }
        static Outcome refused(String code, String detail) { return new Outcome(Kind.REFUSED, code, detail, List.of(), null); }
        /** The rows the read carries, each {@code {code, detail-or-null}}, as section 7 writes them at the instruction. */
        public List<String[]> rows() {
            if (kind != Kind.EXTRACTED) return List.<String[]>of(new String[] {code, detail});
            List<String[]> r = new ArrayList<>();
            for (String c : reasons) r.add(new String[] {c, null});
            return r;
        }
        public String text() {
            if (kind == Kind.EXTRACTED) return reasons.isEmpty() ? "extracted (a constant)" : "extracted, " + String.join(" and ", reasons);
            return kind == Kind.UNLINKED ? "unlinked (UNSUPPORTED_INSN:getstatic)" : code + (detail == null ? "" : ":" + detail);
        }
    }

    /** The codes a static read carries at its instruction (L38.5): the rows this reading judges. */
    public static boolean staticReadRow(Object code, Object detail) {
        if ("UNSUPPORTED_INSN".equals(code)) return "getstatic".equals(detail);
        return "MUTABLE_STATIC".equals(code) || "FLOAT".equals(code) || "UNSUPPORTED_TYPE".equals(code) || "CLINIT_SIDE_EFFECT".equals(code)
                || "VERIFIER_CHOICE".equals(code) || "NULL_ELEMENTS".equals(code);
    }

    private final Map<String, byte[]> classes;                      // the analysed classes, by internal name
    private final Map<String, ClassNode> nodes = new HashMap<>();
    private final Map<String, Raw> raws = new HashMap<>();
    private final Map<String, String> grammar = new HashMap<>();   // holder -> "" (no production), C (the production's class), or null (outside)
    private final Map<String, Map<String, Result>> batches = new HashMap<>();   // holder -> name + "\0" + desc -> the walk's result

    /** The analysed classes of the run (2.6), by internal name: L38.1 looks in these and nowhere else. */
    public Statics5(Map<String, byte[]> classes) { this.classes = classes; }

    private record Result(List<String> reasons, Map<String, Object> record) {}

    public Outcome read(ClassNode reader, FieldInsnNode insn) {
        // L38.1: only the analysed class the reference names, its declared field of that name and descriptor, L19 (b) and (c)
        byte[] bytes = classes.get(insn.owner);
        if (bytes == null) return Outcome.unlinked();
        ClassNode holder = node(insn.owner);
        FieldNode field = null;
        for (FieldNode f : holder.fields) if (f.name.equals(insn.name) && f.desc.equals(insn.desc)) { field = f; break; }
        if (field == null) return Outcome.unlinked();
        boolean samePackage = packageOf(reader.name).equals(packageOf(holder.name));
        if ((holder.access & Opcodes.ACC_PUBLIC) == 0 && !samePackage) return Outcome.unlinked();                       // (b)
        boolean fieldAccess = (field.access & Opcodes.ACC_PUBLIC) != 0
                || ((field.access & Opcodes.ACC_PRIVATE) != 0 ? reader.name.equals(holder.name) : samePackage);        // (c): protected and package need the package; private the class
        if (!fieldAccess) return Outcome.unlinked();
        // L38.2, in its order: static and final; the descriptor; the class clauses; the writer scan
        if ((field.access & Opcodes.ACC_STATIC) == 0 || (field.access & Opcodes.ACC_FINAL) == 0) return Outcome.refused("MUTABLE_STATIC", null);
        if (!type27(field.desc)) {
            String leaf = field.desc.substring(field.desc.lastIndexOf('[') + 1);
            return Outcome.refused(leaf.equals("F") || leaf.equals("D") ? "FLOAT" : "UNSUPPORTED_TYPE", field.desc);
        }
        if ((holder.access & Opcodes.ACC_INTERFACE) != 0 || !"java/lang/Object".equals(holder.superName) || !holder.interfaces.isEmpty())
            return Outcome.refused("CLINIT_SIDE_EFFECT", null);
        Raw raw = raw(insn.owner);
        if (raw.writtenOutsideClinit(field.name, field.desc)) return Outcome.refused("MUTABLE_STATIC", null);
        // L38.5: the names the IR can write (2.7: 2.2's rule for each part of the class and for the field name, no exception for <init>)
        if (!className(holder.name) || !validPart(field.name)) return Outcome.refused("CLINIT_SIDE_EFFECT", null);
        // L38.3: the grammar of every <clinit>, on the raw bytes
        if (!grammar.containsKey(insn.owner)) grammar.put(insn.owner, raw.grammar(holder, this));
        String companion = grammar.get(insn.owner);
        if (companion == null) return Outcome.refused("CLINIT_SIDE_EFFECT", null);
        // L38.4: major version 50 at every minor, in any class of N(D), before defining either: VERIFIER_CHOICE (PLAN 7, M5-T1-f1; M6-T3a: C too)
        if (raw.major == 50 || !companion.isEmpty() && raw(companion).major == 50) return Outcome.refused("VERIFIER_CHOICE", null);
        Map<String, Result> batch = batches.get(insn.owner);
        if (batch == null) { batch = extract(holder, bytes, companion); batches.put(insn.owner, batch); }
        Result r = batch.get(field.name + "\0" + field.desc);
        return new Outcome(Kind.EXTRACTED, null, null, r.reasons(), r.record());
    }

    /** L38.3's clauses on the production's C, from its analysed bytes alone. */
    boolean companionClauses(String cls) {
        if (!classes.containsKey(cls)) return false;   // an analysed class of the run
        ClassNode cn = node(cls);
        if ((cn.access & Opcodes.ACC_FINAL) == 0 || (cn.access & Opcodes.ACC_INTERFACE) != 0 || !"java/lang/Object".equals(cn.superName)
                || !cn.interfaces.isEmpty() || !cn.fields.isEmpty()) return false;
        Raw r = raw(cls);
        int inits = 0;
        boolean plain = false, marker = false;
        for (Raw.RawMethod m : r.methods) {
            if (m.name().equals("<clinit>")) return false;
            if (!m.name().equals("<init>")) continue;
            inits++;
            if (m.desc().equals("()V")) plain = r.ctorCode(m, "java/lang/Object", "()V");
            else if (m.desc().equals("(" + Raw.MARKER + ")V")) marker = r.ctorCode(m, cls, "()V");
        }
        return inits == 2 && plain && marker;
    }

    ClassNode node(String internal) {
        return nodes.computeIfAbsent(internal, n -> { ClassNode cn = new ClassNode(); new ClassReader(classes.get(n)).accept(cn, 0); return cn; });
    }

    Raw raw(String internal) { return raws.computeIfAbsent(internal, n -> new Raw(classes.get(n))); }

    static String packageOf(String internal) { return internal.substring(0, internal.lastIndexOf('/') + 1); }

    /** 2.7: {@code Z B S C I J} or an array of one of them, at most 255 dimensions. */
    public static boolean type27(String d) {
        int i = 0;
        while (i < d.length() && d.charAt(i) == '[') i++;
        return i <= 255 && d.length() == i + 1 && "ZBSCIJ".indexOf(d.charAt(i)) >= 0;
    }

    /** 2.2: a part of a class name or a field name the IR writes. */
    static boolean validPart(String s) {
        if (s.isEmpty()) return false;
        for (int i = 0; i < s.length(); ) {
            int cp = s.codePointAt(i);
            i += Character.charCount(cp);
            if (cp >= 0xD800 && cp <= 0xDFFF) return false;
            if (cp <= 0x20 || cp == 0x7f || ".;[/#()<>\"\\".indexOf(cp) >= 0) return false;
        }
        return true;
    }

    static boolean className(String internal) {
        if (internal.isEmpty()) return false;
        for (String p : internal.split("/", -1)) if (!validPart(p)) return false;
        return true;
    }

    static int compareUtf8(String a, String b) { return Arrays.compareUnsigned(a.getBytes(StandardCharsets.UTF_8), b.getBytes(StandardCharsets.UTF_8)); }

    // ---- L38.4: the batch, read in a loader that holds N(D) alone (D, and the production's C), on a fresh thread ----

    private record Key(String binary, String name, String desc) {}

    /** The fixed batch of D (2.7): every static final field of a type of 2.7, from the parsed bytes, in the order of the keys' UTF-8 bytes. */
    static List<Key> batchKeys(ClassNode holder) {
        List<Key> keys = new ArrayList<>();
        for (FieldNode f : holder.fields)
            if ((f.access & Opcodes.ACC_STATIC) != 0 && (f.access & Opcodes.ACC_FINAL) != 0 && type27(f.desc)) keys.add(new Key(holder.name.replace('/', '.'), f.name, f.desc));
        keys.sort((x, y) -> { int c = compareUtf8(x.binary(), y.binary()); if (c != 0) return c; c = compareUtf8(x.name(), y.name()); return c != 0 ? c : compareUtf8(x.desc(), y.desc()); });
        return keys;
    }

    static final class Alone extends ClassLoader {
        private final Map<String, byte[]> defs;   // N(D), by binary name
        Alone(String binary, byte[] bytes) { this(Map.of(binary, bytes)); }
        Alone(Map<String, byte[]> defs) { super("statics5-holder", ClassLoader.getPlatformClassLoader()); this.defs = Map.copyOf(defs); }
        @Override protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
            byte[] bytes = defs.get(name);
            if (bytes == null) return super.loadClass(name, resolve);   // the platform's, or not found: never a class of the run outside N(D)
            synchronized (getClassLoadingLock(name)) {   // a name of N(D): its own class, before any delegation, defined once
                Class<?> c = findLoadedClass(name);
                if (c == null) c = defineClass(name, bytes, 0, bytes.length);
                if (resolve) resolveClass(c);
                return c;
            }
        }
    }

    static Class<?> classOf(String desc, ClassLoader loader) throws ClassNotFoundException {
        switch (desc) {
            case "Z": return boolean.class; case "B": return byte.class; case "S": return short.class; case "C": return char.class;
            case "I": return int.class; case "J": return long.class;
            default: return Class.forName(desc.replace('/', '.'), false, loader);
        }
    }

    Map<String, Result> extract(ClassNode holder, byte[] bytes, String companion) {
        List<Key> keys = batchKeys(holder);
        String binary = holder.name.replace('/', '.');
        Map<String, byte[]> defs = new HashMap<>(Map.of(binary, bytes));
        if (!companion.isEmpty()) defs.put(companion.replace('/', '.'), classes.get(companion));
        Object[] values = new Object[keys.size()];
        Throwable[] failed = new Throwable[1];
        int guard = 0;
        Thread t = new Thread(null, () -> {
            try {
                ClassLoader loader = new Alone(defs);
                Class<?> c = Class.forName(binary, true, loader);   // D first; C when the JVM first asks for its name
                MethodHandles.Lookup lookup = MethodHandles.privateLookupIn(c, MethodHandles.lookup());
                for (int i = 0; i < keys.size(); i++) values[i] = lookup.findStaticGetter(c, keys.get(i).name(), classOf(keys.get(i).desc(), loader)).invoke();
            } catch (Throwable e) { failed[0] = e; }
        }, "statics5", STACK_BYTES, false);
        t.start();
        try { t.join(); } catch (InterruptedException e) { Thread.currentThread().interrupt(); throw new IllegalStateException("interrupted while " + binary + " was read"); }
        for (Throwable e = failed[0]; e != null && guard < 32; e = e.getCause(), guard++) if (e instanceof VirtualMachineError vm) throw vm;   // the tool's, never a reason
        Map<String, Result> out = new LinkedHashMap<>();
        if (failed[0] != null) {   // define, link, initialize or read failed: the whole batch, including fields already read
            for (Key k : keys) out.put(k.name() + "\0" + k.desc(), new Result(List.of("CLINIT_SIDE_EFFECT"), null));
            return out;
        }
        return walk(keys, values);
    }

    // ---- 2.7 and L38.5: the walk of the batch by identity, the attribution, the records ----

    private static final class Node {
        final Object array; final String desc; final List<Node> children = new ArrayList<>(); int incoming; boolean hasNull;
        Node(Object a) { array = a; desc = a.getClass().descriptorString(); }
    }

    static Map<String, Result> walk(List<Key> keys, Object[] values) {
        IdentityHashMap<Object, Node> seen = new IdentityHashMap<>();
        Deque<Node> todo = new ArrayDeque<>();
        Node[] roots = new Node[keys.size()];
        for (int i = 0; i < keys.size(); i++)
            if (keys.get(i).desc().startsWith("[") && values[i] != null) roots[i] = meet(values[i], seen, todo);
        long elements = 0;
        while (!todo.isEmpty()) {   // the entire batch, key order, children in index order, one identity map; a shared subgraph is not expanded
            Node n = todo.remove();
            int len = Array.getLength(n.array);
            elements += len;
            if (elements > (1L << 24)) throw new IllegalStateException("the walk passed 2^24 elements: the grammar bounds a batch by " + ELEMENT_BOUND);
            if (!n.desc.startsWith("[[")) continue;
            for (int i = 0; i < len; i++) {
                Object child = Array.get(n.array, i);
                if (child == null) n.hasNull = true; else n.children.add(meet(child, seen, todo));
            }
        }
        Map<String, Result> out = new LinkedHashMap<>();
        for (int i = 0; i < keys.size(); i++) {
            Key k = keys.get(i);
            Object v = values[i];
            String id = k.name() + "\0" + k.desc();
            if (v == null) { out.put(id, new Result(List.of("NULL_ELEMENTS"), null)); continue; }
            if (!k.desc().startsWith("[")) {
                Map<String, Object> rec = new LinkedHashMap<>();
                rec.put("class", k.binary()); rec.put("name", k.name()); rec.put("type", k.desc()); rec.put("value", scalar(v));
                out.put(id, new Result(List.of(), rec));
                continue;
            }
            boolean shared = false, nulls = false;
            Set<Node> reach = new HashSet<>();
            Deque<Node> q = new ArrayDeque<>(); q.add(roots[i]);
            while (!q.isEmpty()) {
                Node n = q.remove();
                if (!reach.add(n)) continue;
                shared |= n.incoming > 1; nulls |= n.hasNull;
                q.addAll(n.children);
            }
            List<String> reasons = new ArrayList<>();
            if (shared) reasons.add("CLINIT_SIDE_EFFECT");
            if (nulls) reasons.add("NULL_ELEMENTS");
            out.put(id, new Result(List.copyOf(reasons), reasons.isEmpty() ? render(k, roots[i]) : null));
        }
        return out;
    }

    static Node meet(Object array, IdentityHashMap<Object, Node> seen, Deque<Node> todo) {
        Node n = seen.get(array);
        if (n == null) { n = new Node(array); seen.put(array, n); todo.add(n); }
        n.incoming++;
        return n;
    }

    /** 2.7: the ids in postorder, elements in index order from the root; the root last. */
    static Map<String, Object> render(Key k, Node root) {
        List<Map<String, Object>> arrays = new ArrayList<>();
        Map<Node, Integer> ids = new IdentityHashMap<>();
        Deque<Object[]> visits = new ArrayDeque<>();
        visits.push(new Object[] {root, Boolean.FALSE});
        while (!visits.isEmpty()) {
            Object[] v = visits.pop();
            Node n = (Node) v[0];
            if (!(Boolean) v[1]) {
                visits.push(new Object[] {n, Boolean.TRUE});
                for (int i = n.children.size() - 1; i >= 0; i--) visits.push(new Object[] {n.children.get(i), Boolean.FALSE});
                continue;
            }
            List<Object> elements = new ArrayList<>();
            if (n.desc.startsWith("[[")) for (Node c : n.children) elements.add((long) ids.get(c));
            else for (int i = 0; i < Array.getLength(n.array); i++) elements.add(scalar(Array.get(n.array, i)));
            Map<String, Object> a = new LinkedHashMap<>();
            a.put("id", (long) arrays.size()); a.put("type", n.desc); a.put("elements", elements);
            ids.put(n, arrays.size());
            arrays.add(a);
        }
        Map<String, Object> rec = new LinkedHashMap<>();
        rec.put("class", k.binary()); rec.put("name", k.name()); rec.put("type", k.desc()); rec.put("root", (long) ids.get(root)); rec.put("arrays", arrays);
        return rec;
    }

    static String scalar(Object v) {
        if (v instanceof Boolean b) return b ? "1" : "0";
        if (v instanceof Character c) return Integer.toString(c);
        return v.toString();   // Byte, Short, Integer, Long: the canonical decimal
    }

    // ---- the raw class file: the pool tags, the methods' code, the writer scan and the grammar of L38.3 ----

    static final class Raw {
        final byte[] b;
        final int major;
        final int[] cpOff;      // the offset of each pool entry's body (after the tag), 0 for an unused slot
        final byte[] cpTag;
        final String thisName;
        final List<RawMethod> methods = new ArrayList<>();

        record RawMethod(String name, String desc, byte[] code, int handlers) {}

        Raw(byte[] b) {
            this.b = b;
            int p = 4; p += 2;   // magic, minor
            major = u2(p); p += 2;
            int n = u2(p); p += 2;
            cpOff = new int[n]; cpTag = new byte[n];
            for (int i = 1; i < n; i++) {
                int tag = b[p] & 0xff; cpTag[i] = (byte) tag; cpOff[i] = p + 1;
                switch (tag) {
                    case 1 -> p += 3 + u2(p + 1);
                    case 3, 4, 9, 10, 11, 12, 17, 18 -> p += 5;
                    case 5, 6 -> { p += 9; i++; }
                    case 7, 8, 16, 19, 20 -> p += 3;
                    case 15 -> p += 4;
                    default -> throw new IllegalStateException("constant pool tag " + tag);
                }
            }
            p += 2;   // access
            thisName = classAt(u2(p)); p += 2;
            p += 2;   // super
            p += 2 + 2 * u2(p);   // interfaces
            int fields = u2(p); p += 2;
            for (int i = 0; i < fields; i++) { p += 6; p = skipAttributes(p); }
            int ms = u2(p); p += 2;
            for (int i = 0; i < ms; i++) {
                String name = utf8(u2(p + 2)), desc = utf8(u2(p + 4));
                p += 6;
                int attrs = u2(p); p += 2;
                byte[] code = null; int handlers = 0;
                for (int j = 0; j < attrs; j++) {
                    String an = utf8(u2(p)); int len = u4(p + 2); int body = p + 6;
                    if (an.equals("Code")) {
                        int codeLen = u4(body + 4);
                        code = Arrays.copyOfRange(b, body + 8, body + 8 + codeLen);
                        handlers = u2(body + 8 + codeLen);
                    }
                    p = body + len;
                }
                methods.add(new RawMethod(name, desc, code, handlers));
            }
        }

        int skipAttributes(int p) { int n = u2(p); p += 2; for (int i = 0; i < n; i++) p += 6 + u4(p + 2); return p; }
        int u2(int p) { return ((b[p] & 0xff) << 8) | (b[p + 1] & 0xff); }
        int u4(int p) { return ((b[p] & 0xff) << 24) | ((b[p + 1] & 0xff) << 16) | ((b[p + 2] & 0xff) << 8) | (b[p + 3] & 0xff); }
        String utf8(int i) {
            try { return new DataInputStream(new ByteArrayInputStream(b, cpOff[i], 2 + u2(cpOff[i]))).readUTF(); }
            catch (IOException e) { throw new IllegalStateException(e); }
        }
        String classAt(int i) { return utf8(u2(cpOff[i])); }
        /** A Fieldref: {class, name, descriptor}. */
        String[] fieldRef(int i) { int nt = u2(cpOff[i] + 2); return new String[] {classAt(u2(cpOff[i])), utf8(u2(cpOff[nt])), utf8(u2(cpOff[nt] + 2))}; }

        /** L38.2: a {@code putstatic} of F's name and descriptor, whatever owner it names, in a method of D not named {@code <clinit>}, reachable or not. */
        boolean writtenOutsideClinit(String name, String desc) {
            for (RawMethod m : methods) {
                if (m.name().equals("<clinit>") || m.code() == null) continue;
                for (int[] in : walk(m.code())) {
                    if (in[1] == 0xb3) { String[] f = fieldRef(u2c(m.code(), in[0] + 1)); if (f[1].equals(name) && f[2].equals(desc)) return true; }
                }
            }
            return false;
        }

        static int u2c(byte[] c, int p) { return ((c[p] & 0xff) << 8) | (c[p + 1] & 0xff); }
        static int s2c(byte[] c, int p) { return (short) u2c(c, p); }
        static int s4c(byte[] c, int p) { return ((c[p] & 0xff) << 24) | ((c[p + 1] & 0xff) << 16) | ((c[p + 2] & 0xff) << 8) | (c[p + 3] & 0xff); }

        /** The instructions of a code array: {offset, opcode, wide (1 or 0)}; a {@code wide} and its instruction are one entry. */
        static List<int[]> walk(byte[] c) {
            List<int[]> out = new ArrayList<>();
            int pc = 0;
            while (pc < c.length) {
                int op = c[pc] & 0xff, size, wide = 0;
                if (op == 0xc4) { wide = 1; int inner = c[pc + 1] & 0xff; size = inner == 0x84 ? 6 : 4; out.add(new int[] {pc, inner, 1}); pc += size; continue; }
                switch (op) {
                    case 0x10, 0x12, 0x15, 0x16, 0x17, 0x18, 0x19, 0x36, 0x37, 0x38, 0x39, 0x3a, 0xa9, 0xbc -> size = 2;
                    case 0x11, 0x13, 0x14, 0x84, 0xb2, 0xb3, 0xb4, 0xb5, 0xb6, 0xb7, 0xb8, 0xbb, 0xbd, 0xc0, 0xc1, 0xc6, 0xc7 -> size = 3;
                    case 0xc5 -> size = 4;
                    case 0xb9, 0xba, 0xc8, 0xc9 -> size = 5;
                    case 0xaa -> { int q = pc + 1; q += (4 - q % 4) % 4; int low = s4c(c, q + 4), high = s4c(c, q + 8); size = q + 12 + 4 * (high - low + 1) - pc; }
                    case 0xab -> { int q = pc + 1; q += (4 - q % 4) % 4; int pairs = s4c(c, q + 4); size = q + 8 + 8 * pairs - pc; }
                    default -> size = (op >= 0x99 && op <= 0xa8) ? 3 : 1;
                }
                out.add(new int[] {pc, op, wide});
                pc += size;
            }
            return out;
        }

        /** The targets of a branch or switch at {@code pc}, as code offsets; empty for another instruction. */
        static List<Integer> targets(byte[] c, int pc, int op) {
            List<Integer> t = new ArrayList<>();
            if ((op >= 0x99 && op <= 0xa8) || op == 0xc6 || op == 0xc7) t.add(pc + s2c(c, pc + 1));
            else if (op == 0xc8 || op == 0xc9) t.add(pc + s4c(c, pc + 1));
            else if (op == 0xaa) { int q = pc + 1; q += (4 - q % 4) % 4; t.add(pc + s4c(c, q)); int low = s4c(c, q + 4), high = s4c(c, q + 8); for (int i = 0; i <= high - low; i++) t.add(pc + s4c(c, q + 12 + 4 * i)); }
            else if (op == 0xab) { int q = pc + 1; q += (4 - q % 4) % 4; t.add(pc + s4c(c, q)); int pairs = s4c(c, q + 4); for (int i = 0; i < pairs; i++) t.add(pc + s4c(c, q + 8 + 8 * i + 4)); }
            return t;
        }

        /**
         * L38.3: every method named {@code <clinit>}, whatever its descriptor, flags or version, has code, no handler, forward branches, and
         * only the closed list, but for at most one companion production among them all. The production's C ("" when there is none), or
         * null when an initializer is outside the grammar.
         */
        String grammar(ClassNode holder, Statics5 world) {
            String companion = "";
            for (RawMethod m : methods) {
                if (!m.name().equals("<clinit>")) continue;
                byte[] c = m.code();
                if (c == null || c.length == 0 || m.handlers() != 0) return null;
                List<int[]> insns = walk(c);
                Set<Integer> starts = new HashSet<>(), targets = new HashSet<>();
                for (int[] in : insns) starts.add(in[0]);
                for (int[] in : insns) for (int t : targets(c, in[0], in[1])) { if (t <= in[0] || !starts.contains(t)) return null; targets.add(t); }
                Set<Integer> production = new HashSet<>();   // the indices of the companion production's five instructions
                for (int i = 0; i + 4 < insns.size(); i++) {
                    String cls = production(c, insns, i, holder);
                    if (cls == null) continue;   // any other `new` is outside the list, below
                    if (!companion.isEmpty()) return null;   // a second occurrence, in this or another initializer
                    for (int j = i + 1; j <= i + 4; j++) if (targets.contains(insns.get(j)[0])) return null;
                    if (!world.companionClauses(cls)) return null;
                    companion = cls;
                    for (int j = i; j <= i + 4; j++) production.add(j);
                }
                BigInteger total = BigInteger.ZERO;
                for (int i = 0; i < insns.size(); i++) {
                    if (production.contains(i)) continue;
                    int[] in = insns.get(i);
                    if (in[2] == 1 || !allowed(c, in[0], in[1], holder)) return null;
                    int k = switch (in[1]) { case 0xbc, 0xbd -> 1; case 0xc5 -> c[in[0] + 3] & 0xff; default -> 0; };
                    if (k == 0) continue;
                    if (i < k || targets.contains(in[0])) return null;
                    BigInteger product = BigInteger.ONE;
                    for (int j = i - k; j < i; j++) {
                        int[] push = insns.get(j);
                        Integer count = intPush(c, push[0], push[1]);
                        if (count == null || count < 0 || (j != i - k && targets.contains(push[0]))) return null;
                        product = product.multiply(BigInteger.valueOf(count));
                        total = total.add(product);
                    }
                    if (total.compareTo(BigInteger.valueOf(ELEMENT_BOUND)) > 0) return null;
                }
            }
            return companion;
        }

        static final String MARKER = "Lkotlin/jvm/internal/DefaultConstructorMarker;";

        /**
         * L38.3's production at instruction {@code i}, read raw: {@code new C; dup; aconst_null; invokespecial C.<init>(Marker)V (a
         * Methodref); putstatic D.f:LC;} with C other than D and f a field D declares static and final of descriptor {@code LC;}. C's
         * internal name, or null when the five instructions are not that.
         */
        String production(byte[] c, List<int[]> insns, int i, ClassNode holder) {
            int[] nw = insns.get(i), dup = insns.get(i + 1), nul = insns.get(i + 2), inv = insns.get(i + 3), put = insns.get(i + 4);
            if (nw[1] != 0xbb || dup[1] != 0x59 || nul[1] != 0x01 || inv[1] != 0xb7 || put[1] != 0xb3) return null;
            if (nw[2] + dup[2] + nul[2] + inv[2] + put[2] != 0) return null;
            int ci = u2c(c, nw[0] + 1);
            if (cpTag[ci] != 7) return null;
            String cls = classAt(ci);
            if (cls.equals(holder.name) || cls.startsWith("[")) return null;
            int mi = u2c(c, inv[0] + 1);
            if (cpTag[mi] != 10) return null;
            String[] ref = fieldRef(mi);   // a Methodref has the same layout: class, then name and type
            if (!ref[0].equals(cls) || !ref[1].equals("<init>") || !ref[2].equals("(" + MARKER + ")V")) return null;
            int fi = u2c(c, put[0] + 1);
            if (cpTag[fi] != 9) return null;
            String[] f = fieldRef(fi);
            String desc = "L" + cls + ";";
            if (!f[0].equals(holder.name) || !f[2].equals(desc)) return null;
            for (FieldNode fn : holder.fields)
                if (fn.name.equals(f[1]) && fn.desc.equals(desc))
                    return (fn.access & Opcodes.ACC_STATIC) != 0 && (fn.access & Opcodes.ACC_FINAL) != 0 ? cls : null;
            return null;
        }

        /** The code is exactly {@code <load of local 0>; invokespecial owner.<init>desc (a Methodref); return}, with no handler. */
        boolean ctorCode(RawMethod m, String owner, String desc) {
            byte[] c = m.code();
            if (c == null || m.handlers() != 0) return false;
            List<int[]> in = walk(c);
            if (in.size() != 3) return false;
            int[] ld = in.get(0), inv = in.get(1), ret = in.get(2);
            boolean load0 = ld[1] == 0x2a && ld[2] == 0 || ld[1] == 0x19 && (ld[2] == 0 ? (c[ld[0] + 1] & 0xff) == 0 : u2c(c, ld[0] + 2) == 0);
            if (!load0 || inv[1] != 0xb7 || inv[2] != 0 || ret[1] != 0xb1 || ret[2] != 0) return false;
            int mi = u2c(c, inv[0] + 1);
            if (cpTag[mi] != 10) return false;
            String[] ref = fieldRef(mi);
            return ref[0].equals(owner) && ref[1].equals("<init>") && ref[2].equals(desc);
        }

        /** The integer forms of the list: {@code iconst_*}, {@code bipush}, {@code sipush}, {@code ldc}/{@code ldc_w} of a {@code CONSTANT_Integer}. */
        Integer intPush(byte[] c, int pc, int op) {
            if (op >= 0x02 && op <= 0x08) return op - 0x03;
            if (op == 0x10) return (int) c[pc + 1];
            if (op == 0x11) return s2c(c, pc + 1);
            if (op == 0x12 || op == 0x13) { int i = op == 0x12 ? c[pc + 1] & 0xff : u2c(c, pc + 1); return cpTag[i] == 3 ? u4(cpOff[i]) : null; }
            return null;
        }

        boolean allowed(byte[] c, int pc, int op, ClassNode holder) {
            if (op >= 0x02 && op <= 0x0a) return true;                       // iconst_m1..iconst_5, lconst_0, lconst_1
            if (op == 0x10 || op == 0x11) return true;                       // bipush, sipush
            if (op == 0x12 || op == 0x13) { int i = op == 0x12 ? c[pc + 1] & 0xff : u2c(c, pc + 1); return cpTag[i] == 3; }   // ldc, ldc_w of CONSTANT_Integer
            if (op == 0x14) return cpTag[u2c(c, pc + 1)] == 5;              // ldc2_w of CONSTANT_Long
            if (op == 0x15 || op == 0x16 || op == 0x19 || op == 0x36 || op == 0x37 || op == 0x3a) return true;   // iload lload aload istore lstore astore
            if ((op >= 0x1a && op <= 0x21) || (op >= 0x2a && op <= 0x2d) || (op >= 0x3b && op <= 0x42) || (op >= 0x4b && op <= 0x4e)) return true;   // their short forms
            if (op == 0x84) return true;                                     // iinc (a wide one failed above)
            if (op >= 0x57 && op <= 0x5f) return true;                       // pop .. swap
            if (op == 0x60 || op == 0x61 || op == 0x64 || op == 0x65 || op == 0x68 || op == 0x69 || op == 0x6c || op == 0x6d || op == 0x70 || op == 0x71
                    || op == 0x74 || op == 0x75 || (op >= 0x78 && op <= 0x83)) return true;   // the int and long arithmetic, bitwise and shift rows
            if (op == 0x94 || op == 0x85 || op == 0x88 || op == 0x91 || op == 0x92 || op == 0x93) return true;   // lcmp i2l l2i i2b i2c i2s
            if ((op >= 0x99 && op <= 0xa7) || op == 0xaa || op == 0xab || op == 0xc6 || op == 0xc7 || op == 0xc8) return true;   // if*, goto, goto_w, the switches
            if (op == 0x2e || op == 0x2f || (op >= 0x32 && op <= 0x35) || op == 0x4f || op == 0x50 || (op >= 0x53 && op <= 0x56) || op == 0xbe) return true;   // the loads, stores, arraylength
            if (op == 0xbc) { int t = c[pc + 1] & 0xff; return t == 4 || t == 5 || t == 8 || t == 9 || t == 10 || t == 11; }   // newarray of Z C B S I J
            if (op == 0xbd) { String d = classAt(u2c(c, pc + 1)); return d.startsWith("[") && type27(d) && d.length() < 256; }   // anewarray of an array type of 2.7 (the result within 255)
            if (op == 0xc5) { String d = classAt(u2c(c, pc + 1)); int dims = c[pc + 3] & 0xff; return d.startsWith("[") && type27(d) && dims >= 1 && dims <= d.lastIndexOf('[') + 1; }
            if (op == 0xb2 || op == 0xb3) {   // getstatic, putstatic of a field D declares static final of a type of 2.7, the reference naming D
                String[] f = fieldRef(u2c(c, pc + 1));
                if (!f[0].equals(holder.name)) return false;
                for (FieldNode fn : holder.fields)
                    if (fn.name.equals(f[1]) && fn.desc.equals(f[2])) return (fn.access & Opcodes.ACC_STATIC) != 0 && (fn.access & Opcodes.ACC_FINAL) != 0 && type27(fn.desc);
                return false;
            }
            return op == 0xb1;   // return; everything else is outside (nop, wide, calls, new, athrow, aconst_null, monitors, casts, instanceof, floats, other ldc)
        }
    }
}
