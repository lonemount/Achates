package achates.lift;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.function.Consumer;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** Class-file shapes for G0–G7. No source or expected verdict fixture is read. */
final class VerifierShapes implements Opcodes {
    private VerifierShapes() {}
    static ClassWriter type(String name, int version, String parent, String... interfaces) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(version, ACC_PUBLIC | ACC_SUPER, name, null, parent, interfaces);
        return cw;
    }
    static ClassWriter itf(String name, String... interfaces) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(V21, ACC_PUBLIC | ACC_INTERFACE | ACC_ABSTRACT, name, null, "java/lang/Object", interfaces);
        return cw;
    }
    static void method(ClassWriter cw, int flags, String name, String desc, Consumer<MethodVisitor> code) {
        MethodVisitor mv = cw.visitMethod(flags, name, desc, null, null);
        mv.visitCode(); code.accept(mv); mv.visitMaxs(0, 0); mv.visitEnd();
    }
    static void scalar(ClassWriter cw) {
        method(cw, ACC_PUBLIC | ACC_STATIC, "m", "()I", mv -> { mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); });
    }
    static byte[] simple(String name, int version, String parent, String... interfaces) {
        ClassWriter cw = type(name, version, parent, interfaces); scalar(cw); return cw.toByteArray();
    }
    static void put(Map<String, byte[]> classes, String internal, byte[] bytes) { classes.put(World.binary(internal), bytes); }
    static Map<String, byte[]> chain(String prefix, int length, int methods) {
        Map<String, byte[]> classes = new LinkedHashMap<>();
        for (int i = 0; i < length; i++) {
            String name = prefix + i;
            ClassWriter cw = type(name, V21, i == 0 ? "java/lang/Object" : prefix + (i - 1));
            if (i == 0) { cw.visitField(ACC_PUBLIC, "x", "I", null, null).visitEnd(); }
            for (int j = 0; j < methods; j++) {
                method(cw, ACC_PUBLIC, "v" + i + "_" + j, "()I", mv -> { mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); });
            }
            scalar(cw); put(classes, name, cw.toByteArray());
        }
        return classes;
    }
    static Map<String, byte[]> interfaces(String prefix, int length) {
        Map<String, byte[]> classes = new LinkedHashMap<>();
        for (int i = 0; i < length; i++) {
            String n = prefix + i;
            put(classes, n, (i == 0 ? itf(n) : itf(n, prefix + (i - 1))).toByteArray());
        }
        put(classes, prefix + "C", simple(prefix + "C", V21, "java/lang/Object", prefix + (length - 1)));
        return classes;
    }
    static Map<String, byte[]> ladder(String prefix, int levels, int methods) {
        Map<String, byte[]> classes = new LinkedHashMap<>();
        ClassWriter root = itf(prefix + "R");
        for (int i = 0; i < methods; i++) {
            method(root, ACC_PUBLIC, "v" + i, "()I", mv -> { mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); });
        }
        put(classes, prefix + "R", root.toByteArray());
        for (int i = 0; i < levels; i++) {
            String[] supers = i == 0 ? new String[]{prefix + "R"} : new String[]{prefix + "A" + (i - 1), prefix + "B" + (i - 1)};
            put(classes, prefix + "A" + i, itf(prefix + "A" + i, supers).toByteArray());
            put(classes, prefix + "B" + i, itf(prefix + "B" + i, supers).toByteArray());
        }
        put(classes, prefix + "C", simple(prefix + "C", V21, "java/lang/Object", prefix + "A" + (levels - 1), prefix + "B" + (levels - 1)));
        return classes;
    }
    static JvmVerifier verifier(Map<String, byte[]> classes) throws LiftFailure {
        return new JvmVerifier(ClassPath.ofClasses(classes), classes);
    }
}
