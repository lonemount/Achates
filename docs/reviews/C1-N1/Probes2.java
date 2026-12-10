package review;

import java.nio.file.Files;
import java.nio.file.Path;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.Handle;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * C1-N1's probes of F1's repair (0cc4b25f), "Step before round 1" in docs/reviews/C1-N1.md: one constructor per directory (a stop
 * ends a run), written with the pinned ASM and no computation (ClassWriter(0)), so every descriptor and max_stack reaches the lifter
 * as written. probe.sh gives each the record that docs/ir-spec.md gives it. Usage: Probes2 <out dir>
 */
public final class Probes2 {
    interface Body { void write(MethodVisitor mv); }

    public static void main(String[] args) throws Exception {
        Path out = Path.of(args[0]);
        // F1 stands with another input: a block of more than 65,536 stack values (ASM Frame's bound) in a constructor that a row of
        // step 1 or step 2 refuses. Offsets: aload_0 0, invokespecial 1, aload_0 4 and 5, 32,768 dup2 6 to 32,773, monitorenter 32,774
        write(out, "f1-deep", "p/Deep", 52, 65535, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); sup(mv);
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ALOAD, 0);
            for (int k = 0; k < 32768; k++) { mv.visitInsn(Opcodes.DUP2); }
            mv.visitInsn(Opcodes.MONITORENTER); mv.visitInsn(Opcodes.RETURN); });
        // the deep block first (two ints, 32,768 dup2 at 2 to 32,769), aconst_null 32,770, monitorexit 32,771, then aload_0 and the call
        write(out, "f1-deepj", "p/DeepJ", 52, 65535, mv -> {
            mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.ICONST_0);
            for (int k = 0; k < 32768; k++) { mv.visitInsn(Opcodes.DUP2); }
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.MONITOREXIT);
            mv.visitVarInsn(Opcodes.ALOAD, 0); sup(mv); mv.visitInsn(Opcodes.RETURN); });
        // the deep block in dead code after the return (iconst_0 at 5): step 1 finds nothing, step 2 refuses
        write(out, "f1-dead", "p/DeadD", 52, 65535, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); sup(mv); mv.visitInsn(Opcodes.RETURN);
            mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.ICONST_0);
            for (int k = 0; k < 32768; k++) { mv.visitInsn(Opcodes.DUP2); }
            mv.visitInsn(Opcodes.RETURN); });
        // the control: 65,536 values (32,767 dup2 at 6 to 32,772, monitorenter 32,773), inside ASM's bound
        write(out, "c-deep", "p/DeepC", 52, 65535, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); sup(mv);
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ALOAD, 0);
            for (int k = 0; k < 32767; k++) { mv.visitInsn(Opcodes.DUP2); }
            mv.visitInsn(Opcodes.MONITORENTER); mv.visitInsn(Opcodes.RETURN); });
        // F2: between `aload_0` and the call, an instruction whose descriptor JVMS 4.3 reads (its stack effect is defined: the receiver
        // entry stays `load this`) and which names a class 2.2 cannot write, so a row of step 1 refuses it
        write(out, "f2-lt", "p/Lt", 52, 2, mv -> {             // `<` in a class name: JVMS 4.2.1 allows it, 2.2 does not
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/Lt", "q", "()Lp/A<B;", false); mv.visitInsn(Opcodes.POP);
            sup(mv); mv.visitInsn(Opcodes.RETURN); });
        write(out, "f2-lts", "p/Lts", 52, 2, mv -> {           // a space in a parameter's class; the second load is its argument
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/Lts", "q", "(Lp/A B;)V", false);
            sup(mv); mv.visitInsn(Opcodes.RETURN); });
        write(out, "f2-ltg", "p/Ltg", 52, 2, mv -> {           // getstatic of such a field, popped
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitFieldInsn(Opcodes.GETSTATIC, "p/Ltg", "f", "Lp/A<B;"); mv.visitInsn(Opcodes.POP);
            sup(mv); mv.visitInsn(Opcodes.RETURN); });
        write(out, "f2-ltf", "p/Ltf", 52, 2, mv -> {           // putstatic of such a field (MUTABLE_STATIC, its own row)
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.ACONST_NULL);
            mv.visitFieldInsn(Opcodes.PUTSTATIC, "p/Ltf", "f", "Lp/A<B;");
            sup(mv); mv.visitInsn(Opcodes.RETURN); });
        Handle bsm = new Handle(Opcodes.H_INVOKESTATIC, "p/Ltd", "b",
                "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;", false);
        write(out, "f2-ltd", "p/Ltd", 55, 2, mv -> {           // ldc of a dynamic constant of such a type, popped
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitLdcInsn(new ConstantDynamic("c", "Lp/A<B;", bsm)); mv.visitInsn(Opcodes.POP);
            sup(mv); mv.visitInsn(Opcodes.RETURN); });
        // the control: the same as f2-lt with a descriptor 2.2 can write (no such callee: step 4's reason for q alone)
        write(out, "c-lt", "p/Ltok", 52, 2, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/Ltok", "q", "()Lp/A;", false); mv.visitInsn(Opcodes.POP);
            sup(mv); mv.visitInsn(Opcodes.RETURN); });
    }

    static void sup(MethodVisitor mv) { mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false); }

    static void write(Path out, String dir, String name, int version, int stack, Body body) throws Exception {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(version, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        body.write(mv);
        mv.visitMaxs(stack, 1);
        mv.visitEnd();
        cw.visitEnd();
        Path f = out.resolve(dir).resolve(name + ".class");
        Files.createDirectories(f.getParent());
        Files.write(f, cw.toByteArray());
    }
}
