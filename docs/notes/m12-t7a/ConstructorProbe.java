import achates.fixture.Compilers;
import java.nio.file.*;
import org.objectweb.asm.*;
public class ConstructorProbe {
  public static void main(String[] args) throws Exception {
    Path out = Path.of(args[1]);
    var errors = Compilers.compile("kotlinc", Path.of(args[0]), out);
    if (!errors.isEmpty()) throw new IllegalStateException(errors.toString());
    byte[] original = Files.readAllBytes(out.resolve("probe/C.class"));
    boolean[] stores = {false};
    new ClassReader(original).accept(new ClassVisitor(Opcodes.ASM9) {
      public MethodVisitor visitMethod(int access, String name, String desc, String sig, String[] ex) {
        if (!name.equals("<init>") || !desc.equals("()V")) return null;
        return new MethodVisitor(Opcodes.ASM9) {
          public void visitFieldInsn(int op, String owner, String name, String desc) {
            if (op == Opcodes.PUTFIELD && name.equals("child")) stores[0] = true;
          }
        };
      }
    }, 0);
    System.out.println("default constructor stores child: " + stores[0]);
    if (stores[0]) throw new IllegalStateException("probe needs the compiler to omit the default-null store");
    ClassWriter writer = new ClassWriter(0);
    new ClassReader(original).accept(new ClassVisitor(Opcodes.ASM9, writer) {
      public void visitEnd() {
        MethodVisitor m = super.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "(I)V", null, null);
        m.visitCode();
        m.visitVarInsn(Opcodes.ALOAD, 0);
        m.visitTypeInsn(Opcodes.NEW, "probe/B"); m.visitInsn(Opcodes.DUP);
        m.visitMethodInsn(Opcodes.INVOKESPECIAL, "probe/B", "<init>", "()V", false);
        m.visitFieldInsn(Opcodes.PUTFIELD, "probe/C", "child", "Lprobe/B;");
        m.visitVarInsn(Opcodes.ALOAD, 0);
        m.visitMethodInsn(Opcodes.INVOKESPECIAL, "probe/C", "<init>", "()V", false);
        m.visitInsn(Opcodes.RETURN); m.visitMaxs(3, 2); m.visitEnd(); super.visitEnd();
      }
    }, 0);
    Files.write(out.resolve("probe/C.class"), writer.toByteArray());
    ClassLoader loader = new ClassLoader(ConstructorProbe.class.getClassLoader()) {
      protected Class<?> findClass(String name) throws ClassNotFoundException {
        try { byte[] bytes = Files.readAllBytes(out.resolve(name.replace('.', '/') + ".class"));
          return defineClass(name, bytes, 0, bytes.length);
        } catch (Exception e) { throw new ClassNotFoundException(name, e); }
      }
    };
    Class<?> c = loader.loadClass("probe.C");
    Object value = c.getConstructor(int.class).newInstance(1);
    Object child = c.getField("child").get(value);
    boolean retained = child != null && child.getClass().getField("cells").get(child) == null;
    System.out.println("JVM preinitialized child retained: " + retained);
    if (!retained) throw new IllegalStateException("probe did not retain the preinitialized child");
  }
}
