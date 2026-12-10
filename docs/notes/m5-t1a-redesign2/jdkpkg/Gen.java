import static org.objectweb.asm.Opcodes.*;
import org.objectweb.asm.*;
import java.nio.file.*;
public class Gen {
  public static void main(String[] a) throws Exception {
    for (String d : new String[] {"javax/sql/Tbl", "javax/sql/DataSource2"}) {
      ClassWriter cw = new ClassWriter(0);
      cw.visit(52, ACC_PUBLIC | ACC_SUPER, d, null, "java/lang/Object", null);
      cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[I", null, null).visitEnd();
      MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
      mv.visitCode(); mv.visitInsn(ICONST_1); mv.visitIntInsn(NEWARRAY, T_INT); mv.visitFieldInsn(PUTSTATIC, d, "T", "[I"); mv.visitInsn(RETURN); mv.visitMaxs(1, 0); mv.visitEnd();
      cw.visitEnd();
      Path p = Path.of("cp", d + ".class"); Files.createDirectories(p.getParent()); Files.write(p, cw.toByteArray());
    }
    // the reader, in a package of its own
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(52, ACC_PUBLIC | ACC_SUPER, "r/Reader", null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "main", "([Ljava/lang/String;)V", null, null);
    mv.visitCode();
    mv.visitFieldInsn(GETSTATIC, "java/lang/System", "out", "Ljava/io/PrintStream;");
    mv.visitFieldInsn(GETSTATIC, "javax/sql/Tbl", "T", "[I");
    mv.visitInsn(ARRAYLENGTH);
    mv.visitMethodInsn(INVOKEVIRTUAL, "java/io/PrintStream", "println", "(I)V", false);
    mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd(); cw.visitEnd();
    Path p = Path.of("cp", "r/Reader.class"); Files.createDirectories(p.getParent()); Files.write(p, cw.toByteArray());
  }
}
