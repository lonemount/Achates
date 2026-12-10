import java.nio.file.*;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;
/** Removes every `dup; invokestatic Intrinsics.checkNotNull(Object)V` pair from the named method: the bytecode a Java caller, or an
 *  assembler, writes when it returns a nullable result as a non-null one. Strip in.class out.class method */
public class Strip {
  public static void main(String[] a) throws Exception {
    ClassNode cn = new ClassNode();
    new ClassReader(Files.readAllBytes(Path.of(a[0]))).accept(cn, 0);
    int n = 0;
    for (MethodNode m : cn.methods) if (m.name.equals(a[2])) {
      for (AbstractInsnNode p = m.instructions.getFirst(); p != null; ) {
        AbstractInsnNode q = p.getNext();
        if (p instanceof MethodInsnNode mi && mi.owner.equals("kotlin/jvm/internal/Intrinsics") && mi.name.equals("checkNotNull") && mi.desc.equals("(Ljava/lang/Object;)V")) {
          AbstractInsnNode d = mi.getPrevious();
          if (d.getOpcode() == Opcodes.DUP) m.instructions.remove(d);
          m.instructions.remove(mi); n++;
        }
        p = q;
      }
    }
    System.out.println("stripped " + n + " checkNotNull call(s) from " + a[2]);
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cn.accept(cw);
    Files.createDirectories(Path.of(a[1]).getParent());
    Files.write(Path.of(a[1]), cw.toByteArray());
  }
}
