// Reviewer, M5-mutdeep-f2 step 0 round 7 (probes7r.sh, section keys): which jdk.compiler classes report each key that rule R leaves out.
import java.io.*;
import java.net.URI;
import java.nio.file.*;
import java.util.*;
/** For each javac err/warn key outside rule R's I, the jdk.compiler classes whose constant pool names its CompilerProperties factory. */
public class Scan7 {
  static Set<String> utf8(byte[] b) throws IOException {
    DataInputStream d = new DataInputStream(new ByteArrayInputStream(b)); d.readInt(); d.readUnsignedShort(); d.readUnsignedShort();
    int n = d.readUnsignedShort(); Set<String> out = new HashSet<>();
    for (int i = 1; i < n; i++) { int tag = d.readUnsignedByte(); switch (tag) {
      case 1 -> out.add(d.readUTF()); case 3, 4 -> d.skipBytes(4); case 5, 6 -> { d.skipBytes(8); i++; }
      case 7, 8, 16, 19, 20 -> d.skipBytes(2); case 9, 10, 11, 12, 17, 18 -> d.skipBytes(4); case 15 -> d.skipBytes(3);
      default -> throw new IOException("tag " + tag); } }
    return out;
  }
  static String camel(String key) {
    String name = key.substring(key.indexOf('.', "compiler.".length()) + 1); StringBuilder s = new StringBuilder();
    for (String t : name.split("[.-]")) if (!t.isEmpty()) s.append(Character.toUpperCase(t.charAt(0))).append(t.substring(1));
    return s.toString();
  }
  public static void main(String[] a) throws Exception {
    FileSystem jrt = FileSystems.getFileSystem(URI.create("jrt:/"));
    Map<String, Set<String>> pools = new TreeMap<>();
    try (var w = Files.walk(jrt.getPath("/modules/jdk.compiler"))) {
      for (Path p : (Iterable<Path>) w.filter(x -> x.toString().endsWith(".class"))::iterator) {
        String c = p.toString().substring("/modules/jdk.compiler/".length());
        if (c.contains("CompilerProperties") || c.contains("/resources/")) continue;
        pools.put(c, utf8(Files.readAllBytes(p)));
      }
    }
    for (String k : Keys7.keys()) {
      if (Keys7.inI(k)) continue;
      String f = camel(k); boolean warn = k.startsWith("compiler.warn.");
      List<String> users = new ArrayList<>();
      pools.forEach((c, u) -> { if (u.contains(f)) users.add(c.replace("com/sun/tools/javac/", "").replace(".class", "")); });
      String joined = String.join(" ", users);
      if (a.length == 0 || joined.matches(".*(" + a[0] + ").*")) System.out.println(k + "  <-  " + joined);
    }
  }
}
