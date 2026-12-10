import achates.fixture.Compilers;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.*;
import java.util.*;
import java.util.stream.*;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;
import org.objectweb.asm.util.*;

/**
 * M6-T4a, decision "M6-T4a-r2": what javac and ECJ write, with the fixture flags (achates.fixture.Compilers), for a sealed
 * hierarchy nested in a class outside it (Outer.java): each class's version, nest attributes, PermittedSubclasses and the code
 * of its constructors, then Outer.f run on the JVM. Argument: a directory holding src/Outer.java; the outputs go beside it.
 */
public class OuterProbe {
  public static void main(String[] a) throws Exception {
    Path here = Path.of(a[0]);
    for (String c : new String[] {"javac", "ecj"}) {
      Path out = here.resolve("outer-" + c);
      Files.createDirectories(out);
      List<Compilers.Problem> ps = Compilers.compile(c, here.resolve("src/Outer.java"), out);
      for (Compilers.Problem p : ps) System.out.println("PROBLEM " + c + " " + p.line() + " " + p.message());
      System.out.println("-- " + c);
      List<Path> files;
      try (Stream<Path> s = Files.walk(out)) { files = s.filter(p -> p.toString().endsWith(".class")).sorted().toList(); }
      for (Path f : files) {
        ClassNode cn = new ClassNode();
        new ClassReader(Files.readAllBytes(f)).accept(cn, ClassReader.SKIP_FRAMES | ClassReader.SKIP_DEBUG);
        System.out.println("class " + cn.name + " v" + (cn.version & 0xffff) + " acc=0x" + Integer.toHexString(cn.access)
            + " super=" + cn.superName + " nestHost=" + cn.nestHostClass + " nestMembers=" + cn.nestMembers
            + " permitted=" + cn.permittedSubclasses);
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
          System.out.println("  " + m.name + m.desc + " acc=0x" + Integer.toHexString(m.access) + ": " + sb);
        }
      }
      try (URLClassLoader l = new URLClassLoader(new URL[] {out.toUri().toURL()}, ClassLoader.getPlatformClassLoader())) {
        java.lang.reflect.Method f = Class.forName("review.Outer", true, l).getDeclaredMethod("f", boolean.class, int.class);
        f.setAccessible(true);
        System.out.println("jvm " + c + " f(true, 5) -> " + f.invoke(null, true, 5) + ", f(false, 5) -> " + f.invoke(null, false, 5));
      }
    }
  }
}
