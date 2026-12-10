// P49 (architect, 2026-10-13; decision "M5-mutdeep-f2, round 18's form", item 2): check K (a), round 17's KeyCode17.java with its own nest
// reader removed: the nest set comes from the one reader, nests18.py, which the listing imports and K (c)'s keep half runs as well (F39), by
// running it on main's CLI jar with the declared list; a crash of the check is a stop, exit 2 (N77); a CLI jar with no manifest is a stop (N76).
//   java --class-path '<install>/lib/asm-9.10.1.jar:<install>/lib/asm-tree-9.10.1.jar' docs/notes/m5-mutdeep-f2-r18/KeyCode18.java \
//        <A: main's install lib> <B: the branch's install lib> <the declared nest list: X,Y,...> <the one reader: nests18.py>
// What it compares (A against B): every jar but the CLI's, by its entries' names and bytes (what the keys hash); in the CLI's jar the class
// files of every class of the nest set, by K (a)'s pattern achates/cli/<X> and achates/cli/<X>$<rest>, and every entry that is neither a
// class file nor beneath META-INF/, by name and bytes (achates-commands.tsv excepted: the build generates it from B's own command classes
// and LazyCommandLine alone reads it; not claimed).
// The nest set is read from main's compiled code (A's CLI jar) by the one reader (its rule is in nests18.py); the reader stops when the set
// is not the declared list, and this check stops with it.
// Stops (exit 2), each printed as "STOP: ...": the nest set differs from the declared list; B's CLI jar has a manifest attribute other
// than Manifest-Version, an entry beneath META-INF/ other than MANIFEST.MF, an entry name twice, a .class entry outside achates/cli/, or a
// class file whose this_class is not its entry's name; a binary name of B's CLI jar held by another jar of B. Differences (exit 1), each
// printed as "DIFF ...": a jar only in A or B; an entry's bytes, or an entry only in A or B, among the entries compared (a resource of the
// CLI's jar that A's does not hold is one); a member of a nest (NestMembers, as ExtractionMemo.nestHash reads it) outside the pattern's set.
// Exit 0 when A and B agree; 1 with each difference; 2 on a stop.
import java.io.InputStream;
import java.nio.file.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.regex.*;
import java.util.stream.Stream;
import java.util.zip.*;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.tree.*;

public class KeyCode18 {
  static final String MEMO = "achates/cli/ExtractionMemo", NEST_HASH = "nestHash", NEST_HASH_DESC = "(Ljava/lang/Class;)Ljava/lang/String;";
  static final Pattern CLI = Pattern.compile("cli-[^/]*\\.jar");
  static final Set<String> NOT_CLAIMED_RESOURCES = Set.of("achates-commands.tsv");
  static final List<String> stops = new ArrayList<>();

  public static void main(String[] args) {
    try {
      run(args);
    } catch (Throwable t) {   // N77: a crash is a stop
      System.out.println("STOP: K (a) failed: " + t);
      System.exit(2);
    }
  }

  static void run(String[] args) throws Exception {
    Path a = Path.of(args[0]), b = Path.of(args[1]);
    String declared = args[2];
    Path reader = Path.of(args[3]);
    Path cliA = cliJar(a), cliB = cliJar(b);
    Set<String> nests = Reader18.read(reader, cliA, declared, stops);
    System.out.println("nest-hashed CLI classes, from main's compiled code by the one reader (" + reader.getFileName() + "): " + nests + "; declared: [" + declared.replace(",", ", ") + "]");
    checkCliJar(cliB, b);
    if (!stops.isEmpty()) {
      for (String s : stops) System.out.println("STOP: " + s);
      System.exit(2);
    }
    Pattern nestEntry = Pattern.compile("achates/cli/(" + String.join("|", nests) + ")(\\$[^/]*)?\\.class");
    int differences = 0;
    SortedSet<String> jars = new TreeSet<>();
    for (Path lib : List.of(a, b)) {
      try (Stream<Path> s = Files.list(lib)) {
        s.map(p -> p.getFileName().toString()).filter(n -> n.endsWith(".jar")).forEach(jars::add);
      }
    }
    for (String jar : jars) {
      boolean cli = CLI.matcher(jar).matches();
      Path ja = a.resolve(jar), jb = b.resolve(jar);
      if (!Files.exists(ja) || !Files.exists(jb)) {
        System.out.println("DIFF " + jar + ": only in " + (Files.exists(ja) ? "A" : "B"));
        differences++;
        continue;
      }
      Map<String, String> ea = entries(ja), eb = entries(jb);
      if (cli) {
        ea.keySet().removeIf(n -> !compared(n, nestEntry));
        eb.keySet().removeIf(n -> !compared(n, nestEntry));
      }
      SortedSet<String> names = new TreeSet<>(ea.keySet());
      names.addAll(eb.keySet());
      int d = 0;
      for (String n : names) {
        if (!Objects.equals(ea.get(n), eb.get(n))) {
          System.out.println("DIFF " + jar + "!" + n + (ea.containsKey(n) ? eb.containsKey(n) ? ": bytes" : ": only in A" : ": only in B"));
          d++;
        }
      }
      System.out.println((d == 0 ? "same " : "DIFF ") + jar + (cli ? " (the nest-hashed classes and the resources: " + ea.size() + " entries)" : " (" + ea.size() + " entries)"));
      differences += d;
    }
    differences += nestMembers(cliB, nests);
    System.out.println(differences == 0 ? "K: the code that the keys hash is the same" : "K: " + differences + " differences");
    System.exit(differences == 0 ? 0 : 1);
  }

  /** A CLI entry K (a) compares: a class of the nest set by the pattern, or a resource (not a class, not beneath META-INF/, not excepted). */
  static boolean compared(String n, Pattern nestEntry) {
    if (n.endsWith(".class")) return nestEntry.matcher(n).matches();
    if (n.startsWith("META-INF/")) return false;
    return !NOT_CLAIMED_RESOURCES.contains(n);
  }

  static Path cliJar(Path lib) throws Exception {
    try (Stream<Path> s = Files.list(lib)) {
      List<Path> found = s.filter(p -> CLI.matcher(p.getFileName().toString()).matches()).toList();
      if (found.size() != 1) throw new IllegalStateException(found.size() + " jars named cli-<v>.jar in " + lib);
      return found.get(0);
    }
  }

  /** The classes of a jar beneath achates/cli/, by name, as ASM trees (debug and frames skipped). */
  static Map<String, ClassNode> classes(Path jar) throws Exception {
    Map<String, ClassNode> out = new TreeMap<>();
    try (ZipFile z = new ZipFile(jar.toFile())) {
      for (ZipEntry e : Collections.list(z.entries())) {
        if (!e.getName().endsWith(".class") || !e.getName().startsWith("achates/cli/")) continue;
        try (InputStream in = z.getInputStream(e)) {
          ClassNode c = new ClassNode();
          new ClassReader(in.readAllBytes()).accept(c, ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
          out.put(c.name, c);
        }
      }
    }
    return out;
  }

  /** The assumptions on B's CLI jar (the header's stops), and a binary name of it held by another jar of B. */
  static void checkCliJar(Path cliB, Path libB) throws Exception {
    String jar = cliB.getFileName().toString();
    Map<String, Integer> seen = new TreeMap<>();
    Set<String> resources = new TreeSet<>();
    try (ZipFile z = new ZipFile(cliB.toFile())) {
      for (ZipEntry e : Collections.list(z.entries())) seen.merge(e.getName(), 1, Integer::sum);
      for (Map.Entry<String, Integer> e : seen.entrySet()) if (e.getValue() > 1) stops.add("the entry " + e.getKey() + " is in " + jar + " " + e.getValue() + " times");
      ZipEntry mf = z.getEntry("META-INF/MANIFEST.MF");
      if (mf == null) stops.add(jar + " has no manifest (the install's jars each have one, Manifest-Version alone)");   // N76
      if (mf != null) {
        try (InputStream in = z.getInputStream(mf)) {
          for (String attr : manifestAttributes(new String(in.readAllBytes(), "UTF-8"))) {
            if (!attr.equals("Manifest-Version")) stops.add(jar + "'s manifest has the attribute " + attr + " (the install's manifests have Manifest-Version alone)");
          }
        }
      }
      for (String n : seen.keySet()) {
        if (n.endsWith("/")) continue;
        if (n.startsWith("META-INF/")) { if (!n.equals("META-INF/MANIFEST.MF")) stops.add(jar + " holds " + n + " (the install's jars hold nothing beneath META-INF/ but MANIFEST.MF)"); continue; }
        if (!n.endsWith(".class")) { resources.add(n); continue; }
        if (!n.startsWith("achates/cli/")) stops.add(jar + " holds " + n + " outside achates/cli/");
        try (InputStream in = z.getInputStream(z.getEntry(n))) {
          String name;
          try { name = new ClassReader(in.readAllBytes()).getClassName(); } catch (RuntimeException x) { stops.add(jar + "!" + n + ": not a class file (" + x + ")"); continue; }
          if (!(name + ".class").equals(n)) stops.add(jar + "!" + n + " holds the class " + name + " (an entry's name is its this_class)");
        }
      }
    }
    try (Stream<Path> s = Files.list(libB)) {
      for (Path other : s.filter(p -> p.getFileName().toString().endsWith(".jar") && !p.equals(cliB)).sorted().toList()) {
        try (ZipFile z = new ZipFile(other.toFile())) {
          for (ZipEntry e : Collections.list(z.entries())) {
            if (e.getName().endsWith(".class") && seen.containsKey(e.getName())) stops.add("the binary name " + e.getName().replace(".class", "") + " is held by " + jar + " and " + other.getFileName());
          }
        }
      }
    }
  }

  /** The names of every attribute of every section of a manifest. */
  static List<String> manifestAttributes(String text) {
    List<String> out = new ArrayList<>();
    String last = null;
    for (String ln : text.replace("\r\n", "\n").replace("\r", "\n").split("\n")) {
      if (ln.startsWith(" ")) continue;
      if (ln.isBlank()) continue;
      int c = ln.indexOf(':');
      out.add(c < 0 ? ln : ln.substring(0, c).trim());
    }
    return out;
  }

  /** Every member of every nest of the set (NestMembers, each naming the host as its NestHost) is in the pattern's set; else a difference. */
  static int nestMembers(Path cliB, Set<String> nests) throws Exception {
    Map<String, ClassNode> classes = classes(cliB);
    int bad = 0;
    for (String x : nests) {
      String host = "achates/cli/" + x;
      ClassNode h = classes.get(host);
      if (h == null) { System.out.println("DIFF " + host + ": the nest set names it, and the CLI's jar holds no " + host + ".class"); bad++; continue; }
      Pattern pattern = Pattern.compile("^" + Pattern.quote(host) + "(\\$[^/]*)?$");
      Set<String> key = new TreeSet<>(List.of(host)), set = new TreeSet<>();
      for (String c : classes.keySet()) if (pattern.matcher(c).matches()) set.add(c);
      for (String m : h.nestMembers == null ? List.<String>of() : h.nestMembers) {
        ClassNode mc = classes.get(m);
        if (mc != null && host.equals(mc.nestHostClass)) key.add(m);
        else System.out.println("   " + host + " names " + m + " as a nest member, which " + (mc == null ? "is not in the jar" : "does not name it as host"));
      }
      Set<String> missing = new TreeSet<>(key); missing.removeAll(set);
      Set<String> extra = new TreeSet<>(set); extra.removeAll(key);
      System.out.println((missing.isEmpty() ? "same " : "DIFF ") + host + ": K (a)'s set " + set.size() + " classes, the key's nest " + key.size()
          + (missing.isEmpty() ? "; every hashed class compared" : "; the key hashes what K (a) does not compare: " + missing) + (extra.isEmpty() ? "" : "; compared, not hashed: " + extra));
      if (!missing.isEmpty()) bad++;
    }
    return bad;
  }

  /** Each non-directory entry's name and the SHA-256 of its uncompressed bytes. */
  static Map<String, String> entries(Path jar) throws Exception {
    Map<String, String> out = new TreeMap<>();
    try (ZipFile z = new ZipFile(jar.toFile())) {
      for (ZipEntry e : Collections.list(z.entries())) {
        if (e.isDirectory()) continue;
        try (InputStream in = z.getInputStream(e)) {
          out.put(e.getName(), HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(in.readAllBytes())));
        }
      }
    }
    return out;
  }
}

/** The call of the one reader: python3 -B nests18.py <main's CLI jar> <declared list>; "nests: X Y Z" on exit 0, else its STOP lines. */
class Reader18 {
  static Set<String> read(Path reader, Path cliA, String declared, List<String> stops) throws Exception {
    Process p = new ProcessBuilder("python3", "-B", reader.toString(), cliA.toString(), declared).redirectErrorStream(true).start();
    List<String> lines = new ArrayList<>(List.of(new String(p.getInputStream().readAllBytes(), "UTF-8").split("\n")));
    int rc = p.waitFor();
    Set<String> out = new TreeSet<>();
    for (String ln : lines) {
      if (ln.startsWith("nests: ")) out.addAll(Arrays.asList(ln.substring(7).trim().split(" ")));
      else if (ln.startsWith("STOP: ")) stops.add("the reader: " + ln.substring(6));
    }
    if (rc != 0 && stops.isEmpty()) stops.add("the reader exited " + rc + " with no STOP line: " + String.join(" | ", lines));
    if (rc == 0 && out.isEmpty()) stops.add("the reader exited 0 and named no nest");
    return out;
  }
}
