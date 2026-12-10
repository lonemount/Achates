import achates.evidence.EvidenceFile;
import achates.fixture.ClassFile;
import achates.fixture.Resolver;
import java.io.IOException;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * M5-T1d-d3, reviewer: the form of the evidence kind {@code static-read} (docs/fixture-format.md 6.2; plan/M5-tasks.md, "M5-T1d-d3":
 * SR1 and SR2; decision "M5-T1d-d3", items 1 to 3) as its words say, read with ASM's {@code ClassReader} directly, beside three other
 * readings of the same class files:
 * <ul>
 *   <li><b>form</b>: SR2 (the judged method's code holds no {@code putstatic}) and SR1 (a {@code getstatic} that names a class D of the
 *       build output, D declares a field of the instruction's name and descriptor, and that field lacks ACC_STATIC or ACC_FINAL (a), or
 *       a method of D not named {@code <clinit>} holds a {@code putstatic} of its name and descriptor, whatever class it names (b)).
 *       Every instruction counts, reachable or not. Nothing else is read: no access, no class clause, no descriptor, no order. The
 *       read SR1 takes is the first in code order that qualifies, (a) before (b) for one read. Offsets come from the raw code bytes
 *       (Statics5.Raw.walk: switch padding and {@code wide} by hand), not from ASM;
 *   <li><b>text</b>: what docs/ir-spec.md section 7 and L38 give each static instruction of the method: a {@code putstatic} is
 *       {@code MUTABLE_STATIC}; a {@code getstatic} is read by {@code Statics5} (the reviewer's second reading of L38.1 to L38.5, a copy
 *       pinned to branch M5-T1d's 7232dcb3) over the analysed classes (the build output without the platform's {@code java/*} names,
 *       2.6). The kind the method needs: {@code static-write} when it holds a {@code putstatic}, {@code static-read} when a read alone
 *       gives it {@code MUTABLE_STATIC}, none otherwise;
 *   <li><b>jvm</b>: the method run in a fresh loader over the build output (zero arguments), and, for the field SR1 took, every
 *       static no-argument method of the build output that holds a {@code putstatic} of its name and descriptor, run in a fresh loader
 *       with the field read before and after: whether the JVM ever changes it;
 *   <li><b>product</b>: the check {@code achates evidence} runs, as {@code --verbose} printed it for the part ({@code cli:}), or, for
 *       classes no fixture can hold and for the plants, the product's class {@code achates.cli.StaticReadEvidence} called directly
 *       ({@code direct:}, by reflection: the class is package-private). Its status must be the form's, and its detail must name what
 *       the form takes: on a pass, the clause, the byte offset and the triple of SR1's read; on a fail, SR2's first {@code putstatic}
 *       (offset and triple) when the method holds one, else SR1.
 * </ul>
 * The verdict compares form and text: "agree", "GAP" (the form passes a method that has no {@code MUTABLE_STATIC}: the reason
 * comparison, 12.1 item 1, decides, as the decision's item 5 says) or "FINDING" (the form fails a method that needs
 * {@code static-read}, or passes a writer). "PRODUCT DIFFERS" marks a product check that is not the form's.
 *
 * <p>Modes:
 * <ul>
 *   <li>{@code probes <scratch root> <evidence --verbose log | -> [--form-only]}: the probes of {@code tests/fixtures/review/probe/} of
 *       the scratch root, as {@code achates fixtures build} wrote them under {@code build/fixtures}; the methods their {@code method:}
 *       parts select (the implicit entry when there is none); and two generated classes the assembler cannot write. With {@code -}
 *       the product is called directly for every method; {@code --form-only} prints only the form and the product (the plants).
 *       Exit 1 on a FINDING, a PRODUCT DIFFERS, a CLI line missing or one for a method no part selects.
 *   <li>{@code sweep <build out> <fixtures list json> <manifest dir> <readers file>}: every method with code of every fixture build,
 *       the product called directly beside the form and the text; the manifests of the tree where a fixture has them (a method whose
 *       {@code MUTABLE_STATIC} is only at {@code getstatic} offsets must pass, one with it at a {@code putstatic} must fail); the
 *       readers the file names must pass. Exit 1 on a FINDING, a PRODUCT DIFFERS, a manifest's reader that fails or writer that passes,
 *       a named reader missing or failing, or fewer than 15,000 methods.
 * </ul>
 */
public final class ReadForm {
    private ReadForm() {}

    // ---- the form: SR1 and SR2, by the words of the plan ----

    record Form(boolean pass, String sr1, char clause, int readAt, String readTriple, String sr2, int putAt, String putTriple) {
        String text() {
            if (pass) return "static-read PASS: SR1 " + sr1 + "; SR2 holds";
            return "static-read FAIL:" + (sr1 == null ? " SR1 fails (no getstatic of a field that D declares and (a) or (b) gives)" : " SR1 " + sr1 + ";")
                    + (sr2 == null ? " SR2 holds" : " SR2 fails (" + sr2 + ")");
        }
    }

    static Form form(Map<String, ClassNode> out, MethodNode m, List<Integer> at) {
        String sr1 = null, readTriple = null, putTriple = null;
        char clause = 0;
        int readAt = -1, putAt = -1;
        List<String> puts = new ArrayList<>();
        int k = 0;
        for (AbstractInsnNode in : m.instructions) {
            if (in.getOpcode() < 0) continue;
            int pc = at.get(k++);
            if (in.getOpcode() == Opcodes.PUTSTATIC) {
                puts.add("putstatic@" + pc + " " + triple((FieldInsnNode) in));
                if (putAt < 0) { putAt = pc; putTriple = triple((FieldInsnNode) in); }
            }
            if (in.getOpcode() != Opcodes.GETSTATIC || sr1 != null) continue;
            FieldInsnNode g = (FieldInsnNode) in;
            ClassNode d = out.get(g.owner);
            if (d == null) continue;
            FieldNode f = declared(d, g.name, g.desc);
            if (f == null) continue;
            if ((f.access & Opcodes.ACC_STATIC) == 0 || (f.access & Opcodes.ACC_FINAL) == 0) {
                sr1 = "getstatic@" + pc + " " + triple(g) + " (a: " + ((f.access & Opcodes.ACC_STATIC) == 0 ? "not static" : "not final") + ")";
                clause = 'a';
            } else {
                String w = writer(d, g.name, g.desc);
                if (w == null) continue;
                sr1 = "getstatic@" + pc + " " + triple(g) + " (b: " + w + ")";
                clause = 'b';
            }
            readAt = pc;
            readTriple = triple(g);
        }
        String sr2 = puts.isEmpty() ? null : String.join(", ", puts);
        return new Form(sr1 != null && sr2 == null, sr1, clause, readAt, readTriple, sr2, putAt, putTriple);
    }

    static FieldNode declared(ClassNode d, String name, String desc) {
        for (FieldNode f : d.fields) if (f.name.equals(name) && f.desc.equals(desc)) return f;
        return null;
    }

    /** A method of D whose name is not {@code <clinit>} and that holds a putstatic of the name and descriptor, whatever owner. */
    static String writer(ClassNode d, String name, String desc) {
        for (MethodNode mm : d.methods) {
            if (mm.name.equals("<clinit>")) continue;
            for (AbstractInsnNode in : mm.instructions) {
                if (in.getOpcode() == Opcodes.PUTSTATIC && ((FieldInsnNode) in).name.equals(name) && ((FieldInsnNode) in).desc.equals(desc))
                    return mm.name + mm.desc + " writes it through " + ((FieldInsnNode) in).owner;
            }
        }
        return null;
    }

    static String triple(FieldInsnNode f) { return f.owner + "." + f.name + ":" + f.desc; }

    // ---- the product's check, and what it must say ----

    /** achates.cli.StaticReadEvidence over one build directory, called as EvidenceJudge calls it (one instance per fixture build). */
    static final class Product {
        private final Object reader;
        private final Method check;

        Product(Path dir) throws Exception {
            Class<?> k = Class.forName("achates.cli.StaticReadEvidence");
            Constructor<?> c = k.getDeclaredConstructor(Path.class);
            c.setAccessible(true);
            check = k.getDeclaredMethod("check", Resolver.Entry.class);
            check.setAccessible(true);
            try {
                reader = c.newInstance(dir);
            } catch (InvocationTargetException e) {
                throw e.getCause() instanceof Exception x ? x : e;
            }
        }

        /** "pass: detail" or "fail: detail", as `achates evidence --verbose` prints a check. */
        String check(String owner, String name, String desc) throws Exception {
            EvidenceFile.Check ch = (EvidenceFile.Check) check.invoke(reader, new Resolver.Entry(owner, new ClassFile.Method(name, desc, 0, List.of())));
            if (!ch.kind().equals("static-read")) return "kind " + ch.kind() + ": " + ch.status() + ": " + ch.detail();
            return ch.status() + ": " + ch.detail();
        }
    }

    /** Null when the product's "status: detail" says what the form takes, else what differs. */
    static String compare(Form f, String product) {
        if (product == null) return "no product check for the method";
        String want = f.pass() ? "pass" : "fail";
        if (!product.startsWith(want + ": ")) return "the form says " + want + ", the product " + product;
        String detail = product.substring(want.length() + 2);
        String prefix;
        if (f.pass()) {
            prefix = "SR1 (" + f.clause() + "): getstatic @" + f.readAt() + " " + f.readTriple() + (f.clause() == 'a' ? " (" : "; ");
        } else if (f.sr2() != null) {
            prefix = "SR2 failed: putstatic @" + f.putAt() + " " + f.putTriple();
            if (!detail.equals(prefix)) return "the detail is not SR2's first putstatic (" + prefix + ")";
            return null;
        } else {
            prefix = "SR1 failed:";
        }
        return detail.startsWith(prefix) ? null : "the detail does not begin with '" + prefix + "'";
    }

    // ---- the text: section 7's putstatic row and Statics5 for each getstatic ----

    record Text(String rows, String needs) {}

    static Text text(Statics5 s5, ClassNode reader, MethodNode m, List<Integer> at) {
        List<String> rows = new ArrayList<>();
        boolean put = false, readMs = false;
        int k = 0;
        for (AbstractInsnNode in : m.instructions) {
            if (in.getOpcode() < 0) continue;
            int pc = at.get(k++);
            if (in.getOpcode() == Opcodes.PUTSTATIC) { put = true; rows.add("putstatic@" + pc + " MUTABLE_STATIC"); }
            if (in.getOpcode() != Opcodes.GETSTATIC) continue;
            String r;
            try {
                Statics5.Outcome o = s5.read(reader, (FieldInsnNode) in);
                r = o.text();
                if (o.kind == Statics5.Kind.REFUSED && "MUTABLE_STATIC".equals(o.code)) readMs = true;
            } catch (RuntimeException e) {
                r = "tool error " + e;
            }
            rows.add("getstatic@" + pc + " " + triple((FieldInsnNode) in) + " " + r);
        }
        String needs = put ? "static-write" : readMs ? "static-read" : "none (no MUTABLE_STATIC)";
        return new Text(rows.isEmpty() ? "(no static instruction)" : String.join("; ", rows), needs);
    }

    static String verdict(Form f, Text t) {
        boolean needsRead = t.needs().equals("static-read");
        if (f.pass() == needsRead) {
            return "agree" + (needsRead ? "" : t.needs().equals("static-write") ? " (a writer: static-write)" : " (no MUTABLE_STATIC; static-read fails)");
        }
        if (needsRead) return "FINDING: the method needs static-read and the form refuses it";
        if (t.needs().equals("static-write")) return "FINDING: a writer passes static-read";
        return "GAP: the form passes a method with no MUTABLE_STATIC (the reason comparison decides, decision item 5)";
    }

    // ---- the class files ----

    static Map<String, byte[]> load(Path dir) throws IOException {
        Map<String, byte[]> out = new TreeMap<>();
        try (Stream<Path> s = Files.walk(dir)) {
            for (Path p : s.filter(x -> x.toString().endsWith(".class")).sorted().toList()) {
                byte[] b = Files.readAllBytes(p);
                out.put(new ClassReader(b).getClassName(), b);
            }
        }
        return out;
    }

    static Map<String, ClassNode> nodes(Map<String, byte[]> bytes) {
        Map<String, ClassNode> out = new TreeMap<>();
        for (var e : bytes.entrySet()) { ClassNode cn = new ClassNode(); new ClassReader(e.getValue()).accept(cn, 0); out.put(e.getKey(), cn); }
        return out;
    }

    /** The analysed classes (docs/ir-spec.md 2.6): the build output without the platform's java.* names. */
    static Map<String, byte[]> analysed(Map<String, byte[]> bytes) {
        Map<String, byte[]> out = new TreeMap<>(bytes);
        out.keySet().removeIf(n -> n.startsWith("java/"));
        return out;
    }

    /** The code offset of each instruction of the method, in ASM's order (javap's offsets, from the raw code). */
    static List<Integer> offsets(byte[] classBytes, MethodNode m) {
        for (Statics5.Raw.RawMethod rm : new Statics5.Raw(classBytes).methods) {
            if (rm.name().equals(m.name) && rm.desc().equals(m.desc) && rm.code() != null) {
                List<Integer> at = new ArrayList<>();
                List<int[]> raw = Statics5.Raw.walk(rm.code());
                int k = 0;
                for (AbstractInsnNode in : m.instructions) {
                    if (in.getOpcode() < 0) continue;
                    int[] r = raw.get(k++);
                    if ((in.getOpcode() == Opcodes.GETSTATIC || in.getOpcode() == Opcodes.PUTSTATIC) && in.getOpcode() != r[1])
                        throw new IllegalStateException("offset walk out of step in " + m.name + m.desc);
                    at.add(r[0]);
                }
                if (k != raw.size()) throw new IllegalStateException("offset walk out of step in " + m.name + m.desc);
                return at;
            }
        }
        throw new IllegalStateException("no code for " + m.name + m.desc);
    }

    // ---- the JVM ----

    static final class Group extends ClassLoader {
        final Map<String, byte[]> bytes;
        Group(Map<String, byte[]> bytes, ClassLoader parent) { super(parent); this.bytes = bytes; }
        @Override protected Class<?> findClass(String name) throws ClassNotFoundException {
            byte[] b = bytes.get(name.replace('.', '/'));
            if (b == null) throw new ClassNotFoundException(name);
            return defineClass(name, b, 0, b.length);
        }
    }

    static ClassLoader parent;

    static String thrown(Throwable t) {
        while ((t instanceof InvocationTargetException || t instanceof ExceptionInInitializerError) && t.getCause() != null) t = t.getCause();
        String msg = t.getMessage();
        // a loader's identity hash in the JVM's message is not the same twice
        return "throws " + t.getClass().getName() + (msg == null ? "" : ": " + msg.replaceAll("\\s+", " ").replaceAll("@[0-9a-f]+", "@<hash>"));
    }

    static Object zero(Class<?> c) {
        if (c == boolean.class) return false;
        if (c == char.class) return (char) 0;
        if (c == byte.class) return (byte) 0;
        if (c == short.class) return (short) 0;
        if (c == int.class) return 0;
        if (c == long.class) return 0L;
        if (c == float.class) return 0f;
        if (c == double.class) return 0d;
        if (c.isEnum()) return c.getEnumConstants()[0];
        return null;
    }

    static Object receiver(Class<?> c) throws Exception {
        for (Field f : c.getDeclaredFields()) {
            if (Modifier.isStatic(f.getModifiers()) && f.getType() == c) { f.setAccessible(true); return f.get(null); }
        }
        if (c.getName().endsWith("$Companion")) {
            Class<?> outer = Class.forName(c.getName().substring(0, c.getName().length() - "$Companion".length()), true, c.getClassLoader());
            for (Field f : outer.getDeclaredFields()) {
                if (Modifier.isStatic(f.getModifiers()) && f.getType() == c) { f.setAccessible(true); return f.get(null); }
            }
        }
        Constructor<?> k = c.getDeclaredConstructor();
        k.setAccessible(true);
        return k.newInstance();
    }

    /** The method run once in a fresh loader over the build output, with zero arguments. */
    static String run(Map<String, byte[]> bytes, String owner, String name, String desc) {
        try {
            Class<?> c = Class.forName(owner.replace('/', '.'), true, new Group(bytes, parent));
            Type[] args = Type.getArgumentTypes(desc);
            if (name.equals("<init>")) {
                for (Constructor<?> k : c.getDeclaredConstructors()) {
                    if (Type.getConstructorDescriptor(k).equals(desc)) {
                        k.setAccessible(true);
                        Object[] a = new Object[args.length];
                        for (int i = 0; i < a.length; i++) a[i] = zero(k.getParameterTypes()[i]);
                        k.newInstance(a);
                        return "constructs";
                    }
                }
                return "no such constructor";
            }
            for (Method m : c.getDeclaredMethods()) {
                if (!m.getName().equals(name) || !Type.getMethodDescriptor(m).equals(desc)) continue;
                m.setAccessible(true);
                Object[] a = new Object[args.length];
                for (int i = 0; i < a.length; i++) a[i] = zero(m.getParameterTypes()[i]);
                Object r = m.invoke(Modifier.isStatic(m.getModifiers()) ? null : receiver(c), a);
                return "returns " + r;
            }
            return "no such method";
        } catch (Throwable t) {
            return thrown(t);
        }
    }

    static Object value(Class<?> d, String name, String desc) throws Exception {
        for (Field f : d.getDeclaredFields()) {
            if (f.getName().equals(name) && Type.getDescriptor(f.getType()).equals(desc)) {
                f.setAccessible(true);
                Object v = f.get(null);
                return v instanceof int[] a ? java.util.Arrays.toString(a) : v;
            }
        }
        throw new NoSuchFieldException(name + ":" + desc);
    }

    /** For the field SR1 took: every static no-argument method of the build output with a putstatic of its name and descriptor. */
    static String writes(Map<String, byte[]> bytes, Map<String, ClassNode> out, Form form) {
        if (form.sr1() == null) return null;
        String triple = form.readTriple();
        String owner = triple.substring(0, triple.lastIndexOf('.'));
        String nd = triple.substring(triple.lastIndexOf('.') + 1);
        String name = nd.substring(0, nd.indexOf(':')), desc = nd.substring(nd.indexOf(':') + 1);
        FieldNode f = declared(out.get(owner), name, desc);
        if ((f.access & Opcodes.ACC_STATIC) == 0) return owner + "." + name + " is an instance field";
        List<String> runs = new ArrayList<>();
        for (ClassNode c : out.values()) {
            for (MethodNode m : c.methods) {
                if (m.name.equals("<clinit>") || !m.desc.equals("()V") || (m.access & Opcodes.ACC_STATIC) == 0) continue;
                boolean puts = false;
                for (AbstractInsnNode in : m.instructions)
                    if (in.getOpcode() == Opcodes.PUTSTATIC && ((FieldInsnNode) in).name.equals(name) && ((FieldInsnNode) in).desc.equals(desc)) puts = true;
                if (!puts) continue;
                String r;
                try {
                    Group g = new Group(bytes, parent);
                    Class<?> d = Class.forName(owner.replace('/', '.'), true, g);
                    Object before = value(d, name, desc);
                    Class<?> w = Class.forName(c.name.replace('/', '.'), true, g);
                    Method wm = w.getDeclaredMethod(m.name);
                    wm.setAccessible(true);
                    try {
                        wm.invoke(null);
                        Object after = value(d, name, desc);
                        r = java.util.Objects.equals(before, after) ? "leaves it " + before : "changes it " + before + " -> " + after;
                    } catch (Throwable t) {
                        r = thrown(t) + ", it stays " + value(d, name, desc);
                    }
                } catch (Throwable t) {
                    r = thrown(t);
                }
                runs.add(c.name + "." + m.name + "() " + r);
            }
        }
        return owner + "." + name + ":" + desc + (runs.isEmpty() ? ": no static no-argument method writes it" : ": " + String.join("; ", runs));
    }

    // ---- the probes: the scratch root's fixtures, as `achates fixtures build` compiled them ----

    static List<String> compilersOf(String file) {
        if (file.endsWith(".java")) return List.of("javac", "ecj");
        if (file.endsWith(".kt")) return List.of("kotlinc");
        return List.of("assembler");
    }

    /** The header's lines: the value of each `// key: value` line before the first line that does not start with `//`. */
    static List<String[]> header(String source) {
        List<String[]> out = new ArrayList<>();
        for (String line : source.split("\n")) {
            if (!line.startsWith("//")) break;
            Matcher m = Pattern.compile("^// ([a-z]+): (.*)$").matcher(line);
            if (m.matches()) out.add(new String[] {m.group(1), m.group(2).strip()});
        }
        return out;
    }

    /** "owner#name(desc)" for each method the header selects: its `method:` parts, or the implicit entry (fixture-format 4). */
    static List<String> selected(String file, String source, Map<String, ClassNode> out) {
        String stem = file.substring(0, file.lastIndexOf('.'));
        String primary;
        if (file.endsWith(".asm")) {
            Matcher m = Pattern.compile("(?m)^\\.class (?:[a-z]+ )*(\\S+) \\d+").matcher(source);
            primary = m.find() ? m.group(1) : null;
        } else {
            primary = "review/" + stem;
            if (file.endsWith(".kt") && !out.containsKey(primary)) primary += "Kt";
        }
        List<String> sel = new ArrayList<>();
        Set<String> witnesses = new LinkedHashSet<>();
        for (String[] kv : header(source)) {
            if (kv[0].equals("method")) {
                String s = kv[1];
                String cls = s.contains("#") ? s.substring(0, s.indexOf('#')) : null;
                String md = s.contains("#") ? s.substring(s.indexOf('#') + 1) : s;
                String owner = cls == null ? primary : cls.contains(".") ? cls.replace('.', '/') : "review/" + cls;
                sel.add(owner + "#" + md);
            }
            if (kv[0].equals("witness")) for (String w : kv[1].split(",\\s*")) witnesses.add(w.substring(w.indexOf('=') + 1).strip());
        }
        if (!sel.isEmpty()) return sel;
        ClassNode pc = out.get(primary);
        for (MethodNode m : pc.methods) {
            if (m.name.equals("<init>") || m.name.equals("<clinit>") || (m.access & (Opcodes.ACC_SYNTHETIC | Opcodes.ACC_BRIDGE)) != 0) continue;
            if (witnesses.contains(primary.substring(primary.lastIndexOf('/') + 1) + "#" + m.name) || m.name.equals("gen")) continue;
            sel.add(primary + "#" + m.name + m.desc);
        }
        return sel;
    }

    /** The static-read lines of an `achates evidence --verbose` log: "<key> [<compiler>] <id>" to "status: detail". */
    static Map<String, String> cliLines(Path log) throws IOException {
        Map<String, String> out = new TreeMap<>();
        Pattern p = Pattern.compile("^(\\S+ \\[\\w+\\] \\S+): static-read (pass|fail|pending): (.*)$");
        for (String line : Files.readAllLines(log, StandardCharsets.UTF_8)) {
            Matcher m = p.matcher(line);
            if (m.matches() && out.put(m.group(1), m.group(2) + ": " + m.group(3)) != null) out.put(m.group(1), "twice: " + line);
        }
        return out;
    }

    static int problems;
    static final Map<String, Integer> COUNT = new TreeMap<>();

    static void judge(String key, String compiler, Map<String, byte[]> bytes, List<String> sel, StringBuilder sb, boolean formOnly,
            Map<String, String> cli, Product direct, Set<String> used) throws Exception {
        Map<String, ClassNode> out = nodes(bytes);
        Statics5 s5 = formOnly ? null : new Statics5(analysed(bytes));
        for (String s : sel) {
            String owner = s.substring(0, s.indexOf('#')), md = s.substring(s.indexOf('#') + 1);
            String name = md.substring(0, md.indexOf('(')), desc = md.substring(md.indexOf('('));
            ClassNode cn = out.get(owner);
            MethodNode m = cn == null ? null : cn.methods.stream().filter(x -> x.name.equals(name) && x.desc.equals(desc)).findFirst().orElse(null);
            sb.append(key).append(" [").append(compiler).append("] ").append(owner).append('#').append(name).append(desc).append('\n');
            if (m == null) { sb.append("  (no such method in this build)\n"); problems++; continue; }
            List<Integer> at = offsets(bytes.get(owner), m);
            Form f = form(out, m, at);
            if (!formOnly) {
                Text t = text(s5, cn, m, at);
                String v = verdict(f, t);
                sb.append("  text:    ").append(t.rows()).append("; needs ").append(t.needs()).append('\n');
                sb.append("  form:    ").append(f.text()).append('\n');
                sb.append("  jvm:     ").append(run(bytes, owner, name, desc));
                String w = writes(bytes, out, f);
                if (w != null) sb.append("; ").append(w);
                sb.append('\n');
                sb.append("  verdict: ").append(v).append('\n');
                COUNT.merge("verdict " + v.replaceAll("[:(].*", "").strip(), 1, Integer::sum);
                if (v.startsWith("FINDING")) problems++;
            } else {
                sb.append("  form:    ").append(f.text()).append('\n');
            }
            String product;
            if (cli != null) {
                String id = key + " [" + compiler + "] " + owner.replace('/', '.') + "#" + name + desc;
                product = cli.get(id);
                used.add(id);
                sb.append("  cli:     ").append(product == null ? "(no static-read line)" : "static-read " + product).append('\n');
            } else {
                product = direct.check(owner, name, desc);
                sb.append("  direct:  static-read ").append(product).append('\n');
            }
            String diff = compare(f, product);
            sb.append("  product: ").append(diff == null ? "the form's" : "PRODUCT DIFFERS: " + diff).append('\n');
            COUNT.merge(diff == null ? "product: the form's" : "product: DIFFERS", 1, Integer::sum);
            COUNT.merge("form " + (f.pass() ? "passes" : "fails"), 1, Integer::sum);
            if (diff != null) problems++;
        }
    }

    /** The probes the assembler cannot write: a ConstantValue on a non-final static field; an interface field that is not final. */
    static Map<String, byte[]> generated() {
        Map<String, byte[]> out = new LinkedHashMap<>();
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "review/CV", null, "java/lang/Object", null);
        cw.visitField(Opcodes.ACC_STATIC, "x", "I", null, 5).visitEnd();
        cw.visitField(Opcodes.ACC_STATIC | Opcodes.ACC_FINAL, "y", "I", null, 7).visitEnd();
        for (String[] r : new String[][] {{"fx", "review/CV", "x"}, {"fy", "review/CV", "y"}, {"fz", "review/IfaceNF", "z"}}) {
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, r[0], "()I", null, null);
            mv.visitCode();
            mv.visitFieldInsn(Opcodes.GETSTATIC, r[1], r[2], "I");
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(0, 0);
            mv.visitEnd();
        }
        cw.visitEnd();
        out.put("review/CV", cw.toByteArray());
        ClassWriter iw = new ClassWriter(0);
        iw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT, "review/IfaceNF", null, "java/lang/Object", null);
        iw.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "z", "I", null, 9).visitEnd();
        iw.visitEnd();
        out.put("review/IfaceNF", iw.toByteArray());
        return out;
    }

    static ClassLoader parentFor(String compiler) throws IOException {
        return compiler.equals("kotlinc")
                ? new URLClassLoader(new URL[] {achates.fixture.Compilers.kotlinStdlib().toUri().toURL()}, ClassLoader.getPlatformClassLoader())
                : ClassLoader.getPlatformClassLoader();
    }

    static void probes(Path root, String log, boolean formOnly) throws Exception {
        Path dir = root.resolve("tests/fixtures/review/probe");
        Path built = root.resolve("build/fixtures");
        Map<String, String> cli = log.equals("-") ? null : cliLines(Path.of(log));
        Set<String> used = new TreeSet<>();
        StringBuilder sb = new StringBuilder();
        List<Path> files;
        try (Stream<Path> s = Files.list(dir)) { files = s.filter(p -> p.toString().matches(".*\\.(java|kt|asm)$")).sorted().toList(); }
        for (Path p : files) {
            String file = p.getFileName().toString();
            String src = Files.readString(p, StandardCharsets.UTF_8);
            String stem = file.substring(0, file.lastIndexOf('.'));
            for (String c : compilersOf(file)) {
                Path o = built.resolve(c).resolve("review/probe").resolve(stem);
                if (!Files.isDirectory(o)) { sb.append(file).append(" [").append(c).append("] was not built\n"); problems++; continue; }
                parent = parentFor(c);
                Map<String, byte[]> bytes = load(o);
                judge("review/probe/" + file, c, bytes, selected(file, src, nodes(bytes)), sb, formOnly, cli, cli == null ? new Product(o) : null, used);
            }
        }
        // the generated classes: no fixture can hold them, so the product is called directly on a directory of their class files
        Path gen = root.resolve("build/generated");
        Map<String, byte[]> g = generated();
        for (var e : g.entrySet()) {
            Path f = gen.resolve(e.getKey() + ".class");
            Files.createDirectories(f.getParent());
            Files.write(f, e.getValue());
        }
        parent = ClassLoader.getPlatformClassLoader();
        judge("generated", "asm", g, List.of("review/CV#fx()I", "review/CV#fy()I", "review/CV#fz()I"), sb, formOnly, null, new Product(gen), used);
        if (cli != null) {
            for (String k : cli.keySet()) {
                if (!used.contains(k)) { sb.append("EXTRA CLI LINE (no part selects the method here): ").append(k).append(": ").append(cli.get(k)).append('\n'); problems++; }
            }
        }
        sb.append('\n');
        COUNT.forEach((k, v) -> sb.append(k).append(": ").append(v).append('\n'));
        sb.append("problems: ").append(problems).append('\n');
        System.out.print(sb);
    }

    // ---- the sweep: every method with code of every fixture build ----

    static void sweep(Path built, Path listJson, Path manifests, Path readersFile, int min) throws Exception {
        var mapper = new com.fasterxml.jackson.databind.ObjectMapper();
        var list = mapper.readTree(listJson.toFile());
        Set<String> named = new TreeSet<>();
        for (String l : Files.readAllLines(readersFile, StandardCharsets.UTF_8)) if (!l.isBlank() && !l.startsWith("#")) named.add(l.strip());
        Set<String> namedSeen = new TreeSet<>();
        List<String> lines = new ArrayList<>();
        for (var fx : list.get("fixtures")) {
            String key = fx.get("key").asText();
            String stem = key.substring(0, key.lastIndexOf('.'));
            // M6-G3 (reviewer's step on the sets): a stop fixture (a part with `stop` in the listing, docs/fixture-format.md 14) has no
            // judged method, and its stop class may hold bytes that readUTF refuses (Statics5.Raw, outside the try below): skipped.
            boolean stop = false;
            for (var p : fx.get("parts")) stop |= p.has("stop");
            if (stop) { COUNT.merge("stop fixtures skipped", 1, Integer::sum); continue; }
            for (var cc : fx.get("compilers")) {
                String c = cc.asText();
                Path dir = built.resolve(c).resolve(stem);
                if (!Files.isDirectory(dir)) continue;
                parent = parentFor(c);
                Map<String, byte[]> bytes;
                Map<String, ClassNode> out;
                Product product;
                try {
                    bytes = load(dir);
                    out = nodes(bytes);
                    product = new Product(dir);
                } catch (Exception e) {
                    COUNT.merge("builds that ASM cannot read (no comparison)", 1, Integer::sum);
                    lines.add(c + " " + stem + ": not read: " + e);
                    continue;
                }
                COUNT.merge("builds", 1, Integer::sum);
                Statics5 s5 = new Statics5(analysed(bytes));
                Map<String, com.fasterxml.jackson.databind.JsonNode> lifted = new TreeMap<>();
                Path mf = manifests.resolve(c).resolve(stem + ".manifest.json");
                if (Files.exists(mf)) for (var m : mapper.readTree(mf.toFile()).get("methods")) lifted.put(m.get("id").asText(), m);
                for (ClassNode cn : out.values()) {
                    for (MethodNode m : cn.methods) {
                        if (m.instructions.size() == 0 || m.name.equals("<clinit>")) continue;
                        String id = cn.name.replace('/', '.') + "#" + m.name + m.desc;
                        String tag = c + " " + stem + " " + id;
                        List<Integer> at = offsets(bytes.get(cn.name), m);
                        Form f = form(out, m, at);
                        Text t = text(s5, cn, m, at);
                        String v = verdict(f, t);
                        String p = product.check(cn.name, m.name, m.desc);
                        String diff = compare(f, p);
                        COUNT.merge("methods", 1, Integer::sum);
                        COUNT.merge("text needs " + t.needs(), 1, Integer::sum);
                        COUNT.merge("form " + (f.pass() ? "passes" : "fails"), 1, Integer::sum);
                        COUNT.merge("verdict " + v.replaceAll("[:(].*", "").strip(), 1, Integer::sum);
                        COUNT.merge(diff == null ? "product: the form's" : "product: DIFFERS", 1, Integer::sum);
                        List<String> why = new ArrayList<>();
                        if (diff != null) { why.add("PRODUCT DIFFERS: " + diff); problems++; }
                        if (v.startsWith("FINDING")) { why.add(v); problems++; }
                        String lifter = null;
                        var lm = lifted.get(id);
                        if (lm != null) {
                            boolean w = false, r = false;
                            var rs = lm.get("reasons");
                            if (rs != null) for (var x : rs) {
                                if (!x.get("code").asText().equals("MUTABLE_STATIC")) continue;
                                int op = x.get("at") == null ? -1 : opAt(bytes.get(cn.name), m, x.get("at").asInt());
                                if (op == 0xb3) w = true; else if (op == 0xb2) r = true; else lifter = "MUTABLE_STATIC at a non-static instruction";
                            }
                            if (lifter == null) lifter = w ? "static-write" : r ? "static-read" : null;
                            if (lifter != null) {
                                COUNT.merge("manifest: MUTABLE_STATIC " + (lifter.equals("static-read") ? "from reads alone" : lifter.equals("static-write") ? "at a putstatic" : lifter) + ", product " + (p.startsWith("pass") ? "passes" : "fails"), 1, Integer::sum);
                                boolean bad = lifter.equals("static-read") ? !p.startsWith("pass") : lifter.equals("static-write") ? p.startsWith("pass") : true;
                                if (bad) { why.add("the manifest's MUTABLE_STATIC (" + lifter + ") and the product disagree"); problems++; }
                                if (!lifter.equals(t.needs())) COUNT.merge("manifest and Statics5 differ (a note: the lifter's reviews judge it)", 1, Integer::sum);
                            }
                        }
                        if (named.contains(tag)) {
                            namedSeen.add(tag);
                            if (!p.startsWith("pass")) { why.add("a named reader (tools/readers.txt) fails"); problems++; }
                        }
                        boolean show = !why.isEmpty() || f.pass() || named.contains(tag) || !v.startsWith("agree");
                        if (show) {
                            lines.add(tag + (named.contains(tag) ? " [named]" : "") + "\n  text:    " + t.rows() + "; needs " + t.needs()
                                    + "\n  form:    " + f.text() + "\n  direct:  static-read " + p + "\n  verdict: " + v
                                    + (lifter == null ? "" : "\n  manifest: " + lifter) + (why.isEmpty() ? "" : "\n  PROBLEM: " + String.join("; ", why)));
                        }
                    }
                }
            }
        }
        for (String n : named) if (!namedSeen.contains(n)) { lines.add("MISSING named reader: " + n); problems++; }
        int methods = COUNT.getOrDefault("methods", 0);
        if (methods < min) { lines.add("TOO FEW methods: " + methods + " (" + min + " at least)"); problems++; }
        StringBuilder sb = new StringBuilder();
        COUNT.forEach((k, v) -> sb.append(k).append(": ").append(v).append('\n'));
        sb.append("named readers: ").append(namedSeen.size()).append(" of ").append(named.size()).append('\n');
        sb.append("problems: ").append(problems).append('\n').append('\n');
        lines.forEach(l -> sb.append(l).append('\n'));
        System.out.print(sb);
    }

    static int opAt(byte[] classBytes, MethodNode m, int pc) {
        for (Statics5.Raw.RawMethod rm : new Statics5.Raw(classBytes).methods)
            if (rm.name().equals(m.name) && rm.desc().equals(m.desc) && rm.code() != null && pc < rm.code().length) return rm.code()[pc] & 0xff;
        return -1;
    }

    public static void main(String[] a) throws Exception {
        switch (a[0]) {
            case "probes" -> probes(Path.of(a[1]), a[2], a.length > 3 && a[3].equals("--form-only"));
            case "sweep" -> sweep(Path.of(a[1]), Path.of(a[2]), Path.of(a[3]), Path.of(a[4]), a.length > 6 && a[5].equals("--min") ? Integer.parseInt(a[6]) : 15000);
            default -> throw new IllegalArgumentException(a[0]);
        }
        System.exit(problems == 0 ? 0 : 1);
    }
}
