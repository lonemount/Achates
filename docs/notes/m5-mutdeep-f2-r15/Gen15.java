// P40's generated plant (architect, M5-mutdeep-f2 round 15): with ASM, the forms of reference to result code that javac does not emit, in
// one class achates/cli/Gen15, written to <dir>/achates/cli/Gen15.class and never loaded: an ldc of a method handle to
// Harness.runOperation; an invokedynamic whose bootstrap argument is a handle to Diff.run; an ldc of a dynamic constant whose bootstrap
// argument is a handle to Harness.runVectors; a constant-pool entry naming Harness.run that no instruction reaches; a string "runVectors".
// java -cp <asm jar> Gen15.java <dir>
import java.nio.file.Files;
import java.nio.file.Path;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.Handle;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

public class Gen15 {
  public static void main(String[] a) throws Exception {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(Opcodes.V21, Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, "achates/cli/Gen15", null, "java/lang/Object", null);
    String h = "achates/conformance/Harness", op = "achates/conformance/OpResult";
    Handle runOperation = new Handle(Opcodes.H_INVOKEVIRTUAL, h, "runOperation", "(Ljava/lang/String;)L" + op + ";", false);
    Handle runVectors = new Handle(Opcodes.H_INVOKEVIRTUAL, h, "runVectors", "()L" + op + ";", false);
    Handle diffRun = new Handle(Opcodes.H_INVOKEVIRTUAL, "achates/diff/Diff", "run", "(Ljava/util/List;)Ljava/util/List;", false);
    Handle constant = new Handle(Opcodes.H_INVOKESTATIC, "java/lang/invoke/ConstantBootstraps", "invoke",
        "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/invoke/MethodHandle;[Ljava/lang/Object;)Ljava/lang/Object;", false);
    Handle bootstrap = new Handle(Opcodes.H_INVOKESTATIC, "java/lang/invoke/StringConcatFactory", "makeConcatWithConstants",
        "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite;", false);
    MethodVisitor m = cw.visitMethod(Opcodes.ACC_STATIC, "plant", "()V", null, null);
    m.visitCode();
    m.visitLdcInsn(runOperation); m.visitInsn(Opcodes.POP);
    m.visitInvokeDynamicInsn("x", "()Ljava/lang/String;", bootstrap, "\u0002", diffRun); m.visitInsn(Opcodes.POP);
    m.visitLdcInsn(new ConstantDynamic("c", "Ljava/lang/Object;", constant, runVectors)); m.visitInsn(Opcodes.POP);
    m.visitLdcInsn("runVectors"); m.visitInsn(Opcodes.POP);
    m.visitInsn(Opcodes.RETURN);
    m.visitMaxs(0, 0);
    m.visitEnd();
    cw.newMethod(h, "run", "(Ljava/util/List;Z)Ljava/util/List;", false);
    cw.visitEnd();
    Path out = Path.of(a[0], "achates/cli/Gen15.class");
    Files.createDirectories(out.getParent());
    Files.write(out, cw.toByteArray());
  }
}
