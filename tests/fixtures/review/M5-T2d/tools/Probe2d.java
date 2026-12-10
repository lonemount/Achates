package achates.jdkclosure;

import com.sun.jdi.Bootstrap;
import com.sun.jdi.Method;
import com.sun.jdi.StringReference;
import com.sun.jdi.ThreadReference;
import com.sun.jdi.VMDisconnectedException;
import com.sun.jdi.VirtualMachine;
import com.sun.jdi.connect.Connector;
import com.sun.jdi.connect.LaunchingConnector;
import com.sun.jdi.event.BreakpointEvent;
import com.sun.jdi.event.ClassPrepareEvent;
import com.sun.jdi.event.Event;
import com.sun.jdi.event.EventSet;
import com.sun.jdi.event.MethodEntryEvent;
import com.sun.jdi.event.VMDeathEvent;
import com.sun.jdi.event.VMDisconnectEvent;
import com.sun.jdi.request.BreakpointRequest;
import com.sun.jdi.request.ClassPrepareRequest;
import com.sun.jdi.request.EventRequest;
import com.sun.jdi.request.EventRequestManager;
import com.sun.jdi.request.MethodEntryRequest;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.Handle;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.ClassNode;
import review2d.Raw2d;

/**
 * Reviewer probes of M5-T2d's step 2 (docs/reviews/M5-T2d.md, "Step 2"): the redesigned E3 of plan/M5-tasks.md on branch M5-T2a
 * ("Task 2: the design": the closure by invokestatic alone, the grammar G, the two natives, the listing's facts).
 *
 * Three judges, each a check line ("ok ..." or "FAIL ..."):
 * 1. The 35 rows of E1 and, since M6-T2d, KU1's seven J rows (written out here from the texts): the branch's render from jrt:/
 *    equals the reviewer's second reading (tools/Raw2d.java, raw class files, no ASM) byte for byte, and holds the texts' measured
 *    claims (36 admitted, the six range fills blocked at rangeCheck's new, the flags). The K rows and the Kotlin facts of the
 *    listing (format 3) are review/M6-T2d's.
 * 2. Synthetic images, one per clause of G, of JVMS 5.4.3.3/5.4.4 for an invokestatic, and of JVMS 5.5 for the classes a call
 *    initializes: the branch's render (through the package's test constructor JdkImage(Map)) equals Raw2d's, or both stop, and
 *    each case's facts from the text are there.
 * 3. The pinned JVM under JDI runs every admitted synthetic root and every E1 and J row (the images on the boot class path, as the E1
 *    classes are the boot loader's): each method the JVM enters from the driver or from a method in G must be a method of the
 *    row's closure, Object.clone from a listed clone, or the <clinit> of a class the row's initialize facts name.
 *
 * Usage: Probe2d <boot dir> <app dir> [--deep]. The boot dir receives the synthetic images, the app dir the drivers (with
 * review2d.Gate and review2d.Debuggee compiled there by run.sh). --deep adds the whole image: every static method of every
 * module, rendered by both in batches of 63 roots.
 */
public final class Probe2d {
    private Probe2d() {}

    private static int oks, fails;
    private static void ok(String label, String what) { oks++; System.out.println("ok " + label + ": " + what); }
    private static void fail(String label, String what) { fails++; System.out.println("FAIL " + label + ": " + what); }
    private static void check(boolean good, String label, String what) { if (good) ok(label, what); else fail(label, what); }

    /**
     * One synthetic image: its classes, its roots, whether the render must stop, the facts it must hold and must not, and for a
     * case the JVM runs: the root's arguments are none, and the entries that make the run not vacuous.
     */
    record Case(String label, Map<String, byte[]> classes, List<String> roots, boolean stop, List<String> must,
            List<String> mustNot, boolean run, List<String> entered) {}

    private static final List<Case> CASES = new ArrayList<>();
    private static Path boot, app;

    // ---- E1, from the text ----------------------------------------------------------------------------------------------

    static final List<String> E1 = List.of(
            "java/lang/System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V",
            "java/lang/Math#abs(I)I", "java/lang/Math#abs(J)J", "java/lang/Math#min(II)I", "java/lang/Math#min(JJ)J",
            "java/lang/Math#max(II)I", "java/lang/Math#max(JJ)J",
            "java/lang/Integer#numberOfLeadingZeros(I)I", "java/lang/Integer#numberOfTrailingZeros(I)I",
            "java/lang/Integer#bitCount(I)I", "java/lang/Integer#rotateLeft(II)I", "java/lang/Integer#rotateRight(II)I",
            "java/lang/Long#numberOfLeadingZeros(J)I", "java/lang/Long#numberOfTrailingZeros(J)I", "java/lang/Long#bitCount(J)I",
            "java/lang/Long#rotateLeft(JI)J", "java/lang/Long#rotateRight(JI)J",
            "java/util/Arrays#fill([II)V", "java/util/Arrays#fill([IIII)V", "java/util/Arrays#copyOf([II)[I",
            "java/util/Arrays#fill([JJ)V", "java/util/Arrays#fill([JIIJ)V", "java/util/Arrays#copyOf([JI)[J",
            "java/util/Arrays#fill([BB)V", "java/util/Arrays#fill([BIIB)V", "java/util/Arrays#copyOf([BI)[B",
            "java/util/Arrays#fill([SS)V", "java/util/Arrays#fill([SIIS)V", "java/util/Arrays#copyOf([SI)[S",
            "java/util/Arrays#fill([CC)V", "java/util/Arrays#fill([CIIC)V", "java/util/Arrays#copyOf([CI)[C",
            "java/util/Arrays#fill([ZZ)V", "java/util/Arrays#fill([ZIIZ)V", "java/util/Arrays#copyOf([ZI)[Z");

    /**
     * KU1's seven J rows (plan/M6-tasks.md, "Task 2: the design", KU1; docs/ir-spec.md 7.2 on branch M6-T2a), added to the image's
     * root set by M6-T2d: E3 over the image, as M5's rows.
     */
    static final List<String> KU1J = List.of(
            "java/lang/Integer#divideUnsigned(II)I", "java/lang/Integer#remainderUnsigned(II)I",
            "java/lang/Integer#compareUnsigned(II)I", "java/lang/Integer#toUnsignedLong(I)J",
            "java/lang/Long#divideUnsigned(JJ)J", "java/lang/Long#remainderUnsigned(JJ)J", "java/lang/Long#compareUnsigned(JJ)I");

    /** The image's root set since M6-T2d: E1's 35 and KU1's seven J rows. */
    static final List<String> ROWS = java.util.stream.Stream.concat(E1.stream(), KU1J.stream()).toList();

    /** Real JDK roots outside E1 that the gate renders with both readers (each with a closure of another shape). */
    static final List<String> BEYOND = List.of("java/lang/Integer#hashCode(I)I", "java/lang/Integer#sum(II)I",
            "java/lang/Boolean#hashCode(Z)I", "java/lang/Math#<clinit>()V", "java/lang/Long#<clinit>()V",
            "java/util/Arrays#sort([I)V", "java/lang/Integer#toString(I)Ljava/lang/String;",
            "java/lang/invoke/MethodHandleStatics#newInternalError(Ljava/lang/String;)Ljava/lang/InternalError;",
            "java/lang/Math#floorMod(II)I", "java/lang/Character#toChars(I)[C", "java/lang/System#nanoTime()J",
            "java/lang/StringLatin1#hashCode([B)I", "java/util/zip/CRC32#update(II)I", "java/lang/Math#multiplyHigh(JJ)J");

    static MethodId id(String s) {
        int h = s.indexOf('#'), p = s.indexOf('(', h);
        return new MethodId(s.substring(0, h), s.substring(h + 1, p), s.substring(p));
    }

    public static void main(String[] args) throws Exception {
        boot = Path.of(args[0]);
        app = Path.of(args[1]);
        boolean deep = args.length > 2 && args[2].equals("--deep");
        buildCases();
        for (Case k : CASES) for (var e : k.classes().entrySet()) write(boot, e.getKey(), e.getValue());
        List<Run> runs = runs();
        for (Run r : runs) write(app, r.driver(), driver(r));
        // The drivers' class references, resolved through the application loader before any window (its loadClass is Java
        // code of the call site, not of a row): every class of the boot dir and the rows' classes, loaded, not initialized.
        TreeSet<String> preload = new TreeSet<>();
        for (Case k : CASES) for (String n : k.classes().keySet()) preload.add(n.replace('/', '.'));
        for (String r : ROWS) preload.add(r.substring(0, r.indexOf('#')).replace('/', '.'));
        Files.createDirectories(app.resolve("review2d"));
        Files.write(app.resolve("review2d/preload.txt"), preload);

        rows();
        for (Case k : CASES) judgeStatic(k);
        Map<String, List<String[]>> witness = witness(runs);
        for (Run r : runs) judgeRun(r, witness.get(r.label()));
        power(runs, witness);
        if (deep) deep();
        System.out.println("checks " + oks + " ok, " + fails + " FAIL");
        System.exit(fails == 0 ? 0 : 1);
    }

    // ---- 1. the E1 rows ---------------------------------------------------------------------------------------------------

    private static String e1Program, e1Raw;

    static void rows() throws Exception {
        String label = "rows";
        check(new TreeSet<>(ModelRoots.all().stream().map(MethodId::toString).toList()).equals(new TreeSet<>(ROWS)) && E1.size() == 35
                && KU1J.size() == 7 && ROWS.stream().distinct().count() == 42,
                label, "the branch's ModelRoots are E1's 35 rows and KU1's seven J rows (42) as the texts list them");
        JdkImage image = new JdkImage();
        e1Program = new String(new ClosureListing(image).render(ROWS.stream().map(Probe2d::id).toList()), StandardCharsets.UTF_8);
        Raw2d raw = new Raw2d();
        e1Raw = raw.render(ROWS);
        check(e1Program.equals(e1Raw), label, "the branch's render of the 42 rows from jrt:/ equals the second reading byte for byte"
                + (e1Program.equals(e1Raw) ? " (" + e1Program.lines().count() + " facts)" : ":\n" + diff(e1Program, e1Raw)));
        List<String> sorted = ROWS.stream().sorted().toList();
        String listing = "\n" + e1Program;
        int admitted = 0;
        for (int i = 0; i < sorted.size(); i++) {
            String row = String.format("%02d", i), root = sorted.get(i);
            boolean range = root.matches("java/util/Arrays#fill\\(\\[(.)II\\1\\)V");
            String verdict = "\nverdict " + row + (range ? " blocked\n" : " admitted\n");
            if (!range) admitted++;
            boolean flags = false;
            for (String l : e1Program.lines().toList()) {
                if (l.startsWith("root " + row + " " + root + " ")) {
                    int cf = Integer.decode(l.replaceAll(".*class-flags=(\\S+).*", "$1"));
                    int mf = Integer.decode(l.replaceAll(".*method-flags=(\\S+).*", "$1"));
                    flags = (cf & 0x0011) == 0x0011 && (mf & 0x0009) == 0x0009 && (cf & 0x0200) == 0;
                }
            }
            long methods = e1Program.lines().filter(l -> l.startsWith("method " + row + " ")).count();
            boolean clone = !root.contains("#copyOf(") || listing.contains("\nclone " + row + " " + root + " instruction=");
            boolean block = !range || listing.contains("\nmethod " + row
                    + " java/util/Arrays#rangeCheck(III)V outside-G instruction=4 new java/lang/IllegalArgumentException\n");
            boolean good = listing.contains(verdict) && flags && methods >= 1 && methods <= 3 && clone && block
                    && listing.contains("\ninitialize " + row + " " + root.substring(0, root.indexOf('#')) + "\n");
            check(good, label, "row " + row + " " + root + ": " + verdict.strip() + ", public final class, public static method, "
                    + methods + " method(s)" + (root.contains("#copyOf(") ? ", its clone" : "")
                    + (range ? ", blocked at rangeCheck's instruction 4 (new IllegalArgumentException)" : "")
                    + ", initializes its class");
        }
        check(admitted == 36, label, "36 of the 42 rows admitted, the six range fills blocked (the texts' measure: M5's 29 and the "
                + "seven J rows)");
        String beyondP = new String(new ClosureListing(image).render(BEYOND.stream().map(Probe2d::id).toList()), StandardCharsets.UTF_8);
        String beyondR = raw.render(BEYOND);
        check(beyondP.equals(beyondR), label, BEYOND.size() + " other JDK roots (larger closures, natives, <clinit>, a String "
                + "render): both readings equal" + (beyondP.equals(beyondR) ? " (" + beyondP.lines().count() + " facts)" : ":\n"
                + diff(beyondP, beyondR)));
    }

    static String diff(String a, String b) {
        Set<String> la = new TreeSet<>(a.lines().toList()), lb = new TreeSet<>(b.lines().toList());
        StringBuilder out = new StringBuilder();
        int n = 0;
        for (String l : la) if (!lb.contains(l) && n++ < 12) out.append("    branch only: ").append(l).append('\n');
        for (String l : lb) if (!la.contains(l) && n++ < 24) out.append("    reviewer only: ").append(l).append('\n');
        if (out.isEmpty()) out.append("    same lines, other bytes (order or ending)\n");
        return out.toString().stripTrailing();
    }

    // ---- 2. synthetic images -------------------------------------------------------------------------------------------

    static void judgeStatic(Case k) throws IOException {
        Map<String, byte[]> image = withJdk(k.classes());
        Map<String, ClassNode> nodes = new TreeMap<>();
        for (var e : image.entrySet()) {
            ClassNode n = new ClassNode();
            new ClassReader(e.getValue()).accept(n, ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES); // as JdkImage reads jrt:/
            nodes.put(e.getKey(), n);
        }
        String program = null, raw = null, programStop = null, rawStop = null;
        try {
            program = new String(new ClosureListing(new JdkImage(nodes)).render(k.roots().stream().map(Probe2d::id).toList()),
                    StandardCharsets.UTF_8);
        } catch (IOException | RuntimeException e) {
            programStop = e.toString();
        }
        try {
            raw = new Raw2d(image).render(k.roots());
        } catch (Raw2d.Stop e) {
            rawStop = e.getMessage();
        }
        String label = k.label();
        if (k.stop()) {
            check(programStop != null && rawStop != null, label, "the render stops (" + (rawStop == null ? "the reviewer's reading "
                    + "does not stop" : rawStop) + "; branch: " + (programStop == null ? "renders" : programStop) + ")");
            return;
        }
        if (programStop != null || rawStop != null) {
            fail(label, "a render stops: branch " + programStop + "; reviewer " + rawStop);
            return;
        }
        check(program.equals(raw), label, "the branch's render equals the second reading byte for byte"
                + (program.equals(raw) ? "" : ":\n" + diff(program, raw)));
        for (String f : k.must()) check(program.contains("\n" + f + "\n"), label, "has: " + f);
        for (String f : k.mustNot()) check(!program.contains("\n" + f + "\n") && !program.startsWith(f + "\n"), label, "has not: " + f);
        listings.put(label, program);
    }

    private static final Map<String, String> listings = new TreeMap<>();

    /** The case's classes with the pinned JDK's class files they need for resolution and initialization (whole, with code). */
    static Map<String, byte[]> withJdk(Map<String, byte[]> classes) throws IOException {
        Map<String, byte[]> out = new TreeMap<>(classes);
        Deque<String> todo = new ArrayDeque<>(List.of("java/lang/Object", "java/lang/System"));
        for (byte[] b : classes.values()) {
            ClassNode n = new ClassNode();
            new ClassReader(b).accept(n, ClassReader.SKIP_FRAMES);
            if (n.superName != null) todo.add(n.superName);
            todo.addAll(n.interfaces);
            for (var m : n.methods) {
                for (var insn : m.instructions) {
                    if (insn instanceof org.objectweb.asm.tree.MethodInsnNode c && c.getOpcode() == Opcodes.INVOKESTATIC) todo.add(c.owner);
                }
            }
        }
        while (!todo.isEmpty()) {
            String name = todo.removeFirst();
            if (out.containsKey(name) || !name.startsWith("java/")) continue;
            try (InputStream in = ClassLoader.getSystemResourceAsStream(name + ".class")) {
                if (in == null) continue;
                byte[] b = in.readAllBytes();
                out.put(name, b);
                ClassNode n = new ClassNode();
                new ClassReader(b).accept(n, ClassReader.SKIP_CODE);
                if (n.superName != null) todo.add(n.superName);
                todo.addAll(n.interfaces);
            }
        }
        return out;
    }

    // ---- the cases ---------------------------------------------------------------------------------------------------------

    static final int PUB = Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, PS = Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC,
            ITF = Opcodes.ACC_PUBLIC | Opcodes.ACC_ABSTRACT | Opcodes.ACC_INTERFACE;

    static ClassWriter type(int version, int access, String name, String parent, String... interfaces) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(version, access, name, null, parent, interfaces.length == 0 ? null : interfaces);
        return cw;
    }
    static ClassWriter type(int access, String name, String parent, String... interfaces) {
        return type(Opcodes.V21, access, name, parent, interfaces);
    }
    static MethodVisitor begin(ClassWriter cw, int access, String name, String desc) {
        MethodVisitor mv = cw.visitMethod(access, name, desc, null, null);
        mv.visitCode();
        return mv;
    }
    static void end(MethodVisitor mv) { mv.visitMaxs(0, 0); mv.visitEnd(); }
    static void ret(ClassWriter cw, int access, String name) { MethodVisitor mv = begin(cw, access, name, "()V"); mv.visitInsn(Opcodes.RETURN); end(mv); }
    static void call(MethodVisitor mv, String owner, String name, String desc) { mv.visitMethodInsn(Opcodes.INVOKESTATIC, owner, name, desc, false); }
    static byte[] done(ClassWriter cw) { cw.visitEnd(); return cw.toByteArray(); }
    /** A <clinit> that stores into a static field, so that the JVM's run shows its initialization. */
    static void clinit(ClassWriter cw, String self, boolean itf) {
        cw.visitField((itf ? Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL : Opcodes.ACC_PUBLIC) | Opcodes.ACC_STATIC, "seen", "I", null, null).visitEnd();
        MethodVisitor mv = begin(cw, Opcodes.ACC_STATIC, "<clinit>", "()V");
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitFieldInsn(Opcodes.PUTSTATIC, self, "seen", "I");
        mv.visitInsn(Opcodes.RETURN);
        end(mv);
    }

    static void add(String label, Map<String, byte[]> classes, List<String> roots, boolean stop, List<String> must, List<String> mustNot,
            boolean run, List<String> entered) {
        CASES.add(new Case(label, classes, roots, stop, must, mustNot, run, entered));
    }

    static void buildCases() {
        gAll();
        plants();
        resolution();
        initialization();
        ordinals();
    }

    /** G's every accepted clause in one admitted root that the JVM runs to its end. */
    static void gAll() {
        String p = "p2d/g/";
        Map<String, byte[]> cs = new LinkedHashMap<>();
        // A superclass in another package with a protected static (JVMS 5.4.4: a subclass may call it), and an initializer.
        ClassWriter prot = type(PUB, p + "q/Prot", "java/lang/Object");
        clinit(prot, p + "q/Prot", false);
        ret(prot, Opcodes.ACC_PROTECTED | Opcodes.ACC_STATIC, "prot");
        cs.put(p + "q/Prot", done(prot));
        // A base class whose public static is called through its subclass (resolution in the superclass, JVMS 5.4.3.3 step 2).
        ClassWriter base = type(PUB, p + "Base", "java/lang/Object");
        clinit(base, p + "Base", false);
        MethodVisitor mv = begin(base, PS, "inh", "(J)J");
        mv.visitVarInsn(Opcodes.LLOAD, 0);
        mv.visitInsn(Opcodes.LRETURN);
        end(mv);
        cs.put(p + "Base", done(base));
        ClassWriter sub = type(PUB, p + "Sub", p + "Base");
        clinit(sub, p + "Sub", false);
        cs.put(p + "Sub", done(sub));
        // A package-private class with a package-private static; a nest member with a private static of the host's nest.
        ClassWriter pkg = type(Opcodes.ACC_SUPER, p + "Pkg", "java/lang/Object");
        mv = begin(pkg, Opcodes.ACC_STATIC, "pp", "([I)[I");
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        mv.visitInsn(Opcodes.ARETURN);
        end(mv);
        cs.put(p + "Pkg", done(pkg));
        ClassWriter in = type(PUB, p + "Root$In", "java/lang/Object");
        in.visitNestHost(p + "Root");
        mv = begin(in, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, "priv", "(I)I");
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitInsn(Opcodes.IRETURN);
        end(mv);
        cs.put(p + "Root$In", done(in));

        ClassWriter root = type(PUB, p + "Root", p + "q/Prot");
        root.visitNestMember(p + "Root$In");
        clinit(root, p + "Root", false);
        mv = begin(root, PS, "run", "([[B)V");
        Label bad = new Label();
        // constants
        for (int op : new int[] { Opcodes.ICONST_M1, Opcodes.ICONST_0, Opcodes.ICONST_1, Opcodes.ICONST_2, Opcodes.ICONST_3,
                Opcodes.ICONST_4, Opcodes.ICONST_5 }) {
            mv.visitInsn(op);
            mv.visitInsn(Opcodes.POP);
        }
        mv.visitIntInsn(Opcodes.BIPUSH, 100);
        mv.visitIntInsn(Opcodes.SIPUSH, 1000);
        mv.visitInsn(Opcodes.IADD);
        mv.visitLdcInsn(123456);
        mv.visitInsn(Opcodes.IADD);
        mv.visitVarInsn(Opcodes.ISTORE, 1); // istore_1
        mv.visitInsn(Opcodes.LCONST_0);
        mv.visitInsn(Opcodes.LCONST_1);
        mv.visitInsn(Opcodes.LADD);
        mv.visitLdcInsn(1234567890123L);
        mv.visitInsn(Opcodes.LADD);
        mv.visitVarInsn(Opcodes.LSTORE, 2);
        // the wide forms of G's locals (index 300) and a wide iinc
        mv.visitVarInsn(Opcodes.ILOAD, 1);
        mv.visitVarInsn(Opcodes.ISTORE, 300);
        mv.visitIincInsn(300, 1000);
        mv.visitIincInsn(1, 5);
        mv.visitVarInsn(Opcodes.ILOAD, 300);
        mv.visitVarInsn(Opcodes.ISTORE, 1);
        mv.visitVarInsn(Opcodes.LLOAD, 2);
        mv.visitVarInsn(Opcodes.LSTORE, 302);
        mv.visitVarInsn(Opcodes.LLOAD, 302);
        mv.visitVarInsn(Opcodes.LSTORE, 2);
        mv.visitInsn(Opcodes.ACONST_NULL);
        mv.visitVarInsn(Opcodes.ASTORE, 304);
        mv.visitVarInsn(Opcodes.ALOAD, 304);
        mv.visitJumpInsn(Opcodes.IFNONNULL, bad);
        // the stack operations
        mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.DUP); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.ICONST_2); mv.visitInsn(Opcodes.SWAP); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.LCONST_1); mv.visitInsn(Opcodes.DUP2); mv.visitInsn(Opcodes.POP2); mv.visitInsn(Opcodes.POP2);
        mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.ICONST_2); mv.visitInsn(Opcodes.DUP_X1);
        mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.ICONST_2); mv.visitInsn(Opcodes.ICONST_3); mv.visitInsn(Opcodes.DUP_X2);
        mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.LCONST_1); mv.visitInsn(Opcodes.DUP2_X1);
        mv.visitInsn(Opcodes.POP2); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.POP2);
        mv.visitInsn(Opcodes.LCONST_1); mv.visitInsn(Opcodes.LCONST_0); mv.visitInsn(Opcodes.DUP2_X2);
        mv.visitInsn(Opcodes.POP2); mv.visitInsn(Opcodes.POP2); mv.visitInsn(Opcodes.POP2);
        // int and long arithmetic, shifts, logic, conversions, lcmp
        mv.visitVarInsn(Opcodes.ILOAD, 1);
        mv.visitInsn(Opcodes.ICONST_3); mv.visitInsn(Opcodes.IMUL);
        mv.visitIntInsn(Opcodes.BIPUSH, 7); mv.visitInsn(Opcodes.IDIV);
        mv.visitIntInsn(Opcodes.SIPUSH, 1000); mv.visitInsn(Opcodes.IREM);
        mv.visitInsn(Opcodes.INEG);
        mv.visitInsn(Opcodes.ICONST_2); mv.visitInsn(Opcodes.ISHL);
        mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.ISHR);
        mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IUSHR);
        mv.visitIntInsn(Opcodes.SIPUSH, 0x7fff); mv.visitInsn(Opcodes.IAND);
        mv.visitInsn(Opcodes.ICONST_3); mv.visitInsn(Opcodes.IOR);
        mv.visitInsn(Opcodes.ICONST_5); mv.visitInsn(Opcodes.IXOR);
        mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.ISUB);
        mv.visitInsn(Opcodes.I2B); mv.visitInsn(Opcodes.I2C); mv.visitInsn(Opcodes.I2S);
        mv.visitInsn(Opcodes.I2L);
        mv.visitVarInsn(Opcodes.LLOAD, 2);
        mv.visitInsn(Opcodes.LMUL);
        mv.visitLdcInsn(7L); mv.visitInsn(Opcodes.LDIV);
        mv.visitLdcInsn(100000L); mv.visitInsn(Opcodes.LREM);
        mv.visitInsn(Opcodes.LNEG);
        mv.visitInsn(Opcodes.ICONST_2); mv.visitInsn(Opcodes.LSHL);
        mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.LSHR);
        mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.LUSHR);
        mv.visitLdcInsn(0xffffL); mv.visitInsn(Opcodes.LAND);
        mv.visitInsn(Opcodes.LCONST_1); mv.visitInsn(Opcodes.LOR);
        mv.visitInsn(Opcodes.LCONST_1); mv.visitInsn(Opcodes.LXOR);
        mv.visitInsn(Opcodes.LCONST_1); mv.visitInsn(Opcodes.LSUB);
        mv.visitInsn(Opcodes.DUP2);
        mv.visitInsn(Opcodes.LCONST_0); mv.visitInsn(Opcodes.LCMP); mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.L2I);
        mv.visitVarInsn(Opcodes.ISTORE, 1);
        // every branch, a loop (a backward goto), both switches
        Label next = new Label();
        for (int op : new int[] { Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE }) {
            Label l = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitJumpInsn(op, l);
            mv.visitLabel(l);
        }
        for (int op : new int[] { Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT,
                Opcodes.IF_ICMPLE }) {
            Label l = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitJumpInsn(op, l);
            mv.visitLabel(l);
        }
        mv.visitInsn(Opcodes.ACONST_NULL);
        mv.visitJumpInsn(Opcodes.IFNULL, next);
        mv.visitJumpInsn(Opcodes.GOTO, bad);
        mv.visitLabel(next);
        Label loop = new Label(), out = new Label();
        mv.visitInsn(Opcodes.ICONST_3);
        mv.visitVarInsn(Opcodes.ISTORE, 5);
        mv.visitLabel(loop);
        mv.visitVarInsn(Opcodes.ILOAD, 5);
        mv.visitJumpInsn(Opcodes.IFLE, out);
        mv.visitIincInsn(5, -1);
        mv.visitJumpInsn(Opcodes.GOTO, loop);
        mv.visitLabel(out);
        Label t0 = new Label(), t1 = new Label(), td = new Label(), after = new Label();
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitTableSwitchInsn(0, 1, td, t0, t1);
        mv.visitLabel(t0);
        mv.visitLabel(t1);
        mv.visitLabel(td);
        mv.visitInsn(Opcodes.ICONST_5);
        mv.visitLookupSwitchInsn(after, new int[] { 5, 77 }, new Label[] { after, after });
        mv.visitLabel(after);
        // the six primitive arrays: newarray, stores, loads, arraylength, checkcast, clone; a nested array's clone (the argument)
        int[][] arrays = { { Opcodes.T_INT, Opcodes.IASTORE, Opcodes.IALOAD }, { Opcodes.T_LONG, Opcodes.LASTORE, Opcodes.LALOAD },
                { Opcodes.T_BYTE, Opcodes.BASTORE, Opcodes.BALOAD }, { Opcodes.T_CHAR, Opcodes.CASTORE, Opcodes.CALOAD },
                { Opcodes.T_SHORT, Opcodes.SASTORE, Opcodes.SALOAD }, { Opcodes.T_BOOLEAN, Opcodes.BASTORE, Opcodes.BALOAD } };
        String[] descs = { "[I", "[J", "[B", "[C", "[S", "[Z" };
        for (int i = 0; i < arrays.length; i++) {
            boolean wide = arrays[i][0] == Opcodes.T_LONG;
            mv.visitInsn(Opcodes.ICONST_2);
            mv.visitIntInsn(Opcodes.NEWARRAY, arrays[i][0]);
            mv.visitVarInsn(Opcodes.ASTORE, 6);
            mv.visitVarInsn(Opcodes.ALOAD, 6);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(wide ? Opcodes.LCONST_1 : Opcodes.ICONST_1);
            mv.visitInsn(arrays[i][1]);
            mv.visitVarInsn(Opcodes.ALOAD, 6);
            mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, descs[i], "clone", "()Ljava/lang/Object;", false);
            mv.visitTypeInsn(Opcodes.CHECKCAST, descs[i]);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(arrays[i][2]);
            mv.visitInsn(wide ? Opcodes.POP2 : Opcodes.POP);
            mv.visitVarInsn(Opcodes.ALOAD, 6);
            mv.visitInsn(Opcodes.ARRAYLENGTH);
            mv.visitInsn(Opcodes.POP);
        }
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "[[B", "clone", "()Ljava/lang/Object;", false);
        mv.visitTypeInsn(Opcodes.CHECKCAST, "[[B");
        mv.visitInsn(Opcodes.POP);
        // the invokestatic edges: same class, inherited (through Sub), package-private class, nestmate's private,
        // protected of a superclass in another package, System.arraycopy
        mv.visitVarInsn(Opcodes.ILOAD, 1);
        call(mv, p + "Root", "helper", "(I)I");
        call(mv, p + "Root$In", "priv", "(I)I");
        mv.visitInsn(Opcodes.POP);
        mv.visitVarInsn(Opcodes.LLOAD, 2);
        call(mv, p + "Sub", "inh", "(J)J");
        mv.visitInsn(Opcodes.POP2);
        call(mv, p + "q/Prot", "prot", "()V");
        mv.visitInsn(Opcodes.ICONST_3);
        mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT);
        call(mv, p + "Pkg", "pp", "([I)[I");
        mv.visitInsn(Opcodes.ICONST_0);
        mv.visitInsn(Opcodes.ICONST_3);
        mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT);
        mv.visitInsn(Opcodes.ICONST_0);
        mv.visitInsn(Opcodes.ICONST_2);
        call(mv, "java/lang/System", "arraycopy", "(Ljava/lang/Object;ILjava/lang/Object;II)V");
        mv.visitInsn(Opcodes.RETURN);
        mv.visitLabel(bad); // never reached: the JVM run ends at the return above
        mv.visitInsn(Opcodes.RETURN);
        end(mv);
        mv = begin(root, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, "helper", "(I)I");
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        call(mv, p + "Root", "helper2", "(I)I"); // a chain of three, and a cycle back
        mv.visitInsn(Opcodes.IRETURN);
        end(mv);
        mv = begin(root, Opcodes.ACC_STATIC, "helper2", "(I)I");
        Label stop = new Label();
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitJumpInsn(Opcodes.IFGE, stop);
        mv.visitInsn(Opcodes.ICONST_0);
        call(mv, p + "Root", "helper", "(I)I");
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitLabel(stop);
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitInsn(Opcodes.IRETURN);
        end(mv);
        cs.put(p + "Root", done(root));
        String r = "00 ";
        add("g-all", cs, List.of(p + "Root#run([[B)V"), false,
                List.of("verdict 00 admitted", "method 00 p2d/g/Root#run([[B)V in-G", "method 00 p2d/g/Root#helper(I)I in-G",
                        "method 00 p2d/g/Root#helper2(I)I in-G", "method 00 p2d/g/Root$In#priv(I)I in-G",
                        "method 00 p2d/g/Base#inh(J)J in-G", "method 00 p2d/g/q/Prot#prot()V in-G", "method 00 p2d/g/Pkg#pp([I)[I in-G",
                        "method 00 java/lang/System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V System.arraycopy",
                        "initialize " + r + "p2d/g/Root", "initialize " + r + "p2d/g/q/Prot", "initialize " + r + "p2d/g/Base",
                        "initialize " + r + "p2d/g/Root$In", "initialize " + r + "p2d/g/Pkg", "initialize " + r + "java/lang/System",
                        "initialize " + r + "java/lang/Object"),
                // JVMS 5.5: an invokestatic initializes the class that declares the resolved method, not the one named
                List.of("initialize 00 p2d/g/Sub", "method 00 p2d/g/Sub#inh(J)J in-G"),
                true, List.of("p2d/g/Root#helper(I)I", "p2d/g/Root#helper2(I)I", "p2d/g/Root$In#priv(I)I", "p2d/g/Base#inh(J)J",
                        "p2d/g/q/Prot#prot()V", "p2d/g/Pkg#pp([I)[I", "p2d/g/Base#<clinit>()V"));
    }

    /** One instruction outside G planted at a known ordinal, then an invokestatic (followed after the block). */
    record Plant(String name, int ordinal, String reason, java.util.function.Consumer<MethodVisitor> body, int version, String desc) {
        Plant(String name, int ordinal, String reason, java.util.function.Consumer<MethodVisitor> body) {
            this(name, ordinal, reason, body, Opcodes.V21, "()V");
        }
    }

    static String shape(String t) {
        return switch (t) {
            case "[F" -> "float-array";
            case "[[F" -> "float-array-2d";
            case "[[D" -> "double-array-2d";
            case "[Ljava/lang/Object;" -> "object-array";
            case "[Ljava/lang/String;" -> "string-array";
            default -> "object";
        };
    }

    static void plants() {
        String p = "p2d/b/";
        Handle bsm = new Handle(Opcodes.H_INVOKESTATIC, p + "Bsm", "bsm",
                "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;", false);
        Handle indyBsm = new Handle(Opcodes.H_INVOKESTATIC, p + "Bsm", "indy",
                "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite;", false);
        List<Plant> plants = new ArrayList<>();
        plants.add(new Plant("getstatic", 1, "getstatic java/lang/System.out:Ljava/io/PrintStream;", mv -> {
            mv.visitFieldInsn(Opcodes.GETSTATIC, "java/lang/System", "out", "Ljava/io/PrintStream;"); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("putstatic", 2, "putstatic p2d/b/F.f:Ljava/lang/Object;", mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitFieldInsn(Opcodes.PUTSTATIC, p + "F", "f", "Ljava/lang/Object;"); }));
        plants.add(new Plant("getfield", 2, "getfield p2d/b/F.g:I", mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitFieldInsn(Opcodes.GETFIELD, p + "F", "g", "I"); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("putfield", 3, "putfield p2d/b/F.g:I", mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.ICONST_0); mv.visitFieldInsn(Opcodes.PUTFIELD, p + "F", "g", "I"); }));
        plants.add(new Plant("new", 1, "new java/lang/Object", mv -> { mv.visitTypeInsn(Opcodes.NEW, "java/lang/Object"); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("anewarray", 2, "anewarray java/lang/String", mv -> {
            mv.visitInsn(Opcodes.ICONST_1); mv.visitTypeInsn(Opcodes.ANEWARRAY, "java/lang/String"); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("anewarray-prim", 2, "anewarray [I", mv -> {
            mv.visitInsn(Opcodes.ICONST_1); mv.visitTypeInsn(Opcodes.ANEWARRAY, "[I"); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("multianewarray", 3, "multianewarray", mv -> {
            mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.ICONST_1); mv.visitMultiANewArrayInsn("[[I", 2); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("athrow", 2, "athrow", mv -> { mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.ATHROW); }));
        plants.add(new Plant("monitorenter", 2, "monitorenter", mv -> { mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.MONITORENTER); }));
        plants.add(new Plant("monitorexit", 2, "monitorexit", mv -> { mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.MONITOREXIT); }));
        plants.add(new Plant("instanceof", 2, "instanceof [I", mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitTypeInsn(Opcodes.INSTANCEOF, "[I"); mv.visitInsn(Opcodes.POP); }));
        for (int op : new int[] { Opcodes.IF_ACMPEQ, Opcodes.IF_ACMPNE }) {
            String mn = op == Opcodes.IF_ACMPEQ ? "if_acmpeq" : "if_acmpne";
            plants.add(new Plant(mn, 3, mn, mv -> {
                Label l = new Label();
                mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.ACONST_NULL); mv.visitJumpInsn(op, l); mv.visitLabel(l); }));
        }
        plants.add(new Plant("aaload", 3, "aaload", mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.AALOAD); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("aastore", 4, "aastore", mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.AASTORE); }));
        plants.add(new Plant("faload", 3, "faload", mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.FALOAD); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("dastore", 4, "dastore", mv -> { // never run: the stack's types do not matter to a render
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.LCONST_0); mv.visitInsn(Opcodes.DASTORE); }));
        plants.add(new Plant("invokevirtual", 2, "invokevirtual java/lang/Object#hashCode()I", mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "java/lang/Object", "hashCode", "()I", false);
            mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("invokespecial", 2, "invokespecial java/lang/Object#<init>()V", mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false); }));
        plants.add(new Plant("invokeinterface", 2, "invokeinterface java/lang/Runnable#run()V", mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitMethodInsn(Opcodes.INVOKEINTERFACE, "java/lang/Runnable", "run", "()V", true); }));
        plants.add(new Plant("invokedynamic", 1, "invokedynamic", mv -> mv.visitInvokeDynamicInsn("x", "()V", indyBsm)));
        plants.add(new Plant("ldc-string", 1, "ldc String", mv -> { mv.visitLdcInsn("s"); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("ldc-float", 1, "ldc Float", mv -> { mv.visitLdcInsn(1.5f); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("ldc-double", 1, "ldc Double", mv -> { mv.visitLdcInsn(1.5d); mv.visitInsn(Opcodes.POP2); }));
        plants.add(new Plant("ldc-class", 1, "ldc Type", mv -> { mv.visitLdcInsn(Type.getType("[I")); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("ldc-methodtype", 1, "ldc Type", mv -> { mv.visitLdcInsn(Type.getMethodType("(I)I")); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("ldc-handle", 1, "ldc Handle", mv -> {
            mv.visitLdcInsn(new Handle(Opcodes.H_INVOKESTATIC, p + "Tail", "t", "()V", false)); mv.visitInsn(Opcodes.POP); }));
        // step-0 R2-N2: a dynamic constant of type I or J is no int or long literal, whatever its bootstrap gives
        plants.add(new Plant("ldc-condy-int", 1, "ldc ConstantDynamic", mv -> {
            mv.visitLdcInsn(new ConstantDynamic("c", "I", bsm)); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("ldc-condy-long", 1, "ldc ConstantDynamic", mv -> {
            mv.visitLdcInsn(new ConstantDynamic("c", "J", bsm)); mv.visitInsn(Opcodes.POP2); }));
        plants.add(new Plant("fconst", 1, "fconst_0", mv -> { mv.visitInsn(Opcodes.FCONST_0); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("dconst", 1, "dconst_1", mv -> { mv.visitInsn(Opcodes.DCONST_1); mv.visitInsn(Opcodes.POP2); }));
        plants.add(new Plant("fadd", 3, "fadd", mv -> {
            mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.FADD); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("i2f", 2, "i2f", mv -> { mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.I2F); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("l2d", 2, "l2d", mv -> { mv.visitInsn(Opcodes.LCONST_1); mv.visitInsn(Opcodes.L2D); mv.visitInsn(Opcodes.POP2); }));
        plants.add(new Plant("fload-short", 1, "fload", mv -> { mv.visitVarInsn(Opcodes.FLOAD, 0); mv.visitInsn(Opcodes.POP); }, Opcodes.V21, "(F)V"));
        plants.add(new Plant("dstore-wide", 2, "dstore", mv -> { mv.visitInsn(Opcodes.LCONST_0); mv.visitVarInsn(Opcodes.DSTORE, 400); }));
        plants.add(new Plant("nop", 1, "nop", mv -> mv.visitInsn(Opcodes.NOP)));
        plants.add(new Plant("jsr", 1, "jsr", mv -> {
            Label sub = new Label(), over = new Label();
            mv.visitJumpInsn(Opcodes.JSR, sub); mv.visitJumpInsn(Opcodes.GOTO, over);
            mv.visitLabel(sub); mv.visitVarInsn(Opcodes.ASTORE, 0); mv.visitVarInsn(Opcodes.RET, 0); mv.visitLabel(over); }, Opcodes.V1_5, "()V"));
        plants.add(new Plant("newarray-float", 2, "newarray type=6", mv -> {
            mv.visitInsn(Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_FLOAT); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("newarray-double", 2, "newarray type=7", mv -> {
            mv.visitInsn(Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_DOUBLE); mv.visitInsn(Opcodes.POP); }));
        for (String t : new String[] { "[F", "[Ljava/lang/Object;", "java/lang/Object", "[[D" }) {
            plants.add(new Plant("checkcast-" + shape(t), 2, "checkcast " + t, mv -> {
                mv.visitInsn(Opcodes.ACONST_NULL); mv.visitTypeInsn(Opcodes.CHECKCAST, t); mv.visitInsn(Opcodes.POP); }));
        }
        for (String t : new String[] { "[F", "[Ljava/lang/String;", "[[F", "java/lang/Object" }) {
            plants.add(new Plant("clone-" + shape(t), 2, "invokevirtual " + t + "#clone()Ljava/lang/Object;", mv -> {
                mv.visitInsn(Opcodes.ACONST_NULL);
                mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, t, "clone", "()Ljava/lang/Object;", false);
                mv.visitInsn(Opcodes.POP); }));
        }
        plants.add(new Plant("clone-desc", 2, "invokevirtual [I#clone()[I", mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "[I", "clone", "()[I", false); mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("clone-itf", 2, "invokevirtual [I#clone()Ljava/lang/Object;", mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "[I", "clone", "()Ljava/lang/Object;", true);
            mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("clone-special", 2, "invokespecial [I#clone()Ljava/lang/Object;", mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "[I", "clone", "()Ljava/lang/Object;", false);
            mv.visitInsn(Opcodes.POP); }));
        plants.add(new Plant("invokestatic-itf", 1, "invokestatic InterfaceMethodref", mv ->
                mv.visitMethodInsn(Opcodes.INVOKESTATIC, p + "Itf", "s", "()V", true)));
        plants.add(new Plant("invokestatic-instance", 1, "invokestatic non-static p2d/b/Inst#m()V", mv -> call(mv, p + "Inst", "m", "()V")));
        plants.add(new Plant("dead", 3, "getstatic java/lang/System.out:Ljava/io/PrintStream;", mv -> {
            Label l = new Label();
            mv.visitJumpInsn(Opcodes.GOTO, l); mv.visitInsn(Opcodes.RETURN);
            mv.visitFieldInsn(Opcodes.GETSTATIC, "java/lang/System", "out", "Ljava/io/PrintStream;"); mv.visitInsn(Opcodes.POP);
            mv.visitLabel(l); }));

        Map<String, byte[]> common = new LinkedHashMap<>();
        ClassWriter tail = type(PUB, p + "Tail", "java/lang/Object");
        ret(tail, PS, "t");
        common.put(p + "Tail", done(tail));
        ClassWriter inst = type(PUB, p + "Inst", "java/lang/Object");
        ret(inst, Opcodes.ACC_PUBLIC, "m");
        common.put(p + "Inst", done(inst));
        for (Plant k : plants) {
            String name = p + "P_" + k.name().replace('-', '_');
            ClassWriter cw = type(k.version(), PUB, name, "java/lang/Object");
            MethodVisitor mv = begin(cw, PS, "run", k.desc());
            k.body().accept(mv);
            call(mv, p + "Tail", "t", "()V");
            mv.visitInsn(Opcodes.RETURN);
            end(mv);
            Map<String, byte[]> cs = new LinkedHashMap<>(common);
            cs.put(name, done(cw));
            String root = name + "#run" + k.desc();
            add("outside-" + k.name(), cs, List.of(root), false,
                    List.of("method 00 " + root + " outside-G instruction=" + k.ordinal() + " " + k.reason(), "verdict 00 blocked",
                            "method 00 p2d/b/Tail#t()V in-G"),
                    List.of(), false, List.of());
        }
        // Methods with no instruction outside G that G still refuses, each a callee of an in-G root (a blocked callee blocks the row,
        // and its own invokestatic is followed): a native other than System.arraycopy (the image's System.nanoTime, and a look-alike
        // System.arraycopy of another class), a synchronized method, a method with a handler.
        String[][] callees = { { "native", "outside-G native" }, { "sync", "outside-G synchronized" },
                { "handler", "outside-G exception-handler" }, { "fakecopy", "outside-G native" }, { "nanoTime", "outside-G native" } };
        for (String[] c : callees) {
            Map<String, byte[]> cs = new LinkedHashMap<>(common);
            String cls = p + "M_" + c[0];
            ClassWriter cw = type(PUB, cls, "java/lang/Object");
            String target;
            switch (c[0]) {
                case "native" -> { cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_NATIVE, "n", "()V", null, null).visitEnd(); target = cls + "#n()V"; }
                case "fakecopy" -> {
                    cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_NATIVE, "arraycopy",
                            "(Ljava/lang/Object;ILjava/lang/Object;II)V", null, null).visitEnd();
                    target = cls + "#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V";
                }
                case "nanoTime" -> target = "java/lang/System#nanoTime()J";
                default -> {
                    int acc = PS | (c[0].equals("sync") ? Opcodes.ACC_SYNCHRONIZED : 0);
                    MethodVisitor mv = begin(cw, acc, "n", "()V");
                    Label a = new Label(), b = new Label(), h = new Label();
                    if (c[0].equals("handler")) { mv.visitTryCatchBlock(a, b, h, null); }
                    mv.visitLabel(a);
                    call(mv, p + "Tail", "t", "()V");
                    mv.visitLabel(b);
                    mv.visitInsn(Opcodes.RETURN);
                    if (c[0].equals("handler")) { mv.visitLabel(h); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN); }
                    end(mv);
                    target = cls + "#n()V";
                }
            }
            ClassWriter root = type(PUB, cls + "Root", "java/lang/Object");
            MethodVisitor mv = begin(root, PS, "run", "()V");
            String owner = target.substring(0, target.indexOf('#')), nd = target.substring(target.indexOf('#') + 1);
            call(mv, owner, nd.substring(0, nd.indexOf('(')), nd.substring(nd.indexOf('(')));
            if (nd.endsWith("J")) mv.visitInsn(Opcodes.POP2);
            mv.visitInsn(Opcodes.RETURN);
            end(mv);
            cs.put(cls, done(cw));
            cs.put(cls + "Root", done(root));
            List<String> must = new ArrayList<>(List.of("method 00 " + cls + "Root#run()V in-G", "method 00 " + target + " " + c[1],
                    "verdict 00 blocked"));
            if (c[0].equals("sync") || c[0].equals("handler")) must.add("method 00 p2d/b/Tail#t()V in-G");
            add("callee-" + c[0], cs, List.of(cls + "Root#run()V"), false, must, List.of(), false, List.of());
        }
        // A blocked method's invokestatic is followed through a chain (A blocked, B in G, C blocked), and the row lists all three.
        {
            Map<String, byte[]> cs = new LinkedHashMap<>(common);
            ClassWriter cw = type(PUB, p + "Chain", "java/lang/Object");
            MethodVisitor mv = begin(cw, PS, "a", "()V");
            mv.visitInsn(Opcodes.NOP);
            call(mv, p + "Chain", "b", "()V");
            mv.visitInsn(Opcodes.RETURN);
            end(mv);
            mv = begin(cw, PS, "b", "()V");
            call(mv, p + "Chain", "c", "()V");
            mv.visitInsn(Opcodes.RETURN);
            end(mv);
            mv = begin(cw, PS, "c", "()V");
            mv.visitInsn(Opcodes.ACONST_NULL);
            mv.visitInsn(Opcodes.ATHROW);
            end(mv);
            cs.put(p + "Chain", done(cw));
            add("blocked-chain", cs, List.of(p + "Chain#a()V"), false,
                    List.of("method 00 p2d/b/Chain#a()V outside-G instruction=1 nop", "method 00 p2d/b/Chain#b()V in-G",
                            "method 00 p2d/b/Chain#c()V outside-G instruction=2 athrow", "verdict 00 blocked"), List.of(), false, List.of());
        }
        // An unresolvable invokestatic after an instruction outside G still stops the render; and in an in-G method.
        for (String k : new String[] { "after-block", "missing-method", "missing-class" }) {
            Map<String, byte[]> cs = new LinkedHashMap<>(common);
            ClassWriter cw = type(PUB, p + "Stop_" + k.replace('-', '_'), "java/lang/Object");
            MethodVisitor mv = begin(cw, PS, "run", "()V");
            if (k.equals("after-block")) mv.visitInsn(Opcodes.NOP);
            call(mv, k.equals("missing-class") ? p + "Nowhere" : p + "Tail", k.equals("missing-class") ? "t" : "absent", "()V");
            mv.visitInsn(Opcodes.RETURN);
            end(mv);
            cs.put(p + "Stop_" + k.replace('-', '_'), done(cw));
            add("stop-" + k, cs, List.of(p + "Stop_" + k.replace('-', '_') + "#run()V"), true, List.of(), List.of(), false, List.of());
        }
    }

    /** JVMS 5.4.3.3 and 5.4.4 for an invokestatic: where it lands, when it stops, and the JVM's own choice in the odd shapes. */
    static void resolution() {
        String p = "p2d/r/";
        // A static in a superclass S of the named class C, where C or a class between inherits interface methods of the same name
        // and descriptor (conflicting defaults, abstract ones, one default): JVMS 5.4.3.3 step 2 finds S.m before any interface;
        // HotSpot makes no overpass that hides it (the reviewer's scratch, these shapes: S.m runs). An ASM-only shape.
        String[][] shadows = { { "cd", "dd", "C" }, { "ab", "a-", "C" }, { "sd", "d-", "C" }, { "aa", "aa", "C" }, { "da", "da", "C" },
                { "bcd", "dd", "B" }, { "baa", "aa", "B" } };
        for (String[] s : shadows) {
            String q = p + s[0] + "/";
            Map<String, byte[]> cs = new LinkedHashMap<>();
            ClassWriter sw = type(PUB, q + "S", "java/lang/Object");
            ret(sw, PS, "m");
            cs.put(q + "S", done(sw));
            for (int i = 0; i < 2; i++) {
                char kind = s[1].charAt(i);
                ClassWriter iw = type(ITF, q + "I" + (i + 1), "java/lang/Object");
                if (kind == 'd') ret(iw, Opcodes.ACC_PUBLIC, "m");
                if (kind == 'a') iw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_ABSTRACT, "m", "()V", null, null).visitEnd();
                cs.put(q + "I" + (i + 1), done(iw));
            }
            boolean onB = s[2].equals("B");
            ClassWriter bw = onB ? type(PUB, q + "B", q + "S", q + "I1", q + "I2") : type(PUB, q + "B", q + "S");
            cs.put(q + "B", done(bw));
            ClassWriter cw = onB ? type(PUB, q + "C", q + "B") : type(PUB, q + "C", q + "B", q + "I1", q + "I2");
            cs.put(q + "C", done(cw));
            ClassWriter rw = type(PUB, q + "Root", "java/lang/Object");
            MethodVisitor mv = begin(rw, PS, "run", "()V");
            call(mv, q + "C", "m", "()V");
            mv.visitInsn(Opcodes.RETURN);
            end(mv);
            cs.put(q + "Root", done(rw));
            add("static-under-defaults-" + s[0], cs, List.of(q + "Root#run()V"), false,
                    List.of("method 00 " + q + "S#m()V in-G", "verdict 00 admitted", "initialize 00 " + q + "S"),
                    List.of("initialize 00 " + q + "C", "initialize 00 " + q + "I1"), true, List.of(q + "S#m()V"));
        }
        // An instance declaration between the named class and a static one: resolution stops at it (the instruction is outside G).
        {
            String q = p + "inst/";
            Map<String, byte[]> cs = new LinkedHashMap<>();
            ClassWriter sw = type(PUB, q + "S", "java/lang/Object");
            ret(sw, PS, "m");
            cs.put(q + "S", done(sw));
            ClassWriter bw = type(PUB, q + "B", q + "S");
            ret(bw, Opcodes.ACC_PUBLIC, "m");
            cs.put(q + "B", done(bw));
            cs.put(q + "C", done(type(PUB, q + "C", q + "B")));
            ClassWriter rw = type(PUB, q + "Root", "java/lang/Object");
            MethodVisitor mv = begin(rw, PS, "run", "()V");
            call(mv, q + "C", "m", "()V");
            mv.visitInsn(Opcodes.RETURN);
            end(mv);
            cs.put(q + "Root", done(rw));
            add("instance-shadow", cs, List.of(q + "Root#run()V"), false,
                    List.of("method 00 " + q + "Root#run()V outside-G instruction=1 invokestatic non-static " + q + "B#m()V", "verdict 00 blocked"),
                    List.of("method 00 " + q + "S#m()V in-G"), false, List.of());
        }
        // An invokestatic of a class's <clinit>, and of a static <init>: no format check refuses them in a class of the boot class
        // path (the reviewer's scratch: HotSpot runs both there, and the initializer twice). The rules follow them as any static;
        // the JVM's run must enter nothing the listing does not name.
        {
            String q = p + "init/";
            Map<String, byte[]> cs = new LinkedHashMap<>();
            ClassWriter tw = type(PUB, q + "T", "java/lang/Object");
            MethodVisitor mv = begin(tw, Opcodes.ACC_STATIC, "<clinit>", "()V");
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.RETURN);
            end(mv);
            mv = begin(tw, PS, "<init>", "(I)V");
            mv.visitInsn(Opcodes.RETURN);
            end(mv);
            cs.put(q + "T", done(tw));
            ClassWriter rw = type(PUB, q + "Root", "java/lang/Object");
            mv = begin(rw, PS, "run", "()V");
            call(mv, q + "T", "<clinit>", "()V");
            mv.visitInsn(Opcodes.ICONST_1);
            call(mv, q + "T", "<init>", "(I)V");
            mv.visitInsn(Opcodes.RETURN);
            end(mv);
            cs.put(q + "Root", done(rw));
            add("invokestatic-initializers", cs, List.of(q + "Root#run()V"), false,
                    List.of("method 00 " + q + "T#<clinit>()V in-G", "method 00 " + q + "T#<init>(I)V in-G", "verdict 00 admitted",
                            "initialize 00 " + q + "T"),
                    List.of(), true, List.of(q + "T#<clinit>()V", q + "T#<init>(I)V"));
        }
        // Access (JVMS 5.4.4) and the Methodref's class (5.4.3.3 step 1): each stops the render, as an unresolvable call does.
        String[] stops = { "itf-methodref", "hidden-class", "package-member", "private-member", "protected-nonsub", "bad-nest-other",
                "missing-nest-host" };
        for (String k : stops) {
            String q = p + k.replace('-', '_') + "/";
            String o = p + k.replace('-', '_') + "o/";
            Map<String, byte[]> cs = new LinkedHashMap<>();
            String owner;
            switch (k) {
                case "itf-methodref" -> {
                    ClassWriter iw = type(ITF, q + "I", "java/lang/Object");
                    ret(iw, PS, "m");
                    cs.put(q + "I", done(iw));
                    owner = q + "I";
                }
                case "hidden-class" -> {
                    ClassWriter hw = type(Opcodes.ACC_SUPER, o + "H", "java/lang/Object");
                    ret(hw, PS, "m");
                    cs.put(o + "H", done(hw));
                    owner = o + "H";
                }
                case "package-member", "private-member" -> {
                    ClassWriter hw = type(PUB, o + "H", "java/lang/Object");
                    ret(hw, Opcodes.ACC_STATIC | (k.startsWith("private") ? Opcodes.ACC_PRIVATE : 0), "m");
                    cs.put(o + "H", done(hw));
                    owner = o + "H";
                }
                case "protected-nonsub" -> {
                    ClassWriter hw = type(PUB, o + "H", "java/lang/Object");
                    ret(hw, Opcodes.ACC_PROTECTED | Opcodes.ACC_STATIC, "m");
                    cs.put(o + "H", done(hw));
                    owner = o + "H";
                }
                default -> {
                    // A private static of a class that names the root's class as its host, which does not list it back (or a host
                    // that is not in the image): no nest, so the private member is not accessible.
                    ClassWriter hw = type(PUB, q + "H", "java/lang/Object");
                    hw.visitNestHost(k.equals("missing-nest-host") ? q + "Gone" : q + "Root");
                    ret(hw, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, "m");
                    cs.put(q + "H", done(hw));
                    owner = q + "H";
                }
            }
            ClassWriter rw = type(PUB, q + "Root", "java/lang/Object");
            if (k.startsWith("bad-nest") || k.equals("missing-nest-host")) rw.visitNestMember(q + "Other");
            MethodVisitor mv = begin(rw, PS, "run", "()V");
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, owner, "m", "()V", false);
            mv.visitInsn(Opcodes.RETURN);
            end(mv);
            cs.put(q + "Root", done(rw));
            add("stop-" + k, cs, List.of(q + "Root#run()V"), true, List.of(), List.of(), false, List.of());
        }
        // The accessible ones: a protected static of a superclass in another package reached through the subclass's own name, a
        // private static in a valid nest called from the host and from another member, a public static of a package-private
        // superclass in another package reached through a public subclass (JVMS 5.4.4 asks the named class's access, and the
        // member's).
        {
            String q = p + "ok/", o = p + "oko/";
            Map<String, byte[]> cs = new LinkedHashMap<>();
            ClassWriter hid = type(Opcodes.ACC_SUPER, o + "Hid", "java/lang/Object");
            ret(hid, PS, "pub");
            cs.put(o + "Hid", done(hid));
            ClassWriter vis = type(PUB, o + "Vis", o + "Hid");
            ret(vis, Opcodes.ACC_PROTECTED | Opcodes.ACC_STATIC, "prot");
            cs.put(o + "Vis", done(vis));
            ClassWriter m1 = type(PUB, q + "Root$A", "java/lang/Object");
            m1.visitNestHost(q + "Root");
            MethodVisitor mv = begin(m1, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, "a", "()V");
            call(mv, q + "Root$B", "b", "()V");
            mv.visitInsn(Opcodes.RETURN);
            end(mv);
            cs.put(q + "Root$A", done(m1));
            ClassWriter m2 = type(PUB, q + "Root$B", "java/lang/Object");
            m2.visitNestHost(q + "Root");
            ret(m2, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, "b");
            cs.put(q + "Root$B", done(m2));
            ClassWriter rw = type(PUB, q + "Root", o + "Vis");
            rw.visitNestMember(q + "Root$A");
            rw.visitNestMember(q + "Root$B");
            mv = begin(rw, PS, "run", "()V");
            call(mv, q + "Root", "prot", "()V");
            call(mv, o + "Vis", "pub", "()V");
            call(mv, q + "Root$A", "a", "()V");
            mv.visitInsn(Opcodes.RETURN);
            end(mv);
            cs.put(q + "Root", done(rw));
            add("access-ok", cs, List.of(q + "Root#run()V"), false,
                    List.of("method 00 " + o + "Vis#prot()V in-G", "method 00 " + o + "Hid#pub()V in-G", "method 00 " + q + "Root$A#a()V in-G",
                            "method 00 " + q + "Root$B#b()V in-G", "verdict 00 admitted", "initialize 00 " + o + "Hid",
                            "initialize 00 " + o + "Vis"),
                    List.of(), true, List.of(o + "Vis#prot()V", o + "Hid#pub()V", q + "Root$A#a()V", q + "Root$B#b()V"));
        }
    }

    /** JVMS 5.5: the classes that a call of the row can initialize, without their code; the JVM's run must start no other. */
    static void initialization() {
        String p = "p2d/i/";
        Map<String, byte[]> cs = new LinkedHashMap<>();
        // L (a default) <- K (abstract only) <- C; J (a private instance method only: step 1's F1) <- B; I (a default) <- A;
        // N (static methods only, an initializer) <- A; C extends B extends A. A static of C's: C, B, A, Object, I, J, L; not K, N.
        String[][] itfs = { { "L", "default", "" }, { "K", "abstract", "L" }, { "J", "private", "" }, { "I", "default", "" },
                { "N", "static", "" }, { "M", "default", "" } };
        for (String[] i : itfs) {
            ClassWriter iw = i[2].isEmpty() ? type(ITF, p + i[0], "java/lang/Object") : type(ITF, p + i[0], "java/lang/Object", p + i[2]);
            clinit(iw, p + i[0], true);
            switch (i[1]) {
                case "default" -> ret(iw, Opcodes.ACC_PUBLIC, "d" + i[0]);
                case "abstract" -> iw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_ABSTRACT, "a" + i[0], "()V", null, null).visitEnd();
                case "private" -> ret(iw, Opcodes.ACC_PRIVATE, "p" + i[0]);
                default -> ret(iw, PS, "s" + i[0]);
            }
            cs.put(p + i[0], done(iw));
        }
        ClassWriter a = type(PUB, p + "A", "java/lang/Object", p + "I", p + "N");
        clinit(a, p + "A", false);
        cs.put(p + "A", done(a));
        ClassWriter b = type(PUB, p + "B", p + "A", p + "J");
        clinit(b, p + "B", false);
        cs.put(p + "B", done(b));
        ClassWriter c = type(PUB | Opcodes.ACC_ABSTRACT, p + "C", p + "B", p + "K");
        clinit(c, p + "C", false);
        MethodVisitor mv = begin(c, PS, "run", "()V");
        call(mv, p + "D", "d", "()V");
        call(mv, p + "C", "blk", "()V");
        mv.visitInsn(Opcodes.RETURN);
        end(mv);
        mv = begin(c, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, "blk", "()V");
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, p + "M", "sM", "()V", true); // an InterfaceMethodref: outside G, no edge
        mv.visitInsn(Opcodes.RETURN);
        end(mv);
        cs.put(p + "C", done(c));
        // D: the callee's class, initialized by the invokestatic; a class with no initializer of its own between
        ClassWriter d = type(PUB, p + "D", "java/lang/Object", p + "M");
        clinit(d, p + "D", false);
        ret(d, PS, "d");
        cs.put(p + "D", done(d));
        ClassWriter mm = type(ITF, p + "M", "java/lang/Object");
        clinit(mm, p + "M", true);
        ret(mm, Opcodes.ACC_PUBLIC, "dM");
        ret(mm, PS, "sM");
        cs.put(p + "M", done(mm));
        // the M above replaces the default-only M of the loop (one class file per name)
        add("initialize", cs, List.of(p + "C#run()V"), false,
                List.of("initialize 00 p2d/i/C", "initialize 00 p2d/i/B", "initialize 00 p2d/i/A", "initialize 00 java/lang/Object",
                        "initialize 00 p2d/i/I", "initialize 00 p2d/i/J", "initialize 00 p2d/i/L", "initialize 00 p2d/i/D",
                        "initialize 00 p2d/i/M", "method 00 p2d/i/C#run()V in-G",
                        "method 00 p2d/i/C#blk()V outside-G instruction=1 invokestatic InterfaceMethodref",
                        "method 00 p2d/i/D#d()V in-G", "verdict 00 blocked"),
                List.of("initialize 00 p2d/i/K", "initialize 00 p2d/i/N"), true,
                List.of("p2d/i/C#<clinit>()V", "p2d/i/B#<clinit>()V", "p2d/i/A#<clinit>()V", "p2d/i/I#<clinit>()V",
                        "p2d/i/J#<clinit>()V", "p2d/i/L#<clinit>()V", "p2d/i/D#<clinit>()V", "p2d/i/M#<clinit>()V", "p2d/i/D#d()V",
                        "p2d/i/C#blk()V"));
        // A root in an interface (a static of an interface, as a root): only the interface (JVMS 5.5: no superinterface).
        Map<String, byte[]> cs2 = new LinkedHashMap<>();
        ClassWriter sup = type(ITF, p + "s/Sup", "java/lang/Object");
        clinit(sup, p + "s/Sup", true);
        ret(sup, Opcodes.ACC_PUBLIC, "dflt");
        cs2.put(p + "s/Sup", done(sup));
        ClassWriter it = type(ITF, p + "s/It", "java/lang/Object", p + "s/Sup");
        clinit(it, p + "s/It", true);
        ret(it, PS, "run");
        ret(it, Opcodes.ACC_PUBLIC, "dflt2");
        cs2.put(p + "s/It", done(it));
        add("initialize-interface-root", cs2, List.of(p + "s/It#run()V"), false,
                List.of("initialize 00 p2d/i/s/It", "verdict 00 admitted"), List.of("initialize 00 p2d/i/s/Sup", "initialize 00 java/lang/Object"),
                false, List.of());
    }

    /** One-based ordinals over the forms the branch reads through ASM (step-0 R2-N1): wide, ldc_w, the switches, goto_w. */
    static void ordinals() {
        String p = "p2d/o/";
        Map<String, byte[]> cs = new LinkedHashMap<>();
        ClassWriter cw = type(PUB, p + "Ord", "java/lang/Object");
        for (int k = 0; k < 150; k++) cw.newConst("pad" + k); // the next constants get indexes above 255: ldc_w
        MethodVisitor mv = begin(cw, PS, "run", "()V");
        mv.visitInsn(Opcodes.ICONST_0);                 // 1
        mv.visitVarInsn(Opcodes.ISTORE, 300);           // 2 wide istore
        mv.visitIincInsn(300, 1000);                    // 3 wide iinc
        mv.visitVarInsn(Opcodes.ILOAD, 300);            // 4 wide iload
        Label a = new Label(), b = new Label();
        mv.visitTableSwitchInsn(0, 2, a, a, a, a);      // 5
        mv.visitLabel(a);
        mv.visitLdcInsn(77777);                         // 6 ldc_w
        mv.visitLookupSwitchInsn(b, new int[] { 1, 9 }, new Label[] { b, b }); // 7
        mv.visitLabel(b);
        mv.visitLdcInsn(88888888888L);                  // 8 ldc2_w
        mv.visitInsn(Opcodes.POP2);                     // 9
        mv.visitVarInsn(Opcodes.FLOAD, 301);            // 10 wide fload: outside
        mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.RETURN);
        end(mv);
        // goto_w: ASM writes a forward goto over more than 32767 bytes as goto_w; it is one instruction
        mv = begin(cw, PS, "far", "()V");
        Label l = new Label();
        mv.visitJumpInsn(Opcodes.GOTO, l);              // 1 goto_w
        for (int k = 0; k < 17000; k++) { mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.POP); } // 2 .. 34001
        mv.visitLabel(l);
        mv.visitFieldInsn(Opcodes.GETSTATIC, "java/lang/System", "out", "Ljava/io/PrintStream;"); // 34002
        mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.RETURN);
        end(mv);
        cs.put(p + "Ord", done(cw));
        add("ordinals", cs, List.of(p + "Ord#run()V", p + "Ord#far()V"), false,
                List.of("method 01 p2d/o/Ord#run()V outside-G instruction=10 fload",
                        "method 00 p2d/o/Ord#far()V outside-G instruction=34002 getstatic java/lang/System.out:Ljava/io/PrintStream;"),
                List.of(), false, List.of());
    }

    // ---- 3. the JVM ------------------------------------------------------------------------------------------------------

    /** One window of the JVM: a driver that calls the root (with arguments) once or more, and the listing that judges it. */
    record Run(String label, String driver, String root, String listing, String row, List<String> entered, List<Object[]> calls) {}

    static List<Run> runs() throws IOException {
        List<Run> out = new ArrayList<>();
        for (Case k : CASES) {
            if (!k.run()) continue;
            List<Object[]> calls = new ArrayList<>();
            calls.add(k.label().equals("g-all") ? new Object[] { "[[B" } : new Object[0]);
            out.add(new Run(k.label(), "review2d/Drive_" + k.label().replace('-', '_'), k.roots().get(0), null, "00", k.entered(), calls));
        }
        List<String> sorted = ROWS.stream().sorted().toList();
        for (int i = 0; i < sorted.size(); i++) {
            String root = sorted.get(i);
            String desc = root.substring(root.indexOf('('));
            List<Object[]> calls = new ArrayList<>();
            calls.add(args(desc, false));
            if (root.contains("#copyOf(")) calls.add(args(desc, true)); // both paths: equal length (clone), longer (arraycopy)
            out.add(new Run("row-" + String.format("%02d", i), "review2d/Drive_row_" + String.format("%02d", i), root, "e1",
                    String.format("%02d", i), List.of(root), calls));
        }
        return out;
    }

    /** Arguments for a row: arrays of three, in-range indexes, a copy length equal to the array's or longer. */
    static Object[] args(String desc, boolean longer) {
        Type[] ts = Type.getArgumentTypes(desc);
        Object[] a = new Object[ts.length];
        boolean range = ts.length == 4;
        for (int i = 0; i < ts.length; i++) {
            Type t = ts[i];
            if (t.getSort() == Type.ARRAY || t.getSort() == Type.OBJECT) a[i] = t.getSort() == Type.OBJECT ? "[I" : t.getDescriptor();
            else if (desc.startsWith("(Ljava/lang/Object;I")) a[i] = i == 4 ? 2 : 0; // arraycopy: positions 0, length 2
            else if (range && (i == 1 || i == 2)) a[i] = i == 1 ? 0 : 2;
            else if (desc.matches("\\(\\[.I\\).*") && i == 1) a[i] = longer ? 5 : 3;
            else a[i] = t.getSort() == Type.LONG ? (Object) (-12345L) : (Object) (t.getSort() == Type.INT ? -12345 : 1);
        }
        return a;
    }

    static byte[] driver(Run r) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, r.driver(), null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "go", "()V", null, null);
        mv.visitCode();
        String desc = r.root().substring(r.root().indexOf('('));
        Type[] ts = Type.getArgumentTypes(desc);
        // every argument made before the window (in locals), so that the window holds only the calls
        int local = 0;
        List<int[]> slots = new ArrayList<>();
        for (Object[] call : r.calls()) {
            int[] s = new int[ts.length];
            for (int i = 0; i < ts.length; i++) {
                Object v = call[i];
                if (v instanceof String arr) {
                    if (arr.equals("[[B")) {
                        mv.visitInsn(Opcodes.ICONST_2);
                        mv.visitInsn(Opcodes.ICONST_3);
                        mv.visitMultiANewArrayInsn("[[B", 2);
                    } else {
                        mv.visitInsn(Opcodes.ICONST_3);
                        mv.visitIntInsn(Opcodes.NEWARRAY, newarray(arr.charAt(1)));
                    }
                    mv.visitVarInsn(Opcodes.ASTORE, local);
                    s[i] = local++;
                } else if (v instanceof Long x) {
                    mv.visitLdcInsn(x);
                    mv.visitVarInsn(Opcodes.LSTORE, local);
                    s[i] = local;
                    local += 2;
                } else {
                    mv.visitLdcInsn((Integer) v);
                    mv.visitVarInsn(Opcodes.ISTORE, local);
                    s[i] = local++;
                }
            }
            slots.add(s);
        }
        mv.visitLdcInsn(r.label());
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "review2d/Gate", "open", "(Ljava/lang/String;)V", false);
        MethodId root = id(r.root());
        Type ret = Type.getReturnType(desc);
        for (int[] s : slots) {
            for (int i = 0; i < ts.length; i++) mv.visitVarInsn(ts[i].getOpcode(Opcodes.ILOAD), s[i]);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, root.owner(), root.name(), root.descriptor(), false);
            if (ret.getSize() == 2) mv.visitInsn(Opcodes.POP2);
            else if (ret.getSize() == 1) mv.visitInsn(Opcodes.POP);
        }
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "review2d/Gate", "close", "()V", false);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    static int newarray(char c) {
        return switch (c) {
            case 'I' -> Opcodes.T_INT;
            case 'J' -> Opcodes.T_LONG;
            case 'B' -> Opcodes.T_BYTE;
            case 'S' -> Opcodes.T_SHORT;
            case 'C' -> Opcodes.T_CHAR;
            default -> Opcodes.T_BOOLEAN;
        };
    }

    static String listingOf(Run r) { return r.listing() == null ? listings.get(r.label()) : e1Program; }

    /**
     * An entry is judged when its caller is the driver (the root, and the initialization of its class) or a method of the row's
     * closure whose verdict is in-G or System.arraycopy. It must be a method of the closure, Object.clone from a method with a
     * clone fact, or the <clinit> of a class the row's initialize facts name.
     */
    static List<String> misses(Run r, String listing, List<String[]> entries) {
        List<String> out = new ArrayList<>();
        String row = r.row();
        for (String[] e : entries) {
            String entered = e[0], caller = e[1];
            if (entered.startsWith("review2d/Gate#")) continue;
            boolean judged = caller.startsWith(r.driver() + "#") || listing.contains("\nmethod " + row + " " + caller + " in-G\n")
                    || listing.contains("\nmethod " + row + " " + caller + " System.arraycopy\n");
            if (!judged) continue;
            boolean listed = listing.contains("\nmethod " + row + " " + entered + " ");
            boolean clone = entered.equals("java/lang/Object#clone()Ljava/lang/Object;")
                    && listing.contains("\nclone " + row + " " + caller + " instruction=");
            boolean init = entered.endsWith("#<clinit>()V")
                    && listing.contains("\ninitialize " + row + " " + entered.substring(0, entered.indexOf('#')) + "\n");
            String miss = "the JVM entered " + entered + " from " + caller + "; the row's listing names it neither as a method of the "
                    + "closure, nor as a clone, nor as an initialized class";
            if (!listed && !clone && !init && !out.contains(miss)) out.add(miss);
        }
        return out;
    }

    static void judgeRun(Run r, List<String[]> entries) {
        String label = "jvm " + r.label();
        String listing = listingOf(r);
        if (listing == null) { fail(label, "no listing to judge (the render failed above)"); return; }
        listing = "\n" + listing;
        if (entries == null) { fail(label, "the JVM witness recorded no window"); return; }
        List<String> absent = new ArrayList<>();
        for (String want : r.entered()) if (entries.stream().noneMatch(e -> e[0].equals(want))) absent.add(want);
        check(absent.isEmpty(), label, absent.isEmpty() ? "the JVM entered the " + r.entered().size() + " named method(s)"
                : "the JVM did not enter " + absent + " (vacuous)");
        List<String> misses = misses(r, listing, entries);
        long judged = entries.stream().filter(e -> !e[0].startsWith("review2d/Gate#")).count();
        if (misses.isEmpty()) ok(label, judged + " JVM entries, every judged one listed");
        else for (String m : misses) fail(label, m);
    }

    /** The judges see what they are for: a listing without one method the JVM entered, without one class it initialized. */
    static void power(List<Run> runs, Map<String, List<String[]>> witness) {
        // The rows' numbers are their places in the sorted root set (M6-T2d added the J rows, which moved them).
        List<String> sorted = ROWS.stream().sorted().toList();
        String nlz = String.format("%02d", sorted.indexOf("java/lang/Integer#numberOfLeadingZeros(I)I"));
        String cpy = String.format("%02d", sorted.indexOf("java/util/Arrays#copyOf([II)[I"));
        for (String[] p : new String[][] { { "g-all", "method 00 p2d/g/Base#inh(J)J in-G" }, { "initialize", "initialize 00 p2d/i/J" },
                { "row-" + nlz, "method " + nlz + " java/lang/Integer#numberOfLeadingZeros(I)I in-G" },
                { "row-" + cpy, "clone " + cpy + " java/util/Arrays#copyOf([II)[I instruction=6 [I#clone()Ljava/lang/Object;" } }) {
            Run r = runs.stream().filter(x -> x.label().equals(p[0])).findFirst().orElse(null);
            String listing = r == null ? null : listingOf(r);
            if (listing == null || witness.get(p[0]) == null) { fail("power", "no window or listing for " + p[0]); continue; }
            listing = "\n" + listing;
            String planted = listing.replace("\n" + p[1] + "\n", "\n");
            if (planted.equals(listing)) { fail("power", p[0] + "'s listing lacks " + p[1]); continue; }
            List<String> m = misses(r, planted, witness.get(p[0]));
            check(m.size() == 1, "power", p[0] + " without \"" + p[1] + "\": the judge reports " + m);
        }
    }

    private static String jdiId(Method m) {
        return m.declaringType().name().replace('.', '/') + "#" + m.name() + m.signature();
    }

    /** label -> (entered, caller) for every method entry of the driver's thread inside the window. */
    static Map<String, List<String[]>> witness(List<Run> runs) throws Exception {
        LaunchingConnector connector = Bootstrap.virtualMachineManager().defaultConnector();
        Map<String, Connector.Argument> args = connector.defaultArguments();
        args.get("options").setValue("-Xbootclasspath/a:" + boot + " -cp " + app + " -Xshare:off -XX:+UseSerialGC"
                + " -XX:TieredStopAtLevel=1 -XX:ActiveProcessorCount=1 -XX:-UsePerfData");
        StringBuilder main = new StringBuilder("review2d.Debuggee " + app);
        for (Run r : runs) main.append(' ').append(r.driver().replace('/', '.'));
        args.get("main").setValue(main.toString());
        VirtualMachine vm = connector.launch(args);
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        Thread drainOut = drain(vm.process().getInputStream(), out);
        Thread drainErr = drain(vm.process().getErrorStream(), out);
        EventRequestManager erm = vm.eventRequestManager();
        ClassPrepareRequest prepare = erm.createClassPrepareRequest();
        prepare.addClassFilter("review2d.Gate");
        prepare.setSuspendPolicy(EventRequest.SUSPEND_ALL);
        prepare.enable();
        Map<String, List<String[]>> seen = new LinkedHashMap<>();
        MethodEntryRequest entry = null;
        String current = null;
        vm.resume();
        try {
            loop:
            while (true) {
                EventSet set = vm.eventQueue().remove(120_000);
                if (set == null) throw new IOException("the JVM witness timed out");
                for (Event e : set) {
                    if (e instanceof ClassPrepareEvent cp) {
                        for (String name : List.of("open", "close")) {
                            for (Method m : cp.referenceType().methodsByName(name)) {
                                BreakpointRequest b = erm.createBreakpointRequest(m.location());
                                b.setSuspendPolicy(EventRequest.SUSPEND_EVENT_THREAD);
                                b.enable();
                            }
                        }
                    } else if (e instanceof BreakpointEvent b) {
                        ThreadReference t = b.thread();
                        if (b.location().method().name().equals("open")) {
                            current = ((StringReference) t.frame(0).getArgumentValues().get(0)).value();
                            seen.put(current, new ArrayList<>());
                            entry = erm.createMethodEntryRequest();
                            entry.addThreadFilter(t);
                            entry.setSuspendPolicy(EventRequest.SUSPEND_EVENT_THREAD);
                            entry.enable();
                        } else {
                            if (entry != null) erm.deleteEventRequest(entry);
                            entry = null;
                            current = null;
                        }
                    } else if (e instanceof MethodEntryEvent me && current != null) {
                        ThreadReference t = me.thread();
                        String caller = t.frameCount() > 1 ? jdiId(t.frame(1).location().method()) : "-";
                        seen.get(current).add(new String[] { jdiId(me.method()), caller });
                    } else if (e instanceof VMDeathEvent || e instanceof VMDisconnectEvent) {
                        break loop;
                    }
                }
                set.resume();
            }
        } catch (VMDisconnectedException done) {
            // the debuggee ended
        }
        vm.process().waitFor();
        drainOut.join();
        drainErr.join();
        String log = out.toString(StandardCharsets.UTF_8);
        for (Run r : runs) {
            String d = r.driver().replace('/', '.');
            check(log.contains("ran " + d + "\n"), "jvm " + r.label(), log.contains("ran " + d + "\n") ? "the root ran to its end"
                    : "the root did not complete under the JVM: " + log.lines().filter(l -> l.contains(d)).toList());
        }
        return seen;
    }

    private static Thread drain(InputStream in, ByteArrayOutputStream out) {
        return Thread.ofPlatform().start(() -> {
            try {
                byte[] buffer = new byte[8192];
                int n;
                while ((n = in.read(buffer)) >= 0) synchronized (out) { out.write(buffer, 0, n); }
            } catch (IOException ignored) {
                // the stream closed with the process
            }
        });
    }

    static void write(Path classes, String internal, byte[] bytes) throws IOException {
        Path p = classes.resolve(internal + ".class");
        Files.createDirectories(p.getParent());
        Files.write(p, bytes);
    }

    // ---- --deep: the whole image ----------------------------------------------------------------------------------------

    /**
     * Every static method of every module of the image, in batches of 63 roots, rendered by both: equal listings, or both stop.
     * A batch that stops is rendered root by root, to name the roots. The JDK image is read once by each reader.
     */
    static void deep() throws Exception {
        JdkImage image = new JdkImage();
        Raw2d raw = new Raw2d();
        int roots = 0, batches = 0, stops = 0, equal = 0;
        // M12-S4: this JVM runs under --add-modules ALL-SYSTEM to list every module; the reviewer's reading of class access asks the
        // program's boot layer (a child JVM with no module option), as the branch does since M6-T2d-f1 F2. Every module's roots are still
        // rendered and compared, those of the modules outside that layer too.
        String layer = Raw2d.useProgramLayer();
        List<String> modules = ModuleLayer.boot().modules().stream().map(Module::getName).sorted().toList();
        for (String module : modules) {
            List<String> statics = Raw2d.statics(module);
            for (int from = 0; from < statics.size(); from += 63) {
                List<String> batch = statics.subList(from, Math.min(statics.size(), from + 63));
                roots += batch.size();
                batches++;
                String a = masked(render(image, batch)), b = renderRaw(raw, batch);
                if (a.startsWith("STOP") && b.startsWith("STOP")) {
                    for (String one : batch) {
                        String a1 = masked(render(image, List.of(one))), b1 = renderRaw(raw, List.of(one));
                        boolean same = a1.startsWith("STOP") ? b1.startsWith("STOP") : a1.equals(b1);
                        if (a1.startsWith("STOP")) stops++;
                        if (!same) fail("deep", one + ": " + (a1.startsWith("STOP") || b1.startsWith("STOP") ? "branch " + head(a1)
                                + "; reviewer " + head(b1) : "\n" + diff(a1, b1)));
                    }
                } else if (a.equals(b)) {
                    equal++;
                } else {
                    fail("deep", module + " batch at " + from + ": " + (a.startsWith("STOP") || b.startsWith("STOP")
                            ? "branch " + head(a) + "; reviewer " + head(b) : "\n" + diff(a, b)));
                }
            }
        }
        ok("deep", "the image's " + roots + " static methods in " + batches + " batches: " + equal + " batches equal, " + stops
                + " roots stop in both; the program's boot layer is " + layer);
        System.out.println("note deep: the branch's root flags carry ASM's pseudo-flags above the class file's 16 bits on "
                + pseudo.size() + " root line(s) (ACC_DEPRECATED 0x20000, ACC_RECORD 0x10000: the verdict's note N1); compared on "
                + "the 16 bits here, exactly for E1 in the gate");
    }

    private static final Set<String> pseudo = new TreeSet<>();

    /** The branch's root lines with their flags cut to the class file's u2 (the verdict's note N1; the E1 check is exact). */
    static String masked(String listing) {
        if (listing.startsWith("STOP")) return listing;
        StringBuilder out = new StringBuilder();
        java.util.regex.Matcher m = java.util.regex.Pattern.compile("(?m)^(root \\d+ (\\S+) class-flags=)0x([0-9a-f]+)( method-flags=)0x([0-9a-f]+)$")
                .matcher(listing);
        while (m.find()) {
            int c = Integer.parseInt(m.group(3), 16), f = Integer.parseInt(m.group(5), 16);
            if (c > 0xffff || f > 0xffff) pseudo.add(m.group(2));
            m.appendReplacement(out, java.util.regex.Matcher.quoteReplacement(m.group(1) + String.format("0x%04x", c & 0xffff) + m.group(4)
                    + String.format("0x%04x", f & 0xffff)));
        }
        m.appendTail(out);
        return out.toString();
    }

    static String head(String s) { return s.lines().findFirst().orElse(""); }

    static String render(JdkImage image, List<String> roots) {
        try {
            return new String(new ClosureListing(image).render(roots.stream().map(Probe2d::id).toList()), StandardCharsets.UTF_8);
        } catch (IOException | RuntimeException e) {
            return "STOP " + e;
        }
    }

    static String renderRaw(Raw2d raw, List<String> roots) {
        try {
            return raw.render(roots);
        } catch (Raw2d.Stop | RuntimeException e) {
            return "STOP " + e;
        }
    }
}
