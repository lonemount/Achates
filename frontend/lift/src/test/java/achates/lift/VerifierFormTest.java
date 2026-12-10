package achates.lift;

import static org.junit.jupiter.api.Assertions.*;
import static org.objectweb.asm.Opcodes.*;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;

/** Step 2's F1: the eleven Form1f1 byte shapes, plus every Object method declared static. */
@Tag("fast")
class VerifierFormTest {
    private static final String P = "s2/";
    record Shape(String name, boolean itf, boolean broken) {}

    static List<Shape> shapes() {
        List<Shape> out = new ArrayList<>();
        for (String n : List.of("Own", "OwnPriv", "SubPs", "SubPi", "SubProt", "q/SubPkg", "Ifc", "Plain", "OwnPi", "OwnBad", "OwnPiBad", "AllStatic")) {
            out.add(new Shape(n, n.equals("Ifc"), n.endsWith("Bad")));
        }
        return out;
    }

    @ParameterizedTest
    @MethodSource("shapes")
    void theJvmLinkAndEveryLifterEntryAgree(Shape shape) throws Exception {
        Map<String, byte[]> classes = classes();
        String t = P + shape.name();
        Plain loader = new Plain(classes);
        if (shape.broken()) {
            assertThrows(VerifyError.class, () -> Class.forName(World.binary(t), true, loader));
        } else {
            Class<?> c = Class.forName(World.binary(t), true, loader);
            assertEquals(value(shape), c.getMethod("s").invoke(null));
            if (!shape.itf()) {
                Class<?> u = Class.forName("s2.U", true, loader);
                Object o = c.getConstructor().newInstance();
                String simple = simple(shape);
                assertEquals(1, u.getMethod("new" + simple).invoke(null));
                assertEquals(0, u.getMethod("get" + simple, c).invoke(null, o));
                u.getMethod("put" + simple, c).invoke(null, o);
                assertEquals(5, c.getField("x").get(o));
            }
        }
        JvmVerifier.Result link = VerifierShapes.verifier(classes).link(World.binary(t));
        assertEquals(shape.broken() ? JvmVerifier.Outcome.NOT_LINKED : JvmVerifier.Outcome.LINKED, link.outcome());
        if (shape.broken()) {
            assertInstanceOf(IllegalAccessException.class, link.failure());
            assertInstanceOf(VerifyError.class, link.failure().getCause());
        } else {
            assertInstanceOf(NoSuchMethodException.class, link.failure());
            assertInstanceOf(NoSuchMethodError.class, link.failure().getCause());
        }
        for (String id : entries(shape)) {
            if (shape.broken() && id.startsWith(World.binary(t) + "#")) {
                LiftFailure failure = assertThrows(LiftFailure.class,
                        () -> Lifter.liftBlocks(ClassPath.ofClasses(classes), List.of(id), Ir.Compiler.assembler, false));
                assertTrue(failure.getMessage().contains(id));
                assertInstanceOf(IllegalAccessException.class, failure.getCause());
                assertInstanceOf(VerifyError.class, failure.getCause().getCause());
            } else {
                BlockForm.Method method = Lifter.liftBlocks(ClassPath.ofClasses(classes), List.of(id), Ir.Compiler.assembler, false).getFirst();
                if (shape.broken()) {
                    var refused = assertInstanceOf(BlockForm.Refused.class, method);
                    String instruction = id.contains("#new") ? "new" : id.contains("#get") ? "getfield" : "putfield";
                    assertEquals(List.of("UNSUPPORTED_INSN:" + instruction), refused.record().reasons().stream()
                            .map(r -> r.code() + r.detail().map(d -> ":" + d).orElse("")).toList());
                } else { assertInstanceOf(BlockForm.Lifted.class, method, id); }
            }
        }
    }

    @Test
    void g5SeparatesTheTwoImmediateAnswersAndRejectsEveryOtherEnd() {
        assertEquals(JvmVerifier.Outcome.TOOL, JvmVerifier.classify(JvmVerifier.Phase.LINK, null));
        for (Throwable cause : List.of(new NoSuchMethodError(), new VerifyError(), new NoClassDefFoundError(), new NoSuchFieldError())) {
            NoSuchMethodException missing = new NoSuchMethodException(); missing.initCause(cause);
            assertEquals(cause instanceof NoSuchMethodError ? JvmVerifier.Outcome.LINKED : JvmVerifier.Outcome.TOOL,
                    JvmVerifier.classify(JvmVerifier.Phase.LINK, missing));
            IllegalAccessException no = new IllegalAccessException(); no.initCause(cause);
            assertEquals(JvmVerifier.Outcome.NOT_LINKED, JvmVerifier.classify(JvmVerifier.Phase.LINK, no));
        }
        for (Throwable other : List.of(new NoSuchMethodException(), new IllegalAccessException(),
                new NoSuchFieldException(), new RuntimeException(), new AssertionError())) {
            assertEquals(JvmVerifier.Outcome.TOOL, JvmVerifier.classify(JvmVerifier.Phase.LINK, other));
        }
        for (boolean linked : List.of(false, true)) {
            for (int location = 0; location < 3; location++) {
                Throwable cause = linked ? new NoSuchMethodError() : new VerifyError();
                Throwable top = linked ? new NoSuchMethodException() : new IllegalAccessException();
                top.initCause(cause);
                VirtualMachineError vm = new InternalError();
                if (location == 0) { top = vm; }
                else if (location == 1) { cause.initCause(new RuntimeException(vm)); }
                else { top.addSuppressed(new RuntimeException(vm)); vm.addSuppressed(top); }
                assertEquals(JvmVerifier.Outcome.TOOL, JvmVerifier.classify(JvmVerifier.Phase.LINK, top));
            }
        }
    }

    @Test
    void theFourthCheckMeasuresThePremiseAndFailsClosedOnEveryOtherAnswer() {
        assertNull(JvmVerifier.measureLinkName());
        assertNull(JvmVerifier.problem());
        assertNull(JvmVerifier.linkNameProblem(new ClassFormatError()));
        assertTrue(JvmVerifier.linkNameProblem(null).contains("declares a method named achates;link"));
        for (Throwable failure : List.of(new VerifyError(), new RuntimeException(), new InternalError())) {
            assertNotNull(JvmVerifier.linkNameProblem(failure));
        }
        ClassFormatError format = new ClassFormatError();
        format.addSuppressed(new OutOfMemoryError());
        assertNotNull(JvmVerifier.linkNameProblem(format));
    }

    @Test
    void imageClassesUseTheSamePairAndAnUnexportedImageClassStopsTheTool() throws Exception {
        JvmVerifier verifier = VerifierShapes.verifier(Map.of());
        JvmVerifier.Result linked = verifier.link("java.lang.IllegalStateException");
        assertEquals(JvmVerifier.Outcome.LINKED, linked.outcome());
        assertInstanceOf(NoSuchMethodException.class, linked.failure());
        assertInstanceOf(NoSuchMethodError.class, linked.failure().getCause());
        JvmVerifier.Result hidden = verifier.link("sun.security.util.Debug");
        assertEquals(JvmVerifier.Outcome.TOOL, hidden.outcome());
        assertInstanceOf(IllegalAccessException.class, hidden.failure());
        assertNull(hidden.failure().getCause());
        ClassWriter cw = new ClassWriter(0);
        cw.visit(V17, ACC_PUBLIC | ACC_SUPER, P + "ImageReader", null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "()I", null, null);
        mv.visitCode(); mv.visitTypeInsn(NEW, "java/lang/IllegalStateException"); mv.visitInsn(POP);
        mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); mv.visitMaxs(1, 0); mv.visitEnd(); cw.visitEnd();
        assertInstanceOf(BlockForm.Lifted.class, Lifter.liftBlocks(ClassPath.ofClasses(Map.of("s2.ImageReader", cw.toByteArray())),
                List.of("s2.ImageReader#m()I"), Ir.Compiler.assembler, false).getFirst());
    }

    private static String simple(Shape s) { return s.name().substring(s.name().lastIndexOf('/') + 1); }
    private static int value(Shape s) { return shapes().indexOf(s) + 2; }
    private static List<String> entries(Shape s) {
        List<String> ids = new ArrayList<>();
        if (!s.itf()) {
            ids.add("s2.U#new" + simple(s) + "()I");
            ids.add("s2.U#get" + simple(s) + "(L" + P + s.name() + ";)I");
            ids.add("s2.U#put" + simple(s) + "(L" + P + s.name() + ";)V");
        }
        ids.add(World.binary(P + s.name()) + "#s()I");
        return ids;
    }

    private static Map<String, byte[]> classes() {
        Map<String, byte[]> out = new TreeMap<>();
        out.put("s2.Own", cls(P + "Own", "java/lang/Object", ACC_PUBLIC | ACC_STATIC, 2));
        out.put("s2.OwnPriv", cls(P + "OwnPriv", "java/lang/Object", ACC_PRIVATE | ACC_STATIC, 3));
        for (String[] base : new String[][]{{"Ps", "SubPs"}, {"Pi", "SubPi"}, {"Prot", "SubProt"}, {"Pkg", "q/SubPkg"}}) {
            int flags = switch (base[0]) { case "Ps" -> ACC_PRIVATE | ACC_STATIC; case "Pi" -> ACC_PRIVATE;
                case "Prot" -> ACC_PROTECTED | ACC_STATIC; default -> ACC_STATIC; };
            out.put("s2.Base" + base[0], cls(P + "Base" + base[0], "java/lang/Object", flags, -1));
            Shape s = shapes().stream().filter(x -> x.name().equals(base[1])).findFirst().orElseThrow();
            out.put(World.binary(P + s.name()), cls(P + s.name(), P + "Base" + base[0], -1, value(s)));
        }
        ClassWriter iface = new ClassWriter(0);
        iface.visit(V17, ACC_PUBLIC | ACC_INTERFACE | ACC_ABSTRACT, P + "Ifc", null, "java/lang/Object", null);
        getClassMethod(iface, ACC_PUBLIC | ACC_STATIC); constant(iface, 8); iface.visitEnd();
        out.put("s2.Ifc", iface.toByteArray());
        out.put("s2.Plain", cls(P + "Plain", "java/lang/Object", -1, 9));
        out.put("s2.OwnPi", cls(P + "OwnPi", "java/lang/Object", ACC_PRIVATE, 10));
        out.put("s2.OwnBad", bad(cls(P + "OwnBad", "java/lang/Object", ACC_PUBLIC | ACC_STATIC, 11)));
        out.put("s2.OwnPiBad", bad(cls(P + "OwnPiBad", "java/lang/Object", ACC_PRIVATE, 12)));
        out.put("s2.AllStatic", allStatic());
        out.put("s2.U", reader());
        return out;
    }

    // ClassWriter(0), versions, flags, instruction order and maxs match Form1f1's eleven shapes.
    private static byte[] cls(String name, String parent, int flags, int k) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(V17, ACC_PUBLIC | ACC_SUPER, name, null, parent, null);
        cw.visitField(ACC_PUBLIC, "x", "I", null, null).visitEnd();
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode(); mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, parent, "<init>", "()V", false);
        mv.visitInsn(RETURN); mv.visitMaxs(1, 1); mv.visitEnd();
        if (flags != -1) { getClassMethod(cw, flags); }
        if (k != -1) { constant(cw, k); }
        cw.visitEnd(); return cw.toByteArray();
    }

    private static byte[] bad(byte[] bytes) {
        ClassWriter cw = new ClassWriter(0);
        new ClassReader(bytes).accept(new ClassVisitor(ASM9, cw) {
            @Override public void visitEnd() {
                MethodVisitor mv = cv.visitMethod(ACC_PUBLIC | ACC_STATIC, "bad", "()I", null, null);
                mv.visitCode(); mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IRETURN); mv.visitMaxs(1, 0); mv.visitEnd();
                super.visitEnd();
            }
        }, 0);
        return cw.toByteArray();
    }
    private static void getClassMethod(ClassWriter cw, int flags) {
        MethodVisitor mv = cw.visitMethod(flags, "getClass", "()Ljava/lang/Class;", null, null);
        mv.visitCode(); mv.visitInsn(ACONST_NULL); mv.visitInsn(ARETURN);
        mv.visitMaxs(1, (flags & ACC_STATIC) != 0 ? 0 : 1); mv.visitEnd();
    }
    private static void constant(ClassWriter cw, int k) {
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "s", "()I", null, null);
        mv.visitCode(); mv.visitIntInsn(BIPUSH, k); mv.visitInsn(IRETURN); mv.visitMaxs(1, 0); mv.visitEnd();
    }
    private static byte[] reader() {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(V17, ACC_PUBLIC | ACC_SUPER, P + "U", null, "java/lang/Object", null);
        for (Shape s : shapes()) {
            if (s.itf()) { continue; }
            String t = P + s.name();
            MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "new" + simple(s), "()I", null, null);
            mv.visitCode(); mv.visitTypeInsn(NEW, t); mv.visitInsn(POP); mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN);
            mv.visitMaxs(1, 0); mv.visitEnd();
            mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "get" + simple(s), "(L" + t + ";)I", null, null);
            mv.visitCode(); mv.visitVarInsn(ALOAD, 0); mv.visitFieldInsn(GETFIELD, t, "x", "I"); mv.visitInsn(IRETURN);
            mv.visitMaxs(1, 1); mv.visitEnd();
            mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "put" + simple(s), "(L" + t + ";)V", null, null);
            mv.visitCode(); mv.visitVarInsn(ALOAD, 0); mv.visitInsn(ICONST_5); mv.visitFieldInsn(PUTFIELD, t, "x", "I"); mv.visitInsn(RETURN);
            mv.visitMaxs(2, 1); mv.visitEnd();
        }
        cw.visitEnd(); return cw.toByteArray();
    }
    private static byte[] allStatic() {
        ClassWriter cw = new ClassWriter(0);
        new ClassReader(cls(P + "AllStatic", "java/lang/Object", -1, 13)).accept(cw, 0);
        String[][] methods = {{"getClass", "()Ljava/lang/Class;"}, {"hashCode", "()I"}, {"equals", "(Ljava/lang/Object;)Z"},
                {"clone", "()Ljava/lang/Object;"}, {"toString", "()Ljava/lang/String;"}, {"notify", "()V"}, {"notifyAll", "()V"},
                {"wait", "()V"}, {"wait", "(J)V"}, {"wait", "(JI)V"}, {"finalize", "()V"}};
        for (String[] method : methods) {
            MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, method[0], method[1], null, null);
            mv.visitCode();
            char r = method[1].charAt(method[1].indexOf(')') + 1);
            if (r == 'V') { mv.visitInsn(RETURN); }
            else if (r == 'I' || r == 'Z') { mv.visitInsn(ICONST_0); mv.visitInsn(IRETURN); }
            else { mv.visitInsn(ACONST_NULL); mv.visitInsn(ARETURN); }
            mv.visitMaxs(1, 4); mv.visitEnd();
        }
        cw.visitEnd(); return cw.toByteArray();
    }
    private static final class Plain extends ClassLoader {
        private final Map<String, byte[]> classes;
        Plain(Map<String, byte[]> classes) { super(ClassLoader.getPlatformClassLoader()); this.classes = classes; }
        @Override protected Class<?> findClass(String name) throws ClassNotFoundException {
            byte[] bytes = classes.get(name);
            if (bytes == null) { throw new ClassNotFoundException(name); }
            return defineClass(name, bytes, 0, bytes.length);
        }
    }
}
