// Round 17's reviewer plant (M5-mutdeep-f2, step 0; probes17r.sh, section keep): with ASM from the install, a copy of the CLI jar's
// achates/cli/EvidenceJudge.class whose keep method run(List,String,String,List,MonitorRun$Options) has one nop inserted before its first
// instruction: the instructions differ from main's (K (c)'s keep half, KeepCode11, must say DIFF), nothing else of the class moves (its
// flags, superclass, interfaces and run's flags and descriptor stay main's: Shape17 passes; K (a) does not hash it; the listing's verdicts
// stay the install's).
//   java -cp <asm jars> Keep17.java <cli jar> <out dir>
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.zip.ZipFile;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.InsnNode;
import org.objectweb.asm.tree.MethodNode;

public class Keep17 {
  static final String NAME = "achates/cli/EvidenceJudge",
      DESC = "(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lachates/evidence/MonitorRun$Options;)Lachates/evidence/MonitorRun$Result;";

  public static void main(String[] a) throws Exception {
    ClassNode c = new ClassNode();
    try (ZipFile z = new ZipFile(a[0]); InputStream in = z.getInputStream(z.getEntry(NAME + ".class"))) {
      new ClassReader(in.readAllBytes()).accept(c, 0);
    }
    int hit = 0;
    for (MethodNode m : c.methods) {
      if (!m.name.equals("run") || !m.desc.equals(DESC)) continue;
      m.instructions.insertBefore(m.instructions.getFirst(), new InsnNode(Opcodes.NOP));
      m.maxStack = Math.max(m.maxStack, 1);
      hit++;
    }
    ClassWriter w = new ClassWriter(0);
    c.accept(w);
    Path out = Path.of(a[1]).resolve(NAME + ".class");
    Files.createDirectories(out.getParent());
    Files.write(out, w.toByteArray());
    System.out.println("Keep17: " + hit + " method patched (a nop before run's first instruction), access 0x" + Integer.toHexString(c.access) + ", written " + out);
  }
}
