import achates.ir.Ir;
import achates.ir.IrWriter;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import achates.structure.Structurer;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.function.Consumer;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * M5-T1d round 1: the product's lifter on static reads (docs/ir-spec.md L38.1 to L38.5, 2.7, 3.1, section 7) against two other judges.
 *
 * <p>For every case (a set of class files and reader methods) the product's whole run ({@code Lifter.liftDocument} with the product's
 * structurer, as {@code achates extract} calls it) must
 * <ol>
 *   <li>give a document: the run stops only for L38.4's tool failures, and none of these cases has one;
 *   <li>at each {@code getstatic} of a reader, carry exactly the rows that review/M1-S1's {@code Statics5} (the reviewer's second reading of
 *       L38, written from the text) gives the read, and no other row; lift the reader exactly when every read is extracted with no reason;
 *   <li>record, for each extracted read of a lifted reader, the record {@code Statics5} renders (2.7), byte for byte as JSON, and no record
 *       that no lifted reader reads;
 *   <li>agree with the JVM: the reader, run on a fresh loader that holds the case's classes, returns the value the record gives along the
 *       reader's path (an index outside the record is an {@code ArrayIndexOutOfBoundsException}).
 * </ol>
 * Families: {@code dbg} (debug tables and Code attributes of an initializer that the grammar reads), {@code narrow} (Z B S C at and past
 * their ranges, from ConstantValue, putstatic and the array stores), {@code edge} (D1's access and reference, D2's order and writer scan,
 * the names, the version, sharing and nulls, lifted reads in loops, switches and outlines), {@code rand} (seeded holders from the closed
 * grammar with mutations outside it), and from round 2 {@code enc} and {@code meta} (tools/Enc1d.java: raw encodings and Code metadata of
 * an initializer). Usage: {@code Review1d <out-dir> [--rand N] [--seed S]}; writes {@code outcomes.txt} (one line a
 * fixed case, pinned by run.sh) and prints {@code ok}/{@code FAIL} lines.
 */
public final class Review1d implements Opcodes {
    static final ObjectMapper JSON = new ObjectMapper();
    static int oks, fails;
    static final List<String> outcomes = new ArrayList<>();
    static final Map<String, Integer> randKinds = new TreeMap<>();

    record Read(String owner, String name, String desc, int[] path, boolean length) {}
    record Reader(String cls, String name, String desc, List<Read> reads) {
        String id() { return cls.replace('/', '.') + "#" + name + desc; }
    }

    static final class Case {
        final String name;
        final Map<String, byte[]> classes = new LinkedHashMap<>();   // internal name -> bytes
        final List<Reader> readers = new ArrayList<>();
        final Map<String, List<Consumer<MethodVisitor>>> custom = new LinkedHashMap<>();   // reader id -> body (instead of the reads' code)
        boolean pin = true;
        boolean closure;
        List<String> entries;   // null: every reader is an entry
        final Map<String, String> extra = new LinkedHashMap<>();   // reader id -> the code of the one other row its record must carry
        Case(String name) { this.name = name; }
        Case put(String internal, byte[] b) { classes.put(internal, b); return this; }
    }

    // ---------------------------------------------------------------- holders and readers

    /** A holder written by ASM. Version 49 has no frames; from 50 a holder with a branch gets ASM's frames (no dead code there). */
    static final class H {
        final String name;
        int version = V1_5;
        int access = ACC_PUBLIC | ACC_SUPER;
        String sup = "java/lang/Object";
        String[] itfs;
        boolean frames;
        final List<Object[]> fields = new ArrayList<>();
        final List<Consumer<ClassWriter>> methods = new ArrayList<>();
        H(String name) { this.name = name; }
        H field(int acc, String n, String d, Object cv) { fields.add(new Object[] {acc, n, d, cv}); return this; }
        H clinit(Consumer<MethodVisitor> body) { return method(ACC_STATIC, "<clinit>", "()V", body); }
        H method(int acc, String n, String d, Consumer<MethodVisitor> body) {
            methods.add(cw -> {
                MethodVisitor m = cw.visitMethod(acc, n, d, null, null);
                if (body != null) {
                    m.visitCode();
                    body.accept(m);
                    m.visitMaxs(0, 0);
                }
                m.visitEnd();
            });
            return this;
        }
        byte[] bytes() {
            ClassWriter cw = new ClassWriter(frames ? ClassWriter.COMPUTE_FRAMES : ClassWriter.COMPUTE_MAXS) {
                @Override protected String getCommonSuperClass(String a, String b) { return "java/lang/Object"; }
            };
            cw.visit(version, access, name, null, sup, itfs);
            for (Object[] f : fields) cw.visitField((Integer) f[0], (String) f[1], (String) f[2], null, f[3]).visitEnd();
            for (Consumer<ClassWriter> m : methods) m.accept(cw);
            cw.visitEnd();
            return cw.toByteArray();
        }
    }

    static final int PSF = ACC_PUBLIC | ACC_STATIC | ACC_FINAL;

    /** The reader class: one public static method a reader, each reading its fields along its paths (a sum for several int reads). */
    static byte[] readers(String cls, List<Reader> rs, Map<String, List<Consumer<MethodVisitor>>> custom) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(V1_5, ACC_PUBLIC | ACC_SUPER, cls, null, "java/lang/Object", null);
        for (Reader r : rs) {
            if (!r.cls().equals(cls)) continue;
            MethodVisitor m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, r.name(), r.desc(), null, null);
            m.visitCode();
            List<Consumer<MethodVisitor>> body = custom.get(r.id());
            if (body != null) {
                for (Consumer<MethodVisitor> b : body) b.accept(m);
            } else {
                boolean first = true;
                for (Read rd : r.reads()) {
                    m.visitFieldInsn(GETSTATIC, rd.owner(), rd.name(), rd.desc());
                    String t = rd.desc();
                    for (int i : rd.path()) {
                        push(m, i);
                        t = t.substring(1);
                        m.visitInsn(load(t));
                    }
                    if (rd.length()) { m.visitInsn(ARRAYLENGTH); t = "I"; }
                    if (!first) m.visitInsn(t.equals("J") ? LADD : IADD);
                    first = false;
                }
                m.visitInsn(r.desc().endsWith("J") ? LRETURN : IRETURN);
            }
            m.visitMaxs(0, 0);
            m.visitEnd();
        }
        cw.visitEnd();
        return cw.toByteArray();
    }

    static int load(String t) {
        return switch (t.charAt(0)) {
            case '[' -> AALOAD;
            case 'J' -> LALOAD;
            case 'Z', 'B' -> BALOAD;
            case 'C' -> CALOAD;
            case 'S' -> SALOAD;
            default -> IALOAD;
        };
    }

    static int store(String t) {
        return switch (t.charAt(0)) {
            case '[' -> AASTORE;
            case 'J' -> LASTORE;
            case 'Z', 'B' -> BASTORE;
            case 'C' -> CASTORE;
            case 'S' -> SASTORE;
            default -> IASTORE;
        };
    }

    static void push(MethodVisitor m, int v) {
        if (v >= -1 && v <= 5) m.visitInsn(ICONST_0 + v);
        else if (v >= -128 && v <= 127) m.visitIntInsn(BIPUSH, v);
        else if (v >= -32768 && v <= 32767) m.visitIntInsn(SIPUSH, v);
        else m.visitLdcInsn(v);
    }

    static void pushLong(MethodVisitor m, long v) {
        if (v == 0 || v == 1) m.visitInsn(LCONST_0 + (int) v);
        else m.visitLdcInsn(v);
    }

    static Read read(String owner, String name, String desc, int... path) { return new Read(owner, name, desc, path, false); }
    static Read length(String owner, String name, String desc, int... path) { return new Read(owner, name, desc, path, true); }

    static String retDesc(Read r) {
        if (r.length()) return "()I";
        String t = r.desc().substring(r.path().length);
        return t.equals("J") ? "()J" : "()I";
    }

    /** One reader a read, named r0, r1, ... in class {@code cls}. */
    static void oneEach(Case c, String cls, Read... reads) {
        for (Read r : reads) c.readers.add(new Reader(cls, "r" + c.readers.size(), retDesc(r), List.of(r)));
    }

    static void finish(Case c) {
        TreeSet<String> classes = new TreeSet<>();
        for (Reader r : c.readers) classes.add(r.cls());
        for (String cls : classes) if (!c.classes.containsKey(cls)) c.classes.put(cls, readers(cls, c.readers, c.custom));
    }

    // ---------------------------------------------------------------- the judges

    /** {@code --env docs}: the product's documents only, in case order (no second reading, no JVM run). */
    static List<String> collected;

    static void judge(Case c) {
        finish(c);
        Map<String, byte[]> binary = new LinkedHashMap<>();
        c.classes.forEach((k, v) -> binary.put(k.replace('/', '.'), v));
        List<String> ids = c.entries != null ? c.entries : c.readers.stream().map(Reader::id).toList();
        if (collected != null) {
            try {
                collected.add(c.name + "\n" + IrWriter.text(Lifter.liftDocument(ClassPath.ofClasses(binary), ids, Ir.Compiler.assembler, c.closure, Structurer::structure)));
            } catch (Exception e) {
                collected.add(c.name + "\nstopped: " + e.getClass().getSimpleName() + ": " + e.getMessage());
            }
            return;
        }
        // 1. the product's run
        JsonNode doc = null;
        String stop = null;
        try {
            Ir.Document d = Lifter.liftDocument(ClassPath.ofClasses(binary), ids, Ir.Compiler.assembler, c.closure, Structurer::structure);
            doc = JSON.readTree(IrWriter.text(d));
        } catch (Exception e) {
            stop = e.getClass().getSimpleName() + ": " + e.getMessage();
        }
        // 2. the second reading
        Statics5 s5 = new Statics5(c.classes);
        List<String> problems = new ArrayList<>();
        List<String> shape = new ArrayList<>();
        TreeSet<String> wantKeys = new TreeSet<>();
        Map<String, JsonNode> productConstants = new LinkedHashMap<>();
        if (doc != null && doc.has("constants")) for (JsonNode k : doc.get("constants")) productConstants.put(key(k.get("class").asText(), k.get("name").asText(), k.get("type").asText()), k);
        for (Reader r : c.readers) {
            ClassNode rn = node(c.classes.get(r.cls()));
            MethodNode mn = rn.methods.stream().filter(m -> m.name.equals(r.name()) && m.desc.equals(r.desc())).findFirst().orElseThrow();
            List<Integer> offsets = getstaticOffsets(c.classes.get(r.cls()), r.name(), r.desc());
            TreeSet<String> want = new TreeSet<>();
            boolean liftable = true;
            List<Statics5.Outcome> outs = new ArrayList<>();
            int k = 0;
            for (AbstractInsnNode n : mn.instructions) {
                if (n.getOpcode() != GETSTATIC) continue;
                Statics5.Outcome o = s5.read(rn, (FieldInsnNode) n);   // a VirtualMachineError is thrown on (L38.4: the tool's)
                outs.add(o);
                int at = offsets.get(k++);
                for (String[] row : o.rows()) want.add(at + " " + row[0] + (row[1] == null ? "" : ":" + row[1]));
                if (o.kind != Statics5.Kind.EXTRACTED || !o.reasons.isEmpty()) liftable = false;
            }
            shape.add(r.name() + "=" + String.join("+", outs.stream().map(Statics5.Outcome::text).toList()));
            if (doc == null) continue;
            JsonNode m = method(doc, r.id());
            if (m == null) { problems.add(r.id() + ": no record in the document"); continue; }
            String extra = c.extra.get(r.id());
            if (m.has("refused")) {
                TreeSet<String> got = new TreeSet<>();
                for (JsonNode x : m.get("refused")) {
                    String row = (x.has("at") ? x.get("at").asInt() : -1) + " " + x.get("code").asText() + (x.has("detail") ? ":" + x.get("detail").asText() : "");
                    if (extra != null && x.get("code").asText().equals(extra) && !want.contains(row)) { extra = "seen"; continue; }
                    got.add(row);
                }
                if (extra != null && !extra.equals("seen")) problems.add(r.id() + ": no row " + extra + " beside the reads' rows " + got);
                else if (extra != null && !got.equals(want)) problems.add(r.id() + ": rows " + got + " beside " + c.extra.get(r.id()) + ", the reading gives " + want);
                else if (extra != null) { }
                else if (liftable) problems.add(r.id() + ": refused " + got + ", the reading lifts it (every read extracted with no reason)");
                else if (!got.equals(want)) problems.add(r.id() + ": rows " + got + ", the reading gives " + want);
            } else {
                if (extra != null) { problems.add(r.id() + ": lifted, the record must carry " + extra); continue; }
                if (!liftable) { problems.add(r.id() + ": lifted, the reading gives " + want); continue; }
                int i = 0;
                for (AbstractInsnNode n : mn.instructions) {
                    if (n.getOpcode() != GETSTATIC) continue;
                    FieldInsnNode f = (FieldInsnNode) n;
                    Statics5.Outcome o = outs.get(i++);
                    String key = key(f.owner.replace('/', '.'), f.name, f.desc);
                    wantKeys.add(key);
                    JsonNode p = productConstants.get(key);
                    String expect = canonical(JSON.valueToTree(o.record));
                    if (p == null) problems.add(r.id() + ": no record for " + key);
                    else if (!canonical(p).equals(expect)) problems.add(r.id() + ": record " + canonical(p) + ", the reading renders " + expect);
                }
                // 4. the JVM along the reader's paths
                if (c.custom.get(r.id()) == null) {
                    String jvm = jvm(c, r);
                    String fromRecord = fromRecord(r, productConstants);
                    if (!jvm.equals(fromRecord)) problems.add(r.id() + ": the JVM returns " + jvm + ", the record gives " + fromRecord);
                } else {
                    String jvm = jvm(c, r);
                    String expect = customExpect.get(c.name + " " + r.name());
                    if (expect != null && !jvm.equals(expect)) problems.add(r.id() + ": the JVM returns " + jvm + ", the record's computation gives " + expect);
                }
            }
        }
        if (doc != null && !productConstants.keySet().equals(wantKeys)) problems.add("constants " + productConstants.keySet() + ", the lifted readers read " + wantKeys);
        if (stop != null) problems.add("the run stopped: " + stop);
        String line = c.name + ": " + String.join(", ", shape);
        if (c.pin) outcomes.add(line);
        else randKinds.merge(kindOf(shape), 1, Integer::sum);
        if (problems.isEmpty()) { oks++; System.out.println("ok   " + line); }
        else { fails++; System.out.println("FAIL " + line); for (String p : problems) System.out.println("       " + p); }
    }

    static String kindOf(List<String> shape) {
        StringBuilder b = new StringBuilder();
        for (String s : shape) {
            String t = s.substring(s.indexOf('=') + 1);
            b.append(t.startsWith("extracted (a constant)") ? "E" : t.startsWith("extracted") ? "e" : t.startsWith("unlinked") ? "U" : "R");
        }
        return b.toString().chars().sorted().collect(StringBuilder::new, StringBuilder::appendCodePoint, StringBuilder::append).toString();
    }

    static final Map<String, String> customExpect = new LinkedHashMap<>();

    static String key(String cls, String name, String type) { return cls + " " + name + " " + type; }

    static String canonical(JsonNode n) {
        try {
            return JSON.writeValueAsString(JSON.readTree(JSON.writeValueAsString(n)));
        } catch (IOException e) {
            throw new IllegalStateException(e);
        }
    }

    static JsonNode method(JsonNode doc, String id) {
        for (JsonNode m : doc.get("methods")) if (m.get("id").asText().equals(id)) return m;
        return null;
    }

    static ClassNode node(byte[] b) {
        ClassNode cn = new ClassNode();
        new ClassReader(b).accept(cn, 0);
        return cn;
    }

    static List<Integer> getstaticOffsets(byte[] cls, String name, String desc) {
        Statics5.Raw raw = new Statics5.Raw(cls);
        for (Statics5.Raw.RawMethod m : raw.methods)
            if (m.name().equals(name) && m.desc().equals(desc)) {
                List<Integer> out = new ArrayList<>();
                for (int[] in : Statics5.Raw.walk(m.code())) if (in[1] == 0xb2) out.add(in[0]);
                return out;
            }
        throw new IllegalStateException("no method " + name + desc);
    }

    /** The reader run on the JVM, on a fresh loader that holds the case's classes (parent: the platform loader). */
    static String jvm(Case c, Reader r) {
        ClassLoader l = new ClassLoader("review1d-case", ClassLoader.getPlatformClassLoader()) {
            @Override protected Class<?> findClass(String n) throws ClassNotFoundException {
                byte[] b = c.classes.get(n.replace('.', '/'));
                if (b == null) throw new ClassNotFoundException(n);
                return defineClass(n, b, 0, b.length);
            }
        };
        try {
            Method m = Class.forName(r.cls().replace('/', '.'), true, l).getDeclaredMethod(r.name());
            return String.valueOf(m.invoke(null));
        } catch (InvocationTargetException e) {
            return e.getCause().getClass().getSimpleName();
        } catch (ReflectiveOperationException e) {
            return "reflection " + e;
        }
    }

    /** What the product's records give along the reader's paths: a sum of the reads, as the reader computes it. */
    static String fromRecord(Reader r, Map<String, JsonNode> constants) {
        long sum = 0;
        boolean isLong = r.desc().endsWith("J");
        for (Read rd : r.reads()) {
            JsonNode rec = constants.get(key(rd.owner().replace('/', '.'), rd.name(), rd.desc()));
            if (rec == null) return "no record";
            long v;
            if (rec.has("value")) {
                v = Long.parseLong(rec.get("value").asText());
            } else {
                Map<Integer, JsonNode> byId = new TreeMap<>();
                for (JsonNode a : rec.get("arrays")) byId.put(a.get("id").asInt(), a);
                JsonNode node = byId.get(rec.get("root").asInt());
                String leaf = null;
                for (int i : rd.path()) {
                    if (node == null) return "path into a scalar";
                    JsonNode el = node.get("elements");
                    if (i < 0 || i >= el.size()) return "ArrayIndexOutOfBoundsException";
                    if (node.get("type").asText().startsWith("[[")) node = byId.get(el.get(i).asInt());
                    else { leaf = el.get(i).asText(); node = null; }
                }
                if (rd.length()) v = node.get("elements").size();
                else v = Long.parseLong(leaf);
            }
            sum += v;
        }
        return isLong ? Long.toString(sum) : Integer.toString((int) sum);
    }

    // ---------------------------------------------------------------- the families

    /** dbg: what the grammar reads of each initializer is its code; its debug tables are not opcodes (L38.3), so they decide nothing. */
    static void dbg() {
        int[] versions = {49, 52, 65};
        for (int v : versions) {
            for (String mode : List.of("control", "lnt-inside", "lvt-inside", "lnt-at-end", "two-code")) {
                Case c = new Case("dbg/" + mode + "/v" + v);
                c.put("p/D", dbgHolder(v, mode));
                oneEach(c, "p/R", read("p/D", "T", "[I", 1), length("p/D", "T", "[I"), read("p/D", "K", "I"));
                judge(c);
            }
        }
    }

    /**
     * p/D: {@code public static final int[] T = {7, 8}; public static final int K = 5 (ConstantValue)}; its {@code <clinit>} is
     * {@code iconst_2 newarray int dup iconst_0 bipush 7 iastore dup iconst_1 bipush 8 iastore putstatic T return}, offsets 0 1 3 4 5 7 8 9
     * 10 12 13 16, code_length 17. From 50 a class without branches needs no StackMapTable. {@code mode} adds to the Code attribute: a LineNumberTable
     * entry at offset 2, inside {@code newarray} (JVMS 4.7.12 asks only start_pc &lt; code_length; HotSpot loads it); a LocalVariableTable
     * entry from offset 2 (JVMS 4.7.13 asks an opcode; HotSpot does not check it); a LineNumberTable entry at code_length (17: HotSpot's
     * ClassFormatError); a second Code attribute (HotSpot's ClassFormatError).
     */
    static byte[] dbgHolder(int major, String mode) {
        Cf1d f = new Cf1d();
        int t = f.fieldref("p/D", "T", "[I");
        byte[] code = Cf1d.bytes(0x05, 0xbc, 10, 0x59, 0x03, 0x10, 7, 0x4f, 0x59, 0x04, 0x10, 8, 0x4f, 0xb3, Cf1d.hi(t), Cf1d.lo(t), 0xb1);
        f.field(PSF, "T", "[I");
        f.field(PSF, "K", "I", f.constantValue(f.integer(5)));
        List<Cf1d.Attr> inner = new ArrayList<>();
        inner.add(f.lines(0, 10, 13, 11));
        switch (mode) {
            case "lnt-inside" -> inner.add(f.lines(2, 12));
            case "lvt-inside" -> inner.add(f.locals(2, code.length - 2, "x", "I", 0));
            case "lnt-at-end" -> inner.add(f.lines(code.length, 13));
            default -> { }
        }
        List<Cf1d.Attr> attrs = new ArrayList<>();
        attrs.add(f.code(4, 1, code, new int[0][], inner));
        if (mode.equals("two-code")) attrs.add(f.code(4, 1, code, new int[0][], List.of()));
        f.method(ACC_STATIC, "<clinit>", "()V", attrs.toArray(new Cf1d.Attr[0]));
        return f.build(major, ACC_PUBLIC | ACC_SUPER, "p/D", "java/lang/Object");
    }

    /** narrow: each edge in its own holder, so a class HotSpot refuses refuses only its own batch. */
    static void narrow() {
        Object[][] cvs = {   // descriptor, ConstantValue (an Integer pool entry)
            {"Z", 2}, {"Z", 3}, {"Z", -1}, {"Z", 256}, {"B", 200}, {"B", -129}, {"S", 70000}, {"S", -32769}, {"C", -1}, {"C", 65601},
        };
        int i = 0;
        for (Object[] cv : cvs) {
            String d = (String) cv[0];
            Case c = new Case("narrow/cv/" + d + "=" + cv[1]);
            H h = new H("p/N" + i++).field(PSF, "V", d, cv[1]);
            c.put(h.name, h.bytes());
            oneEach(c, "p/R", read(h.name, "V", d));
            judge(c);
        }
        int[] puts = {2, 3, -1, 256, 300, -129, 70000, 65601, Integer.MIN_VALUE};
        for (String d : List.of("Z", "B", "S", "C")) {
            for (int v : puts) {
                Case c = new Case("narrow/put/" + d + "=" + v);
                String hn = "p/P" + i++;
                H h = new H(hn).field(PSF, "V", d, null).clinit(m -> { push(m, v); m.visitFieldInsn(PUTSTATIC, hn, "V", d); m.visitInsn(RETURN); });
                c.put(hn, h.bytes());
                oneEach(c, "p/R", read(hn, "V", d));
                judge(c);
            }
            Case c = new Case("narrow/array/[" + d);
            String hn = "p/A" + i++;
            H h = new H(hn).field(PSF, "V", "[" + d, null).clinit(m -> {
                push(m, puts.length);
                m.visitIntInsn(NEWARRAY, switch (d) { case "Z" -> T_BOOLEAN; case "B" -> T_BYTE; case "S" -> T_SHORT; default -> T_CHAR; });
                for (int k = 0; k < puts.length; k++) { m.visitInsn(DUP); push(m, k); push(m, puts[k]); m.visitInsn(store(d)); }
                m.visitFieldInsn(PUTSTATIC, hn, "V", "[" + d);
                m.visitInsn(RETURN);
            });
            c.put(hn, h.bytes());
            for (int k = 0; k < puts.length; k++) oneEach(c, "p/R", read(hn, "V", "[" + d, k));
            judge(c);
        }
        // the long and int ends
        Case c = new Case("narrow/ends/IJ");
        H h = new H("p/E").field(PSF, "a", "I", Integer.MIN_VALUE).field(PSF, "b", "J", Long.MIN_VALUE).field(PSF, "c", "J", null)
                .field(PSF, "d", "[J", null).clinit(m -> {
                    pushLong(m, Long.MAX_VALUE); m.visitFieldInsn(PUTSTATIC, "p/E", "c", "J");
                    m.visitInsn(ICONST_2); m.visitIntInsn(NEWARRAY, T_LONG);
                    m.visitInsn(DUP); m.visitInsn(ICONST_0); pushLong(m, Long.MIN_VALUE); m.visitInsn(LASTORE);
                    m.visitInsn(DUP); m.visitInsn(ICONST_1); m.visitInsn(ICONST_M1); m.visitInsn(I2L); m.visitInsn(LASTORE);
                    m.visitFieldInsn(PUTSTATIC, "p/E", "d", "[J");
                    m.visitInsn(RETURN);
                });
        c.put("p/E", h.bytes());
        oneEach(c, "p/R", read("p/E", "a", "I"), read("p/E", "b", "J"), read("p/E", "c", "J"), read("p/E", "d", "[J", 0), read("p/E", "d", "[J", 1));
        judge(c);
    }

    /** A plain holder p/D with {@code static final int[] T = {1, 2, 3}} and {@code static final int K = 9}, version 49. */
    static H plain(String name) {
        return new H(name).field(PSF, "T", "[I", null).field(PSF, "K", "I", 9).clinit(m -> {
            m.visitInsn(ICONST_3); m.visitIntInsn(NEWARRAY, T_INT);
            for (int k = 0; k < 3; k++) { m.visitInsn(DUP); push(m, k); push(m, k + 1); m.visitInsn(IASTORE); }
            m.visitFieldInsn(PUTSTATIC, name, "T", "[I");
            m.visitInsn(RETURN);
        });
    }

    static void edge() {
        // D1: access and the reference
        {
            Case c = new Case("edge/access/private-other-class");
            H h = plain("p/D");
            h.fields.set(0, new Object[] {ACC_PRIVATE | ACC_STATIC | ACC_FINAL, "T", "[I", null});
            c.put("p/D", h.bytes());
            oneEach(c, "p/R", read("p/D", "T", "[I", 0));
            judge(c);
        }
        {
            Case c = new Case("edge/access/private-same-class");
            // the reader is p/D itself: the holder carries the reader method
            H h2 = plain("p/D");
            h2.fields.set(0, new Object[] {ACC_PRIVATE | ACC_STATIC | ACC_FINAL, "T", "[I", null});
            h2.method(ACC_PUBLIC | ACC_STATIC, "r0", "()I", m -> { m.visitFieldInsn(GETSTATIC, "p/D", "T", "[I"); m.visitInsn(ICONST_2); m.visitInsn(IALOAD); m.visitInsn(IRETURN); });
            c.put("p/D", h2.bytes());
            c.readers.add(new Reader("p/D", "r0", "()I", List.of(read("p/D", "T", "[I", 2))));
            c.custom.put("p.D#r0()I", List.of());   // already written in the holder
            customExpect.put(c.name + " r0", "3");
            judge(c);
        }
        {
            Case c = new Case("edge/access/package-other-package");
            H h = plain("p/D");
            h.fields.set(0, new Object[] {ACC_STATIC | ACC_FINAL, "T", "[I", null});
            c.put("p/D", h.bytes());
            oneEach(c, "q/R", read("p/D", "T", "[I", 0));
            oneEach(c, "p/R", read("p/D", "T", "[I", 0));
            judge(c);
        }
        {
            Case c = new Case("edge/access/protected-other-package");
            H h = plain("p/D");
            h.fields.set(0, new Object[] {ACC_PROTECTED | ACC_STATIC | ACC_FINAL, "T", "[I", null});
            c.put("p/D", h.bytes());
            oneEach(c, "q/R", read("p/D", "T", "[I", 0));
            oneEach(c, "p/R", read("p/D", "T", "[I", 1));
            judge(c);
        }
        {
            Case c = new Case("edge/access/class-not-public");
            H h = plain("p/D");
            h.access = ACC_SUPER;
            c.put("p/D", h.bytes());
            oneEach(c, "q/R", read("p/D", "T", "[I", 0), read("p/D", "K", "I"));
            oneEach(c, "p/R", read("p/D", "K", "I"));
            judge(c);
        }
        {
            Case c = new Case("edge/access/public-other-package");
            c.put("p/D", plain("p/D").bytes());
            oneEach(c, "q/R", read("p/D", "T", "[I", 2), read("p/D", "K", "I"));
            judge(c);
        }
        {
            Case c = new Case("edge/reference/through-subclass");
            c.put("p/D", plain("p/D").bytes());
            H sub = new H("p/Sub");
            sub.sup = "p/D";
            c.put("p/Sub", sub.bytes());
            oneEach(c, "p/R", read("p/Sub", "T", "[I", 0), read("p/Sub", "K", "I"), read("p/D", "K", "I"));
            judge(c);
        }
        {
            Case c = new Case("edge/reference/jdk-and-missing");
            c.put("p/D", plain("p/D").bytes());
            oneEach(c, "p/R", read("java/lang/Integer", "MAX_VALUE", "I"), read("p/Missing", "K", "I"), read("p/D", "Q", "I"), read("p/D", "K", "J"));
            judge(c);
        }
        // D2's order: flags, descriptor, class clauses, writer scan; then names, grammar, version
        {
            Case c = new Case("edge/order/float-before-class");
            H h = new H("p/D").field(PSF, "F", "F", 1.5f).field(PSF, "G", "[[D", null).field(PSF, "S", "Ljava/lang/String;", "s").field(PSF, "I", "I", 3);
            h.access = ACC_PUBLIC | ACC_INTERFACE | ACC_ABSTRACT;
            c.put("p/D", h.bytes());
            oneEach(c, "p/R", read("p/D", "I", "I"));
            c.readers.add(new Reader("p/R", "f0", "()I", List.of(read("p/D", "F", "F"))));
            c.custom.put("p.R#f0()I", List.of(m -> { m.visitFieldInsn(GETSTATIC, "p/D", "F", "F"); m.visitInsn(POP); m.visitInsn(ICONST_0); m.visitInsn(IRETURN); }));
            c.readers.add(new Reader("p/R", "f1", "()I", List.of(read("p/D", "G", "[[D"))));
            c.custom.put("p.R#f1()I", List.of(m -> { m.visitFieldInsn(GETSTATIC, "p/D", "G", "[[D"); m.visitInsn(POP); m.visitInsn(ICONST_0); m.visitInsn(IRETURN); }));
            c.readers.add(new Reader("p/R", "f2", "()I", List.of(read("p/D", "S", "Ljava/lang/String;"))));
            c.custom.put("p.R#f2()I", List.of(m -> { m.visitFieldInsn(GETSTATIC, "p/D", "S", "Ljava/lang/String;"); m.visitInsn(POP); m.visitInsn(ICONST_0); m.visitInsn(IRETURN); }));
            judge(c);
        }
        {
            Case c = new Case("edge/order/not-final-not-static");
            H h = new H("p/D").field(ACC_PUBLIC | ACC_STATIC, "a", "[I", null).field(ACC_PUBLIC | ACC_FINAL, "b", "I", null).field(ACC_PUBLIC | ACC_STATIC, "c", "F", null);
            h.sup = "java/lang/Number";
            h.access = ACC_PUBLIC | ACC_SUPER | ACC_ABSTRACT;
            c.put("p/D", h.bytes());
            oneEach(c, "p/R", read("p/D", "a", "[I", 0), read("p/D", "b", "I"));
            c.readers.add(new Reader("p/R", "f0", "()I", List.of(read("p/D", "c", "F"))));
            c.custom.put("p.R#f0()I", List.of(m -> { m.visitFieldInsn(GETSTATIC, "p/D", "c", "F"); m.visitInsn(POP); m.visitInsn(ICONST_0); m.visitInsn(IRETURN); }));
            judge(c);
        }
        for (String[] cls : new String[][] {{"super", "java/lang/Number"}, {"interface", null}, {"superinterface", null}, {"abstract", null}}) {
            Case c = new Case("edge/class/" + cls[0]);
            H h = plain("p/D");
            switch (cls[0]) {
                case "super" -> { h.sup = "java/lang/Number"; h.access = ACC_PUBLIC | ACC_SUPER | ACC_ABSTRACT; }
                case "interface" -> { h.access = ACC_PUBLIC | ACC_INTERFACE | ACC_ABSTRACT; }
                case "superinterface" -> h.itfs = new String[] {"java/io/Serializable"};
                default -> h.access = ACC_PUBLIC | ACC_SUPER | ACC_ABSTRACT;
            }
            c.put("p/D", h.bytes());
            oneEach(c, "p/R", read("p/D", "T", "[I", 1), read("p/D", "K", "I"));
            judge(c);
        }
        // the writer scan: dead code, another owner, another descriptor of the same name, a <clinit> of another descriptor
        {
            Case c = new Case("edge/writer/dead-code-other-owner");
            H h = plain("p/D").field(PSF, "W", "I", 4).field(PSF, "X", "I", 6).field(PSF, "Y", "[I", null);
            h.method(ACC_STATIC, "w", "()V", m -> {
                m.visitInsn(RETURN);
                m.visitInsn(ICONST_1); m.visitFieldInsn(PUTSTATIC, "p/D", "W", "I");                  // unreachable
                m.visitInsn(ICONST_1); m.visitFieldInsn(PUTSTATIC, "java/lang/System", "X", "I");    // another owner, X's name and descriptor
                m.visitInsn(ACONST_NULL); m.visitFieldInsn(PUTSTATIC, "p/D", "Y", "I");               // Y's name, another descriptor
                m.visitInsn(RETURN);
            });
            c.put("p/D", h.bytes());
            oneEach(c, "p/R", read("p/D", "W", "I"), read("p/D", "X", "I"), length("p/D", "Y", "[I"), read("p/D", "T", "[I", 0), read("p/D", "K", "I"));
            judge(c);
        }
        {
            Case c = new Case("edge/writer/same-name-two-descriptors");
            H h = new H("p/D").field(PSF, "X", "I", 7).field(PSF, "X", "[I", null).field(PSF, "X", "J", 8L).clinit(m -> {
                m.visitInsn(ICONST_1); m.visitIntInsn(NEWARRAY, T_INT); m.visitInsn(DUP); m.visitInsn(ICONST_0); m.visitIntInsn(BIPUSH, 42); m.visitInsn(IASTORE);
                m.visitFieldInsn(PUTSTATIC, "p/D", "X", "[I");
                m.visitInsn(RETURN);
            }).method(ACC_PUBLIC | ACC_STATIC, "w", "()V", m -> { pushLong(m, 3); m.visitFieldInsn(PUTSTATIC, "p/D", "X", "J"); m.visitInsn(RETURN); });
            c.put("p/D", h.bytes());
            oneEach(c, "p/R", read("p/D", "X", "I"), read("p/D", "X", "[I", 0), read("p/D", "X", "J"));
            c.readers.add(new Reader("p/R", "both", "()I", List.of(read("p/D", "X", "I"), read("p/D", "X", "[I", 0))));
            judge(c);
        }
        {
            Case c = new Case("edge/writer/clinit-other-descriptor");
            H h = plain("p/D").method(ACC_STATIC, "<clinit>", "(I)V", m -> { m.visitInsn(ICONST_1); m.visitIntInsn(NEWARRAY, T_INT); m.visitFieldInsn(PUTSTATIC, "p/D", "T", "[I"); m.visitInsn(RETURN); });
            c.put("p/D", h.bytes());
            oneEach(c, "p/R", read("p/D", "T", "[I", 2), read("p/D", "K", "I"));
            judge(c);
            Case c2 = new Case("edge/writer/clinit-other-descriptor-calls");
            H h2 = plain("p/D").method(ACC_STATIC, "<clinit>", "(I)V", m -> { m.visitMethodInsn(INVOKESTATIC, "java/lang/System", "nanoTime", "()J", false); m.visitInsn(POP2); m.visitInsn(RETURN); });
            c2.put("p/D", h2.bytes());
            oneEach(c2, "p/R", read("p/D", "T", "[I", 2), read("p/D", "K", "I"));
            judge(c2);
        }
        // the names: an unwritable field name refuses its own reads, the rest of the batch is read and walked
        {
            Case c = new Case("edge/names/space-and-angle");
            H h = plain("p/D").field(PSF, "a b", "I", 1).field(PSF, "cé", "I", 2);
            c.put("p/D", h.bytes());
            oneEach(c, "p/R", read("p/D", "a b", "I"), read("p/D", "cé", "I"), read("p/D", "T", "[I", 0));
            judge(c);
            Case c2 = new Case("edge/names/angle-field-in-batch");
            H h2 = plain("p/D").field(PSF, "<x>", "I", 1);
            c2.put("p/D", h2.bytes());
            oneEach(c2, "p/R", read("p/D", "<x>", "I"), read("p/D", "T", "[I", 0), read("p/D", "K", "I"));
            judge(c2);
        }
        // the version: 50.0 and 50.3 are refused before definition; 49 and 51 read
        for (int v : new int[] {V1_5, 50, (3 << 16) | 50, V1_7, V21}) {
            Case c = new Case("edge/version/" + (v & 0xffff) + "." + (v >>> 16));
            H h = plain("p/D");
            h.version = v;
            c.put("p/D", h.bytes());
            oneEach(c, "p/R", read("p/D", "T", "[I", 0), read("p/D", "K", "I"));
            judge(c);
        }
        // sharing and nulls across the batch, attribution to every field that reaches them
        {
            Case c = new Case("edge/walk/share-and-null");
            H h = new H("p/D").field(PSF, "A", "[[I", null).field(PSF, "B", "[[I", null).field(PSF, "C", "[I", null).field(PSF, "E", "[[I", null)
                    .field(PSF, "F", "[[[I", null).field(PSF, "G", "[[I", null).clinit(m -> {
                        m.visitInsn(ICONST_2); m.visitIntInsn(NEWARRAY, T_INT); m.visitVarInsn(ASTORE, 0);                       // r
                        m.visitInsn(ICONST_1); m.visitTypeInsn(ANEWARRAY, "[I"); m.visitInsn(DUP); m.visitInsn(ICONST_0); m.visitVarInsn(ALOAD, 0); m.visitInsn(AASTORE);
                        m.visitFieldInsn(PUTSTATIC, "p/D", "A", "[[I");                                                           // A = {r}
                        m.visitVarInsn(ALOAD, 0); m.visitFieldInsn(PUTSTATIC, "p/D", "C", "[I");                                 // C = r (shared with A)
                        m.visitInsn(ICONST_2); m.visitTypeInsn(ANEWARRAY, "[I"); m.visitInsn(DUP); m.visitInsn(ICONST_0);
                        m.visitInsn(ICONST_1); m.visitIntInsn(NEWARRAY, T_INT); m.visitInsn(AASTORE);
                        m.visitVarInsn(ASTORE, 1); m.visitVarInsn(ALOAD, 1); m.visitFieldInsn(PUTSTATIC, "p/D", "B", "[[I");     // B = {new int[1], null}
                        m.visitInsn(ICONST_1); m.visitTypeInsn(ANEWARRAY, "[[I"); m.visitInsn(DUP); m.visitInsn(ICONST_0); m.visitVarInsn(ALOAD, 1); m.visitInsn(AASTORE);
                        m.visitFieldInsn(PUTSTATIC, "p/D", "F", "[[[I");                                                          // F = {B}: shares B, reaches its null
                        m.visitInsn(ICONST_2); m.visitInsn(ICONST_3); m.visitMultiANewArrayInsn("[[I", 2); m.visitFieldInsn(PUTSTATIC, "p/D", "E", "[[I");   // E fresh
                        m.visitInsn(RETURN);                                                                                       // G stays null
                    });
            c.put("p/D", h.bytes());
            oneEach(c, "p/R", read("p/D", "A", "[[I", 0, 0), read("p/D", "B", "[[I", 0, 0), length("p/D", "C", "[I"), read("p/D", "E", "[[I", 1, 2),
                    length("p/D", "F", "[[[I"), length("p/D", "G", "[[I"));
            judge(c);
        }
        {
            Case c = new Case("edge/walk/zero-rows-and-bound");
            H h = new H("p/D").field(PSF, "Z0", "[[[I", null).field(PSF, "N", "[B", null).clinit(m -> {
                push(m, 4); m.visitInsn(ICONST_0); m.visitInsn(ICONST_5); m.visitMultiANewArrayInsn("[[[I", 3); m.visitFieldInsn(PUTSTATIC, "p/D", "Z0", "[[[I");
                push(m, 1020); m.visitIntInsn(NEWARRAY, T_BYTE); m.visitFieldInsn(PUTSTATIC, "p/D", "N", "[B");               // 4 + 0 + 0 + 1020 = 1024
                m.visitInsn(RETURN);
            });
            c.put("p/D", h.bytes());
            oneEach(c, "p/R", length("p/D", "Z0", "[[[I", 3), length("p/D", "N", "[B"), read("p/D", "N", "[B", 1019));
            judge(c);
            Case c2 = new Case("edge/walk/bound-plus-one");
            H h2 = new H("p/D").field(PSF, "Z0", "[[[I", null).field(PSF, "N", "[B", null).clinit(m -> {
                push(m, 4); m.visitInsn(ICONST_0); m.visitInsn(ICONST_5); m.visitMultiANewArrayInsn("[[[I", 3); m.visitFieldInsn(PUTSTATIC, "p/D", "Z0", "[[[I");
                push(m, 1021); m.visitIntInsn(NEWARRAY, T_BYTE); m.visitFieldInsn(PUTSTATIC, "p/D", "N", "[B");
                m.visitInsn(RETURN);
            });
            c2.put("p/D", h2.bytes());
            oneEach(c2, "p/R", length("p/D", "Z0", "[[[I", 3), length("p/D", "N", "[B"));
            judge(c2);
        }
        // the bound N counts every allocation instruction of each initializer, reachable or not, whether or not the array is kept
        {
            Object[][] bounds = {
                {"unreachable-array", (Consumer<MethodVisitor>) m -> { m.visitIntInsn(SIPUSH, 1022); m.visitIntInsn(NEWARRAY, T_INT); m.visitInsn(POP); }, null},
                {"dead-allocation", null, (Consumer<MethodVisitor>) m -> { m.visitIntInsn(SIPUSH, 1022); m.visitIntInsn(NEWARRAY, T_INT); m.visitInsn(POP); m.visitInsn(RETURN); }},
                {"zero-prefix", (Consumer<MethodVisitor>) m -> { m.visitInsn(ICONST_0); m.visitLdcInsn(1000000); m.visitMultiANewArrayInsn("[[I", 2); m.visitInsn(POP); }, null},
                {"products-1023", (Consumer<MethodVisitor>) m -> { m.visitInsn(ICONST_0); m.visitInsn(ICONST_0); m.visitInsn(ICONST_0); m.visitMultiANewArrayInsn("[[[I", 3); m.visitInsn(POP);
                        m.visitIntInsn(BIPUSH, 30); m.visitIntInsn(BIPUSH, 33); m.visitInsn(ICONST_0); m.visitMultiANewArrayInsn("[[[I", 3); m.visitInsn(POP); }, null},
                {"products-2080", (Consumer<MethodVisitor>) m -> { m.visitIntInsn(BIPUSH, 32); m.visitIntInsn(BIPUSH, 32); m.visitInsn(ICONST_1); m.visitMultiANewArrayInsn("[[[I", 3); m.visitInsn(POP); }, null},
            };
            for (Object[] b : bounds) {
                @SuppressWarnings("unchecked") Consumer<MethodVisitor> before = (Consumer<MethodVisitor>) b[1];
                @SuppressWarnings("unchecked") Consumer<MethodVisitor> dead = (Consumer<MethodVisitor>) b[2];
                Case c = new Case("edge/bound/" + b[0]);
                H h = new H("p/D").field(PSF, "T", "[I", null).field(PSF, "K", "I", 9).clinit(m -> {
                    if (before != null) before.accept(m);
                    m.visitInsn(ICONST_3); m.visitIntInsn(NEWARRAY, T_INT);
                    for (int k = 0; k < 3; k++) { m.visitInsn(DUP); push(m, k); push(m, k + 1); m.visitInsn(IASTORE); }
                    m.visitFieldInsn(PUTSTATIC, "p/D", "T", "[I");
                    m.visitInsn(RETURN);
                    if (dead != null) dead.accept(m);
                });
                c.put("p/D", h.bytes());
                oneEach(c, "p/R", read("p/D", "T", "[I", 2), read("p/D", "K", "I"));
                judge(c);
            }
            for (int n : new int[] {1022, 1025}) {   // each initializer has its own sum: 3 + 1022 together is past N, each alone is not
                Case c = new Case("edge/bound/other-initializer-" + n);
                H h = plain("p/D").method(ACC_STATIC, "<clinit>", "(I)V", m -> { m.visitIntInsn(SIPUSH, n); m.visitIntInsn(NEWARRAY, T_INT); m.visitInsn(POP); m.visitInsn(RETURN); });
                c.put("p/D", h.bytes());
                oneEach(c, "p/R", read("p/D", "T", "[I", 2), read("p/D", "K", "I"));
                judge(c);
            }
        }
        // closure: a callee's read is the run's too, and its record is the document's
        {
            Case c = new Case("edge/closure/callee-reads");
            c.put("p/D", plain("p/D").bytes());
            c.readers.add(new Reader("p/R", "e", "()I", List.of(read("p/D", "K", "I"))));
            c.custom.put("p.R#e()I", List.of(m -> { m.visitMethodInsn(INVOKESTATIC, "p/R", "c", "()I", false); m.visitFieldInsn(GETSTATIC, "p/D", "K", "I"); m.visitInsn(IADD); m.visitInsn(IRETURN); }));
            customExpect.put(c.name + " e", "11");
            c.readers.add(new Reader("p/R", "c", "()I", List.of(read("p/D", "T", "[I", 1))));
            c.closure = true;
            c.entries = List.of("p.R#e()I");
            judge(c);
        }
        // pruning: a read the scan extracts in a method that the closure, a callee or the structurer refuses has no record
        {
            Case c = new Case("edge/prune/unknown-callee");
            c.put("p/D", plain("p/D").bytes());
            c.readers.add(new Reader("p/R", "e", "()I", List.of(read("p/D", "K", "I"))));
            c.custom.put("p.R#e()I", List.of(m -> { m.visitFieldInsn(GETSTATIC, "p/D", "K", "I"); m.visitMethodInsn(INVOKESTATIC, "java/lang/System", "nanoTime", "()J", false); m.visitInsn(L2I); m.visitInsn(IADD); m.visitInsn(IRETURN); }));
            c.extra.put("p.R#e()I", "UNKNOWN_EXTERNAL");
            judge(c);
            Case c2 = new Case("edge/prune/refused-callee");
            H h = plain("p/D").field(ACC_PUBLIC | ACC_STATIC, "M", "I", null);
            c2.put("p/D", h.bytes());
            c2.readers.add(new Reader("p/R", "e", "()I", List.of(read("p/D", "T", "[I", 0))));
            c2.custom.put("p.R#e()I", List.of(m -> { m.visitFieldInsn(GETSTATIC, "p/D", "T", "[I"); m.visitInsn(ICONST_0); m.visitInsn(IALOAD); m.visitMethodInsn(INVOKESTATIC, "p/R", "c", "()I", false); m.visitInsn(IADD); m.visitInsn(IRETURN); }));
            c2.extra.put("p.R#e()I", "UNKNOWN_EXTERNAL");
            c2.readers.add(new Reader("p/R", "c", "()I", List.of(read("p/D", "M", "I"))));
            c2.closure = true;
            c2.entries = List.of("p.R#e()I");
            judge(c2);
            Case c3 = new Case("edge/prune/irreducible");
            c3.put("p/D", plain("p/D").bytes());
            c3.readers.add(new Reader("p/R", "e", "()I", List.of(read("p/D", "K", "I"), read("p/D", "T", "[I", 1))));
            c3.custom.put("p.R#e()I", List.of(Review1d::irreducibleBody));
            c3.extra.put("p.R#e()I", "IRREDUCIBLE_CFG");
            judge(c3);
        }
        // an outlined read: 34 nested ifs put the innermost read below level 31, in an outline (13.6)
        {
            Case c = new Case("edge/lifted/outline");
            c.put("p/D", plain("p/D").bytes());
            c.readers.add(new Reader("p/R", "deep", "()I", List.of(read("p/D", "K", "I"), read("p/D", "T", "[I", 2))));
            c.custom.put("p.R#deep()I", List.of(Review1d::deepBody));
            customExpect.put(c.name + " deep", Integer.toString(3 + 33 * 34 / 2));
            judge(c);
        }
        // lifted reads inside a loop, a switch and a branch; several constants in one method; the record pruned to what the bodies read
        {
            Case c = new Case("edge/lifted/loop-switch");
            H h = new H("p/D").field(PSF, "T", "[I", null).field(PSF, "U", "[[J", null).field(PSF, "K", "I", 3).field(PSF, "Unused", "[I", null).clinit(m -> {
                m.visitInsn(ICONST_4); m.visitIntInsn(NEWARRAY, T_INT);
                for (int k = 0; k < 4; k++) { m.visitInsn(DUP); push(m, k); push(m, 10 * k + 1); m.visitInsn(IASTORE); }
                m.visitFieldInsn(PUTSTATIC, "p/D", "T", "[I");
                m.visitInsn(ICONST_2); m.visitInsn(ICONST_2); m.visitMultiANewArrayInsn("[[J", 2); m.visitInsn(DUP); m.visitInsn(ICONST_1); m.visitInsn(AALOAD);
                m.visitInsn(ICONST_1); pushLong(m, 123456789012L); m.visitInsn(LASTORE);
                m.visitFieldInsn(PUTSTATIC, "p/D", "U", "[[J");
                m.visitInsn(ICONST_1); m.visitIntInsn(NEWARRAY, T_INT); m.visitFieldInsn(PUTSTATIC, "p/D", "Unused", "[I");
                m.visitInsn(RETURN);
            });
            c.put("p/D", h.bytes());
            c.readers.add(new Reader("p/R", "loop", "()J", List.of(read("p/D", "T", "[I"), read("p/D", "U", "[[J"), read("p/D", "K", "I"))));
            c.custom.put("p.R#loop()J", List.of(Review1d::loopBody));
            customExpect.put(c.name + " loop", Long.toString(loopExpect()));
            judge(c);
        }
    }

    /** long s = 0; for (int i = 0; i < D.K + 1; i++) { switch (i) { case 0: s += D.T[0]; break; case 2: s += D.U[1][1]; break; default: s += D.T[i]; } } return s; */
    static void loopBody(MethodVisitor m) {
        Label head = new Label(), done = new Label(), c0 = new Label(), c2 = new Label(), dflt = new Label(), next = new Label();
        m.visitInsn(LCONST_0); m.visitVarInsn(LSTORE, 0);
        m.visitInsn(ICONST_0); m.visitVarInsn(ISTORE, 2);
        m.visitLabel(head);
        m.visitVarInsn(ILOAD, 2); m.visitFieldInsn(GETSTATIC, "p/D", "K", "I"); m.visitInsn(ICONST_1); m.visitInsn(IADD);
        m.visitJumpInsn(IF_ICMPGE, done);
        m.visitVarInsn(ILOAD, 2);
        m.visitLookupSwitchInsn(dflt, new int[] {0, 2}, new Label[] {c0, c2});
        m.visitLabel(c0);
        m.visitVarInsn(LLOAD, 0); m.visitFieldInsn(GETSTATIC, "p/D", "T", "[I"); m.visitInsn(ICONST_0); m.visitInsn(IALOAD); m.visitInsn(I2L); m.visitInsn(LADD); m.visitVarInsn(LSTORE, 0);
        m.visitJumpInsn(GOTO, next);
        m.visitLabel(c2);
        m.visitVarInsn(LLOAD, 0); m.visitFieldInsn(GETSTATIC, "p/D", "U", "[[J"); m.visitInsn(ICONST_1); m.visitInsn(AALOAD); m.visitInsn(ICONST_1); m.visitInsn(LALOAD); m.visitInsn(LADD); m.visitVarInsn(LSTORE, 0);
        m.visitJumpInsn(GOTO, next);
        m.visitLabel(dflt);
        m.visitVarInsn(LLOAD, 0); m.visitFieldInsn(GETSTATIC, "p/D", "T", "[I"); m.visitVarInsn(ILOAD, 2); m.visitInsn(IALOAD); m.visitInsn(I2L); m.visitInsn(LADD); m.visitVarInsn(LSTORE, 0);
        m.visitLabel(next);
        m.visitIincInsn(2, 1);
        m.visitJumpInsn(GOTO, head);
        m.visitLabel(done);
        m.visitVarInsn(LLOAD, 0);
        m.visitInsn(LRETURN);
    }

    /** int x = D.K, s = 0; if (x > 0) { if (x > -1) { ... if (x > -33) { s += D.T[2]; s += 33; } ... s += 1; } s += 0; } return s; */
    static void deepBody(MethodVisitor m) {
        Label[] ends = new Label[34];
        m.visitFieldInsn(GETSTATIC, "p/D", "K", "I"); m.visitVarInsn(ISTORE, 0);
        m.visitInsn(ICONST_0); m.visitVarInsn(ISTORE, 1);
        for (int i = 0; i < 34; i++) { ends[i] = new Label(); m.visitVarInsn(ILOAD, 0); push(m, -i); m.visitJumpInsn(IF_ICMPLE, ends[i]); }
        m.visitVarInsn(ILOAD, 1); m.visitFieldInsn(GETSTATIC, "p/D", "T", "[I"); m.visitInsn(ICONST_2); m.visitInsn(IALOAD); m.visitInsn(IADD); m.visitVarInsn(ISTORE, 1);
        for (int i = 33; i >= 0; i--) { m.visitIincInsn(1, i); m.visitLabel(ends[i]); }
        m.visitVarInsn(ILOAD, 1);
        m.visitInsn(IRETURN);
    }

    /** Two entries into one loop (13.2): int i = 0; if (D.K == 0) goto B; A: i += D.T[1]; if (i >= 10) goto E; B: i += 2; if (i < 10) goto A; E: return i. */
    static void irreducibleBody(MethodVisitor m) {
        Label a = new Label(), b = new Label(), e = new Label();
        m.visitInsn(ICONST_0); m.visitVarInsn(ISTORE, 0);
        m.visitFieldInsn(GETSTATIC, "p/D", "K", "I"); m.visitJumpInsn(IFEQ, b);
        m.visitLabel(a);
        m.visitVarInsn(ILOAD, 0); m.visitFieldInsn(GETSTATIC, "p/D", "T", "[I"); m.visitInsn(ICONST_1); m.visitInsn(IALOAD); m.visitInsn(IADD); m.visitVarInsn(ISTORE, 0);
        m.visitVarInsn(ILOAD, 0); m.visitIntInsn(BIPUSH, 10); m.visitJumpInsn(IF_ICMPGE, e);
        m.visitLabel(b);
        m.visitIincInsn(0, 2);
        m.visitVarInsn(ILOAD, 0); m.visitIntInsn(BIPUSH, 10); m.visitJumpInsn(IF_ICMPLT, a);
        m.visitLabel(e);
        m.visitVarInsn(ILOAD, 0);
        m.visitInsn(IRETURN);
    }

    static long loopExpect() { return 1 + 11 + 123456789012L + 31; }

    // ---------------------------------------------------------------- rand: seeded holders from the grammar, with mutations

    static final String[] TYPES = {"I", "J", "Z", "B", "S", "C", "[I", "[J", "[Z", "[B", "[C", "[S", "[[I", "[[J", "[[B", "[[[I", "[[[Z"};

    static void rand(int count, long seed) {
        for (int n = 0; n < count; n++) {
            Random r = new Random(seed * 1_000_003L + n);
            Case c = new Case("rand/" + seed + "/" + n);
            c.pin = false;
            String hn = "p/G";
            H h = new H(hn);
            int vr = r.nextInt(100);
            h.version = vr < 55 ? V1_5 : vr < 75 ? V1_8 : vr < 92 ? V21 : vr < 96 ? 50 : V1_7;
            int nf = 1 + r.nextInt(4);
            List<String[]> fs = new ArrayList<>();
            for (int i = 0; i < nf; i++) {
                String t = TYPES[r.nextInt(TYPES.length)];
                String name = "f" + i;
                Object cv = null;
                if (!t.startsWith("[") && r.nextInt(3) == 0) cv = t.equals("J") ? (Object) r.nextLong() : (Object) edgeInt(r);
                h.field(PSF, name, t, cv);
                fs.add(new String[] {name, t, cv == null ? "" : "cv"});
            }
            int mut = r.nextInt(100) < 30 ? 1 + r.nextInt(17) : 0;
            boolean branches = r.nextInt(4) == 0;
            if (branches && (h.version & 0xffff) >= 50) h.frames = true;
            if (mut == 16 && (h.version & 0xffff) >= 50) mut = 0;   // dead code only without frames
            final int mutation = mut;
            final int[] budget = {mutation == 9 ? 2000 : 1024};
            if (mutation == 1) h.access = ACC_PUBLIC | ACC_INTERFACE | ACC_ABSTRACT;
            if (mutation == 2) h.itfs = new String[] {"java/lang/Cloneable"};
            if (mutation == 3) h.method(ACC_PUBLIC | ACC_STATIC, "w", "()V", m -> { writeField(m, hn, fs.get(0), r); m.visitInsn(RETURN); });
            if (mutation == 4) h.field(ACC_PUBLIC | ACC_STATIC, "g", "I", null);
            if (mutation == 15) { h.field(PSF, "x y", "I", 3); fs.add(new String[] {"x y", "I", "cv"}); }
            if (mutation == 17) h.method(ACC_STATIC | ACC_NATIVE, "<clinit>", "(J)V", null);
            h.clinit(m -> {
                int[] slot = {0};
                Map<String, List<Integer>> locals = new LinkedHashMap<>();
                for (String[] f : fs) {
                    if (f[2].equals("cv") && r.nextInt(3) != 0) continue;   // keep the ConstantValue
                    if (r.nextInt(14) == 0) continue;                         // left at its default (null for an array)
                    if (branches && r.nextInt(2) == 0) { Label l = new Label(); m.visitInsn(ICONST_0); m.visitJumpInsn(IFEQ, l); m.visitInsn(ICONST_1); m.visitInsn(POP); m.visitLabel(l); }
                    if (!f[1].startsWith("[")) { scalar(m, f[1], r); m.visitFieldInsn(PUTSTATIC, hn, f[0], f[1]); continue; }
                    int s = array(m, f[1], r, locals, slot, budget, mutation);
                    m.visitVarInsn(ALOAD, s);
                    m.visitFieldInsn(PUTSTATIC, hn, f[0], f[1]);
                }
                switch (mutation) {
                    case 4 -> { m.visitInsn(ICONST_1); m.visitFieldInsn(PUTSTATIC, hn, "g", "I"); }
                    case 5 -> { m.visitMethodInsn(INVOKESTATIC, "java/lang/System", "nanoTime", "()J", false); m.visitInsn(POP2); }
                    case 6 -> m.visitInsn(NOP);
                    case 7 -> { m.visitInsn(ACONST_NULL); m.visitInsn(POP); }
                    case 8 -> { m.visitLdcInsn(1.5f); m.visitInsn(POP); }
                    case 10 -> { m.visitInsn(ICONST_0); m.visitVarInsn(ISTORE, 300); }   // wide istore
                    case 11 -> { Label a = new Label(), b = new Label(), e = new Label(); m.visitJumpInsn(GOTO, b); m.visitLabel(a); m.visitJumpInsn(GOTO, e); m.visitLabel(b); m.visitJumpInsn(GOTO, a); m.visitLabel(e); }
                    case 12 -> { m.visitInsn(ICONST_2); m.visitInsn(ICONST_0); m.visitInsn(IADD); m.visitIntInsn(NEWARRAY, T_INT); m.visitInsn(POP); }
                    case 13 -> { m.visitLdcInsn("s"); m.visitInsn(POP); }
                    case 14 -> { m.visitInsn(ICONST_1); m.visitTypeInsn(ANEWARRAY, "java/lang/Object"); m.visitInsn(POP); }
                    default -> { }
                }
                m.visitInsn(RETURN);
                if (mutation == 16) { m.visitMethodInsn(INVOKESTATIC, "java/lang/System", "nanoTime", "()J", false); m.visitInsn(POP2); m.visitInsn(RETURN); }
            });
            try {
                c.put(hn, h.bytes());
            } catch (RuntimeException e) {
                continue;   // ASM could not write this one (a frame it cannot compute): not a case
            }
            for (String[] f : fs) {
                String t = f[1];
                int dims = t.lastIndexOf('[') + 1;
                int depth = dims == 0 ? 0 : r.nextInt(dims + 1);
                int[] path = new int[depth];
                for (int i = 0; i < depth; i++) path[i] = r.nextInt(3);
                boolean len = depth < dims;
                oneEach(c, "p/R", new Read(hn, f[0], t, path, len));
            }
            judge(c);
        }
    }

    static int edgeInt(Random r) {
        int[] e = {0, 1, -1, 2, 127, 128, -128, -129, 255, 256, 32767, 32768, -32768, -32769, 65535, 65536, Integer.MAX_VALUE, Integer.MIN_VALUE};
        return r.nextInt(3) == 0 ? r.nextInt() : e[r.nextInt(e.length)];
    }

    static void scalar(MethodVisitor m, String t, Random r) {
        if (t.equals("J")) { long v = r.nextInt(3) == 0 ? r.nextLong() : edgeInt(r); pushLong(m, v); if (r.nextInt(5) == 0) { m.visitInsn(L2I); m.visitInsn(I2L); } return; }
        push(m, edgeInt(r));
        if (r.nextInt(5) == 0) m.visitInsn(switch (t) { case "B" -> I2B; case "C" -> I2C; case "S" -> I2S; default -> INEG; });
    }

    static void writeField(MethodVisitor m, String hn, String[] f, Random r) {
        if (f[1].startsWith("[")) m.visitInsn(ACONST_NULL); else scalar(m, f[1], r);
        m.visitFieldInsn(PUTSTATIC, hn, f[0], f[1]);
    }

    /** An array of type t into a fresh local (returned): reused from a local of the same type (sharing), or allocated and filled. */
    static int array(MethodVisitor m, String t, Random r, Map<String, List<Integer>> locals, int[] slot, int[] budget, int mutation) {
        List<Integer> have = locals.computeIfAbsent(t, k -> new ArrayList<>());
        if (!have.isEmpty() && r.nextInt(6) == 0) return have.get(r.nextInt(have.size()));
        int dims = t.lastIndexOf('[') + 1;
        String leaf = t.substring(dims);
        int s = slot[0]++;
        int choice = r.nextInt(4);
        if (dims == 1 || choice == 0) {
            int n = Math.min(r.nextInt(4), Math.max(0, budget[0]));
            if (mutation == 9 && r.nextInt(2) == 0) n = 1100;
            if (mutation == 13 && r.nextInt(2) == 0) n = -1;
            budget[0] -= Math.max(n, 0);
            push(m, n);
            if (dims == 1) m.visitIntInsn(NEWARRAY, atype(leaf)); else m.visitTypeInsn(ANEWARRAY, t.substring(1));
            m.visitVarInsn(ASTORE, s);
            for (int i = 0; i < n && i < 4; i++) {
                if (dims > 1 && r.nextInt(5) == 0) continue;   // a null row
                m.visitVarInsn(ALOAD, s);
                push(m, i);
                if (dims == 1) { if (leaf.equals("J")) pushLong(m, r.nextLong()); else push(m, edgeInt(r)); }
                else { int c = array(m, t.substring(1), r, locals, slot, budget, mutation); m.visitVarInsn(ALOAD, c); }
                m.visitInsn(store(t.substring(1)));
            }
        } else {
            int k = 1 + r.nextInt(dims);   // fewer than dims makes null rows
            if (r.nextInt(3) != 0) k = dims;
            long product = 1, total = 0;
            int[] counts = new int[k];
            for (int i = 0; i < k; i++) { counts[i] = r.nextInt(4); product *= counts[i]; total += product; }
            if (total > budget[0]) { for (int i = 0; i < k; i++) counts[i] = 0; total = 0; }
            budget[0] -= (int) total;
            for (int c : counts) push(m, c);
            m.visitMultiANewArrayInsn(t, k);
            m.visitVarInsn(ASTORE, s);
            if (k == dims && counts[0] > 0 && r.nextBoolean()) {   // write one leaf through the rows
                m.visitVarInsn(ALOAD, s);
                String rt = t;
                for (int i = 0; i < dims - 1; i++) { push(m, 0); m.visitInsn(AALOAD); rt = rt.substring(1); }
                if (counts[dims - 1] > 0) {
                    push(m, 0);
                    if (leaf.equals("J")) pushLong(m, r.nextLong()); else push(m, edgeInt(r));
                    m.visitInsn(store(leaf));
                } else m.visitInsn(POP);
            }
        }
        have.add(s);
        return s;
    }

    static int atype(String leaf) {
        return switch (leaf) { case "Z" -> T_BOOLEAN; case "B" -> T_BYTE; case "S" -> T_SHORT; case "C" -> T_CHAR; case "J" -> T_LONG; default -> T_INT; };
    }

    /** L38.4's measurement: one run whose read reaches extraction ({@code extract}) or whose only read is unlinked ({@code unlinked}). */
    static void env(String which) throws Exception {
        Map<String, byte[]> binary = new LinkedHashMap<>();
        binary.put("p.D", plain("p/D").bytes());
        Case c = new Case("env");
        oneEach(c, "p/R", read("p/D", "T", "[I", 2), read("java/lang/Integer", "MAX_VALUE", "I"));
        binary.put("p.R", readers("p/R", c.readers, c.custom));
        String id = which.equals("extract") ? "p.R#r0()I" : "p.R#r1()I";
        try {
            Ir.Document d = Lifter.liftDocument(ClassPath.ofClasses(binary), List.of(id), Ir.Compiler.assembler, false, Structurer::structure);
            JsonNode doc = JSON.readTree(IrWriter.text(d));
            JsonNode m = method(doc, id);
            System.out.println("env " + which + ": document, " + (m.has("refused") ? "refused " + m.get("refused").get(0).get("code").asText() : "lifted") + ", constants " + (doc.has("constants") ? doc.get("constants").size() : 0));
        } catch (Exception e) {
            System.out.println("env " + which + ": stopped: " + e.getClass().getSimpleName() + ": " + e.getMessage());
        }
    }

    /**
     * L38's outcome is a function of the class files and the pinned JDK (the adversarial question of plan/M5.md: which initializer passes
     * the guard and yet makes the constant depend on JVM state?). run.sh runs this under several JVM configurations that L38.4's closed
     * list admits (the interpreter alone, assertions, heap and stack sizes, processor count) and requires one hash: every case of
     * {@code enc} and {@code meta} and 60 random holders, each lifted twice in this JVM (cold, then after the others).
     */
    static void docs() throws Exception {
        collected = new ArrayList<>();
        for (int pass = 0; pass < 2; pass++) {
            Enc1d.enc();
            Enc1d.meta();
            rand(60, 20261010L);
        }
        int half = collected.size() / 2;
        if (!collected.subList(0, half).equals(collected.subList(half, collected.size()))) {
            System.out.println("env docs: the second pass differs from the first");
            return;
        }
        java.security.MessageDigest md = java.security.MessageDigest.getInstance("SHA-256");
        for (String d : collected.subList(0, half)) md.update((d + "\n").getBytes(StandardCharsets.UTF_8));
        long stops = collected.subList(0, half).stream().filter(d -> d.contains("\nstopped: ")).count();
        System.out.println("env docs: " + half + " documents, " + stops + " stopped, sha256 " + java.util.HexFormat.of().formatHex(md.digest()));
    }

    /**
     * L38.4: "Interrupted waiting is also tool failure; it is not an extraction timeout or a refusal." The caller is interrupted before
     * each of {@code n} runs whose one read reaches extraction: each run either stops naming the reader and the interrupted wait (the
     * worker was still alive when the caller waited), or, when the worker ended before the wait, gives the document with the read
     * extracted. A document that refuses the read, or any other stop, is a failure. The caller's interrupt survives either way.
     */
    static void interrupt(int n) {
        Map<String, byte[]> binary = new LinkedHashMap<>();
        binary.put("p.D", plain("p/D").bytes());
        Case c = new Case("interrupt");
        oneEach(c, "p/R", read("p/D", "T", "[I", 2));
        binary.put("p.R", readers("p/R", c.readers, c.custom));
        Map<String, Integer> kinds = new TreeMap<>();
        for (int i = -1; i < n; i++) {   // run -1 is not interrupted: the measurements before first use are made there, not counted
            String kind;
            if (i >= 0) Thread.currentThread().interrupt();
            try {
                Ir.Document d = Lifter.liftDocument(ClassPath.ofClasses(binary), List.of("p.R#r0()I"), Ir.Compiler.assembler, false, Structurer::structure);
                JsonNode m = method(JSON.readTree(IrWriter.text(d)), "p.R#r0()I");
                kind = m.has("refused") ? "refused " + m.get("refused") : "document, extracted";
            } catch (Exception e) {
                String msg = String.valueOf(e.getMessage());
                kind = msg.contains("p.R#r0()I") && msg.contains("interrupted") ? "stopped, interrupted wait" : "stopped: " + e;
            }
            if (i < 0) {
                if (!kind.equals("document, extracted") || Thread.interrupted()) { System.out.println("env interrupt: FAIL the uninterrupted run: " + kind); return; }
                continue;
            }
            if (!Thread.interrupted()) kind += " (the caller's interrupt was lost)";
            kinds.merge(kind, 1, Integer::sum);
        }
        boolean ok = kinds.keySet().stream().allMatch(k -> k.equals("document, extracted") || k.equals("stopped, interrupted wait"));
        // M12-S4: since J1 of M5-T2-f1 (383da45f0) the lifter's work runs on its own thread (AnalysisThread, "achates-lift") and the
        // caller's interrupt ends the caller's wait for that thread: the runs above stop there, before L38.4's wait is reached, and
        // the plant of that wait (r2-interrupt-as-refusal) was seen by no run. The wait of L38.4 is the analysis thread's, for the
        // worker "achates-constant-extraction", so the interrupt is given to that thread while that worker lives: a watcher spins
        // until the worker exists and interrupts the analysis thread. A run where the interrupt met the wait stops naming the reader
        // and the interrupted wait for constant extraction; one where the worker had ended gives the document (or stops at a later
        // interrupted wait, a JVM link's). Which of these a run is depends on the scheduler, so the runs go on until n of them met the wait
        // (at most 40 n runs): the judgement asks for those n and for no other kind, whatever the host's load.
        Map<String, Integer> at = new TreeMap<>();
        int met = 0, runs = 0;
        while (ok && met < n && runs < 40 * n) {
            runs++;
            java.util.concurrent.atomic.AtomicBoolean done = new java.util.concurrent.atomic.AtomicBoolean();
            Thread watcher = new Thread(() -> {
                Thread[] all = new Thread[64];
                while (!done.get()) {
                    int k = Thread.currentThread().getThreadGroup().enumerate(all);
                    Thread lift = null, extraction = null;
                    for (int j = 0; j < k; j++) {
                        if (all[j].getName().equals("achates-lift")) lift = all[j];
                        else if (all[j].getName().equals("achates-constant-extraction")) extraction = all[j];
                    }
                    if (lift != null && extraction != null) { lift.interrupt(); return; }
                    Thread.onSpinWait();
                }
            }, "review1d-watcher");
            watcher.setDaemon(true);
            watcher.start();
            String kind;
            try {
                Ir.Document d = Lifter.liftDocument(ClassPath.ofClasses(binary), List.of("p.R#r0()I"), Ir.Compiler.assembler, false, Structurer::structure);
                JsonNode m = method(JSON.readTree(IrWriter.text(d)), "p.R#r0()I");
                kind = m.has("refused") ? "refused " + m.get("refused") : "document, extracted";
            } catch (Exception e) {
                String msg = String.valueOf(e.getMessage());
                if (msg.contains("p.R#r0()I") && msg.contains("interrupted while waiting for constant extraction")) { kind = "stopped, interrupted wait for constant extraction"; met++; }
                // a late interrupt can meet the wait of a later JVM link instead (JvmVerifier.execute: its join's InterruptedException
                // is a tool outcome, "the class ... cannot be linked on this JVM (...): java.lang.InterruptedException")
                else if (msg.contains("p.R#r0()I") && msg.contains("cannot be linked on this JVM") && msg.endsWith(": java.lang.InterruptedException")
                        && e instanceof achates.lift.LiftFailure) kind = "stopped, interrupted wait for the JVM's link";
                else kind = msg.contains("p.R#r0()I") && msg.contains("interrupted") ? "stopped, interrupted wait" : "stopped: " + e;
            }
            done.set(true);
            try { watcher.join(); } catch (InterruptedException e) { kind += " (the caller was interrupted)"; }
            if (Thread.interrupted()) kind += " (the caller was interrupted)";
            at.merge(kind, 1, Integer::sum);
            if (kind.startsWith("stopped: ") || kind.startsWith("refused ") || kind.endsWith(" (the caller was interrupted)")) break;   // a failure: no more runs
        }
        boolean okAt = at.keySet().stream().allMatch(k -> k.equals("document, extracted") || k.equals("stopped, interrupted wait")
                || k.equals("stopped, interrupted wait for constant extraction") || k.equals("stopped, interrupted wait for the JVM's link")) && met >= n;
        System.out.println("env interrupt: " + (ok && okAt ? "ok" : "FAIL") + " " + kinds + "; the analysis thread interrupted at extraction's wait, "
                + runs + " runs: " + at);
    }

    public static void main(String[] args) throws Exception {
        if (args[0].equals("--env") && args[1].equals("interrupt")) { interrupt(Integer.parseInt(args[2])); return; }
        if (args[0].equals("--env") && args[1].equals("docs")) { docs(); return; }
        if (args[0].equals("--env")) { env(args[1]); return; }
        if (args[0].equals("--dump-dbg")) {   // the class files of dbg/<mode>/v<major> for run.sh's `achates extract`
            Path dir = Path.of(args[1]);
            Files.createDirectories(dir.resolve("p"));
            Files.write(dir.resolve("p/D.class"), dbgHolder(Integer.parseInt(args[3]), args[2]));
            Case c = new Case("dump");
            oneEach(c, "p/R", read("p/D", "T", "[I", 1), length("p/D", "T", "[I"), read("p/D", "K", "I"));
            Files.write(dir.resolve("p/R.class"), readers("p/R", c.readers, c.custom));
            return;
        }
        Path out = Path.of(args[0]);
        int rand = 300;
        long seed = 20261010L;
        for (int i = 1; i < args.length; i++) {
            if (args[i].equals("--rand")) rand = Integer.parseInt(args[++i]);
            else if (args[i].equals("--seed")) seed = Long.parseLong(args[++i]);
        }
        dbg();
        narrow();
        edge();
        Enc1d.enc();    // round 2
        Enc1d.meta();
        rand(rand, seed);
        StringBuilder kinds = new StringBuilder();
        randKinds.forEach((k, v) -> kinds.append(k.isEmpty() ? "-" : k).append('=').append(v).append(' '));
        System.out.println("rand: " + rand + " cases, outcome classes (E extracted, e extracted with reasons, R refused, U unlinked): " + kinds.toString().trim());
        Files.createDirectories(out);
        Files.writeString(out.resolve("outcomes.txt"), String.join("\n", outcomes) + "\n", StandardCharsets.UTF_8);
        System.out.println("review1d: " + oks + " ok, " + fails + " failed");
        System.exit(fails == 0 ? 0 : 1);
    }
}
