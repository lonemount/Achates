import java.io.*;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.file.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.jar.*;
import java.util.zip.*;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;

/**
 * Probe (M6-T2a redesign r2, docs/notes/m6-t2a-r2.md, section 2): which forms of a class-path element real jars hold, and what the
 * class-path rules CP1 to CP4 would stop. For each jar under the roots (deduplicated by SHA-256; the pinned kotlin-stdlib, given
 * first, is reported apart as the platform element), read with the JDK's ZipFile and with its own reading of the central directory
 * (for names that occur twice):
 *   mr        the manifest's main attribute Multi-Release is true (case-insensitive)
 *   vclass    a .class entry beneath META-INF/versions/ that is not a module descriptor (ACC_MODULE at version 53 or above)
 *   vmodule   a .class entry beneath META-INF/versions/ that is a module descriptor
 *   vabove21  a .class entry beneath META-INF/versions/N/ with N above 21 (what a later JVM would read)
 *   cp        a Class-Path main attribute (cp+ when its value is not blank)
 *   index     the entry META-INF/INDEX.LIST
 *   dup       an entry name that occurs twice in the central directory
 *   name      a .class entry outside META-INF/versions/ whose this_class is not its name (or that cannot be parsed)
 *   metainf   a .class entry beneath META-INF/ but not beneath META-INF/versions/
 *   nested    an entry whose name ends in .jar or .zip
 *   signed    a file directly in META-INF/ that the JDK takes for a signature (.SF, .DSA, .RSA, .EC, SIG-*)
 *   sealed    a Sealed attribute (main or per-entry section)
 *   kotlin    a .class entry in one of the pinned jar's packages (P2k's set, read from the pinned jar's root entries)
 * A jar "would stop" under CP1 to CP4 when it has vclass, cp, dup or name (name: today's stop too, when the entry is a first hit).
 * Usage: java -cp <asm jar> Census.java <pinned kotlin-stdlib jar> <label>=<root> ...
 */
public class Census {
  static final List<String> FORMS = List.of("mr", "vclass", "vmodule", "vabove21", "cp", "cp+", "index", "dup", "name", "metainf", "nested", "signed", "sealed", "kotlin");
  static final Set<String> STOPS = Set.of("vclass", "cp", "dup", "name");

  public static void main(String[] a) throws Exception {
    Path pinned = Path.of(a[0]);
    Set<String> packages = packages(pinned);
    Map<String, Set<String>> pin = forms(pinned, packages);
    System.out.println("platform " + pinned.getFileName() + ": " + render(pin) + " (" + packages.size() + " packages)");
    Set<String> seen = new HashSet<>();
    seen.add(sha(pinned));
    Map<String, Integer> totals = new LinkedHashMap<>();
    int jars = 0, stopped = 0, mrClass = 0, mrDescriptor = 0, mrNone = 0, classNoMr = 0;
    for (int i = 1; i < a.length; i++) {
      String label = a[i].substring(0, a[i].indexOf('='));
      Path root = Path.of(a[i].substring(a[i].indexOf('=') + 1));
      List<Path> found;
      try (var s = Files.walk(root)) { found = s.filter(p -> p.toString().endsWith(".jar") && Files.isRegularFile(p)).sorted().toList(); }
      int here = 0, dupes = 0;
      for (Path j : found) {
        if (!seen.add(sha(j))) { dupes++; continue; }
        here++; jars++;
        Map<String, Set<String>> f = forms(j, packages);
        f.keySet().forEach(k -> totals.merge(k, 1, Integer::sum));
        boolean stop = f.keySet().stream().anyMatch(STOPS::contains);
        if (f.containsKey("mr")) { if (f.containsKey("vclass")) mrClass++; else if (f.containsKey("vmodule")) mrDescriptor++; else mrNone++; }
        else if (f.containsKey("vclass")) classNoMr++;
        if (stop) stopped++;
        if (f.keySet().stream().anyMatch(k -> !Set.of("mr", "vmodule", "metainf").contains(k)))
          System.out.println("jar " + label + " " + j.getFileName() + ": " + render(f) + (stop ? "  STOP" : ""));
      }
      System.out.println("root " + label + ": " + here + " jars read (" + dupes + " byte-identical to one read before)");
    }
    System.out.println("== totals over " + jars + " distinct jars (the pinned jar apart)");
    for (String k : FORMS) System.out.println("form " + k + ": " + totals.getOrDefault(k, 0));
    System.out.println("multi-release: " + (mrClass + mrDescriptor + mrNone) + " (with a versioned class " + mrClass + ", whose only versioned class file is a module descriptor " + mrDescriptor
        + ", with no versioned class file " + mrNone + "); a versioned class without the attribute: " + classNoMr);
    System.out.println("would stop (vclass, cp, dup or name): " + stopped + " of " + jars);
  }

  static String render(Map<String, Set<String>> f) {
    StringBuilder b = new StringBuilder();
    for (String k : FORMS) if (f.containsKey(k)) {
      Set<String> v = f.get(k);
      b.append(k);
      if (!v.isEmpty()) b.append("[").append(v.size()).append(v.size() <= 3 ? " " + String.join(" ", v) : " e.g. " + v.iterator().next()).append("]");
      b.append(' ');
    }
    return b.length() == 0 ? "none" : b.toString().trim();
  }

  static Set<String> packages(Path jar) throws IOException {
    Set<String> p = new TreeSet<>();
    try (ZipFile z = new ZipFile(jar.toFile())) {
      for (var e = z.entries(); e.hasMoreElements();) {
        String n = e.nextElement().getName();
        if (n.endsWith(".class") && !n.startsWith("META-INF/") && !n.equals("module-info.class") && n.contains("/")) p.add(n.substring(0, n.lastIndexOf('/')));
      }
    }
    return p;
  }

  static Map<String, Set<String>> forms(Path jar, Set<String> packages) throws Exception {
    Map<String, Set<String>> f = new TreeMap<>();
    try (JarFile z = new JarFile(jar.toFile(), false)) {
      Manifest m = z.getManifest();
      if (m != null) {
        Attributes main = m.getMainAttributes();
        if ("true".equalsIgnoreCase(main.getValue("Multi-Release"))) f.put("mr", new TreeSet<>());
        String cp = main.getValue("Class-Path");
        if (cp != null) { f.put("cp", new TreeSet<>()); if (!cp.isBlank()) f.put("cp+", new TreeSet<>(List.of(cp.trim().split("\\s+")))); }
        if (main.getValue("Sealed") != null) f.computeIfAbsent("sealed", k -> new TreeSet<>()).add("main");
        for (var en : m.getEntries().entrySet()) if (en.getValue().getValue("Sealed") != null) f.computeIfAbsent("sealed", k -> new TreeSet<>()).add(en.getKey());
      }
      for (var e = z.entries(); e.hasMoreElements();) {
        ZipEntry ze = e.nextElement();
        String n = ze.getName();
        if (ze.isDirectory()) continue;
        if (n.equals("META-INF/INDEX.LIST")) f.put("index", new TreeSet<>());
        if (n.endsWith(".jar") || n.endsWith(".zip")) f.computeIfAbsent("nested", k -> new TreeSet<>()).add(n);
        if (n.startsWith("META-INF/") && n.indexOf('/', 9) < 0) {
          String u = n.substring(9).toUpperCase(Locale.ROOT);
          if (u.endsWith(".SF") || u.endsWith(".DSA") || u.endsWith(".RSA") || u.endsWith(".EC") || u.startsWith("SIG-")) f.computeIfAbsent("signed", k -> new TreeSet<>()).add(n);
        }
        if (!n.endsWith(".class")) continue;
        byte[] bytes = z.getInputStream(ze).readAllBytes();
        if (n.startsWith("META-INF/versions/")) {
          String rest = n.substring(18);
          int slash = rest.indexOf('/');
          try { if (slash > 0 && Integer.parseInt(rest.substring(0, slash)) > 21) f.computeIfAbsent("vabove21", k -> new TreeSet<>()).add(n); } catch (NumberFormatException x) { }
          f.computeIfAbsent(descriptor(bytes) ? "vmodule" : "vclass", k -> new TreeSet<>()).add(n);
          continue;
        }
        if (n.startsWith("META-INF/")) f.computeIfAbsent("metainf", k -> new TreeSet<>()).add(n);
        String name = n.substring(0, n.length() - 6);
        String pkg = name.contains("/") ? name.substring(0, name.lastIndexOf('/')) : "";
        if (packages.contains(pkg)) f.computeIfAbsent("kotlin", k -> new TreeSet<>()).add(n);
        if (n.equals("module-info.class") && descriptor(bytes)) continue;
        String self;
        try { self = new ClassReader(bytes).getClassName(); } catch (RuntimeException x) { self = "<unparsable>"; }
        if (!self.equals(name)) f.computeIfAbsent("name", k -> new TreeSet<>()).add(n);
      }
    }
    Set<String> d = duplicates(jar);
    if (!d.isEmpty()) f.put("dup", d);
    return f;
  }

  static boolean descriptor(byte[] b) {
    try {
      ClassReader r = new ClassReader(b);
      return r.readUnsignedShort(6) >= 53 && (r.getAccess() & Opcodes.ACC_MODULE) != 0;
    } catch (RuntimeException x) { return false; }
  }

  /** Names that occur more than once in the central directory, read from the bytes (ZipFile shows a name once). Zip64: not read. */
  static Set<String> duplicates(Path jar) throws IOException {
    byte[] b = Files.readAllBytes(jar);
    ByteBuffer bb = ByteBuffer.wrap(b).order(ByteOrder.LITTLE_ENDIAN);
    int eocd = -1;
    for (int i = b.length - 22; i >= Math.max(0, b.length - 22 - 65535); i--) if (bb.getInt(i) == 0x06054b50) { eocd = i; break; }
    Set<String> out = new TreeSet<>();
    if (eocd < 0) { out.add("<no end record>"); return out; }
    int count = bb.getShort(eocd + 10) & 0xffff;
    long off = bb.getInt(eocd + 16) & 0xffffffffL;
    if (off == 0xffffffffL || count == 0xffff) { out.add("<zip64: not read>"); return out; }
    Set<String> names = new HashSet<>();
    int p = (int) off;
    for (int i = 0; i < count; i++) {
      if (bb.getInt(p) != 0x02014b50) { out.add("<bad central directory>"); break; }
      int nl = bb.getShort(p + 28) & 0xffff, xl = bb.getShort(p + 30) & 0xffff, cl = bb.getShort(p + 32) & 0xffff;
      String n = new String(b, p + 46, nl, java.nio.charset.StandardCharsets.UTF_8);
      if (!names.add(n)) out.add(n);
      p += 46 + nl + xl + cl;
    }
    return out;
  }

  static String sha(Path p) throws Exception {
    return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(Files.readAllBytes(p)));
  }
}
