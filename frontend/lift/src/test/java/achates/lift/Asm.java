package achates.lift;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.function.Consumer;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** Classes assembled with ASM's {@code ClassWriter}, for bytecode that {@code javac} does not write. */
final class Asm {
    private final String internalName;
    private final ClassWriter cw;
    private boolean done;

    Asm(String className) {
        this(className, false);
    }

    /** {@code frames}: ASM computes the StackMapTable (a version-21 class with a branch needs one); the code must be reachable. */
    Asm(String className, boolean frames) {
        this(className, frames, Opcodes.V21);
    }

    /** A class of the given version; below version 50 (no StackMapTable) the code may have instructions that nothing reaches. */
    Asm(String className, boolean frames, int version) {
        this(className, frames, version, Opcodes.ACC_PUBLIC, "java/lang/Object");
    }

    /** A class with the given access flags and superclass (an interface has {@code ACC_INTERFACE | ACC_ABSTRACT} and {@code java/lang/Object}). */
    Asm(String className, boolean frames, int version, int classAccess, String superName) {
        this.internalName = className.replace('.', '/');
        this.cw = new ClassWriter(frames && version >= Opcodes.V1_6 ? ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS : ClassWriter.COMPUTE_MAXS);
        cw.visit(version, classAccess, internalName, null, superName, null);
    }

    /** The writer, for what the helper has no method for (a nest host, a native method). */
    ClassWriter writer() {
        return cw;
    }

    /** A public static method; {@code body} writes its instructions (no return is added). */
    Asm method(String name, String desc, Consumer<MethodVisitor> body) {
        return method(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, name, desc, body);
    }

    Asm method(int access, String name, String desc, Consumer<MethodVisitor> body) {
        MethodVisitor mv = cw.visitMethod(access, name, desc, null, null);
        mv.visitCode();
        body.accept(mv);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        return this;
    }

    /** The class file, by binary name. */
    Map<String, byte[]> classes() {
        if (!done) {
            cw.visitEnd();
            done = true;
        }
        Map<String, byte[]> m = new LinkedHashMap<>();
        m.put(internalName.replace('/', '.'), cw.toByteArray());
        return m;
    }

    /** {@code id} of a method of this class. */
    String id(String name, String desc) {
        return internalName.replace('/', '.') + "#" + name + desc;
    }
}
