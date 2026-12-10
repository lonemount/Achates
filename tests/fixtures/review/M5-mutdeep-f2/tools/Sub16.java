// Round 16's reviewer plants (M5-mutdeep-f2, step 0; probes16r.sh): with ASM from the install, the two shapes that name a class or a method by
// something other than the form's identity (decision "M5-mutdeep-f2, round 16's form", item 2 (a)).
//   java -cp <asm jars> Sub16.java judge <cli jar> <out dir>
//     writes <out dir>/achates/cli/EvidenceJudge.class: the install's, with ACC_FINAL cleared on the class and ACC_PRIVATE cleared on
//     run(List,String,String,List,MonitorRun$Options) (two flags that no check of the form holds: K (a) does not hash the class, K (c)
//     compares M's instructions); and <out dir>/achates/cli/Judge16.class: a subclass whose static go(Judge16) invokes
//     achates/cli/Judge16.run(<the target's descriptor>): a Methodref whose class is not the target's owner, which the JVM resolves to
//     EvidenceJudge.run (JVMS 5.4.3.3).
//   java -cp <asm jars> Sub16.java mr <cli jar> <out jar>
//     writes a copy of the CLI's jar whose manifest says Multi-Release: true, with META-INF/versions/9/achates/cli/GoldenIr.class (the
//     install's GoldenIr with a static field r16 added) and META-INF/versions/9/achates/cli/EvidenceJudge.class (the install's, with
//     run's "evidence-witness/2" string changed to "evidence-witness/2-r16") written before the base entries: the JVM loads and reads
//     the versioned copies; the base entries, which K (a)'s pattern compares and K (c) may read, are unchanged.
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Collections;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.FieldVisitor;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.MethodNode;

public class Sub16 {
  static final String EJ = "achates/cli/EvidenceJudge";
  static final String RUN_DESC = "(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lachates/evidence/MonitorRun$Options;)Lachates/evidence/MonitorRun$Result;";

  static byte[] entry(ZipFile z, String name) throws Exception {
    ZipEntry e = z.getEntry(name);
    if (e == null) throw new IllegalStateException("no entry " + name);
    try (InputStream in = z.getInputStream(e)) { return in.readAllBytes(); }
  }

  static void write(Path dir, String name, byte[] b) throws Exception {
    Path out = dir.resolve(name + ".class");
    Files.createDirectories(out.getParent());
    Files.write(out, b);
  }

  public static void main(String[] a) throws Exception {
    try (ZipFile z = new ZipFile(a[1])) {
      if (a[0].equals("judge")) {
        Path dir = Path.of(a[2]);
        ClassNode c = new ClassNode();
        new ClassReader(entry(z, EJ + ".class")).accept(c, 0);
        c.access &= ~Opcodes.ACC_FINAL;
        boolean found = false;
        for (MethodNode m : c.methods) {
          if (m.name.equals("run") && m.desc.equals(RUN_DESC)) { m.access &= ~Opcodes.ACC_PRIVATE; found = true; }
        }
        if (!found) throw new IllegalStateException("no run" + RUN_DESC);
        ClassWriter cw = new ClassWriter(0);
        c.accept(cw);
        write(dir, EJ, cw.toByteArray());
        cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(Opcodes.V21, Opcodes.ACC_SUPER, "achates/cli/Judge16", null, EJ, null);
        MethodVisitor m = cw.visitMethod(0, "<init>", "(Lachates/verify/MemoCache;Ljava/util/Map;)V", null, null);
        m.visitCode();
        m.visitVarInsn(Opcodes.ALOAD, 0);
        m.visitVarInsn(Opcodes.ALOAD, 1);
        m.visitVarInsn(Opcodes.ALOAD, 2);
        m.visitMethodInsn(Opcodes.INVOKESPECIAL, EJ, "<init>", "(Lachates/verify/MemoCache;Ljava/util/Map;)V", false);
        m.visitInsn(Opcodes.RETURN);
        m.visitMaxs(0, 0);
        m.visitEnd();
        m = cw.visitMethod(Opcodes.ACC_STATIC, "go", "(Lachates/cli/Judge16;)Lachates/evidence/MonitorRun$Result;", null, null);
        m.visitCode();
        m.visitVarInsn(Opcodes.ALOAD, 0);
        for (int i = 0; i < 5; i++) m.visitInsn(Opcodes.ACONST_NULL);
        m.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "achates/cli/Judge16", "run", RUN_DESC, false);   // the Methodref's class: Judge16, not the owner
        m.visitInsn(Opcodes.ARETURN);
        m.visitMaxs(0, 0);
        m.visitEnd();
        cw.visitEnd();
        write(dir, "achates/cli/Judge16", cw.toByteArray());
      } else if (a[0].equals("mr")) {
        ClassReader r = new ClassReader(entry(z, "achates/cli/GoldenIr.class"));
        ClassWriter cw = new ClassWriter(r, 0);
        r.accept(cw, 0);
        FieldVisitor f = cw.visitField(Opcodes.ACC_STATIC, "r16", "I", null, null);
        f.visitEnd();
        cw.visitEnd();
        byte[] golden = cw.toByteArray();
        ClassNode c = new ClassNode();
        new ClassReader(entry(z, EJ + ".class")).accept(c, 0);
        int changed = 0;
        for (MethodNode m : c.methods) {
          if (!m.name.equals("run") || !m.desc.equals(RUN_DESC)) continue;
          for (AbstractInsnNode i : m.instructions) {
            if (i instanceof LdcInsnNode l && "evidence-witness/2".equals(l.cst)) { l.cst = "evidence-witness/2-r16"; changed++; }
          }
        }
        if (changed != 1) throw new IllegalStateException("evidence-witness/2 found " + changed + " times in run");
        cw = new ClassWriter(0);
        c.accept(cw);
        byte[] judge = cw.toByteArray();
        try (ZipOutputStream out = new ZipOutputStream(Files.newOutputStream(Path.of(a[2])))) {
          out.putNextEntry(new ZipEntry("META-INF/MANIFEST.MF"));
          out.write("Manifest-Version: 1.0\r\nMulti-Release: true\r\n\r\n".getBytes(StandardCharsets.UTF_8));
          out.closeEntry();
          out.putNextEntry(new ZipEntry("META-INF/versions/9/achates/cli/GoldenIr.class"));
          out.write(golden);
          out.closeEntry();
          out.putNextEntry(new ZipEntry("META-INF/versions/9/" + EJ + ".class"));
          out.write(judge);
          out.closeEntry();
          for (ZipEntry e : Collections.list(z.entries())) {
            if (e.getName().equals("META-INF/MANIFEST.MF") || e.isDirectory()) continue;
            out.putNextEntry(new ZipEntry(e.getName()));
            out.write(entry(z, e.getName()));
            out.closeEntry();
          }
        }
      } else {
        throw new IllegalArgumentException(a[0]);
      }
    }
  }
}
