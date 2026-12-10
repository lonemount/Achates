import achates.fixture.Compilers;
import java.nio.file.*;
import java.util.*;
import java.util.stream.*;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;
import org.objectweb.asm.util.*;

public class Probe {
  public static void main(String[] a) throws Exception {
    Path here = Path.of(a[0]);
    for (String[] c : new String[][] {{"kotlinc", "src/K.kt"}, {"javac", "src/J.java"}, {"ecj", "src/J.java"}}) {
      Path out = here.resolve("out-" + c[0]);
      Files.createDirectories(out);
      List<Compilers.Problem> ps = Compilers.compile(c[0], here.resolve(c[1]), out);
      for (Compilers.Problem p : ps) System.out.println("PROBLEM " + c[0] + " " + p.line() + " " + p.message());
      System.out.println("-- " + c[0]);
      List<Path> files;
      try (Stream<Path> s = Files.walk(out)) { files = s.filter(p -> p.toString().endsWith(".class")).sorted().toList(); }
      for (Path f : files) {
        ClassNode cn = new ClassNode();
        new ClassReader(Files.readAllBytes(f)).accept(cn, ClassReader.SKIP_FRAMES | ClassReader.SKIP_DEBUG);
        if (cn.name.endsWith("Kt")) continue;
        List<String> fl = new ArrayList<>();
        for (FieldNode fn : cn.fields) fl.add(((fn.access & Opcodes.ACC_STATIC) != 0 ? "static " : "") + fn.name + ":" + fn.desc);
        System.out.println("class " + cn.name + " v" + (cn.version & 0xffff) + " acc=0x" + Integer.toHexString(cn.access)
            + " super=" + cn.superName + " permitted=" + cn.permittedSubclasses + " fields=" + fl);
        for (MethodNode m : cn.methods) {
          if (!m.name.equals("<init>")) continue;
          StringBuilder sb = new StringBuilder();
          for (AbstractInsnNode i : m.instructions) {
            if (i.getOpcode() < 0) continue;
            Textifier t = new Textifier();
            i.accept(new TraceMethodVisitor(t));
            StringBuilder one = new StringBuilder();
            for (Object o : t.getText()) one.append(o.toString().trim());
            sb.append(one.toString().replaceAll("\\s+", " ")).append("; ");
          }
          System.out.println("  " + m.name + m.desc + " acc=0x" + Integer.toHexString(m.access) + " try=" + m.tryCatchBlocks.size() + ": " + sb);
        }
      }
    }
  }
}
