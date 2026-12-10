// P48's generated plants (architect, M5-mutdeep-f2 round 17): with ASM from the install, the class-file shapes the assumptions exclude,
// each written beneath <dir> as <binary name>.class and never installed.
//   java -cp <asm jars> Plant17.java judge-iface <cli jar> <dir>     EvidenceJudge with java/io/Serializable added to its interfaces
//   java -cp <asm jars> Plant17.java judge-super <cli jar> <dir>     EvidenceJudge whose superclass is java/lang/Thread
//   java -cp <asm jars> Plant17.java judge-sealed <cli jar> <dir>    EvidenceJudge not final, sealed with PermittedSubclasses [achates/cli/Judge17]
//   java -cp <asm jars> Plant17.java harness-nonfinal <conformance jar> <dir>   Harness with ACC_FINAL cleared
//   java -cp <asm jars> Plant17.java golden-nest <cli jar> <dir>     GoldenIr with achates/cli/Other17 added to NestMembers, and Other17 (NestHost GoldenIr)
//   java -cp <asm jars> Plant17.java native <dir>                    achates/cli/Native17 with a native method
//   java -cp <asm jars> Plant17.java version <dir> <major> <minor>   achates/cli/Ver17 of that class file version
//   java -cp <asm jars> Plant17.java handle <dir>                    achates/cli/Handle17 whose method ldc's a MethodHandle to ExtractionMemo.nestHash
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Handle;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;

public class Plant17 {
  static byte[] entry(String jar, String name) throws Exception {
    try (ZipFile z = new ZipFile(jar)) {
      ZipEntry e = z.getEntry(name);
      if (e == null) throw new IllegalStateException("no entry " + name);
      try (InputStream in = z.getInputStream(e)) { return in.readAllBytes(); }
    }
  }

  static ClassNode node(String jar, String name) throws Exception {
    ClassNode c = new ClassNode();
    new ClassReader(entry(jar, name + ".class")).accept(c, 0);
    return c;
  }

  static void write(Path dir, String name, byte[] b) throws Exception {
    Path out = dir.resolve(name + ".class");
    Files.createDirectories(out.getParent());
    Files.write(out, b);
  }

  static byte[] bytes(ClassNode c) {
    ClassWriter w = new ClassWriter(0);
    c.accept(w);
    return w.toByteArray();
  }

  public static void main(String[] a) throws Exception {
    String mode = a[0];
    switch (mode) {
      case "judge-iface" -> { ClassNode c = node(a[1], "achates/cli/EvidenceJudge"); c.interfaces.add("java/io/Serializable"); write(Path.of(a[2]), c.name, bytes(c)); }
      case "judge-super" -> { ClassNode c = node(a[1], "achates/cli/EvidenceJudge"); c.superName = "java/lang/Thread"; write(Path.of(a[2]), c.name, bytes(c)); }
      case "judge-sealed" -> {
        ClassNode c = node(a[1], "achates/cli/EvidenceJudge");
        c.access &= ~Opcodes.ACC_FINAL;
        c.permittedSubclasses = new java.util.ArrayList<>(java.util.List.of("achates/cli/Judge17"));
        write(Path.of(a[2]), c.name, bytes(c));
      }
      case "harness-nonfinal" -> { ClassNode c = node(a[1], "achates/conformance/Harness"); c.access &= ~Opcodes.ACC_FINAL; write(Path.of(a[2]), c.name, bytes(c)); }
      case "golden-nest" -> {
        ClassNode c = node(a[1], "achates/cli/GoldenIr");
        if (c.nestMembers == null) c.nestMembers = new java.util.ArrayList<>();
        c.nestMembers.add("achates/cli/Other17");
        write(Path.of(a[2]), c.name, bytes(c));
        ClassWriter w = new ClassWriter(0);
        w.visit(Opcodes.V21, Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, "achates/cli/Other17", null, "java/lang/Object", null);
        w.visitNestHost("achates/cli/GoldenIr");
        w.visitEnd();
        write(Path.of(a[2]), "achates/cli/Other17", w.toByteArray());
      }
      case "native" -> {
        ClassWriter w = new ClassWriter(0);
        w.visit(Opcodes.V21, Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, "achates/cli/Native17", null, "java/lang/Object", null);
        w.visitMethod(Opcodes.ACC_STATIC | Opcodes.ACC_NATIVE, "n", "()V", null, null).visitEnd();
        w.visitEnd();
        write(Path.of(a[1]), "achates/cli/Native17", w.toByteArray());
      }
      case "version" -> {
        int major = Integer.parseInt(a[2]), minor = Integer.parseInt(a[3]);
        ClassWriter w = new ClassWriter(0);
        w.visit((minor << 16) | major, Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, "achates/cli/Ver17", null, "java/lang/Object", null);
        w.visitEnd();
        write(Path.of(a[1]), "achates/cli/Ver17", w.toByteArray());
      }
      case "handle" -> {
        ClassWriter w = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        w.visit(Opcodes.V21, Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, "achates/cli/Handle17", null, "java/lang/Object", null);
        MethodVisitor m = w.visitMethod(Opcodes.ACC_STATIC, "h", "()Ljava/lang/invoke/MethodHandle;", null, null);
        m.visitCode();
        m.visitLdcInsn(new Handle(Opcodes.H_INVOKESTATIC, "achates/cli/ExtractionMemo", "nestHash", "(Ljava/lang/Class;)Ljava/lang/String;", false));
        m.visitInsn(Opcodes.ARETURN);
        m.visitMaxs(0, 0);
        m.visitEnd();
        w.visitEnd();
        write(Path.of(a[1]), "achates/cli/Handle17", w.toByteArray());
      }
      default -> throw new IllegalArgumentException(mode);
    }
  }
}
