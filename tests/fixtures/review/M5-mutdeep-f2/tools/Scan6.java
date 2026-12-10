// Reviewer step 0 of M5-mutdeep-f2, round 6: a helper of probes6.sh, not a fixture.
// Lists classes of the given jars whose constant pool holds one of the strings "user.home", "java.io.tmpdir", or a reference to
// createTempFile/createTempDirectory/deleteOnExit; with a class+load log, only the classes that the JVM loaded.
import java.nio.file.*;
import java.util.*;
import java.util.jar.*;
import org.objectweb.asm.*;
public class Scan6 {
  public static void main(String[] a) throws Exception {
    Set<String> loaded = null;
    if (!a[0].equals("-")) {
      loaded = new HashSet<>();
      for (String l : Files.readAllLines(Path.of(a[0]))) {
        int i = l.indexOf("] ");
        String rest = i < 0 ? l : l.substring(i + 2);
        int sp = rest.indexOf(' ');
        if (sp > 0) loaded.add(rest.substring(0, sp));
      }
    }
    for (int k = 1; k < a.length; k++) {
      try (JarFile jf = new JarFile(a[k])) {
        for (var en = jf.entries(); en.hasMoreElements();) {
          JarEntry e = en.nextElement();
          if (!e.getName().endsWith(".class")) continue;
          String cn = e.getName().substring(0, e.getName().length() - 6).replace('/', '.');
          if (loaded != null && !loaded.contains(cn)) continue;
          byte[] b = jf.getInputStream(e).readAllBytes();
          Set<String> hits = new TreeSet<>();
          try {
            new ClassReader(b).accept(new ClassVisitor(Opcodes.ASM9) {
              @Override public MethodVisitor visitMethod(int acc, String n, String d, String s, String[] x) {
                return new MethodVisitor(Opcodes.ASM9) {
                  @Override public void visitLdcInsn(Object v) { if ("user.home".equals(v) || "java.io.tmpdir".equals(v)) hits.add((String) v + " in " + n); }
                  @Override public void visitMethodInsn(int op, String o, String mn, String md, boolean itf) {
                    if (mn.equals("createTempFile") || mn.equals("createTempDirectory") || mn.equals("deleteOnExit") || (o.equals("java/lang/System") && mn.equals("getenv"))) hits.add(o + "." + mn + " in " + n);
                  }
                };
              }
            }, 0);
          } catch (RuntimeException ex) { hits.add("unreadable: " + ex); }
          if (!hits.isEmpty()) System.out.println(Path.of(a[k]).getFileName() + " " + cn + ": " + hits);
        }
      }
    }
  }
}
