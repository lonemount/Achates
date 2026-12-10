package achates.jvmrun;

import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.TreeSet;
import java.util.jar.JarFile;
import org.objectweb.asm.ClassReader;

/**
 * Reviewer tool for M12-T7l, round 2 (no fixture marker). The preparation reads the classes a class file names with its own reader of the constant
 * pool ({@code RunShape.referencedClasses}); a tag it sized wrongly, or did not know, would leave a method without preparation and say nothing. This
 * compares it, for every class file of the given jars and directories, with the CONSTANT_Class entries that ASM's reader finds, in pool order.
 * Usage: {@code Pool7l <jar or class directory>...}.
 */
public final class Pool7l {
  public static void main(String[] args) throws Exception {
    var urls = new ArrayList<URL>();
    for (String a : args) urls.add(Path.of(a).toUri().toURL());
    Method reader = RunShape.class.getDeclaredMethod("referencedClasses", String.class, ClassLoader.class);
    reader.setAccessible(true);
    var tags = new TreeSet<Integer>();
    int files = 0, names = 0;
    var bad = new ArrayList<String>();
    try (var loader = new URLClassLoader(urls.toArray(URL[]::new), ClassLoader.getPlatformClassLoader())) {
      for (String a : args) {
        var resources = new ArrayList<String>();
        Path entry = Path.of(a);
        if (Files.isDirectory(entry)) {
          try (var walk = Files.walk(entry)) {
            for (Path p : (Iterable<Path>) walk::iterator) if (p.toString().endsWith(".class")) resources.add(entry.relativize(p).toString().replace('\\', '/'));
          }
        } else {
          try (var jar = new JarFile(a)) {
            for (var e : java.util.Collections.list(jar.entries())) if (e.getName().endsWith(".class") && !e.getName().startsWith("META-INF/")) resources.add(e.getName());
          }
        }
        for (String resource : resources) {
          byte[] bytes;
          try (var in = loader.getResourceAsStream(resource)) { bytes = in.readAllBytes(); }
          var asm = new ClassReader(bytes);
          var want = new ArrayList<String>();
          char[] buffer = new char[asm.getMaxStringLength()];
          for (int k = 1; k < asm.getItemCount(); k++) {
            int at = asm.getItem(k);
            if (at == 0) continue;   // the second slot of a long or a double
            int tag = asm.readByte(at - 1);
            tags.add(tag);
            if (tag == 7) {
              String name = asm.readUTF8(at, buffer);
              if (!name.startsWith("[")) want.add(name.replace('/', '.'));
            }
          }
          String owner = resource.substring(0, resource.length() - 6).replace('/', '.');
          @SuppressWarnings("unchecked") var got = (List<String>) reader.invoke(null, owner, loader);
          files++;
          names += want.size();
          if (!got.equals(want) && bad.size() < 5) bad.add(owner + ": " + got.size() + " names for " + want.size());
          else if (!got.equals(want)) bad.add(owner);
        }
      }
    }
    boolean ok = bad.isEmpty() && files > 0 && tags.containsAll(List.of(1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 15, 16, 18));
    System.out.println((ok ? "ok   " : "FAIL ") + "the preparation's reader of a constant pool names the classes ASM names, in pool order: " + files + " class files, "
        + names + " names, tags " + tags + (bad.isEmpty() ? "" : " (" + bad.size() + " differ: " + bad.subList(0, Math.min(5, bad.size())) + ")"));
    System.exit(ok ? 0 : 1);
  }
}
