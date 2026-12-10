import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;
import java.util.*;
import java.util.zip.*;
import java.io.*;

/** M6-T3a redesign probe: non-private instance hashCode()I methods in jars, and how many hold no call at all. */
public class HashCensus {
  public static void main(String[] a) throws Exception {
    int total = 0, pure = 0, pureFinal = 0;
    for (String j : a) {
      int t = 0, p = 0, pf = 0;
      List<String> ex = new ArrayList<>();
      try (ZipFile z = new ZipFile(j)) {
        for (Enumeration<? extends ZipEntry> en = z.entries(); en.hasMoreElements();) {
          ZipEntry e = en.nextElement();
          if (!e.getName().endsWith(".class") || e.getName().startsWith("META-INF/versions/")) continue;
          ClassNode cn = new ClassNode();
          try (InputStream in = z.getInputStream(e)) { new ClassReader(in).accept(cn, ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES); }
          if ((cn.access & Opcodes.ACC_INTERFACE) != 0) continue;
          for (MethodNode m : cn.methods) {
            if (!m.name.equals("hashCode") || !m.desc.equals("()I")) continue;
            if ((m.access & (Opcodes.ACC_STATIC | Opcodes.ACC_PRIVATE | Opcodes.ACC_ABSTRACT)) != 0) continue;
            t++;
            boolean call = false;
            for (AbstractInsnNode n : m.instructions) if (n instanceof MethodInsnNode || n instanceof InvokeDynamicInsnNode) { call = true; break; }
            if (!call) { p++; if ((cn.access & Opcodes.ACC_FINAL) != 0) pf++; if (ex.size() < 3) ex.add(cn.name); }
          }
        }
      }
      System.out.printf("%-40s overrides %5d  with no call %4d (in a final class %4d)  %s%n", new File(j).getName(), t, p, pf, ex);
      total += t; pure += p; pureFinal += pf;
    }
    System.out.printf("%-40s overrides %5d  with no call %4d (in a final class %4d)%n", "total", total, pure, pureFinal);
  }
}
