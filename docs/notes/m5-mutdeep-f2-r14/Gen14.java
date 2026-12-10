// P39's generated plant (architect, M5-mutdeep-f2 round 14): with ASM, the forms of reference that javac never emits, in one class
// achates/cli/Gen14, written to <dir>/achates/cli/Gen14.class and never loaded: an ldc of a method handle to OpResult.asCached; an
// invokedynamic whose bootstrap argument is a handle to EvidenceJudge.run; an ldc of a dynamic constant whose bootstrap argument is a
// handle to MethodResult.asCached; a constant-pool entry naming OpResult.withCached that no instruction reaches; a string "asCached".
// java -cp <asm jar> Gen14.java <dir>
import java.nio.file.Files;
import java.nio.file.Path;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.Handle;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

public class Gen14 {
  public static void main(String[] a) throws Exception {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(Opcodes.V21, Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, "achates/cli/Gen14", null, "java/lang/Object", null);
    String op = "achates/conformance/OpResult", mr = "achates/diff/MethodResult";
    Handle opAsCached = new Handle(Opcodes.H_INVOKEVIRTUAL, op, "asCached", "()L" + op + ";", false);
    Handle mrAsCached = new Handle(Opcodes.H_INVOKEVIRTUAL, mr, "asCached", "()L" + mr + ";", false);
    Handle run = new Handle(Opcodes.H_INVOKEVIRTUAL, "achates/cli/EvidenceJudge", "run",
        "(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lachates/evidence/MonitorRun$Options;)Lachates/evidence/MonitorRun$Result;", false);
    Handle constant = new Handle(Opcodes.H_INVOKESTATIC, "java/lang/invoke/ConstantBootstraps", "invoke",
        "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/invoke/MethodHandle;[Ljava/lang/Object;)Ljava/lang/Object;", false);
    Handle bootstrap = new Handle(Opcodes.H_INVOKESTATIC, "java/lang/invoke/StringConcatFactory", "makeConcatWithConstants",
        "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite;", false);
    MethodVisitor m = cw.visitMethod(Opcodes.ACC_STATIC, "plant", "()V", null, null);
    m.visitCode();
    m.visitLdcInsn(opAsCached); m.visitInsn(Opcodes.POP);
    m.visitInvokeDynamicInsn("x", "()Ljava/lang/String;", bootstrap, "\u0002", run); m.visitInsn(Opcodes.POP);
    m.visitLdcInsn(new ConstantDynamic("c", "Ljava/lang/Object;", constant, mrAsCached)); m.visitInsn(Opcodes.POP);
    m.visitLdcInsn("asCached"); m.visitInsn(Opcodes.POP);
    m.visitInsn(Opcodes.RETURN);
    m.visitMaxs(0, 0);
    m.visitEnd();
    cw.newMethod(op, "withCached", "(Z)L" + op + ";", false);
    cw.visitEnd();
    Path out = Path.of(a[0], "achates/cli/Gen14.class");
    Files.createDirectories(out.getParent());
    Files.write(out, cw.toByteArray());
  }
}
