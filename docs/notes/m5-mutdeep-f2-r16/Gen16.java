// P45's generated plants (architect, M5-mutdeep-f2 round 16): with ASM, the shapes javac does not emit.
//   java -cp <asm jar> Gen16.java classes <dir>      writes <dir>/achates/cli/Gen16.class: a bridge-flagged (and synthetic) static method
//                                                     operation(Harness, String) that invokes Harness.runOperation (the bracketing method's name
//                                                     and descriptor in another class), and a method wrongDesc that invokes
//                                                     Harness.runOperation(I)OpResult, a name of R with a descriptor that is not R's; and
//                                                     <dir>/achates/cli/Gen16B.class, whose operation(Harness, String) is a bridge method
//                                                     (named as bracketing, the listing must stop)
//   java -cp <asm jar> Gen16.java harness <in> <dir> reads Harness.class from <in> (a directory holding achates/conformance/Harness.class) and
//                                                     writes it to <dir> with one method added, runOperation(I)Lachates/conformance/OpResult;
//                                                     (an overload of a target's name on the hashed side: the listing must stop, K (a) differ)
import java.nio.file.Files;
import java.nio.file.Path;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

public class Gen16 {
  static final String H = "achates/conformance/Harness", OP = "Lachates/conformance/OpResult;";
  static final String DESC = "(L" + H + ";Ljava/lang/String;)" + OP;

  static void invokeTarget(MethodVisitor m, String desc, boolean intArg) {
    m.visitCode();
    m.visitVarInsn(Opcodes.ALOAD, 0);
    if (intArg) m.visitInsn(Opcodes.ICONST_0); else m.visitVarInsn(Opcodes.ALOAD, 1);
    m.visitMethodInsn(Opcodes.INVOKEVIRTUAL, H, "runOperation", desc, false);
    m.visitInsn(Opcodes.ARETURN);
    m.visitMaxs(0, 0);
    m.visitEnd();
  }

  static void write(Path dir, String name, byte[] b) throws Exception {
    Path out = dir.resolve(name + ".class");
    Files.createDirectories(out.getParent());
    Files.write(out, b);
  }

  public static void main(String[] a) throws Exception {
    if (a[0].equals("classes")) {
      Path dir = Path.of(a[1]);
      ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
      cw.visit(Opcodes.V21, Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, "achates/cli/Gen16", null, "java/lang/Object", null);
      invokeTarget(cw.visitMethod(Opcodes.ACC_STATIC | Opcodes.ACC_BRIDGE | Opcodes.ACC_SYNTHETIC, "operation", DESC, null, null), "(Ljava/lang/String;)" + OP, false);
      invokeTarget(cw.visitMethod(Opcodes.ACC_STATIC, "wrongDesc", "(L" + H + ";)" + OP, null, null), "(I)" + OP, true);
      cw.visitEnd();
      write(dir, "achates/cli/Gen16", cw.toByteArray());
      cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
      cw.visit(Opcodes.V21, Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, "achates/cli/Gen16B", null, "java/lang/Object", null);
      invokeTarget(cw.visitMethod(Opcodes.ACC_STATIC | Opcodes.ACC_BRIDGE, "operation", DESC, null, null), "(Ljava/lang/String;)" + OP, false);
      cw.visitEnd();
      write(dir, "achates/cli/Gen16B", cw.toByteArray());
    } else if (a[0].equals("harness")) {
      byte[] in = Files.readAllBytes(Path.of(a[1], H + ".class"));
      ClassReader r = new ClassReader(in);
      ClassWriter cw = new ClassWriter(r, 0);
      r.accept(cw, 0);
      MethodVisitor m = cw.visitMethod(Opcodes.ACC_PUBLIC, "runOperation", "(I)" + OP, null, null);
      m.visitCode();
      m.visitInsn(Opcodes.ACONST_NULL);
      m.visitInsn(Opcodes.ARETURN);
      m.visitMaxs(1, 2);
      m.visitEnd();
      cw.visitEnd();
      write(Path.of(a[2]), H, cw.toByteArray());
    } else {
      throw new IllegalArgumentException(a[0]);
    }
  }
}
