import achates.ir.Ir;
import achates.lift.ClassPath;
import achates.lift.EntryException;
import achates.lift.LiftFailure;
import achates.lift.Lifter;
import java.io.ByteArrayOutputStream;
import java.io.OutputStream;
import java.io.StringWriter;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.function.Consumer;
import javax.tools.FileObject;
import javax.tools.ForwardingJavaFileManager;
import javax.tools.JavaCompiler;
import javax.tools.JavaFileManager;
import javax.tools.JavaFileObject;
import javax.tools.SimpleJavaFileObject;
import javax.tools.StandardJavaFileManager;
import javax.tools.ToolProvider;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * The reviewer's driver for the M2-T1c fixtures (docs/ir-spec.md L12 "The verifier comes first", A6). It calls
 * {@code achates.lift.Lifter} on classes compiled in process by javac or assembled with ASM, and asks HotSpot about the
 * same class another way (define in a loader of its own, initialize, invoke): the two must agree. Not part of the tool;
 * review evidence only (run.sh runs it; `achates evidence` replaces it in M3).
 *
 * <pre>
 *   java Drive noinit <NoInit.java>  linking initializes nothing, in every shape that reaches a static initializer
 *   java Drive whole                 a sound method of a class that does not link, for every place the fault can be
 *   java Drive versions              class file versions 45, 49, 50 (the fail-over to the old verifier), 21 and one too new
 *   java Drive many                  a class whose verification loads 300 classes of the class path; one missing; one wrong
 *   java Drive names                 lifted classes in JDK packages; a platform class shadowed on the class path
 *   java Drive twice                 one loader per Lifter.lift call: a failed call leaves nothing behind
 *   java Drive sealed                a class the JVM refuses to load (not to verify) is a failure too
 *   java Drive noverify              run in a JVM without a verifier: FrameTop must be a failure that says why
 * </pre>
 */
public class Drive {
    static int fails = 0;

    static void fail(String m) { System.out.println("FAIL " + m); fails++; }
    static void ok(String m) { System.out.println("ok   " + m); }

    public static void main(String[] a) throws Exception {
        switch (a[0]) {
            case "noinit" -> noinit(Path.of(a[1]));
            case "whole" -> whole();
            case "versions" -> versions();
            case "many" -> many();
            case "names" -> names();
            case "twice" -> twice();
            case "sealed" -> sealed();
            case "noverify" -> noverify();
            default -> throw new IllegalArgumentException("noinit | whole | versions | many | names | twice | sealed | noverify");
        }
        System.exit(fails == 0 ? 0 : 1);
    }

    // ------------------------------------------------------------------ the judge

    /** "lifted", "refused", or "failure: <message>" (first line). */
    static String lifterSays(Map<String, byte[]> classes, String id) {
        try {
            Ir.Method m = Lifter.lift(ClassPath.ofClasses(classes), List.of(id), Ir.Compiler.assembler).methods().get(0);
            return m instanceof Ir.Lifted ? "lifted" : "refused";
        } catch (LiftFailure e) {
            return "failure: " + String.valueOf(e.getMessage()).lines().findFirst().orElse("");
        } catch (EntryException e) {
            return "entry: " + e.getMessage();
        } catch (Throwable t) {
            return "threw " + t;
        }
    }

    /** The JVM's word, got by defining the class in a fresh loader, initializing it and calling the method on 5. */
    static String jvmSays(Map<String, byte[]> classes, String cls, String name) {
        return invoke(classes, cls, name, 5);
    }

    static boolean jvmRejects(String jvm) {
        return jvm.startsWith("error java.lang.VerifyError") || jvm.startsWith("error java.lang.ClassFormatError")
                || jvm.startsWith("error java.lang.UnsupportedClassVersionError") || jvm.startsWith("error java.lang.IncompatibleClassChangeError")
                || jvm.startsWith("error java.lang.ClassCircularityError") || jvm.startsWith("error java.lang.NoClassDefFoundError")
                || jvm.startsWith("error java.lang.SecurityException: Prohibited package name");
    }

    /**
     * The property: a body only when HotSpot accepts the class, and a failure (never a body, never a refusal) when HotSpot
     * rejects it. {@code exact} also demands a body when HotSpot accepts; without it a failure on an accepted class is
     * allowed (the sound side, L12's second paragraph) and only printed.
     */
    static void judge(String label, Map<String, byte[]> classes, String cls, String name, String desc, boolean exact) throws Exception {
        String id = cls + "#" + name + desc;
        String jvm = jvmSays(classes, cls, name);
        String lifter = lifterSays(classes, id);
        String line = label + ": the JVM says " + brief(jvm) + "; the lifter says " + brief(lifter);
        if (jvmRejects(jvm)) {
            if (lifter.startsWith("failure")) ok(line); else fail(line + " (HotSpot rejects the class: the lifter must fail)");
        } else if (jvm.startsWith("ok ")) {
            if (lifter.equals("lifted")) {
                ok(line);
                agree(classes, cls, id);
            } else if (exact) {
                fail(line + " (HotSpot accepts the class: the lifter must give a body)");
            } else {
                System.out.println("note " + line + " (HotSpot accepts; the failure is the sound side)");
            }
        } else {
            fail(line + " (the JVM's answer is neither a rejection nor a value: the driver's own mistake)");
        }
    }

    static void mustFail(String label, Map<String, byte[]> classes, String id, String... textInMessage) {
        String lifter = lifterSays(classes, id);
        if (!lifter.startsWith("failure")) { fail(label + ": the lifter says " + brief(lifter) + ", expected a failure"); return; }
        for (String t : textInMessage) {
            if (!lifter.contains(t)) { fail(label + ": the failure does not say '" + t + "': " + brief(lifter)); return; }
        }
        ok(label + ": " + brief(lifter));
    }

    /** Step 1's class row (L12, G6): the method refused with VERIFIER_CHOICE and no at (and no detail). */
    static void refusedByClassRow(String label, Map<String, byte[]> classes, String id) {
        String got;
        try {
            Ir.Method m = Lifter.lift(ClassPath.ofClasses(classes), List.of(id), Ir.Compiler.assembler).methods().get(0);
            got = m instanceof Ir.Refused r
                    ? "refused " + r.reasons().stream().map(x -> x.code() + x.detail().map(d -> ":" + d).orElse("") + x.at().map(a -> " at " + a).orElse("")).toList()
                    : "lifted";
        } catch (LiftFailure e) {
            got = "failure: " + String.valueOf(e.getMessage()).lines().findFirst().orElse("");
        } catch (Throwable t) {
            got = "threw " + t;
        }
        if (got.equals("refused [VERIFIER_CHOICE]")) ok(label + ": the lifter says " + got); else fail(label + ": the lifter says " + brief(got) + ", expected refused [VERIFIER_CHOICE] (step 1's class row, no at)");
    }

    static void mustLift(String label, Map<String, byte[]> classes, String cls, String name, String desc) throws Exception {
        String id = cls + "#" + name + desc;
        String lifter = lifterSays(classes, id);
        if (!lifter.equals("lifted")) { fail(label + ": the lifter says " + brief(lifter) + ", expected a body"); return; }
        ok(label + ": lifted");
        agree(classes, cls, id);
    }

    // ------------------------------------------------------------------ modes

    static final String MARK = "achates.review.M2-T1c.noinit.";
    static final List<String> MARKS = List.of("iface", "base", "self", "enum", "record", "lambda", "host", "inner", "boom");

    static void noinit(Path java) throws Exception {
        for (String k : MARKS) System.clearProperty(MARK + k);
        Map<String, byte[]> classes = compile(java);
        List<String> ids = List.of("p.NoInit#f(I)I", "p.NoInitIface#f(I)I", "p.NoInitEnum#f(I)I", "p.NoInitRecord#f(I)I", "p.NoInitLambda#f(I)I",
                "p.NoInitNest$Inner#g(I)I", "p.NoInitImpl#f(I)I", "p.NoInitBoom#f(I)I");
        Ir.Document doc;
        try {
            doc = Lifter.lift(ClassPath.ofClasses(classes), ids, Ir.Compiler.javac);
        } catch (LiftFailure | EntryException e) {
            fail("NoInit: " + e.getMessage());
            return;
        }
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Lifted) ok(m.id() + ": lifted"); else fail(m.id() + ": refused " + ((Ir.Refused) m).reasons());
        }
        for (String k : MARKS) {
            if (System.getProperty(MARK + k) != null) fail("NoInit: the static initializer of '" + k + "' ran while the lifter linked the classes");
        }
        if (fails == 0) ok("NoInit: no static initializer ran (9 markers)");
        // The markers work: initialized on the JVM, each class sets its own.
        for (String[] c : new String[][] {{"p.NoInit", "self", "base", "iface"}, {"p.NoInitEnum", "enum"}, {"p.NoInitRecord", "record"},
                {"p.NoInitLambda", "lambda"}, {"p.NoInitNest$Inner", "inner"}, {"p.NoInitImpl", "iface"}, {"p.NoInitBoom", "boom"}}) {
            for (String k : MARKS) System.clearProperty(MARK + k);
            try {
                Class.forName(c[0], true, loader(classes, classes.keySet()));
            } catch (ExceptionInInitializerError expected) {
                // NoInitBoom
            }
            for (int i = 1; i < c.length; i++) {
                if (System.getProperty(MARK + c[i]) == null) fail("NoInit: initializing " + c[0] + " on the JVM did not set '" + c[i] + "': the marker is broken");
            }
        }
        ok("NoInit: every marker is set when its class is initialized");
        // The nest host is not initialized by the member's initialization either (so 'host' is only a loading check); fine.
        for (String k : MARKS) System.clearProperty(MARK + k);
        for (String id : ids) {
            if (id.startsWith("p.NoInitBoom")) continue;
            agree(classes, id.substring(0, id.indexOf('#')), id);
        }
    }

    interface Body { void emit(MethodVisitor mv); }
    record M(int access, String name, String desc, int maxStack, int maxLocals, Body body) {}

    static byte[] cls(int version, int access, String name, String sup, String[] ifaces, M... methods) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(version, access, name.replace('.', '/'), null, sup.replace('.', '/'), ifaces);
        for (M m : methods) {
            MethodVisitor mv = cw.visitMethod(m.access, m.name, m.desc, null, null);
            mv.visitCode();
            m.body.emit(mv);
            mv.visitMaxs(m.maxStack, m.maxLocals);
            mv.visitEnd();
        }
        cw.visitEnd();
        return cw.toByteArray();
    }

    static final int PS = Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC;
    static final String[] NONE = null;
    static final Body SOUND = mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); };
    static final Body BROKEN = mv -> { mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitInsn(Opcodes.IRETURN); }; // beyond max_locals
    static final Body RET = mv -> mv.visitInsn(Opcodes.RETURN);
    static M f() { return new M(PS, "f", "(I)I", 1, 1, SOUND); }

    static Map<String, byte[]> one(String name, byte[] b) { Map<String, byte[]> m = new LinkedHashMap<>(); m.put(name, b); return m; }

    /** A sound f in a class that HotSpot does not link, with the fault somewhere else than in f. */
    static void whole() throws Exception {
        judge("broken instance method (which the scan refuses) beside f", one("w.A", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "w.A", "java.lang.Object", NONE,
                f(), new M(Opcodes.ACC_PUBLIC, "g", "()I", 1, 1, BROKEN))), "w.A", "f", "(I)I", true);
        judge("broken <clinit> beside f", one("w.B", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "w.B", "java.lang.Object", NONE,
                f(), new M(Opcodes.ACC_STATIC, "<clinit>", "()V", 1, 0, mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN); }))),
                "w.B", "f", "(I)I", true);
        judge("f in an interface whose default method is broken", one("w.I", cls(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT, "w.I", "java.lang.Object", NONE,
                f(), new M(Opcodes.ACC_PUBLIC, "d", "()I", 1, 1, BROKEN))), "w.I", "f", "(I)I", true);
        Map<String, byte[]> sup = one("w.Base", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "w.Base", "java.lang.Object", NONE, new M(PS, "bad", "()I", 1, 0, BROKEN)));
        sup.put("w.Sub", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "w.Sub", "w.Base", NONE, f()));
        judge("f in a class whose superclass does not verify", sup, "w.Sub", "f", "(I)I", true);
        Map<String, byte[]> si = one("w.J", cls(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT, "w.J", "java.lang.Object", NONE,
                new M(Opcodes.ACC_PUBLIC, "d", "()I", 1, 1, BROKEN)));
        si.put("w.K", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "w.K", "java.lang.Object", new String[] {"w/J"}, f()));
        judge("f in a class whose superinterface does not verify", si, "w.K", "f", "(I)I", true);
        judge("max_stack too small for f itself", one("w.S", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "w.S", "java.lang.Object", NONE,
                new M(PS, "f", "(I)I", 1, 1, mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.IRETURN); }))),
                "w.S", "f", "(I)I", true);
        judge("max_locals smaller than the arguments", one("w.L", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "w.L", "java.lang.Object", NONE,
                new M(PS, "f", "(II)I", 1, 1, SOUND))), "w.L", "f", "(II)I", true);
        Map<String, byte[]> fin = one("w.Final", cls(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, "w.Final", "java.lang.Object", NONE));
        fin.put("w.OfFinal", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "w.OfFinal", "w.Final", NONE, f()));
        judge("a superclass that is final", fin, "w.OfFinal", "f", "(I)I", true);
        Map<String, byte[]> circ = one("w.C1", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "w.C1", "w.C2", NONE, f()));
        circ.put("w.C2", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "w.C2", "w.C1", NONE));
        judge("a circular superclass chain", circ, "w.C1", "f", "(I)I", true);
        judge("a class that extends an interface", one("w.X", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "w.X", "java.lang.Runnable", NONE, f())), "w.X", "f", "(I)I", true);
        judge("the sound control: f alone", one("w.Ok", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "w.Ok", "java.lang.Object", NONE, f())), "w.Ok", "f", "(I)I", true);
    }

    static final Body FRAME_TOP = mv -> {
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitVarInsn(Opcodes.ISTORE, 1);
        mv.visitFrame(Opcodes.F_NEW, 2, new Object[] {Opcodes.INTEGER, Opcodes.TOP}, 0, new Object[0]);
        mv.visitVarInsn(Opcodes.ILOAD, 1);
        mv.visitInsn(Opcodes.IRETURN);
    };
    /** A frame that says long where the parameter is an int: a lie that the type-checking verifier rejects (VerifierTest's case). */
    static final Body FRAME_LONG = mv -> {
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitFrame(Opcodes.F_NEW, 1, new Object[] {Opcodes.LONG}, 1, new Object[] {Opcodes.INTEGER});
        mv.visitInsn(Opcodes.IRETURN);
    };

    /** Class file versions: the verifier's verdict changes with the version, and the lifter must follow it, never lead. */
    static void versions() throws Exception {
        judge("FrameTop at version 21 (65)", one("v.A", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "v.A", "java.lang.Object", NONE, new M(PS, "m", "(I)I", 1, 2, FRAME_TOP))), "v.A", "m", "(I)I", true);
        // Version 50: the type checker fails and HotSpot falls over to the old inference verifier (FailOverToOldVerifier), which ignores frames.
        // Since M5-T1-f1 (L12, G6; PLAN 7): a class whose link would verify a class of major 50 is refused by step 1's class row with
        // VERIFIER_CHOICE and no at, whatever HotSpot answers (the JVMS leaves the choice to the JVM); never lifted, never the tool's.
        refusedByClassRow("FrameTop at version 50 (Java 6: fail-over to the old verifier)", one("v.B", cls(Opcodes.V1_6, Opcodes.ACC_PUBLIC, "v.B", "java.lang.Object", NONE, new M(PS, "m", "(I)I", 1, 2, FRAME_TOP))), "v.B#m(I)I");
        refusedByClassRow("a lying long frame at version 50", one("v.B2", cls(Opcodes.V1_6, Opcodes.ACC_PUBLIC, "v.B2", "java.lang.Object", NONE, new M(PS, "m", "(I)I", 1, 1, FRAME_LONG))), "v.B2#m(I)I");
        refusedByClassRow("a sound method at version 50.1", one("v.B3", cls(1 << 16 | Opcodes.V1_6, Opcodes.ACC_PUBLIC, "v.B3", "java.lang.Object", NONE, f())), "v.B3#f(I)I");
        // Version 49: HotSpot does not read a StackMapTable at all; ASM does.
        judge("FrameTop at version 49 (Java 5: no StackMapTable to the JVM)", one("v.C", cls(Opcodes.V1_5, Opcodes.ACC_PUBLIC, "v.C", "java.lang.Object", NONE, new M(PS, "m", "(I)I", 1, 2, FRAME_TOP))), "v.C", "m", "(I)I", false);
        judge("a lying long frame at version 49", one("v.C2", cls(Opcodes.V1_5, Opcodes.ACC_PUBLIC, "v.C2", "java.lang.Object", NONE, new M(PS, "m", "(I)I", 1, 1, FRAME_LONG))), "v.C2", "m", "(I)I", false);
        judge("a sound method at version 45 (Java 1.1)", one("v.D", cls(Opcodes.V1_1, Opcodes.ACC_PUBLIC, "v.D", "java.lang.Object", NONE, f())), "v.D", "f", "(I)I", true);
        judge("a broken method at version 45", one("v.D2", cls(Opcodes.V1_1, Opcodes.ACC_PUBLIC, "v.D2", "java.lang.Object", NONE, new M(PS, "f", "(I)I", 1, 1, BROKEN))), "v.D2", "f", "(I)I", true);
        judge("a sound method at version 65 with the preview bit", one("v.E", cls(Opcodes.V21 | Opcodes.V_PREVIEW, Opcodes.ACC_PUBLIC, "v.E", "java.lang.Object", NONE, f())), "v.E", "f", "(I)I", false);
        judge("a sound method at version 70 (newer than this JVM)", one("v.F", cls(70, Opcodes.ACC_PUBLIC, "v.F", "java.lang.Object", NONE, f())), "v.F", "f", "(I)I", true);
        judge("a sound method at version 44 (older than any JVM)", one("v.G", cls(44, Opcodes.ACC_PUBLIC, "v.G", "java.lang.Object", NONE, f())), "v.G", "f", "(I)I", true);
    }

    /** A class whose verification needs 300 classes of the class path (areturn of a Sub as a Base, 150 times). */
    static void many() throws Exception {
        StringBuilder src = new StringBuilder("package m;\npublic class Many {\n  public static int f(int x) { return x + 1; }\n");
        StringBuilder rest = new StringBuilder();
        for (int i = 0; i < 150; i++) {
            src.append("  static Base").append(i).append(" pick").append(i).append("(Sub").append(i).append(" s) { return s; }\n");
            rest.append("class Base").append(i).append(" {}\nclass Sub").append(i).append(" extends Base").append(i).append(" {}\n");
        }
        src.append("}\n").append(rest);
        Map<String, byte[]> classes = compile("m.Many", src.toString());
        if (classes.size() != 301) { fail("many: " + classes.size() + " classes compiled, expected 301"); return; }
        long t0 = System.nanoTime();
        mustLift("Many: f with 300 classes to load", classes, "m.Many", "f", "(I)I");
        System.out.println("     (" + (System.nanoTime() - t0) / 1_000_000 + " ms)");
        Map<String, byte[]> missing = new LinkedHashMap<>(classes);
        missing.remove("m.Sub77");
        mustFail("Many: Sub77 missing from the class path", missing, "m.Many#f(I)I", "cannot be linked", "NoClassDefFoundError");
        Map<String, byte[]> wrong = new LinkedHashMap<>(classes);
        wrong.putAll(compile("m.Other", "package m;\nclass Base77 {}\nclass Sub77 {}\n"));
        judge("Many: Sub77 no longer a Base77", wrong, "m.Many", "f", "(I)I", true);
    }

    /** Names: lifted classes in JDK packages other than java.*, and a class of the platform used by a helper method. */
    static void names() throws Exception {
        for (String n : List.of("sun.misc.Fake", "jdk.internal.misc.Fake", "javax.swing.JButton", "java.util.Fake", "java.lang.invoke.Fake")) {
            Map<String, byte[]> named = one(n, cls(Opcodes.V21, Opcodes.ACC_PUBLIC, n, "java.lang.Object", NONE, f()));
            if (imageHas(n)) {
                // Since M5-T1-f1 (L12, G2): "A name the pinned image has cannot stand for C's class-path bytes: L12 is then a failure of
                // the tool." This driver's loader defines the lifted class first and so accepts it, but the program's JVM runs the
                // image's class under that name, never these bytes; the tool stops with the method's id.
                mustFail("a lifted class named " + n + " (a name the image has: L12 by name)", named, n + "#f(I)I", n + "#f(I)I");
            } else {
                judge("a lifted class named " + n, named, n, "f", "(I)I", true);
            }
        }
        // g returns its DataSource as a CommonDataSource: the verifier must load javax.sql.DataSource to see that it is one.
        Body g = mv -> { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.ARETURN); };
        Map<String, byte[]> real = one("n.Uses", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "n.Uses", "java.lang.Object", NONE, f(),
                new M(PS, "g", "(Ljavax/sql/DataSource;)Ljavax/sql/CommonDataSource;", 1, 1, g)));
        judge("Uses: a helper method over two platform classes", real, "n.Uses", "f", "(I)I", true);
        // The same, with a javax.sql.DataSource on the class path that is NOT a CommonDataSource: the platform's wins, as on a JVM.
        Map<String, byte[]> shadow = new LinkedHashMap<>(real);
        shadow.put("javax.sql.DataSource", cls(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT, "javax.sql.DataSource", "java.lang.Object", NONE));
        judge("Uses: a fake javax.sql.DataSource on the class path (not lifted) does not shadow the platform's", shadow, "n.Uses", "f", "(I)I", true);
        // A helper class on the class path that is not a platform class: an unrelated pair, so g does not verify.
        Map<String, byte[]> own = one("n.Uses2", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "n.Uses2", "java.lang.Object", NONE, f(),
                new M(PS, "g", "(Ln/P;)Ln/Q;", 1, 1, g)));
        own.put("n.P", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "n.P", "java.lang.Object", NONE));
        own.put("n.Q", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "n.Q", "java.lang.Object", NONE));
        judge("Uses2: P returned as Q, unrelated", own, "n.Uses2", "f", "(I)I", true);
        own.put("n.P", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "n.P", "n.Q", NONE));
        judge("Uses2: P returned as Q, P extends Q", own, "n.Uses2", "f", "(I)I", true);
        // Two lifted classes in one call, one named like a platform class (javax.swing.JButton, which on the platform extends
        // AbstractButton; here a plain class) and used by the other's helper method g as an AbstractButton. In the scratch
        // loader the lifted JButton is what g's verification sees, so HotSpot rejects Uses3 there, and so must the lifter;
        // with the platform's JButton (no lifted one in the call) both accept. What is verified is what is translated.
        Body gb = mv -> { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.ARETURN); };
        Map<String, byte[]> uses3 = one("n.Uses3", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "n.Uses3", "java.lang.Object", NONE, f(),
                new M(PS, "g", "(Ljavax/swing/JButton;)Ljavax/swing/AbstractButton;", 1, 1, gb)));
        judge("Uses3 over the platform's JButton", uses3, "n.Uses3", "f", "(I)I", true);
        Map<String, byte[]> pair = new LinkedHashMap<>(uses3);
        pair.put("javax.swing.JButton", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "javax.swing.JButton", "java.lang.Object", NONE, f()));
        // Since M5-T1-f1 (L12, G2): javax.swing.JButton is a name the image has, so the lifted one is L12's failure by name, and
        // Uses3's link sees the platform's JButton (the loader answers a name the image has from the platform loader), as the
        // program's JVM does (Uses3 from the class path, JButton the image's): the run stops on JButton's id in either order of the
        // entries, never on Uses3's. (Before, the lifted JButton was what Uses3's verification saw, and the run stopped on Uses3.)
        String program = invoke(pair, java.util.Set.of("n.Uses3"), "n.Uses3", "f", 5);
        for (List<String> entries : List.of(List.of("javax.swing.JButton#f(I)I", "n.Uses3#f(I)I"), List.of("n.Uses3#f(I)I", "javax.swing.JButton#f(I)I"))) {
            String lifter;
            try {
                Ir.Document doc = Lifter.lift(ClassPath.ofClasses(pair), entries, Ir.Compiler.assembler);
                lifter = "lifted " + doc.methods().size();
            } catch (LiftFailure e) {
                lifter = "failure: " + e.getMessage().lines().findFirst().orElse("");
            }
            String line = "Uses3 with a lifted javax.swing.JButton in the same call, entries " + entries + ": the program's JVM says " + brief(program)
                    + "; the lifter says " + brief(lifter);
            if (program.startsWith("ok ") && lifter.startsWith("failure: javax.swing.JButton#f(I)I")) ok(line); else fail(line);
        }
        // The same pair, Uses3 alone as the entry: the lifted JButton is not in the call, so the platform's is what the verifier sees.
        judge("Uses3 alone, a JButton on the class path that is not lifted (the platform's wins)", pair, "n.Uses3", "f", "(I)I", true);
    }

    /** The pinned image has the name: a class file of the image's modules (a jrt resource), as World.jdkClass reads it (L12, G2). */
    static boolean imageHas(String binary) {
        java.net.URL u = ClassLoader.getSystemResource(binary.replace('.', '/') + ".class");
        return u != null && "jrt".equals(u.getProtocol());
    }

    /** One loader per call: a call that fails leaves nothing for the next; one class with two entries is defined once. */
    static void twice() throws Exception {
        Map<String, byte[]> classes = one("t.Bad", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "t.Bad", "java.lang.Object", NONE, f(), new M(PS, "g", "()I", 1, 0, BROKEN)));
        classes.put("t.Good", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "t.Good", "java.lang.Object", NONE, f(), new M(PS, "h", "(J)J", 2, 2, mv -> { mv.visitVarInsn(Opcodes.LLOAD, 0); mv.visitInsn(Opcodes.LRETURN); })));
        mustFail("Bad first", classes, "t.Bad#f(I)I", "does not verify");
        mustLift("Good after Bad, in another call", classes, "t.Good", "f", "(I)I");
        try {
            Ir.Document doc = Lifter.lift(ClassPath.ofClasses(classes), List.of("t.Good#f(I)I", "t.Good#h(J)J", "t.Good#f(I)I"), Ir.Compiler.assembler);
            if (doc.methods().size() == 2 && doc.methods().stream().allMatch(m -> m instanceof Ir.Lifted)) ok("Good: two entries of one class in one call, both lifted");
            else fail("Good: two entries of one class: " + doc.methods());
        } catch (LiftFailure | EntryException e) {
            fail("Good: two entries of one class: " + e.getMessage());
        }
        try {
            Lifter.lift(ClassPath.ofClasses(classes), List.of("t.Good#f(I)I", "t.Bad#f(I)I"), Ir.Compiler.assembler);
            fail("Good and Bad in one call: lifted");
        } catch (LiftFailure e) {
            if (e.methodId().equals("t.Bad#f(I)I")) ok("Good and Bad in one call: the failure names t.Bad#f(I)I"); else fail("Good and Bad in one call: names " + e.methodId());
        }
        mustLift("Good after that, in another call", classes, "t.Good", "f", "(I)I");
    }

    /** A class HotSpot refuses to load (sealed hierarchy broken, a wrong this_class): a link failure that is not the verifier's. */
    static void sealed() throws Exception {
        Map<String, byte[]> open = compile("s.Sub", "package s;\nclass Base {}\npublic class Sub extends Base { public static int f(int x) { return x; } }\n");
        Map<String, byte[]> sealedBase = compile("s.Base", "package s;\npublic sealed class Base permits Other {}\nfinal class Other extends Base {}\n");
        Map<String, byte[]> classes = new LinkedHashMap<>(open);
        classes.put("s.Base", sealedBase.get("s.Base"));
        classes.put("s.Other", sealedBase.get("s.Other"));
        judge("Sub of a sealed Base that does not permit it", classes, "s.Sub", "f", "(I)I", true);
        judge("Sub of the open Base (control)", open, "s.Sub", "f", "(I)I", true);
    }

    /** Started by run.sh in a JVM with -Xverify:none or -XX:-BytecodeVerificationRemote. */
    static void noverify() throws Exception {
        Map<String, byte[]> classes = one("v.A", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "v.A", "java.lang.Object", NONE, new M(PS, "m", "(I)I", 1, 2, FRAME_TOP)));
        String jvm = jvmSays(classes, "v.A", "m");
        if (!jvm.startsWith("ok ")) { fail("noverify: this JVM still rejects FrameTop (" + brief(jvm) + "); run.sh did not switch the verifier off"); return; }
        mustFail("FrameTop in a JVM without a verifier", classes, "v.A#m(I)I", "cannot stand for the pinned JVM's verifier");
        mustFail("a sound class in a JVM without a verifier", one("v.Ok", cls(Opcodes.V21, Opcodes.ACC_PUBLIC, "v.Ok", "java.lang.Object", NONE, f())), "v.Ok#f(I)I", "cannot stand for the pinned JVM's verifier");
    }

    // ------------------------------------------------------------------ helpers: the JVM against the interpreter of section 4

    static final int[] INTS = {0, 1, -1, 2, -2, 3, 7, 31, 32, 33, 63, 64, 100, 127, 128, 255, 256, 32767, 32768, 65535, 65536,
        Integer.MAX_VALUE, Integer.MIN_VALUE, Integer.MAX_VALUE - 1, Integer.MIN_VALUE + 1, 1 << 30, -(1 << 30), 0x55555555};
    static final long[] LONGS = {0L, 1L, -1L, 2L, -2L, 3L, 63L, 64L, 65L, 127L, 128L, 255L, 256L, 1L << 31, -(1L << 31), 1L << 32,
        (1L << 32) + 1, Long.MAX_VALUE, Long.MIN_VALUE, Long.MAX_VALUE - 1, Long.MIN_VALUE + 1, 0x5555555555555555L, 1L << 62, -(1L << 62)};

    /** The lifted method, on the edge values of its parameters (capped at 64 runs), on the JVM and in the interpreter. */
    static void agree(Map<String, byte[]> classes, String cls, String id) throws Exception {
        Ir.Document doc = Lifter.lift(ClassPath.ofClasses(classes), List.of(id), Ir.Compiler.assembler);
        Ir.Lifted l = (Ir.Lifted) doc.methods().get(0);
        String name = id.substring(id.indexOf('#') + 1, id.indexOf('('));
        List<Object[]> columns = new ArrayList<>();
        for (Ir.Param p : l.params()) {
            columns.add(switch (p.type().descriptor()) {
                case "I" -> Arrays.stream(INTS).boxed().toArray();
                case "J" -> Arrays.stream(LONGS).boxed().toArray();
                case "Z" -> new Object[] {Boolean.FALSE, Boolean.TRUE};
                default -> throw new IllegalStateException("a type of M3 (" + p.type().descriptor() + ") reaches a test written for M1 and M2");
            });
        }
        long total = 1;
        for (Object[] col : columns) total *= col.length;
        int runs = 0;
        for (long t = 0; t < total && runs < 64; t++, runs++) {
            Object[] args = new Object[columns.size()];
            long r = t;
            for (int i = 0; i < args.length; i++) { args[i] = columns.get(i)[(int) (r % columns.get(i).length)]; r /= columns.get(i).length; }
            String jvm = invoke(classes, cls, name, args);
            String ir = interpret(l, args);
            if (!jvm.equals(ir)) { fail(id + Arrays.toString(args) + ": JVM " + jvm + ", IR " + ir); return; }
        }
        ok(id + ": the JVM and the interpreter agree on " + runs + " runs");
    }

    static String interpret(Ir.Lifted m, Object[] args) {
        Map<String, Object> st = new HashMap<>();
        for (int i = 0; i < args.length; i++) st.put(m.params().get(i).name(), args[i]);
        for (Ir.Stmt s : m.body()) {
            switch (s) {
                case Ir.Assign a -> st.put(a.local(), eval(a.value(), st));
                case Ir.CheckDivisor c -> {
                    Object d = eval(c.divisor(), st);
                    if (d instanceof Integer i ? i == 0 : (Long) d == 0L) return "throws java.lang.ArithmeticException";
                }
                case Ir.Return r -> { return "ok " + eval(r.value(), st); }
                case Ir.Throw t -> throw new IllegalStateException("a construct of M4 reaches a test written for M1 and M2: " + t);
            }
        }
        return "no return";
    }

    static Object eval(Ir.Expr e, Map<String, Object> st) {
        return switch (e) {
            case Ir.Const c -> c.type() == Ir.Type.I ? (Object) Integer.parseInt(c.value()) : (Object) Long.parseLong(c.value());
            case Ir.Load l -> {
                Object v = st.get(((Ir.LocalPlace) l.place()).name());
                if (v == null) throw new IllegalStateException("load of an unset local " + ((Ir.LocalPlace) l.place()).name());
                yield v;
            }
            case Ir.Unop u -> switch (u.op()) {
                case ineg -> -(Integer) eval(u.arg(), st);
                case lneg -> -(Long) eval(u.arg(), st);
            };
            case Ir.Conv c -> switch (c.op()) {
                case i2l -> (long) (Integer) eval(c.arg(), st);
                case l2i -> (int) (long) (Long) eval(c.arg(), st);
                case ofBool -> ((Boolean) eval(c.arg(), st)) ? 1 : 0;
                case toBool -> ((Integer) eval(c.arg(), st) & 1) == 1;
                default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (c.op()));
            };
            case Ir.Binop b -> {
                Object x = eval(b.left(), st);
                Object y = eval(b.right(), st);
                yield switch (b.op()) {
                    case iadd -> (Integer) x + (Integer) y;
                    case isub -> (Integer) x - (Integer) y;
                    case imul -> (Integer) x * (Integer) y;
                    case idiv -> (Integer) x / (Integer) y;
                    case irem -> (Integer) x % (Integer) y;
                    case iand -> (Integer) x & (Integer) y;
                    case ior -> (Integer) x | (Integer) y;
                    case ixor -> (Integer) x ^ (Integer) y;
                    case ishl -> (Integer) x << (Integer) y;
                    case ishr -> (Integer) x >> (Integer) y;
                    case iushr -> (Integer) x >>> (Integer) y;
                    case ladd -> (Long) x + (Long) y;
                    case lsub -> (Long) x - (Long) y;
                    case lmul -> (Long) x * (Long) y;
                    case ldiv -> (Long) x / (Long) y;
                    case lrem -> (Long) x % (Long) y;
                    case land -> (Long) x & (Long) y;
                    case lor -> (Long) x | (Long) y;
                    case lxor -> (Long) x ^ (Long) y;
                    case lshl -> (Long) x << (Integer) y;
                    case lshr -> (Long) x >> (Integer) y;
                    case lushr -> (Long) x >>> (Integer) y;
                    case lcmp -> Long.compare((Long) x, (Long) y);
                };
            }
            default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (e));
        };
    }

    /**
     * A loader over the map, parent the platform loader, as an application class loader over this class path would be:
     * parent first, except that the classes named in {@code own} (the ones being lifted) are defined from their bytes also
     * when the platform has a class of that name, as the lifter's scratch loader does, so the JVM is asked about the bytes
     * given. java.* is refused by defineClass (a SecurityException: the JVM's rejection).
     */
    static ClassLoader loader(Map<String, byte[]> classes, java.util.Set<String> own) {
        return new ClassLoader(ClassLoader.getPlatformClassLoader()) {
            @Override
            protected Class<?> loadClass(String n, boolean resolve) throws ClassNotFoundException {
                byte[] b = own.contains(n) ? classes.get(n) : null;
                if (b == null) return super.loadClass(n, resolve);
                synchronized (getClassLoadingLock(n)) {
                    Class<?> c = findLoadedClass(n);
                    return c != null ? c : defineClass(n, b, 0, b.length);
                }
            }

            @Override
            protected Class<?> findClass(String n) throws ClassNotFoundException {
                byte[] b = classes.get(n);
                if (b == null) throw new ClassNotFoundException(n);
                return defineClass(n, b, 0, b.length);
            }
        };
    }

    /** "ok <value>", "throws <class>", or "error <throwable>" when the class does not load, link or initialize. */
    static String invoke(Map<String, byte[]> classes, String cls, String name, Object... args) {
        return invoke(classes, java.util.Set.of(cls), cls, name, args);
    }

    static String invoke(Map<String, byte[]> classes, java.util.Set<String> own, String cls, String name, Object... args) {
        try {
            Class<?> c = Class.forName(cls, true, loader(classes, own));
            for (Method m : c.getDeclaredMethods()) {
                if (m.getName().equals(name) && m.getParameterCount() == args.length) {
                    m.setAccessible(true);
                    return "ok " + m.invoke(null, args);
                }
            }
            return "error no method " + name;
        } catch (InvocationTargetException e) {
            return "throws " + e.getCause().getClass().getName();
        } catch (Throwable t) {
            return "error " + t.getClass().getName() + (t.getMessage() == null ? "" : ": " + t.getMessage().lines().findFirst().orElse(""));
        }
    }

    static String brief(String s) { return s.length() <= 200 ? s : s.substring(0, 200) + " ..."; }

    // ------------------------------------------------------------------ helpers: javac in process

    static Map<String, byte[]> compile(Path java) throws Exception {
        return compile(java.toString(), Files.readString(java, StandardCharsets.UTF_8));
    }

    static Map<String, byte[]> compile(String unit, String src) throws Exception {
        JavaCompiler jc = ToolProvider.getSystemJavaCompiler();
        Map<String, ByteArrayOutputStream> out = new LinkedHashMap<>();
        StandardJavaFileManager std = jc.getStandardFileManager(null, null, null);
        JavaFileManager fm = new ForwardingJavaFileManager<StandardJavaFileManager>(std) {
            @Override
            public JavaFileObject getJavaFileForOutput(Location l, String name, JavaFileObject.Kind k, FileObject s) {
                ByteArrayOutputStream b = new ByteArrayOutputStream();
                out.put(name, b);
                return new SimpleJavaFileObject(URI.create("mem:///" + name.replace('.', '/') + ".class"), k) {
                    @Override
                    public OutputStream openOutputStream() { return b; }
                };
            }
        };
        String stem = unit.endsWith(".java") ? Path.of(unit).getFileName().toString().replaceAll("\\.java$", "") : unit.substring(unit.lastIndexOf('.') + 1);
        JavaFileObject f = new SimpleJavaFileObject(URI.create("mem:///" + stem + ".java"), JavaFileObject.Kind.SOURCE) {
            @Override
            public CharSequence getCharContent(boolean ignore) { return src; }
        };
        StringWriter err = new StringWriter();
        if (!jc.getTask(err, fm, null, List.of("--release", "21", "-g"), null, List.of(f)).call()) throw new IllegalStateException("javac failed on " + unit + ":\n" + err);
        Map<String, byte[]> classes = new TreeMap<>();
        out.forEach((k, v) -> classes.put(k, v.toByteArray()));
        return classes;
    }
}
