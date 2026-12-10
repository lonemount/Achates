package review;

import achates.fixture.Assembler;
import achates.fixture.Compilers;
import achates.ir.Ir;
import achates.ir.IrWriter;
import achates.lift.ClassPath;
import achates.lift.LiftFailure;
import achates.lift.Lifter;
import achates.structure.Structurer;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeSet;
import java.util.function.Supplier;
import java.util.stream.Stream;
import javax.tools.JavaCompiler;
import javax.tools.ToolProvider;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * The reviewer's judge for M4-T1c (docs/reviews/M4-T1c.md): the product's lifter in the dialect of M4 ({@code Lifter.liftDocument} with the
 * structurer, {@code Dialect.M4}) over the set's fixtures, helper programs and hand-made class files, against the JVM and against the expected
 * documents. Usage: {@code java review.Review1c <repo root> <scratch dir> [--deep] [--write]}; {@code --write} writes the expected documents
 * (the reviewer's step; the gate never passes it). Lines: {@code ok …}, {@code FAIL …} ({@code FAIL FINDING …} for the findings of the review),
 * {@code note …}.
 *
 * <p>Four rules judge every method, whatever the fixture (the property of the verdict):
 * <ol>
 *   <li>R1: a {@code LiftFailure} on a class that the JVM loads, links and runs is a failure where section 7 wants a refusal or a lift (L12:
 *       a failure of the tool is for a class the verifier rejects);
 *   <li>R2: a lifted method whose run on the JVM ends with a {@code java.lang.Error} has a model that differs from the JVM: no model throws
 *       an {@code Error} (2.6, L35, assumptions section 5), so the JVM's linking error is not in the model;
 *   <li>R3: a lifted method whose body is nothing but {@code throw} statements ends on the JVM with one of those classes;
 *   <li>R4: the document is {@code expected/<compiler>/<Name>.ir.json} byte for byte (the pins);
 *   <li>R5 (round 2): a lifted method that the JVM ends with an exception of class {@code C} has a model that can throw {@code C}: a
 *       {@code throw} of it, a check whose exception it is, or a callee whose model can (transitively, over the lifted methods of the
 *       document; a callee that is not one leaves the question open). A method with a parameter is run through a driver without one.
 * </ol>
 * The JVM runs the static methods without parameters of the entries, each class set in a fresh loader whose parent is the platform's.
 */
public final class Review1c {
    private static Path root;
    private static Path here;
    private static Path tmp;
    private static boolean deep;
    private static boolean write;
    private static int oks;
    private static int fails;

    /**
     * The class sets that are the findings of the current round: no expected document until they are fixed and pinned. Round 1's seven
     * (FillIn, NullMessage, CallMessage, AbstractExn, ExnCtorLink, HiddenExn, CastAccess), round 2's two ({@code Itf}, the {@code itf} flag
     * of an {@code invokespecial} of an {@code <init>}; {@code IfaceCast}, a {@code checkcast} on an operand whose analysis type is an
     * interface) and round 3's three ({@code Load}, {@code LoadDup} and {@code LoadVerify} of section 5: a {@code new} of a class that the
     * JVM cannot load) were fixed and are pinned. Round 4 has none in its scope (the fix of finding 11), nor round 5 (the fix of finding 12:
     * {@code NullField} and {@code NullFieldDup}, pinned with round 5's {@code NullField5}, {@code NullPutDup}, {@code NullSuperDup} and
     * {@code NullCirc}).
     */
    private static final Set<String> FINDINGS = Set.of();

    /**
     * The class sets of an open finding outside the current round's scope (rounds 4 and 5: the person set each round to the fix of one
     * finding): what the rules find there is an {@code OPEN FINDING} line, which {@code run.sh} counts and reports and does not fail on, and
     * the set has no expected document until it is fixed. Finding 12 (round 4; {@code NullField}, {@code NullFieldDup}) was routed to round 5
     * and is fixed. Finding 13 (round 5): {@code TypeDup} and {@code TwoX} ({@link #dupNames5}), a class whose record would name one field
     * twice reaches the class set where the JVM does not load it or loads it, and the validator stops the tool. When the person routes it to
     * a round of this review, the sets move to {@link #FINDINGS}; when it is fixed, they are pinned.
     */
    private static final Set<String> OPEN = Set.of();   // M4-T2a reviewer step: finding 13 is fixed (2.6: two instance fields of one name make a class that cannot be written), and TypeDup and TwoX are pinned

    /** A run that the reader stops (M5-T1-f2): the class the message must name first, and the words of HotSpot's own refusal of it. */
    private record Stop(String className, String jvmReason) {}

    /**
     * M5-T1-f2's reviewer step: the class sets whose class path holds a class that declares a member twice, which CF2 of
     * docs/ir-spec.md 2.6 makes a class file the lifter cannot parse, so (CF3) the whole run stops with the class's name and writes no
     * document, whether or not the JVM ever loads the class on the entries' paths. The pin is the failure's message,
     * {@code expected/<compiler>/<Name>.stop.txt} byte for byte (R4 for a run with no document); and the JVM, loading the named class alone
     * over the set's classes, refuses it with a {@code ClassFormatError} that says the same duplicate (CF2 is HotSpot's check made by the
     * lifter). A set here that writes a document fails. {@code Load4Dup} is round 4's {@code DupMethod}, out of {@code Load4}, whose other
     * probes keep their document.
     */
    private static final Map<String, Stop> STOPS = Map.of(
            "LoadDup", new Stop("review.DupField", "Duplicate field name \"x\" with signature \"I\""),
            "Load4Dup", new Stop("review.DupMethod", "Duplicate method name \"m\" with signature \"()V\""),
            "NullFieldDup", new Stop("review.DupF", "Duplicate field name \"x\" with signature \"I\""),
            "NullPutDup", new Stop("review.DupF5", "Duplicate field name \"x\" with signature \"I\""),
            "NullSuperDup", new Stop("review.BaseDup", "Duplicate field name \"x\" with signature \"I\""),
            "TypeDup", new Stop("review.DupT", "Duplicate field name \"x\" with signature \"I\""));

    /** The class set that {@link #judge} is judging, for {@link #finding}. */
    private static String judging = "";
    private static int opens;

    /**
     * R5 through a driver: a method with a parameter is run on the JVM by a static method without one (the driver, which the lifter refuses
     * until M4-T2a: its call has a class in the descriptor), so the outcome of the driver is the outcome of the driven method.
     */
    private static final Map<String, String> DRIVERS = Map.of("review.IfaceCast#drive()I", "review.IfaceCast#viaParam(Lreview/I;)I");

    private Review1c() {}

    public static void main(String[] args) throws Exception {
        root = Path.of(args[0]).toAbsolutePath().normalize();
        tmp = Path.of(args[1]).toAbsolutePath().normalize();
        here = root.resolve("tests/fixtures/review/M4-T1c");
        deep = Arrays.asList(args).contains("--deep");
        write = Arrays.asList(args).contains("--write");
        System.out.println("== 1. the fixtures of the set (javac, ecj; the assembler), lifted in the dialect of M4 and run on the JVM");
        fixtures();
        System.out.println("== 2. the helper programs (two packages, javac; a class file patched after the compile)");
        programs();
        System.out.println("== 3. hand-made class files: a lone surrogate and a control character in the names that a detail copies");
        surrogates();
        System.out.println("== 4. a planted change of an expected document is not what the product writes");
        plants();
        System.out.println("== 5. hand-made class sets of rounds 2 and 3: the itf flag of an <init> call, a cast on an interface-typed operand, an exception class's own members, a new of a class the JVM cannot load, frames that name an interface");
        handMade();
        System.out.println(oks + " ok, " + fails + " FAIL, " + opens + " OPEN");
        System.exit(fails == 0 ? 0 : 1);
    }

    private static void ok(String what) {
        oks++;
        System.out.println("ok   " + what);
    }

    private static void fail(String what) {
        fails++;
        System.out.println("FAIL " + what);
    }

    private static void finding(String what) {
        if (OPEN.contains(judging)) {
            opens++;
            System.out.println("OPEN FINDING " + what);
            return;
        }
        fails++;
        System.out.println("FAIL FINDING " + what);
    }

    // ---- 1. the fixtures ----

    private static void fixtures() throws Exception {
        List<Path> sources;
        try (Stream<Path> s = Files.list(here)) {
            sources = s.filter(p -> p.toString().endsWith(".java") || p.toString().endsWith(".asm")).sorted().toList();
        }
        for (Path src : sources) {
            String name = src.getFileName().toString();
            String stem = name.substring(0, name.lastIndexOf('.'));
            if (name.endsWith(".asm")) {
                Path out = Files.createDirectories(tmp.resolve("assembler").resolve(stem));
                Map<String, byte[]> classes;
                try {
                    classes = Assembler.assemble(Files.readString(src));
                } catch (RuntimeException e) {
                    fail(stem + "/assembler: the listing does not assemble: " + e.getMessage());
                    continue;
                }
                String primary = null;
                for (Map.Entry<String, byte[]> e : classes.entrySet()) {
                    if (primary == null) {
                        primary = e.getKey();
                    }
                    Path f = out.resolve(e.getKey() + ".class");
                    Files.createDirectories(f.getParent());
                    Files.write(f, e.getValue());
                }
                judge(stem, "assembler", List.of(out), entries(out, primary), Set.of());
                continue;
            }
            for (String compiler : List.of("javac", "ecj")) {
                Path out = Files.createDirectories(tmp.resolve(compiler).resolve(stem));
                List<Compilers.Problem> problems = Compilers.compile(compiler, src, out);
                if (!problems.isEmpty()) {
                    fail(stem + "/" + compiler + ": does not compile: " + problems);
                    continue;
                }
                judge(stem, compiler, List.of(out), entries(out, "review/" + stem), Set.of());
            }
        }
    }

    /** The ids of the methods of the primary class that the implicit entry of docs/fixture-format.md section 4 covers. */
    private static List<String> entries(Path out, String primaryInternal) throws IOException {
        ClassNode cn = new ClassNode();
        new ClassReader(Files.readAllBytes(out.resolve(primaryInternal + ".class"))).accept(cn, ClassReader.SKIP_CODE);
        List<String> ids = new ArrayList<>();
        for (MethodNode mn : cn.methods) {
            if (mn.name.startsWith("<") || mn.name.equals("main") || (mn.access & (Opcodes.ACC_SYNTHETIC | Opcodes.ACC_BRIDGE)) != 0) {
                continue;
            }
            ids.add(cn.name.replace('/', '.') + "#" + mn.name + mn.desc);
        }
        return ids;
    }

    // ---- 2. the helper programs ----

    private record Program(String name, List<String> files, String patched, Patch patch, List<String> entries) {}

    private interface Patch {
        ClassVisitor make(ClassWriter cw);
    }

    private static final Patch NOT_PUBLIC = cw -> new ClassVisitor(Opcodes.ASM9, cw) {
        @Override
        public void visit(int version, int access, String name, String signature, String superName, String[] interfaces) {
            super.visit(version, access & ~Opcodes.ACC_PUBLIC, name, signature, superName, interfaces);
        }
    };

    private static void programs() throws Exception {
        List<Program> programs = List.of(
                new Program("HiddenExn", List.of("q/Pub.java", "review/HiddenExn.java"), "q/Pub", NOT_PUBLIC, List.of("review.HiddenExn#f()V")),
                new Program("CastAccess", List.of("q/Hidden.java", "q/Sub.java", "review/CastAccess.java"), "q/Hidden", NOT_PUBLIC,
                        List.of("review.CastAccess#f()I")),
                new Program("FieldAccess", List.of("q/Base.java", "review/Sub.java"), null, null,
                        List.of("review.Sub#readP()I", "review.Sub#readFin()I", "review.Sub#<init>()V", "review.Sub#<init>(I)V")),
                // round 2, a pin: the superclass q.Base is package-private, accessible to q.Pub and not to the caller review.SuperAccess; L35's
                // chain asks the subclass's access (JVMS 5.4.3.1 at the load of Pub), so Pub is modeled and the JVM throws it
                new Program("SuperAccess", List.of("q/Base.java", "q/Pub.java", "review/SuperAccess.java"), null, null,
                        List.of("review.SuperAccess#f()V", "review.SuperAccess#g()V")));
        JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
        for (Program p : programs) {
            Path src = here.resolve("programs").resolve(p.name());
            Path out = Files.createDirectories(tmp.resolve("programs").resolve(p.name()));
            List<String> args = new ArrayList<>(List.of("-g", "-nowarn", "-proc:none", "-d", out.toString()));
            p.files().forEach(f -> args.add(src.resolve(f).toString()));
            int status = javac.run(null, null, null, args.toArray(new String[0]));
            if (status != 0) {
                fail(p.name() + ": does not compile (javac exit " + status + ")");
                continue;
            }
            if (p.patched() != null) {
                Path f = out.resolve(p.patched() + ".class");
                ClassReader r = new ClassReader(Files.readAllBytes(f));
                ClassWriter w = new ClassWriter(0);
                r.accept(p.patch().make(w), 0);
                Files.write(f, w.toByteArray());
            }
            judge(p.name(), "javac", List.of(out), p.entries(), Set.of());
        }
    }

    // ---- 3. hand-made class files ----

    private static final String SUR = "review/Sur\uD800";
    private static final String SUR_EXN = "review/SurExn\uD800";
    private static final String CTL = "review/Ctl\u0085";

    private static void surrogates() throws Exception {
        Map<String, byte[]> classes = new LinkedHashMap<>();
        // review/Sur<lone surrogate>: a field x, a constructor, an instance method that reads x, a static int method
        ClassWriter cw = begin(SUR, "java/lang/Object", 0);
        cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
        constructor(cw, "java/lang/Object");
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "get", "()I", null, null);
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        mv.visitFieldInsn(Opcodes.GETFIELD, SUR, "x", "I");
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "s", "()I", null, null);
        mv.visitCode();
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        classes.put(SUR, cw.toByteArray());
        // review/SurExn<lone surrogate> extends RuntimeException with a trivial constructor
        cw = begin(SUR_EXN, "java/lang/RuntimeException", 0);
        constructor(cw, "java/lang/RuntimeException");
        cw.visitEnd();
        classes.put(SUR_EXN, cw.toByteArray());
        // review/Ctl<U+0085>: an object class (2.2 allows the character): a field, a constructor, an instance method, a static String method
        cw = begin(CTL, "java/lang/Object", 0);
        cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
        constructor(cw, "java/lang/Object");
        mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "get", "()I", null, null);
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        mv.visitFieldInsn(Opcodes.GETFIELD, CTL, "x", "I");
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "s", "()Ljava/lang/String;", null, null);
        mv.visitCode();
        mv.visitInsn(Opcodes.ACONST_NULL);
        mv.visitInsn(Opcodes.ARETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        classes.put(CTL, cw.toByteArray());
        // review/Holder: a field of the surrogate class's type
        cw = begin("review/Holder", "java/lang/Object", 0);
        cw.visitField(Opcodes.ACC_PUBLIC, "f", "L" + SUR + ";", null, null).visitEnd();
        constructor(cw, "java/lang/Object");
        cw.visitEnd();
        classes.put("review/Holder", cw.toByteArray());
        // review/Surrogates: the uses
        cw = begin("review/Surrogates", "java/lang/Object", 0);
        mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "param", "(L" + SUR + ";)I", null, null); // UNSUPPORTED_TYPE of the parameter
        mv.visitCode();
        mv.visitInsn(Opcodes.ICONST_0);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "callS", "()I", null, null); // UNSUPPORTED_INSN:invokestatic (the callee's id does not fit 2.2)
        mv.visitCode();
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, SUR, "s", "()I", false);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "callParam", "()I", null, null); // UNSUPPORTED_INSN:invokestatic (the descriptor holds the surrogate)
        mv.visitCode();
        mv.visitInsn(Opcodes.ACONST_NULL);
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "review/Surrogates", "param", "(L" + SUR + ";)I", false);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "mk", "()V", null, null); // UNSUPPORTED_INSN:new, UNSUPPORTED_INSN:invokespecial
        mv.visitCode();
        mv.visitTypeInsn(Opcodes.NEW, SUR);
        mv.visitInsn(Opcodes.DUP);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, SUR, "<init>", "()V", false);
        mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "field", "(Lreview/Holder;)I", null, null); // UNSUPPORTED_TYPE of the field's descriptor
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        mv.visitFieldInsn(Opcodes.GETFIELD, "review/Holder", "f", "L" + SUR + ";");
        mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.ICONST_0);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "thr", "()V", null, null); // UNSUPPORTED_INSN:new (not analysed), the athrow row
        mv.visitCode();
        mv.visitTypeInsn(Opcodes.NEW, SUR_EXN);
        mv.visitInsn(Opcodes.DUP);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, SUR_EXN, "<init>", "()V", false);
        mv.visitInsn(Opcodes.ATHROW);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "ctl", "()V", null, null); // UNKNOWN_EXTERNAL with U+FFFD for the control character
        mv.visitCode();
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, CTL, "s", "()Ljava/lang/String;", false);
        mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        classes.put("review/Surrogates", cw.toByteArray());
        // A lone surrogate cannot be a file name on this file system: the lifter and the JVM read these classes from memory, by binary name.
        Map<String, byte[]> byBinaryName = new LinkedHashMap<>();
        classes.forEach((k, v) -> byBinaryName.put(World.binary(k), v));
        // An id with a lone surrogate is no entry (2.2): the classes that hold one are reached through the callers in review/Surrogates.
        List<String> entries = List.of("review.Surrogates#callS()I", "review.Surrogates#callParam()I", "review.Surrogates#mk()V",
                "review.Surrogates#field(Lreview/Holder;)I", "review.Surrogates#thr()V", "review.Surrogates#ctl()V", World.binary(CTL) + "#get()I");
        Ir.Document doc = judge("Surrogates", "assembler", ClassPath.ofClasses(byBinaryName), () -> new ClassLoader(ClassLoader.getPlatformClassLoader()) {
            @Override
            protected Class<?> findClass(String n) throws ClassNotFoundException {
                byte[] b = byBinaryName.get(n);
                if (b == null) {
                    throw new ClassNotFoundException(n);
                }
                return defineClass(n, b, 0, b.length);
            }
        }, entries, Set.of("review.Surrogates#thr()V", "review.Surrogates#mk()V"));
        if (doc == null) {
            return;
        }
        // The details: none holds a surrogate or a control character, and the ones that copy a name hold U+FFFD where it was.
        int replaced = 0;
        boolean clean = true;
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Refused r) {
                for (Ir.Reason reason : r.reasons()) {
                    String detail = reason.detail().orElse("");
                    for (int i = 0; i < detail.length(); i++) {
                        char c = detail.charAt(i);
                        clean &= !Character.isSurrogate(c) && !Character.isISOControl(c);
                        replaced += c == '�' ? 1 : 0;
                    }
                }
            }
        }
        if (clean) {
            ok("Surrogates: no detail holds a surrogate or a control character (section 7, V-RSN-1)");
        } else {
            fail("Surrogates: a detail holds a surrogate or a control character");
        }
        if (replaced >= 2) {
            ok("Surrogates: " + replaced + " details carry U+FFFD where the class file had a lone surrogate or a control character");
        } else {
            fail("Surrogates: only " + replaced + " details carry U+FFFD");
        }
        boolean ctlRecord = doc.classes().stream().anyMatch(c -> c.name().equals(World.binary(CTL)));
        boolean surRecord = doc.classes().stream().anyMatch(c -> c.name().startsWith("review.Sur"));
        if (ctlRecord && !surRecord) {
            ok("Surrogates: the class with the control character has a record (2.2 allows it), the one with the surrogate has none (2.6)");
        } else {
            fail("Surrogates: records: control character " + ctlRecord + ", surrogate " + surRecord);
        }
    }

    private static ClassWriter begin(String name, String superName, int extra) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER | extra, name, null, superName, null);
        return cw;
    }

    private static void constructor(ClassWriter cw, String superName) {
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, superName, "<init>", "()V", false);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
    }

    /** {@code p.A} for {@code p/A}: the one thing of the product's World this tool needs. */
    private static final class World {
        static String binary(String internal) {
            return internal.replace('/', '.');
        }
    }

    // ---- 5. hand-made class sets of round 2 ----

    /** A class set built with ASM, by internal name; every class {@code V17}, which admits an {@code InterfaceMethodref} at an {@code invokespecial}. */
    private static final class Set5 {
        final Map<String, byte[]> classes = new LinkedHashMap<>();

        ClassWriter begin(String name, String superName, int access, String... interfaces) {
            return begin(name, superName, access, Opcodes.V17, true, interfaces);
        }

        /** The same with the class file {@code version}, and with {@code frames} false the StackMapTable as the caller writes it ({@code visitFrame}). */
        ClassWriter begin(String name, String superName, int access, int version, boolean frames, String... interfaces) {
            ClassWriter cw = new ClassWriter(frames ? ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS : ClassWriter.COMPUTE_MAXS);
            cw.visit(version, (access & Opcodes.ACC_INTERFACE) != 0 ? access : access | Opcodes.ACC_SUPER, name, null, superName,
                    interfaces.length == 0 ? null : interfaces);
            return cw;
        }

        /** {@code new c; pop; iconst_1; ireturn}: a {@code new} whose object is dropped, so that no constructor is a callee of the run. */
        void newPop(MethodVisitor mv, String c) {
            mv.visitTypeInsn(Opcodes.NEW, c);
            mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
        }

        /** {@code new review/Foo; dup; invokespecial review/Foo.<init>()V}. */
        void newFoo(MethodVisitor mv) {
            mv.visitTypeInsn(Opcodes.NEW, "review/Foo");
            mv.visitInsn(Opcodes.DUP);
            mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "review/Foo", "<init>", "()V", false);
        }

        /** A constructor {@code <init>desc} that pushes {@code this} (and the {@code String} parameter for {@code (Ljava/lang/String;)V}) and calls the superclass's; {@code itf} is the flag of that call. */
        void constructor(ClassWriter cw, String superName, String desc, int access, boolean itf) {
            MethodVisitor mv = cw.visitMethod(access, "<init>", desc, null, null);
            mv.visitCode();
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            if (!desc.equals("()V")) {
                mv.visitVarInsn(Opcodes.ALOAD, 1);
            }
            mv.visitMethodInsn(Opcodes.INVOKESPECIAL, superName, "<init>", desc, itf);
            mv.visitInsn(Opcodes.RETURN);
            mv.visitMaxs(0, 0);
            mv.visitEnd();
        }

        MethodVisitor method(ClassWriter cw, String name, String desc) {
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, name, desc, null, null);
            mv.visitCode();
            return mv;
        }

        void end(MethodVisitor mv) {
            mv.visitMaxs(0, 0);
            mv.visitEnd();
        }

        void put(String name, ClassWriter cw) {
            cw.visitEnd();
            classes.put(name, cw.toByteArray());
        }

        /** {@code new c; dup; invokespecial c.<init>desc (itf); athrow}, or {@code … pop; iconst_1; ireturn} when {@code ret} is {@code I}, or {@code … pop; return} for {@code V} without a throw. */
        void construct(MethodVisitor mv, String c, String desc, boolean itf, String then) {
            mv.visitTypeInsn(Opcodes.NEW, c);
            mv.visitInsn(Opcodes.DUP);
            if (desc.equals("(Ljava/lang/String;)V")) {
                mv.visitLdcInsn("m");
            }
            mv.visitMethodInsn(Opcodes.INVOKESPECIAL, c, "<init>", desc, itf);
            switch (then) {
                case "athrow" -> mv.visitInsn(Opcodes.ATHROW);
                case "return" -> {
                    mv.visitInsn(Opcodes.POP);
                    mv.visitInsn(Opcodes.RETURN);
                }
                default -> {
                    mv.visitInsn(Opcodes.POP);
                    mv.visitInsn(Opcodes.ICONST_1);
                    mv.visitInsn(Opcodes.IRETURN);
                }
            }
        }
    }

    private static void handMade() throws Exception {
        itf();
        ifaceCast();
        members();
        load();
        loadDup();
        loadVerify();
        frames();
        load4();
        load4Dup();
        nullField();
        nullFieldDup();
        nullField5();
        nullDup5();
        nullCirc5();
        dupNames5();
    }

    /**
     * Finding 9 (round 2). An {@code invokespecial} of an {@code <init>} whose constant is an {@code InterfaceMethodref} ({@code MethodInsnNode.itf}):
     * the verifier accepts it from class file version 52 on (JVMS 4.9.1), and resolution throws {@code IncompatibleClassChangeError} because the
     * class is not an interface (JVMS 5.4.3.4). L19 (a) and L33 make the flag part of the link of an object class's constructor, and the lifter
     * applies it to the {@code call} kind ({@code objCall}), but not to a modeled exception class's constructor (L35: {@code predef}, {@code analysed}),
     * nor inside a trivial constructor ({@code chain}: {@code F}'s own constructor carries the flag), nor to {@code Object.<init>} on {@code this}
     * (L33's no-op: {@code P}'s constructor carries it, and {@code objNoop} runs it). The JVM ends each with the error; the lifter writes
     * {@code throw} and {@code assign … call}. {@code control} is the same shape as {@code analysed} without the flag.
     */
    private static void itf() throws Exception {
        Set5 s = new Set5();
        ClassWriter cw = s.begin("review/E", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        s.constructor(cw, "java/lang/RuntimeException", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/E", cw);
        cw = s.begin("review/F", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        s.constructor(cw, "java/lang/RuntimeException", "()V", Opcodes.ACC_PUBLIC, true);
        s.put("review/F", cw);
        cw = s.begin("review/P", "java/lang/Object", Opcodes.ACC_PUBLIC);
        s.constructor(cw, "java/lang/Object", "()V", Opcodes.ACC_PUBLIC, true);
        s.put("review/P", cw);
        cw = s.begin("review/O", "java/lang/Object", Opcodes.ACC_PUBLIC);
        s.constructor(cw, "java/lang/Object", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/O", cw);
        cw = s.begin("review/Itf", "java/lang/Object", Opcodes.ACC_PUBLIC);
        MethodVisitor mv = s.method(cw, "predef", "()V");
        s.construct(mv, "java/lang/RuntimeException", "()V", true, "athrow");
        s.end(mv);
        mv = s.method(cw, "analysed", "()V");
        s.construct(mv, "review/E", "()V", true, "athrow");
        s.end(mv);
        mv = s.method(cw, "control", "()V");
        s.construct(mv, "review/E", "()V", false, "athrow");
        s.end(mv);
        mv = s.method(cw, "chain", "()V");
        s.construct(mv, "review/F", "()V", false, "athrow");
        s.end(mv);
        mv = s.method(cw, "objNoop", "()I");
        s.construct(mv, "review/P", "()V", false, "ireturn");
        s.end(mv);
        mv = s.method(cw, "objCall", "()I");
        s.construct(mv, "review/O", "()V", true, "ireturn");
        s.end(mv);
        s.put("review/Itf", cw);
        judgeSet("Itf", s, List.of("review.Itf#predef()V", "review.Itf#analysed()V", "review.Itf#control()V", "review.Itf#chain()V",
                "review.Itf#objNoop()I", "review.Itf#objCall()I"));
    }

    /**
     * Finding 10 (round 2). L36 decides that a {@code checkcast} cannot throw from the analysis' type of the operand; when that type is an
     * interface, the verifier did not check it (JVMS 4.10.1.2, assumption A12: an interface is {@code Object} to the verifier), so the object
     * can be of any class, and the JVM throws {@code ClassCastException} for a {@code T} other than {@code Object}. {@code viaField} stores a
     * {@code Foo} (which implements nothing) into a field of type {@code I} (the verifier accepts it), loads it and casts it to {@code J}, a
     * superinterface of {@code I}; {@code castSame} casts it to {@code I} itself; {@code viaParam} casts a parameter of type {@code I} to
     * {@code J} and {@code drive} passes it a {@code Foo}. The lifter writes no statement and the methods return 1; the JVM throws. The
     * controls: {@code toObject} casts to {@code Object} (nothing can fail); {@code viaClass} casts a value whose analysis type is the class
     * {@code Impl} to {@code J}, which {@code Impl} implements through {@code I} (the verifier checks classes, so the object is an {@code Impl}).
     */
    private static void ifaceCast() throws Exception {
        Set5 s = new Set5();
        s.put("review/J", s.begin("review/J", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT));
        s.put("review/I", s.begin("review/I", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT, "review/J"));
        ClassWriter cw = s.begin("review/Foo", "java/lang/Object", Opcodes.ACC_PUBLIC);
        s.constructor(cw, "java/lang/Object", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/Foo", cw);
        cw = s.begin("review/Impl", "java/lang/Object", Opcodes.ACC_PUBLIC, "review/I");
        s.constructor(cw, "java/lang/Object", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/Impl", cw);
        cw = s.begin("review/Holder", "java/lang/Object", Opcodes.ACC_PUBLIC);
        cw.visitField(Opcodes.ACC_PUBLIC, "f", "Lreview/I;", null, null).visitEnd();
        s.constructor(cw, "java/lang/Object", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/Holder", cw);
        cw = s.begin("review/IfaceCast", "java/lang/Object", Opcodes.ACC_PUBLIC);
        for (String[] c : new String[][] {{"viaField", "review/J"}, {"castSame", "review/I"}, {"toObject", "java/lang/Object"}}) {
            MethodVisitor mv = s.method(cw, c[0], "()I");
            mv.visitTypeInsn(Opcodes.NEW, "review/Holder");
            mv.visitInsn(Opcodes.DUP);
            mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "review/Holder", "<init>", "()V", false);
            mv.visitVarInsn(Opcodes.ASTORE, 0);
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitTypeInsn(Opcodes.NEW, "review/Foo");
            mv.visitInsn(Opcodes.DUP);
            mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "review/Foo", "<init>", "()V", false);
            mv.visitFieldInsn(Opcodes.PUTFIELD, "review/Holder", "f", "Lreview/I;");
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitFieldInsn(Opcodes.GETFIELD, "review/Holder", "f", "Lreview/I;");
            mv.visitTypeInsn(Opcodes.CHECKCAST, c[1]);
            mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
            s.end(mv);
        }
        MethodVisitor mv = s.method(cw, "viaParam", "(Lreview/I;)I");
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        mv.visitTypeInsn(Opcodes.CHECKCAST, "review/J");
        mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        s.end(mv);
        mv = s.method(cw, "drive", "()I");
        mv.visitTypeInsn(Opcodes.NEW, "review/Foo");
        mv.visitInsn(Opcodes.DUP);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "review/Foo", "<init>", "()V", false);
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "review/IfaceCast", "viaParam", "(Lreview/I;)I", false);
        mv.visitInsn(Opcodes.IRETURN);
        s.end(mv);
        mv = s.method(cw, "viaClass", "()I");
        mv.visitTypeInsn(Opcodes.NEW, "review/Impl");
        mv.visitInsn(Opcodes.DUP);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "review/Impl", "<init>", "()V", false);
        mv.visitTypeInsn(Opcodes.CHECKCAST, "review/J");
        mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        s.end(mv);
        s.put("review/IfaceCast", cw);
        judgeSet("IfaceCast", s, List.of("review.IfaceCast#viaField()I", "review.IfaceCast#castSame()I", "review.IfaceCast#toObject()I",
                "review.IfaceCast#viaParam(Lreview/I;)I", "review.IfaceCast#drive()I", "review.IfaceCast#viaClass()I"));
    }

    /**
     * Pins of round 2 around the amended L35 (no finding). An exception class's own members as entries: its two constructors and an
     * instance method are {@code UNSUPPORTED_TYPE} of the class ({@code this} of a throwable class is no IR type), its static method
     * {@code s} throws it (a private constructor linked from the class itself). {@code StaticFill} declares a static
     * {@code fillInStackTrace()Ljava/lang/Throwable;}: not modeled (the sound direction; the JVM throws the class, the static does not
     * override). {@code CovOnly} declares {@code fillInStackTrace()Lreview/CovOnly;} with no bridge: another descriptor, so the class is
     * modeled, and the JVM runs {@code Throwable}'s. {@code q.Prot} has a protected constructor: modeled from its package ({@code q.Same}),
     * {@code UNKNOWN_EXTERNAL} and {@code UNSUPPORTED_INSN:athrow} from {@code review} (the JVM throws {@code IllegalAccessError}).
     * {@code dropped}: a constructor the class does not declare, whose entry is dropped by {@code pop}: {@code UNKNOWN_EXTERNAL} alone, and
     * no failure of the translator in the shape that the structurer is asked about.
     */
    private static void members() throws Exception {
        Set5 s = new Set5();
        ClassWriter cw = s.begin("review/M", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        s.constructor(cw, "java/lang/RuntimeException", "()V", Opcodes.ACC_PRIVATE, false);
        s.constructor(cw, "java/lang/RuntimeException", "(Ljava/lang/String;)V", Opcodes.ACC_PUBLIC, false);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "get", "()I", null, null);
        mv.visitCode();
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        s.end(mv);
        mv = s.method(cw, "s", "()V");
        s.construct(mv, "review/M", "()V", false, "athrow");
        s.end(mv);
        s.put("review/M", cw);
        cw = s.begin("review/StaticFill", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        s.constructor(cw, "java/lang/RuntimeException", "()V", Opcodes.ACC_PUBLIC, false);
        mv = s.method(cw, "fillInStackTrace", "()Ljava/lang/Throwable;");
        mv.visitInsn(Opcodes.ACONST_NULL);
        mv.visitInsn(Opcodes.ARETURN);
        s.end(mv);
        s.put("review/StaticFill", cw);
        cw = s.begin("review/CovOnly", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        s.constructor(cw, "java/lang/RuntimeException", "()V", Opcodes.ACC_PUBLIC, false);
        mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "fillInStackTrace", "()Lreview/CovOnly;", null, null);
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        mv.visitInsn(Opcodes.ARETURN);
        s.end(mv);
        s.put("review/CovOnly", cw);
        cw = s.begin("q/Prot", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        s.constructor(cw, "java/lang/RuntimeException", "()V", Opcodes.ACC_PROTECTED, false);
        s.put("q/Prot", cw);
        cw = s.begin("q/Same", "java/lang/Object", Opcodes.ACC_PUBLIC);
        mv = s.method(cw, "same", "()V");
        s.construct(mv, "q/Prot", "()V", false, "athrow");
        s.end(mv);
        s.put("q/Same", cw);
        cw = s.begin("review/NoStr2", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC);
        s.constructor(cw, "java/lang/RuntimeException", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/NoStr2", cw);
        cw = s.begin("review/Members", "java/lang/Object", Opcodes.ACC_PUBLIC);
        mv = s.method(cw, "staticFill", "()V");
        s.construct(mv, "review/StaticFill", "()V", false, "athrow");
        s.end(mv);
        mv = s.method(cw, "covOnly", "()V");
        s.construct(mv, "review/CovOnly", "()V", false, "athrow");
        s.end(mv);
        mv = s.method(cw, "prot", "()V");
        s.construct(mv, "q/Prot", "()V", false, "athrow");
        s.end(mv);
        mv = s.method(cw, "dropped", "()V");
        s.construct(mv, "review/NoStr2", "(Ljava/lang/String;)V", false, "return");
        s.end(mv);
        s.put("review/Members", cw);
        judgeSet("Members", s, List.of("review.M#<init>()V", "review.M#<init>(Ljava/lang/String;)V", "review.M#get()I", "review.M#s()V",
                "review.Members#staticFill()V", "review.Members#covOnly()V", "review.Members#prot()V", "review.Members#dropped()V", "q.Same#same()V"));
    }

    /**
     * Finding 11 (round 3). A {@code new C} is lifted ({@code assign(t, new C)}, L31; or an exception entry, L35) when the class files say
     * that {@code C} is an accessible, concrete object class or a modeled exception class, but the JVM resolves {@code C} at the {@code new}
     * (JVMS 6.5 {@code new}, 5.4.3.1), which loads it (5.3.5) and its superclass and superinterfaces, and a class the lifter reads with ASM can be
     * one the JVM rejects there: a superinterface that is a class ({@code ImplClass}: {@code IncompatibleClassChangeError}), an interface as
     * superclass ({@code ExtIface}), a final superclass ({@code ExtFinal}), a superinterface the class cannot access ({@code ImplHidden}:
     * {@code IllegalAccessError}), a superinterface whose own superclass is not {@code Object} ({@code ImplBadI}: {@code ClassFormatError}),
     * circular superinterfaces ({@code ImplCycle}: {@code ClassCircularityError}), the same interface twice ({@code ImplDup}:
     * {@code ClassFormatError}), a class file version the pinned JVM does not run ({@code Future}, 66.0, and {@code Preview}, 65.65535:
     * {@code UnsupportedClassVersionError}). The caller's class verifies (a {@code new} and a {@code pop} make the verifier load nothing),
     * and no constructor of {@code C} is a callee of the run (the object is dropped; for an exception class the constructor is never one,
     * 7.1), so nothing links {@code C} in the scratch loader of L12, and the lifted method returns 1 where the JVM throws the error (R2).
     * The same for a modeled exception class ({@code ExnImplClass}, {@code ExnFuture}, {@code ExnDup}), with the object dropped before or
     * after its constructor. Controls: {@code popGood} (a class that implements an interface: lifted, returns 1), {@code popBadFlags}
     * ({@code ACC_FINAL | ACC_ABSTRACT}: refused as abstract, the JVM says {@code ClassFormatError}) and {@code popC1} (a superclass cycle:
     * the lifter's chain walk refuses it). A {@code new C; dup; invokespecial C.<init>} of an object class brings {@code C.<init>} into the run
     * and L12's link of its class fails the tool, which line "The verifier comes first" allows; those shapes are not entries here.
     */
    private static void load() throws Exception {
        Set5 s = new Set5();
        ClassWriter cw = s.begin("review/K", "java/lang/Object", Opcodes.ACC_PUBLIC);
        s.constructor(cw, "java/lang/Object", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/K", cw);
        s.put("review/I", s.begin("review/I", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT));
        cw = s.begin("review/FinalBase", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL);
        s.constructor(cw, "java/lang/Object", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/FinalBase", cw);
        s.put("q/Hidden", s.begin("q/Hidden", "java/lang/Object", Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT));
        s.put("review/BadI", s.begin("review/BadI", "review/K", Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT));
        s.put("review/I1", s.begin("review/I1", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT, "review/I2"));
        s.put("review/I2", s.begin("review/I2", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT, "review/I1"));
        cw = s.begin("review/C1", "review/C2", Opcodes.ACC_PUBLIC);
        s.constructor(cw, "review/C2", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/C1", cw);
        cw = s.begin("review/C2", "review/C1", Opcodes.ACC_PUBLIC);
        s.constructor(cw, "review/C1", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/C2", cw);
        for (String[] c : new String[][] {{"review/ImplClass", "java/lang/Object", "review/K"}, {"review/ExtFinal", "review/FinalBase"},
                {"review/ExtIface", "review/I"}, {"review/ImplHidden", "java/lang/Object", "q/Hidden"}, {"review/ImplBadI", "java/lang/Object", "review/BadI"},
                {"review/ImplCycle", "java/lang/Object", "review/I1"}, {"review/ImplDup", "java/lang/Object", "review/I", "review/I"},
                {"review/Good", "java/lang/Object", "review/I"}, {"review/ExnImplClass", "java/lang/RuntimeException", "review/K"},
                {"review/ExnDup", "java/lang/RuntimeException", "review/I", "review/I"}}) {
            cw = s.begin(c[0], c[1], Opcodes.ACC_PUBLIC, Arrays.copyOfRange(c, 2, c.length));
            s.constructor(cw, c[1], "()V", Opcodes.ACC_PUBLIC, false);
            s.put(c[0], cw);
        }
        cw = s.begin("review/Future", "java/lang/Object", Opcodes.ACC_PUBLIC, Opcodes.V22, true);
        s.constructor(cw, "java/lang/Object", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/Future", cw);
        cw = s.begin("review/Preview", "java/lang/Object", Opcodes.ACC_PUBLIC, Opcodes.V21 | Opcodes.V_PREVIEW, true);
        s.constructor(cw, "java/lang/Object", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/Preview", cw);
        cw = s.begin("review/ExnFuture", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC, Opcodes.V22, true);
        s.constructor(cw, "java/lang/RuntimeException", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/ExnFuture", cw);
        cw = s.begin("review/BadFlags", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL | Opcodes.ACC_ABSTRACT);
        s.constructor(cw, "java/lang/Object", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/BadFlags", cw);
        cw = s.begin("review/Load", "java/lang/Object", Opcodes.ACC_PUBLIC);
        List<String> entries = new ArrayList<>();
        for (String c : List.of("ImplClass", "ExtFinal", "ExtIface", "ImplHidden", "ImplBadI", "ImplCycle", "ImplDup", "Future", "Preview",
                "ExnImplClass", "ExnFuture", "ExnDup", "Good", "BadFlags", "C1")) {
            MethodVisitor mv = s.method(cw, "pop" + c, "()I");
            s.newPop(mv, "review/" + c);
            s.end(mv);
            entries.add("review.Load#pop" + c + "()I");
        }
        for (String c : List.of("ExnImplClass", "ExnFuture", "ExnDup")) {
            MethodVisitor mv = s.method(cw, "call" + c, "()I");
            s.construct(mv, "review/" + c, "()V", false, "ireturn");
            s.end(mv);
            entries.add("review.Load#call" + c + "()I");
        }
        s.put("review/Load", cw);
        judgeSet("Load", s, entries);
    }

    /**
     * Finding 11, the same through a class file that declares a field twice ({@code DupField}: the JVM throws {@code ClassFormatError} at the
     * {@code new}): the lifter writes the record of the class and its own validator stops the tool ("the lifted document is invalid (a bug of
     * the lifter): V-CLS-1"), a failure on a class the JVM runs (R1). Its own set, since the failure is the document's.
     */
    private static void loadDup() throws Exception {
        Set5 s = new Set5();
        ClassWriter cw = s.begin("review/DupField", "java/lang/Object", Opcodes.ACC_PUBLIC);
        cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
        cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
        s.constructor(cw, "java/lang/Object", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/DupField", cw);
        cw = s.begin("review/LoadDup", "java/lang/Object", Opcodes.ACC_PUBLIC);
        MethodVisitor mv = s.method(cw, "popDupField", "()I");
        s.newPop(mv, "review/DupField");
        s.end(mv);
        s.put("review/LoadDup", cw);
        judgeSet("LoadDup", s, List.of("review.LoadDup#popDupField()I"));
    }

    /**
     * Finding 11, the same through a class with a method that does not verify ({@code BadVerify.m()V} returns an {@code int}): the JVM links
     * {@code BadVerify} at the {@code new} and throws {@code VerifyError}; the caller's class verifies, and nothing of the run links
     * {@code BadVerify}. Its own set, in case the tool fails on it.
     */
    private static void loadVerify() throws Exception {
        Set5 s = new Set5();
        ClassWriter cw = s.begin("review/BadVerify", "java/lang/Object", Opcodes.ACC_PUBLIC, Opcodes.V17, false);
        s.constructor(cw, "java/lang/Object", "()V", Opcodes.ACC_PUBLIC, false);
        MethodVisitor mv = s.method(cw, "m", "()V");
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        s.end(mv);
        s.put("review/BadVerify", cw);
        cw = s.begin("review/LoadVerify", "java/lang/Object", Opcodes.ACC_PUBLIC);
        mv = s.method(cw, "popBadVerify", "()I");
        s.newPop(mv, "review/BadVerify");
        s.end(mv);
        s.put("review/LoadVerify", cw);
        judgeSet("LoadVerify", s, List.of("review.LoadVerify#popBadVerify()I"));
    }

    /**
     * Round 3 pins (no finding): L12 at M4 against assumption A12. The verifier takes a value of any class where a frame names an interface
     * (JVMS 4.10.1.2), so a verified class can have a frame that says {@code review/I} for a local ({@code local}), a stack entry
     * ({@code stack}) or a slot that holds only {@code null} ({@code nul}) whose analysis type is the class {@code Foo}, which implements
     * nothing; the frames are written by hand. The lifter's check takes any interface (the code's comment says so; L12's text names "an
     * interface that {@code c} or one of its superclasses implements"), and the methods are lifted and return 1 as the JVM does.
     * {@code castAfter} casts the local to {@code Foo} after such a join (the analysis says {@code Foo}: no statement). {@code make} returns a
     * {@code Foo} through a return type {@code Lreview/I;} that it does not implement (section 1: a return takes any class type).
     */
    private static void frames() throws Exception {
        Set5 s = new Set5();
        s.put("review/J", s.begin("review/J", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT));
        s.put("review/I", s.begin("review/I", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT, "review/J"));
        ClassWriter cw = s.begin("review/Foo", "java/lang/Object", Opcodes.ACC_PUBLIC);
        s.constructor(cw, "java/lang/Object", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/Foo", cw);
        cw = s.begin("review/Frames", "java/lang/Object", Opcodes.ACC_PUBLIC, Opcodes.V17, false);
        for (String[] c : new String[][] {{"local", "pop"}, {"castAfter", "cast"}}) {
            MethodVisitor mv = s.method(cw, c[0], "()I");
            org.objectweb.asm.Label l = new org.objectweb.asm.Label();
            s.newFoo(mv);
            mv.visitVarInsn(Opcodes.ASTORE, 0);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitJumpInsn(Opcodes.IFEQ, l);
            s.newFoo(mv);
            mv.visitVarInsn(Opcodes.ASTORE, 0);
            mv.visitLabel(l);
            mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {"review/I"}, 0, new Object[0]);
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            if (c[1].equals("cast")) {
                mv.visitTypeInsn(Opcodes.CHECKCAST, "review/Foo");
            }
            mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
            s.end(mv);
        }
        MethodVisitor mv = s.method(cw, "stack", "()I");
        org.objectweb.asm.Label l = new org.objectweb.asm.Label();
        s.newFoo(mv);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitJumpInsn(Opcodes.IFNE, l);
        mv.visitInsn(Opcodes.POP);
        s.newFoo(mv);
        mv.visitLabel(l);
        mv.visitFrame(Opcodes.F_FULL, 0, new Object[0], 1, new Object[] {"review/I"});
        mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        s.end(mv);
        mv = s.method(cw, "nul", "()I");
        l = new org.objectweb.asm.Label();
        mv.visitInsn(Opcodes.ACONST_NULL);
        mv.visitVarInsn(Opcodes.ASTORE, 0);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitJumpInsn(Opcodes.IFEQ, l);
        mv.visitInsn(Opcodes.ACONST_NULL);
        mv.visitVarInsn(Opcodes.ASTORE, 0);
        mv.visitLabel(l);
        mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {"review/I"}, 0, new Object[0]);
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        s.end(mv);
        mv = s.method(cw, "make", "()Lreview/I;");
        s.newFoo(mv);
        mv.visitInsn(Opcodes.ARETURN);
        s.end(mv);
        s.put("review/Frames", cw);
        judgeSet("Frames", s, List.of("review.Frames#local()I", "review.Frames#stack()I", "review.Frames#nul()I", "review.Frames#castAfter()I",
                "review.Frames#make()Lreview/I;"));
    }

    /** A class {@code name} with a public {@code ()V} constructor and, when {@code bad}, a static {@code m()V} that does not verify ({@code iconst_1; ireturn}). */
    private static ClassWriter withBadMethod(Set5 s, String name, String superName, int access, boolean bad, String... interfaces) {
        ClassWriter cw = s.begin(name, superName, access, Opcodes.V17, false, interfaces);
        if ((access & Opcodes.ACC_INTERFACE) == 0) {
            s.constructor(cw, superName, "()V", Opcodes.ACC_PUBLIC, false);
        }
        if (bad) {
            MethodVisitor mv = s.method(cw, "m", "()V");
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
            s.end(mv);
        }
        return cw;
    }

    /**
     * Round 4: the fix of finding 11 (L31 and L35 amended: the class of an accepted {@code new} must load and link in L12's scratch loader;
     * {@code JvmVerifier.loadable}, {@code Refusal.newClasses}) on shapes that round 3 did not have. Linking a class links its superclass and its
     * superinterfaces first (JVMS 5.4, HotSpot's {@code link_class}), so a {@code VerifyError} of a modeled exception class's superclass
     * ({@code ExnSub} of {@code ExnBase}), of an object class's superclass ({@code ObjSub} of {@code ObjBase}) or of a superinterface's default
     * method ({@code ImplDef} of {@code IDef}) is the JVM's at the {@code new}. A {@code throw} of a modeled exception class makes the caller's
     * verifier load the class but not link it (JVMS 4.10.1.2 asks only assignability to {@code Throwable}), so {@code throwExnVerify} and
     * {@code throwExnSub} verify and end on the JVM with the {@code VerifyError} of the {@code new}: round 3's "an {@code athrow} makes the
     * caller's verifier load the class" holds for errors of loading, not of linking. A method declared twice ({@code DupMethod}:
     * {@code ClassFormatError}) is {@link #load4Dup}'s since M5-T1-f2 (CF2 stops the run). The same class refused at two {@code new}s in two methods ({@code Twice}, a load error; {@code TwiceV}, a link
     * error: the scratch loader's state after the first failure does not let the second through). A {@code new} in a callee ({@code inner}, of
     * {@code outer}): the callee is refused, and the caller with it. Controls: {@code popGood4} and {@code makeGood4} (a class that loads, with
     * and without its constructor called) are lifted and return 1. {@code popGc}: {@code Gc} declares a public static
     * {@code getClass()Ljava/lang/Class;} (no compiler writes it; HotSpot's check of final overrides skips static methods, and the JVM runs
     * the {@code new}). Round 4 pinned it refused ({@code UNSUPPORTED_INSN:new}), the sound direction: {@code loadable}'s {@code findVirtual}
     * of {@code getClass} resolved the static method and failed where the class links. Since M5-T1-f1's step 2a (decision "M5-T1-f1, G5's
     * form by class") the link looks up {@code achates;link}, a name no class file can declare (JVMS 4.2.2), so Link(Gc) is the JVM's
     * answer, linked, and {@code popGc} is lifted as {@code popGood4} is, with {@code Gc} in the class set (2.6, rule 1).
     */
    private static void load4() throws Exception {
        Set5 s = new Set5();
        ClassWriter cw = s.begin("review/K4", "java/lang/Object", Opcodes.ACC_PUBLIC);
        s.constructor(cw, "java/lang/Object", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/K4", cw);
        s.put("review/ExnVerify", withBadMethod(s, "review/ExnVerify", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC, true));
        s.put("review/ExnBase", withBadMethod(s, "review/ExnBase", "java/lang/RuntimeException", Opcodes.ACC_PUBLIC, true));
        s.put("review/ExnSub", withBadMethod(s, "review/ExnSub", "review/ExnBase", Opcodes.ACC_PUBLIC, false));
        s.put("review/ObjBase", withBadMethod(s, "review/ObjBase", "java/lang/Object", Opcodes.ACC_PUBLIC, true));
        s.put("review/ObjSub", withBadMethod(s, "review/ObjSub", "review/ObjBase", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, false));
        cw = s.begin("review/IDef", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT, Opcodes.V17, false);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "d", "()I", null, null);
        mv.visitCode();
        mv.visitInsn(Opcodes.RETURN); // a void return in an int method: VerifyError when IDef links
        s.end(mv);
        s.put("review/IDef", cw);
        s.put("review/ImplDef", withBadMethod(s, "review/ImplDef", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, false, "review/IDef"));
        s.put("review/Twice", withBadMethod(s, "review/Twice", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, false, "review/K4"));
        s.put("review/TwiceV", withBadMethod(s, "review/TwiceV", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, true));
        s.put("review/Inner4", withBadMethod(s, "review/Inner4", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, false, "review/K4"));
        s.put("review/Good4", withBadMethod(s, "review/Good4", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, false));
        cw = withBadMethod(s, "review/Gc", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, false);
        mv = s.method(cw, "getClass", "()Ljava/lang/Class;");
        mv.visitInsn(Opcodes.ACONST_NULL);
        mv.visitInsn(Opcodes.ARETURN);
        s.end(mv);
        s.put("review/Gc", cw);
        cw = s.begin("review/Load4", "java/lang/Object", Opcodes.ACC_PUBLIC);
        List<String> entries = new ArrayList<>();
        for (String c : List.of("ExnVerify", "ExnSub")) {
            mv = s.method(cw, "throw" + c, "()I");
            s.construct(mv, "review/" + c, "()V", false, "athrow");
            s.end(mv);
            entries.add("review.Load4#throw" + c + "()I");
        }
        for (String[] c : new String[][] {{"ExnVerify", "ExnVerify"}, {"ObjSub", "ObjSub"}, {"ImplDef", "ImplDef"},
                {"TwiceA", "Twice"}, {"TwiceB", "Twice"}, {"TwiceVA", "TwiceV"}, {"TwiceVB", "TwiceV"}, {"Good4", "Good4"}, {"Gc", "Gc"}}) {
            mv = s.method(cw, "pop" + c[0], "()I");
            s.newPop(mv, "review/" + c[1]);
            s.end(mv);
            entries.add("review.Load4#pop" + c[0] + "()I");
        }
        mv = s.method(cw, "makeGood4", "()I");
        s.construct(mv, "review/Good4", "()V", false, "ireturn");
        s.end(mv);
        entries.add("review.Load4#makeGood4()I");
        mv = s.method(cw, "inner", "()I");
        s.newPop(mv, "review/Inner4");
        s.end(mv);
        mv = s.method(cw, "outer", "()I");
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "review/Load4", "inner", "()I", false);
        mv.visitInsn(Opcodes.IRETURN);
        s.end(mv);
        entries.add("review.Load4#outer()I");
        s.put("review/Load4", cw);
        judgeSet("Load4", s, entries);
    }

    /**
     * Round 4's {@code DupMethod} (a method {@code m()V} declared twice: the JVM throws {@code ClassFormatError} at the {@code new}), out of
     * {@code Load4} since M5-T1-f2: CF2 makes it a class file the lifter cannot parse, so the run stops (CF3) and {@code Load4}'s other probes
     * keep their document in a set without it. Round 4 pinned {@code popDupMethod} as {@code UNSUPPORTED_INSN:new} at 0.
     */
    private static void load4Dup() throws Exception {
        Set5 s = new Set5();
        ClassWriter cw = withBadMethod(s, "review/DupMethod", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, false);
        for (int i = 0; i < 2; i++) {
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "m", "()V", null, null);
            mv.visitCode();
            mv.visitInsn(Opcodes.RETURN);
            s.end(mv);
        }
        s.put("review/DupMethod", cw);
        cw = s.begin("review/Load4Dup", "java/lang/Object", Opcodes.ACC_PUBLIC);
        MethodVisitor mv = s.method(cw, "popDupMethod", "()I");
        s.newPop(mv, "review/DupMethod");
        s.end(mv);
        s.put("review/Load4Dup", cw);
        judgeSet("Load4Dup", s, List.of("review.Load4Dup#popDupMethod()I"));
    }

    /**
     * Round 4, beyond finding 11 (outside the round's scope, which the person set to the fix of finding 11). A {@code getfield} or
     * {@code putfield} resolves the field, and with it its class, before it looks at the receiver (JVMS 6.5 {@code getfield}: the linking
     * exceptions of 5.4.3.2 come first, then {@code NullPointerException}; HotSpot's interpreter resolves the constant pool entry before the null
     * check). Field resolution loads the class and does not link it. So a {@code getfield} on a {@code null} receiver of a class that the JVM
     * cannot load ends with the error of the load, where L32 writes {@code check.nonnull} and the model throws {@code NullPointerException}:
     * {@code getImplF} and {@code putImplF} ({@code ImplF} implements the class {@code K5}: {@code IncompatibleClassChangeError}),
     * {@code getFutureF} (66.0: {@code UnsupportedClassVersionError}). Round 3's "{@code getfield} and {@code putfield} need a loaded receiver
     * class" missed the {@code null} receiver, which no instance of the class needs. Control: {@code getVerifyF} (a class that loads and does not
     * verify: the JVM throws {@code NullPointerException}, since resolution does not link). Fixed in round 5 (L32 amended): each of the four is
     * {@code UNSUPPORTED_INSN:getfield} or {@code :putfield}, {@code getVerifyF} included (L32 asks the owner to link too, the sound direction).
     */
    private static void nullField() throws Exception {
        Set5 s = new Set5();
        ClassWriter cw = s.begin("review/K5", "java/lang/Object", Opcodes.ACC_PUBLIC);
        s.constructor(cw, "java/lang/Object", "()V", Opcodes.ACC_PUBLIC, false);
        s.put("review/K5", cw);
        cw = withBadMethod(s, "review/ImplF", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, false, "review/K5");
        cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
        s.put("review/ImplF", cw);
        cw = s.begin("review/FutureF", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, Opcodes.V22, true);
        s.constructor(cw, "java/lang/Object", "()V", Opcodes.ACC_PUBLIC, false);
        cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
        s.put("review/FutureF", cw);
        cw = withBadMethod(s, "review/VerifyF", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, true);
        cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
        s.put("review/VerifyF", cw);
        cw = s.begin("review/NullField", "java/lang/Object", Opcodes.ACC_PUBLIC);
        List<String> entries = new ArrayList<>();
        for (String c : List.of("ImplF", "FutureF", "VerifyF")) {
            MethodVisitor mv = s.method(cw, "get" + c, "()I");
            mv.visitInsn(Opcodes.ACONST_NULL);
            mv.visitFieldInsn(Opcodes.GETFIELD, "review/" + c, "x", "I");
            mv.visitInsn(Opcodes.IRETURN);
            s.end(mv);
            entries.add("review.NullField#get" + c + "()I");
        }
        MethodVisitor mv = s.method(cw, "putImplF", "()I");
        mv.visitInsn(Opcodes.ACONST_NULL);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitFieldInsn(Opcodes.PUTFIELD, "review/ImplF", "x", "I");
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        s.end(mv);
        entries.add("review.NullField#putImplF()I");
        s.put("review/NullField", cw);
        judgeSet("NullField", s, entries);
    }

    /**
     * Round 4, beyond finding 11, the same through a class that declares its field twice ({@code DupF}): the JVM throws {@code ClassFormatError}
     * at the {@code getfield} of a {@code null}; the lifter writes the record of {@code DupF} for the field place and its validator stops the
     * tool (V-CLS-1), the "duplicate field is a tool stop" that round 4 removed for a {@code new}. Its own set, since the failure is the document's.
     * Fixed in round 5: {@code UNSUPPORTED_INSN:getfield}, no class record.
     */
    private static void nullFieldDup() throws Exception {
        Set5 s = new Set5();
        ClassWriter cw = withBadMethod(s, "review/DupF", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, false);
        cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
        cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
        s.put("review/DupF", cw);
        cw = s.begin("review/NullFieldDup", "java/lang/Object", Opcodes.ACC_PUBLIC);
        MethodVisitor mv = s.method(cw, "getDupF", "()I");
        mv.visitInsn(Opcodes.ACONST_NULL);
        mv.visitFieldInsn(Opcodes.GETFIELD, "review/DupF", "x", "I");
        mv.visitInsn(Opcodes.IRETURN);
        s.end(mv);
        s.put("review/NullFieldDup", cw);
        judgeSet("NullFieldDup", s, List.of("review.NullFieldDup#getDupF()I"));
    }

    /** {@code aconst_null; getfield owner.name:I; ireturn}, or for {@code put} {@code aconst_null; iconst_1; putfield owner.name:I; iconst_1; ireturn}. */
    private static void nullAccess(MethodVisitor mv, boolean put, String owner, String name) {
        mv.visitInsn(Opcodes.ACONST_NULL);
        if (put) {
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitFieldInsn(Opcodes.PUTFIELD, owner, name, "I");
            mv.visitInsn(Opcodes.ICONST_1);
        } else {
            mv.visitFieldInsn(Opcodes.GETFIELD, owner, name, "I");
        }
        mv.visitInsn(Opcodes.IRETURN);
    }

    /** A public class {@code name} of {@code version} with a public constructor and the public instance fields {@code x:I} given in {@code fields}. */
    private static ClassWriter fieldClass(Set5 s, String name, String superName, int access, int version, List<String> fields, String... interfaces) {
        ClassWriter cw = s.begin(name, superName, access, version, true, interfaces);
        if ((access & Opcodes.ACC_INTERFACE) == 0) {
            s.constructor(cw, superName, "()V", Opcodes.ACC_PUBLIC, false);
        }
        for (String f : fields) {
            cw.visitField(Opcodes.ACC_PUBLIC, f, "I", null, null).visitEnd();
        }
        return cw;
    }

    private static final String CLINIT_KEY = "review.m4t1c.round5.clinit";

    /**
     * Round 5: the fix of finding 12 (L32 amended: the owner of a {@code getfield} or {@code putfield} that the descriptor and access rows
     * accept must load and link in L12's scratch loader; {@code Refusal.instructionClasses}) on shapes that round 4's sets do not have.
     * Field resolution resolves the class named by the instruction (JVMS 5.4.3.2), which loads its superclass and its superinterfaces
     * (5.3.5), before the null check (6.5): {@code putFutureF5} (66.0, a {@code putfield}); an inherited field through an owner that does not
     * load ({@code getSubFut}: {@code SubFut} is 66.0, {@code x} declared in {@code BaseF5}); an owner whose superclass does not load
     * ({@code getSubOfFut}: {@code BaseFut} is 66.0 and declares {@code x}) or whose superinterface does not ({@code getImplFut}); an interface
     * that declares an instance field ({@code getItfInst}: an object class to the lifter, {@code ClassFormatError} to the JVM, JVMS 4.5); a
     * field instruction in a callee ({@code inner5}, through {@code outer5}); one class at a {@code new} and at a {@code getfield}
     * ({@code popTwiceF}, {@code getTwiceF}). Each ends on the JVM with the error of the load. A field instruction on a branch that the run does
     * not take ({@code untaken}: the JVM returns 1) is refused too: L32 asks it of every accepted field instruction, the sound direction.
     * Controls, lifted with the JVM's outcome: {@code getGood5} and {@code putGood5} ({@code NullPointerException}), {@code makeGetGood5} (a
     * {@code new} and its constructor, then the field of the object: 0), {@code getPkg5} (a class that is not public, in the caller's package),
     * {@code getClinit5} (a class whose {@code <clinit>} sets a property and throws: resolution does not initialize, so the JVM throws
     * {@code NullPointerException}; neither the JVM nor the lifter runs the initializer, which {@link #nullField5} checks after the judge).
     */
    private static void nullField5() throws Exception {
        Set5 s = new Set5();
        s.put("review/FutureF5", fieldClass(s, "review/FutureF5", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, Opcodes.V22, List.of("x")));
        s.put("review/BaseF5", fieldClass(s, "review/BaseF5", "java/lang/Object", Opcodes.ACC_PUBLIC, Opcodes.V17, List.of("x")));
        s.put("review/SubFut", fieldClass(s, "review/SubFut", "review/BaseF5", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, Opcodes.V22, List.of()));
        s.put("review/BaseFut", fieldClass(s, "review/BaseFut", "java/lang/Object", Opcodes.ACC_PUBLIC, Opcodes.V22, List.of("x")));
        s.put("review/SubOfFut", fieldClass(s, "review/SubOfFut", "review/BaseFut", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, Opcodes.V17, List.of()));
        s.put("review/IFut5", fieldClass(s, "review/IFut5", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT,
                Opcodes.V22, List.of()));
        s.put("review/ImplFut", fieldClass(s, "review/ImplFut", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, Opcodes.V17, List.of("x"),
                "review/IFut5"));
        s.put("review/ItfInst", fieldClass(s, "review/ItfInst", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT,
                Opcodes.V17, List.of("x")));
        s.put("review/TwiceF", fieldClass(s, "review/TwiceF", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, Opcodes.V22, List.of("x")));
        s.put("review/GoodF5", fieldClass(s, "review/GoodF5", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, Opcodes.V17, List.of("x")));
        s.put("review/PkgF5", fieldClass(s, "review/PkgF5", "java/lang/Object", Opcodes.ACC_FINAL, Opcodes.V17, List.of("x")));
        ClassWriter cw = fieldClass(s, "review/ClinitF5", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, Opcodes.V17, List.of("x"));
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_STATIC, "<clinit>", "()V", null, null);
        mv.visitCode();
        mv.visitLdcInsn(CLINIT_KEY);
        mv.visitLdcInsn("ran");
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/System", "setProperty", "(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;", false);
        mv.visitInsn(Opcodes.POP);
        mv.visitTypeInsn(Opcodes.NEW, "java/lang/IllegalStateException");
        mv.visitInsn(Opcodes.DUP);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/IllegalStateException", "<init>", "()V", false);
        mv.visitInsn(Opcodes.ATHROW);
        s.end(mv);
        s.put("review/ClinitF5", cw);
        // A constructor (CtorF5) and a final instance method (VirtF5.m) that read the field of a null of FutureF5: callees of makeCtor5, callVirt5.
        cw = s.begin("review/CtorF5", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, Opcodes.V17, true);
        mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
        mv.visitInsn(Opcodes.ACONST_NULL);
        mv.visitFieldInsn(Opcodes.GETFIELD, "review/FutureF5", "x", "I");
        mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.RETURN);
        s.end(mv);
        s.put("review/CtorF5", cw);
        cw = fieldClass(s, "review/VirtF5", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, Opcodes.V17, List.of());
        mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "m", "()I", null, null);
        mv.visitCode();
        nullAccess(mv, false, "review/FutureF5", "x");
        s.end(mv);
        s.put("review/VirtF5", cw);

        cw = s.begin("review/NullField5", "java/lang/Object", Opcodes.ACC_PUBLIC);
        List<String> entries = new ArrayList<>();
        Object[][] shapes = {
            {"putFutureF5", true, "FutureF5"}, {"getSubFut", false, "SubFut"}, {"getSubOfFut", false, "SubOfFut"}, {"getImplFut", false, "ImplFut"},
            {"getItfInst", false, "ItfInst"}, {"getTwiceF", false, "TwiceF"}, {"getGood5", false, "GoodF5"}, {"putGood5", true, "GoodF5"},
            {"getPkg5", false, "PkgF5"}, {"getClinit5", false, "ClinitF5"}};
        for (Object[] c : shapes) {
            mv = s.method(cw, (String) c[0], "()I");
            nullAccess(mv, (Boolean) c[1], "review/" + c[2], "x");
            s.end(mv);
            entries.add("review.NullField5#" + c[0] + "()I");
        }
        mv = s.method(cw, "popTwiceF", "()I");
        s.newPop(mv, "review/TwiceF");
        s.end(mv);
        entries.add("review.NullField5#popTwiceF()I");
        mv = s.method(cw, "makeGetGood5", "()I");
        mv.visitTypeInsn(Opcodes.NEW, "review/GoodF5");
        mv.visitInsn(Opcodes.DUP);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "review/GoodF5", "<init>", "()V", false);
        mv.visitFieldInsn(Opcodes.GETFIELD, "review/GoodF5", "x", "I");
        mv.visitInsn(Opcodes.IRETURN);
        s.end(mv);
        entries.add("review.NullField5#makeGetGood5()I");
        mv = s.method(cw, "untaken", "()I");
        org.objectweb.asm.Label skip = new org.objectweb.asm.Label();
        mv.visitInsn(Opcodes.ICONST_0);
        mv.visitJumpInsn(Opcodes.IFEQ, skip);
        nullAccess(mv, false, "review/FutureF5", "x");
        mv.visitLabel(skip);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        s.end(mv);
        entries.add("review.NullField5#untaken()I");
        mv = s.method(cw, "inner5", "()I");
        nullAccess(mv, false, "review/FutureF5", "x");
        s.end(mv);
        mv = s.method(cw, "outer5", "()I");
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "review/NullField5", "inner5", "()I", false);
        mv.visitInsn(Opcodes.IRETURN);
        s.end(mv);
        entries.add("review.NullField5#outer5()I");
        mv = s.method(cw, "makeCtor5", "()I");
        s.construct(mv, "review/CtorF5", "()V", false, "ireturn");
        s.end(mv);
        entries.add("review.NullField5#makeCtor5()I");
        mv = s.method(cw, "callVirt5", "()I");
        mv.visitTypeInsn(Opcodes.NEW, "review/VirtF5");
        mv.visitInsn(Opcodes.DUP);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "review/VirtF5", "<init>", "()V", false);
        mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "review/VirtF5", "m", "()I", false);
        mv.visitInsn(Opcodes.IRETURN);
        s.end(mv);
        entries.add("review.NullField5#callVirt5()I");
        entries.add("review.VirtF5#m()I");
        s.put("review/NullField5", cw);
        System.clearProperty(CLINIT_KEY);
        judgeSet("NullField5", s, entries);
        if (System.getProperty(CLINIT_KEY) == null) {
            ok("NullField5/assembler: ClinitF5's <clinit> ran neither on the JVM's getfield of null nor in the lifter's check");
        } else {
            fail("NullField5/assembler: ClinitF5's <clinit> ran (" + System.getProperty(CLINIT_KEY) + ")");
        }
        System.clearProperty(CLINIT_KEY);
    }

    /**
     * Round 5, a class that declares its field twice behind a {@code putfield} ({@code putDupF5}) and behind the superclass of the owner
     * ({@code getSubOfDup}: {@code SubOfDup} declares {@code y}, its superclass {@code BaseDup} declares {@code x} twice; the JVM throws
     * {@code ClassFormatError} loading the owner). Without the fix the record of the class (rule 1 or 2 of 2.6) stops the tool at the validator;
     * each in its own set, since that failure is the document's.
     */
    private static void nullDup5() throws Exception {
        Set5 s = new Set5();
        s.put("review/DupF5", fieldClass(s, "review/DupF5", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, Opcodes.V17, List.of("x", "x")));
        ClassWriter cw = s.begin("review/NullPutDup", "java/lang/Object", Opcodes.ACC_PUBLIC);
        MethodVisitor mv = s.method(cw, "putDupF5", "()I");
        nullAccess(mv, true, "review/DupF5", "x");
        s.end(mv);
        s.put("review/NullPutDup", cw);
        judgeSet("NullPutDup", s, List.of("review.NullPutDup#putDupF5()I"));

        s = new Set5();
        s.put("review/BaseDup", fieldClass(s, "review/BaseDup", "java/lang/Object", Opcodes.ACC_PUBLIC, Opcodes.V17, List.of("x", "x")));
        s.put("review/SubOfDup", fieldClass(s, "review/SubOfDup", "review/BaseDup", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, Opcodes.V17, List.of("y")));
        cw = s.begin("review/NullSuperDup", "java/lang/Object", Opcodes.ACC_PUBLIC);
        mv = s.method(cw, "getSubOfDup", "()I");
        nullAccess(mv, false, "review/SubOfDup", "y");
        s.end(mv);
        s.put("review/NullSuperDup", cw);
        judgeSet("NullSuperDup", s, List.of("review.NullSuperDup#getSubOfDup()I"));
    }

    /**
     * Round 5, a superclass cycle ({@code CircA} extends {@code CircB}, which extends {@code CircA}; {@code CircB} declares {@code x}): the JVM
     * throws {@code ClassCircularityError} loading either class, at the {@code getfield} of a {@code null} ({@code getCircA}, found through the
     * superclass; {@code getCircB}, declared there) and at the {@code new} ({@code popCircA}); the lifter's walks of the chain (field lookup,
     * the throwable test, the class set) must end. Its own set.
     */
    private static void nullCirc5() throws Exception {
        Set5 s = new Set5();
        s.put("review/CircA", fieldClass(s, "review/CircA", "review/CircB", Opcodes.ACC_PUBLIC, Opcodes.V17, List.of()));
        s.put("review/CircB", fieldClass(s, "review/CircB", "review/CircA", Opcodes.ACC_PUBLIC, Opcodes.V17, List.of("x")));
        ClassWriter cw = s.begin("review/NullCirc", "java/lang/Object", Opcodes.ACC_PUBLIC);
        for (String c : List.of("CircA", "CircB")) {
            MethodVisitor mv = s.method(cw, "get" + c, "()I");
            nullAccess(mv, false, "review/" + c, "x");
            s.end(mv);
        }
        MethodVisitor mv = s.method(cw, "popCircA", "()I");
        s.newPop(mv, "review/CircA");
        s.end(mv);
        s.put("review/NullCirc", cw);
        judgeSet("NullCirc", s, List.of("review.NullCirc#getCircA()I", "review.NullCirc#getCircB()I", "review.NullCirc#popCircA()I"));
    }

    /**
     * Round 5, outside its scope (the fix of finding 12): a class whose record would list one field name twice reaches the class set by a path
     * on which the JVM does not load it, or loads it. {@code TypeDup}: {@code RefOwner} has a field {@code d} of type {@code DupT}, which declares
     * {@code x:I} twice; {@code getTypeDup} reads {@code d} of a {@code null} (the JVM throws {@code NullPointerException} and never loads
     * {@code DupT}); rule 3 of 2.6 puts {@code DupT} in the class set. {@code TwoX}: a class with {@code x:I} and {@code x:J}, which JVMS 4.6
     * allows (no two fields with the same name <em>and</em> descriptor) and HotSpot loads, links and runs ({@code makeTwoX} returns 0); its
     * record would name {@code x} twice, which V-CLS-1 forbids, and a {@code field} place names a field by class and name only (3.1).
     */
    private static void dupNames5() throws Exception {
        Set5 s = new Set5();
        s.put("review/DupT", fieldClass(s, "review/DupT", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, Opcodes.V17, List.of("x", "x")));
        ClassWriter cw = fieldClass(s, "review/RefOwner", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, Opcodes.V17, List.of());
        cw.visitField(Opcodes.ACC_PUBLIC, "d", "Lreview/DupT;", null, null).visitEnd();
        s.put("review/RefOwner", cw);
        cw = s.begin("review/TypeDup", "java/lang/Object", Opcodes.ACC_PUBLIC);
        MethodVisitor mv = s.method(cw, "getTypeDup", "()I");
        mv.visitInsn(Opcodes.ACONST_NULL);
        mv.visitFieldInsn(Opcodes.GETFIELD, "review/RefOwner", "d", "Lreview/DupT;");
        mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        s.end(mv);
        s.put("review/TypeDup", cw);
        judgeSet("TypeDup", s, List.of("review.TypeDup#getTypeDup()I"));

        s = new Set5();
        cw = fieldClass(s, "review/TwoXC", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, Opcodes.V17, List.of("x"));
        cw.visitField(Opcodes.ACC_PUBLIC, "x", "J", null, null).visitEnd();
        s.put("review/TwoXC", cw);
        cw = s.begin("review/TwoX", "java/lang/Object", Opcodes.ACC_PUBLIC);
        mv = s.method(cw, "makeTwoX", "()I");
        mv.visitTypeInsn(Opcodes.NEW, "review/TwoXC");
        mv.visitInsn(Opcodes.DUP);
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "review/TwoXC", "<init>", "()V", false);
        mv.visitFieldInsn(Opcodes.GETFIELD, "review/TwoXC", "x", "I");
        mv.visitInsn(Opcodes.IRETURN);
        s.end(mv);
        s.put("review/TwoX", cw);
        judgeSet("TwoX", s, List.of("review.TwoX#makeTwoX()I"));
    }

    private static Ir.Document judgeSet(String name, Set5 s, List<String> entries) throws Exception {
        Map<String, byte[]> byBinaryName = new LinkedHashMap<>();
        s.classes.forEach((k, v) -> byBinaryName.put(World.binary(k), v));
        return judge(name, "assembler", ClassPath.ofClasses(byBinaryName), () -> new ClassLoader(ClassLoader.getPlatformClassLoader()) {
            @Override
            protected Class<?> findClass(String n) throws ClassNotFoundException {
                byte[] b = byBinaryName.get(n);
                if (b == null) {
                    throw new ClassNotFoundException(n);
                }
                return defineClass(n, b, 0, b.length);
            }
        }, entries, Set.of());
    }

    // ---- 4. plants ----

    private static void plants() throws IOException {
        Path expected = here.resolve("expected/javac/ExnShapes.ir.json");
        if (!Files.exists(expected)) {
            fail("plant: no " + here.relativize(expected));
            return;
        }
        String text = Files.readString(expected);
        String planted = text.replace("\"class\":\"review.E3\"", "\"class\":\"review.E1\"");
        if (planted.equals(text)) {
            fail("plant: the pattern is gone from ExnShapes");
            return;
        }
        Path out = tmp.resolve("javac/ExnShapes.ir.json");
        if (Files.exists(out) && !Arrays.equals(Files.readAllBytes(out), planted.getBytes(StandardCharsets.UTF_8))) {
            ok("plant: ExnShapes with nested()'s throw of E3 changed to E1 is not what the product writes");
        } else {
            fail("plant: ExnShapes with the planted change is what the product writes, or no document was written");
        }
    }

    // ---- the judge ----

    /** The outcome of a run on the JVM: a return, or the class thrown. */
    private record Outcome(boolean threw, String what, Throwable thrown) {}

    /**
     * Lifts {@code entries} from the class files of {@code dirs} in the dialect of M4 with the closure and the structurer, runs the static
     * methods without parameters among the entries on the JVM, and applies R1 to R4. Returns the document, or null.
     */
    private static Ir.Document judge(String name, String compiler, List<Path> dirs, List<String> entries, Set<String> jvmSkip) throws Exception {
        List<URL> urls = new ArrayList<>();
        for (Path d : dirs) {
            urls.add(d.toUri().toURL());
        }
        return judge(name, compiler, ClassPath.of(dirs), () -> new URLClassLoader(urls.toArray(new URL[0]), ClassLoader.getPlatformClassLoader()),
                entries, jvmSkip);
    }

    private static Ir.Document judge(String name, String compiler, ClassPath classPath, Supplier<ClassLoader> loaders, List<String> entries,
            Set<String> jvmSkip) throws Exception {
        String tag = name + "/" + compiler;
        judging = name;
        Map<String, Outcome> outcomes = new LinkedHashMap<>();
        for (String id : entries) {
            if (jvmSkip.contains(id)) {
                continue;
            }
            Outcome o = run(loaders, id);
            if (o != null) {
                outcomes.put(id, o);
            }
        }
        Ir.Document doc;
        try {
            doc = Lifter.liftDocument(classPath, entries, Ir.Compiler.valueOf(compiler), true, Structurer::structure, Lifter.Dialect.M4);
        } catch (LiftFailure e) {
            if (STOPS.containsKey(name)) {
                stop(tag, name, compiler, e, loaders);
                return null;
            }
            if (!outcomes.isEmpty()) {
                finding(tag + ": the tool fails on a class that the JVM loads, links and runs (R1): " + e.getMessage());
            } else {
                fail(tag + ": LiftFailure: " + e.getMessage());
            }
            return null;
        } catch (Exception e) {
            fail(tag + ": " + e);
            return null;
        }
        if (STOPS.containsKey(name)) {
            fail(tag + ": the run writes a document where CF2 stops it (" + STOPS.get(name).className() + " declares a member twice: CF3)");
            return doc;
        }
        byte[] bytes = IrWriter.write(doc);
        Files.createDirectories(tmp.resolve(compiler));
        Files.write(tmp.resolve(compiler).resolve(name + ".ir.json"), bytes);
        int lifted = 0;
        int refused = 0;
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Lifted l) {
                lifted++;
                Outcome o = outcomes.get(l.id());
                if (o == null) {
                    continue;
                }
                if (o.threw() && o.thrown() instanceof Error) {
                    finding(tag + ": " + l.id() + " is lifted and the JVM ends it with " + o.what() + " (R2: no model throws an Error)");
                    continue;
                }
                Set<String> throwsOnly = throwsOnly(l.code());
                if (throwsOnly != null) {
                    if (o.threw() && throwsOnly.contains(o.what())) {
                        ok(tag + ": " + l.id() + " throws " + o.what() + " on the JVM and in the IR (R3)");
                    } else {
                        finding(tag + ": " + l.id() + " is `throw` of " + throwsOnly + " in the IR and the JVM ends it with " + o.what() + " (R3)");
                    }
                } else if (!o.threw()) {
                    ok(tag + ": " + l.id() + " returns on the JVM (" + o.what() + ") and the IR has a body that returns (R2)");
                } else {
                    r5(tag, l.id(), l.id(), doc, o);
                }
            } else {
                refused++;
            }
        }
        for (Map.Entry<String, String> d : DRIVERS.entrySet()) {
            Outcome o = outcomes.get(d.getKey());
            Optional<Ir.Method> driven = doc.methods().stream().filter(m -> m.id().equals(d.getValue())).findFirst();
            if (o == null || driven.isEmpty() || !(driven.get() instanceof Ir.Lifted)) {
                continue;
            }
            if (o.threw()) {
                r5(tag, d.getKey(), d.getValue(), doc, o);
            } else {
                ok(tag + ": " + d.getKey() + " returns on the JVM (" + o.what() + ") through " + d.getValue() + " (R5)");
            }
        }
        ok(tag + ": " + lifted + " lifted, " + refused + " refused, " + doc.classes().size() + " class records, document valid");
        Path expected = here.resolve("expected").resolve(compiler).resolve(name + ".ir.json");
        boolean unpinned = FINDINGS.contains(name) || OPEN.contains(name);
        if (write && !unpinned) {
            Files.createDirectories(expected.getParent());
            Files.write(expected, bytes);
            System.out.println("note wrote " + here.relativize(expected));
        } else if (!Files.exists(expected)) {
            if (unpinned) {
                System.out.println("note " + tag + ": no " + here.relativize(expected) + " (a finding" + (OPEN.contains(name) ? ", open outside this round's scope" : " of this round") + ": pinned when it is fixed)");
            } else {
                fail(tag + ": no " + here.relativize(expected));
            }
        } else if (Arrays.equals(bytes, Files.readAllBytes(expected))) {
            ok(tag + ": the document is " + here.relativize(expected) + " byte for byte (R4)");
        } else {
            fail(tag + ": the document differs from " + here.relativize(expected) + ":");
            diff(Files.readString(expected), new String(bytes, StandardCharsets.UTF_8));
        }
        return doc;
    }

    /**
     * A set of {@link #STOPS}: the failure's message is the pin byte for byte, it names the class first (2.6: "with the class's name"), and
     * the JVM refuses that class, loaded alone in a fresh loader over the set's classes, with a {@code ClassFormatError} that says the same
     * duplicate.
     */
    private static void stop(String tag, String name, String compiler, LiftFailure e, Supplier<ClassLoader> loaders) throws IOException {
        Stop s = STOPS.get(name);
        String message = e.getMessage();
        Path expected = here.resolve("expected").resolve(compiler).resolve(name + ".stop.txt");
        byte[] bytes = (message + "\n").getBytes(StandardCharsets.UTF_8);
        if (write) {
            Files.createDirectories(expected.getParent());
            Files.write(expected, bytes);
            System.out.println("note wrote " + here.relativize(expected));
        } else if (!Files.exists(expected)) {
            fail(tag + ": no " + here.relativize(expected) + " (the run stops: " + message + ")");
        } else if (Arrays.equals(bytes, Files.readAllBytes(expected))) {
            ok(tag + ": the run stops, no document, the message is " + here.relativize(expected) + " byte for byte (CF2, CF3)");
        } else {
            fail(tag + ": the run stops with a message other than " + here.relativize(expected) + ":");
            diff(Files.readString(expected), new String(bytes, StandardCharsets.UTF_8));
        }
        if (!message.startsWith(s.className() + ": ")) {
            fail(tag + ": the failure does not name " + s.className() + " first: " + message);
        }
        try {
            Class.forName(s.className(), false, loaders.get());
            fail(tag + ": the JVM loads " + s.className() + ", which the run stops on");
        } catch (ClassFormatError cfe) {
            if (String.valueOf(cfe.getMessage()).contains(s.jvmReason())) {
                ok(tag + ": the JVM refuses " + s.className() + " alone: ClassFormatError, " + s.jvmReason() + " (CF2 is its check)");
            } else {
                fail(tag + ": the JVM refuses " + s.className() + " for another reason: " + cfe);
            }
        } catch (ClassNotFoundException | LinkageError other) {
            fail(tag + ": loading " + s.className() + " alone ends with " + other + ", not the ClassFormatError of a duplicate");
        }
    }

    /**
     * R5: the JVM ended the run of {@code ran} (the lifted method, or a driver of {@code lifted}) with an exception of class {@code o.what()},
     * which is not an {@code Error}. The model of {@code lifted} can throw only the classes that {@link #mayThrow} lists; when that set is
     * closed (every callee is a lifted method of the document) and does not hold the class, the model differs from the JVM.
     */
    private static void r5(String tag, String ran, String lifted, Ir.Document doc, Outcome o) {
        Set<String> may = mayThrow(doc, lifted, new java.util.HashSet<>());
        if (may == null) {
            ok(tag + ": " + ran + " ends on the JVM with " + o.what() + "; a callee of " + lifted + " is not in the document, so R5 says nothing");
        } else if (may.contains(o.what())) {
            ok(tag + ": " + ran + " ends on the JVM with " + o.what() + ", which the model of " + lifted + " can throw (R5)");
        } else {
            finding(tag + ": " + ran + " ends on the JVM with " + o.what() + " and the model of " + lifted + " can throw only " + may + " (R5)");
        }
    }

    /**
     * The classes that the model of the lifted method {@code id} can throw: its {@code throw} statements, its checks ({@code check.nonnull}
     * is {@code NullPointerException}, {@code check.index} {@code ArrayIndexOutOfBoundsException}, {@code check.newsize}
     * {@code NegativeArraySizeException}, {@code check.divisor} {@code ArithmeticException}: sections 3 and 4) and, transitively, its callees'.
     * Null when a callee is not a lifted method of the document (the set is open). A `new` adds nothing: `no_oom` and `clinit_ok` are the
     * promise's words, not outcomes that section 1 of same-behavior compares.
     */
    private static Set<String> mayThrow(Ir.Document doc, String id, Set<String> seen) {
        if (!seen.add(id)) {
            return new TreeSet<>();
        }
        Optional<Ir.Method> m = doc.methods().stream().filter(x -> x.id().equals(id)).findFirst();
        if (m.isEmpty() || !(m.get() instanceof Ir.Lifted l)) {
            return null;
        }
        Set<String> out = new TreeSet<>();
        return mayThrow(doc, l, l.code(), out, seen) ? out : null;
    }

    private static boolean mayThrow(Ir.Document doc, Ir.Lifted l, List<Ir.Code> body, Set<String> out, Set<String> seen) {
        for (Ir.Code c : body) {
            boolean closed = true;
            if (c instanceof Ir.Throw t) {
                out.add(t.className());
            } else if (c instanceof Ir.CheckNonNull) {
                out.add("java.lang.NullPointerException");
            } else if (c instanceof Ir.CheckIndex) {
                out.add("java.lang.ArrayIndexOutOfBoundsException");
            } else if (c instanceof Ir.CheckNewSize) {
                out.add("java.lang.NegativeArraySizeException");
            } else if (c instanceof Ir.CheckDivisor) {
                out.add("java.lang.ArithmeticException");
            } else if (c instanceof Ir.CallStmt s) {
                closed = callee(doc, s.call().target(), out, seen);
            } else if (c instanceof Ir.AssignCall a) {
                closed = callee(doc, a.call().target(), out, seen);
            } else if (c instanceof Ir.If i) {
                closed = mayThrow(doc, l, i.then(), out, seen) && mayThrow(doc, l, i.els(), out, seen);
            } else if (c instanceof Ir.Switch s) {
                closed = mayThrow(doc, l, s.dflt(), out, seen);
                for (Ir.Case k : s.cases()) {
                    closed &= mayThrow(doc, l, k.body(), out, seen);
                }
            } else if (c instanceof Ir.Loop p) {
                closed = mayThrow(doc, l, p.body(), out, seen);
            } else if (c instanceof Ir.Block b) {
                closed = mayThrow(doc, l, b.body(), out, seen);
            } else if (c instanceof Ir.Outlined o) {
                closed = false;
                for (Ir.Outline line : l.outlines()) {
                    if (line.id() == o.outline()) {
                        closed = mayThrow(doc, l, line.body(), out, seen);
                    }
                }
            }
            if (!closed) {
                return false;
            }
        }
        return true;
    }

    private static boolean callee(Ir.Document doc, String target, Set<String> out, Set<String> seen) {
        Set<String> theirs = mayThrow(doc, target, seen);
        if (theirs == null) {
            return false;
        }
        out.addAll(theirs);
        return true;
    }

    /** The classes of the `throw` statements when the body holds nothing else; null otherwise. */
    private static Set<String> throwsOnly(List<Ir.Code> body) {
        Set<String> classes = new TreeSet<>();
        for (Ir.Code c : body) {
            if (c instanceof Ir.Throw t) {
                classes.add(t.className());
            } else {
                return null;
            }
        }
        return classes.isEmpty() ? null : classes;
    }

    /** Runs the static method without parameters {@code id} in a fresh loader (one of {@code loaders}); null when it is not such a method. */
    private static Outcome run(Supplier<ClassLoader> loaders, String id) throws Exception {
        int hash = id.indexOf('#');
        int paren = id.indexOf('(');
        String cls = id.substring(0, hash);
        String method = id.substring(hash + 1, paren);
        if (method.startsWith("<") || !id.substring(paren).startsWith("()")) {
            return null;
        }
        ClassLoader loader = loaders.get();
        try {
            Class<?> c = Class.forName(cls, false, loader);
            Method m = c.getDeclaredMethod(method);
            if (!Modifier.isStatic(m.getModifiers())) {
                return null;
            }
            m.setAccessible(true);
            try {
                Object r = m.invoke(null);
                // M5-T10b: no identity hash in the output (R6 compares a cut world's output with the whole install's byte for byte, and
                // the hash differs between the two: review.Foo@6d23017e, review.Foo@53941c2f). Only messages print what.
                String what = String.valueOf(r);
                try {
                    if (r != null && what.equals(r.getClass().getName() + "@" + Integer.toHexString(r.hashCode()))) {
                        what = r.getClass().getName() + "@<identity hash>";
                    }
                } catch (RuntimeException e) {
                    // a hashCode that throws: what stays as toString gave it
                }
                return new Outcome(false, what, null);
            } catch (InvocationTargetException e) {
                return new Outcome(true, e.getCause().getClass().getName(), e.getCause());
            }
        } catch (LinkageError e) {
            return new Outcome(true, e.getClass().getName(), e); // the class itself does not link: the run ends with the error
        }
    }

    private static void diff(String expected, String actual) {
        String[] a = expected.split("\n");
        String[] b = actual.split("\n");
        int shown = 0;
        for (int i = 0; i < Math.max(a.length, b.length) && shown < 8; i++) {
            String x = i < a.length ? a[i] : "<end>";
            String y = i < b.length ? b[i] : "<end>";
            if (!x.equals(y)) {
                System.out.println("     expected: " + x);
                System.out.println("     actual:   " + y);
                shown++;
            }
        }
    }
}
