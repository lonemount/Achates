import java.net.URLClassLoader;
import java.nio.file.*;
import java.util.*;
import java.util.jar.*;
import org.objectweb.asm.*;

/**
 * Probe (M6-T2a redesign r2, docs/notes/m6-t2a-r2.md, section 1, "Readers"): plants for the second reader of a class path,
 * `achates scan`'s units. Each plant is `p/Base` and `p/Use` (javac, given compiled in <base dir>) and one subclass of `p.Base` that the
 * JVM loads: `p/module-info.class` declaring the class p/module-info (no ACC_MODULE), in a directory and in a jar, and
 * `META-INF/x/Sub.class` declaring META-INF/x/Sub, in a jar. For each it prints the class path to give to `achates scan` and
 * `achates extract`, and what the pinned JVM's URLClassLoader loads.
 * Usage: java -cp <asm jar> Readers.java <base dir with p/Base.class and p/Use.class> <scratch dir>
 */
public class Readers {
  public static void main(String[] a) throws Exception {
    Path base = Path.of(a[0]).toAbsolutePath(), scratch = Path.of(a[1]).toAbsolutePath();
    byte[] baseBytes = Files.readAllBytes(base.resolve("p/Base.class")), useBytes = Files.readAllBytes(base.resolve("p/Use.class"));
    plant(scratch, "mi-dir", false, "p/module-info", baseBytes, useBytes);
    plant(scratch, "mi-jar", true, "p/module-info", baseBytes, useBytes);
    plant(scratch, "metainf-jar", true, "META-INF/x/Sub", baseBytes, useBytes);
  }

  static void plant(Path scratch, String id, boolean jar, String sub, byte[] baseBytes, byte[] useBytes) throws Exception {
    Map<String, byte[]> files = new TreeMap<>(Map.of("p/Base.class", baseBytes, "p/Use.class", useBytes, sub + ".class", subclass(sub)));
    Path element;
    if (jar) {
      element = scratch.resolve(id + ".jar");
      try (JarOutputStream o = new JarOutputStream(Files.newOutputStream(element), new Manifest())) {
        for (var e : files.entrySet()) { o.putNextEntry(new JarEntry(e.getKey())); o.write(e.getValue()); o.closeEntry(); }
      }
    } else {
      element = scratch.resolve(id);
      for (var e : files.entrySet()) { Path f = element.resolve(e.getKey()); Files.createDirectories(f.getParent()); Files.write(f, e.getValue()); }
    }
    String loaded;
    try (URLClassLoader l = new URLClassLoader(new java.net.URL[] {element.toUri().toURL()}, ClassLoader.getPlatformClassLoader())) {
      Class<?> c = Class.forName(sub.replace('/', '.'), false, l);
      loaded = c.getName() + " extends " + c.getSuperclass().getName();
    } catch (Throwable t) { loaded = "throws " + t; }
    System.out.println("plant " + id + " " + element.getFileName() + ": " + sub + ".class; the JVM loads " + loaded);
    System.out.println("element " + id + " " + element);
  }

  static byte[] subclass(String name) {
    ClassWriter w = new ClassWriter(0);
    w.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "p/Base", null);
    MethodVisitor m = w.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
    m.visitCode(); m.visitVarInsn(Opcodes.ALOAD, 0); m.visitMethodInsn(Opcodes.INVOKESPECIAL, "p/Base", "<init>", "()V", false);
    m.visitInsn(Opcodes.RETURN); m.visitMaxs(1, 1); m.visitEnd();
    w.visitEnd();
    return w.toByteArray();
  }
}
