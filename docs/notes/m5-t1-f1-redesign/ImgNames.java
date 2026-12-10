import java.nio.file.*; import java.util.*; import java.util.zip.*; import java.net.URL;
public class ImgNames {
  static boolean img(String n) { URL u = ClassLoader.getSystemClassLoader().getResource(n + ".class"); return u != null && "jrt".equals(u.getProtocol()); }
  public static void main(String[] a) throws Exception {
    long total = 0, hits = 0; TreeSet<String> ex = new TreeSet<>();
    for (String s : a) {
      Path p = Path.of(s);
      if (Files.isDirectory(p)) {
        try (var st = Files.walk(p)) { for (Path f : st.filter(x -> x.toString().endsWith(".class")).toList()) {
          byte[] b = Files.readAllBytes(f); String n = new org.objectweb.asm.ClassReader(b).getClassName(); total++; if (img(n)) { hits++; if (ex.size() < 10) ex.add(p.relativize(f).toString()); } } }
      } else {
        try (ZipFile z = new ZipFile(p.toFile())) { for (ZipEntry e : Collections.list(z.entries())) { String n = e.getName();
          if (!n.endsWith(".class") || n.startsWith("META-INF/") || n.endsWith("module-info.class")) continue; total++;
          if (img(n.substring(0, n.length() - 6))) { hits++; if (ex.size() < 10) ex.add(p.getFileName() + "!" + n); } } }
      }
    }
    System.out.println("class files " + total + "; whose name the pinned image has " + hits + "; e.g. " + ex);
  }
}
