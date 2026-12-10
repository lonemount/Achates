// P24 (architect, 2026-10-11; decision "M5-mutdeep-f2, the builder's two questions", check K (a) and (c)). Two installs agree on
// every byte that a result key of the tier hashes as code: every jar but the CLI's, by its entries' names and bytes (what
// Hashes.code, HeapMonitor.codeHash, ExtractionMemo's anchors and GenRun.codeHash read), and in the CLI's jar the class files of
// every class whose nest a key hashes (ExtractionMemo.OWN_CLASSES and each nestHash(X.class) of the CLI's sources, found by rule).
//   java docs/notes/m5-mutdeep-f2-r9/KeyCode.java <A: main's install lib> <B: the branch's install lib> <B's checkout>
// Exit 0 when they agree; 1, with each difference, otherwise.
import java.io.InputStream;
import java.nio.file.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.regex.*;
import java.util.stream.Stream;
import java.util.zip.*;

public class KeyCode {
  public static void main(String[] args) throws Exception {
    Path a = Path.of(args[0]), b = Path.of(args[1]), checkout = Path.of(args[2]);
    int differences = 0;
    SortedSet<String> jars = new TreeSet<>();
    for (Path lib : List.of(a, b)) {
      try (Stream<Path> s = Files.list(lib)) {
        s.map(p -> p.getFileName().toString()).filter(n -> n.endsWith(".jar")).forEach(jars::add);
      }
    }
    Set<String> nests = nests(checkout.resolve("frontend/cli/src/main/java"));
    System.out.println("nest-hashed CLI classes, by rule: " + nests);
    Pattern nestEntry = Pattern.compile("achates/cli/(" + String.join("|", nests) + ")(\\$[^/]*)?\\.class");
    for (String jar : jars) {
      boolean cli = jar.matches("cli-[^/]*\\.jar");
      Path ja = a.resolve(jar), jb = b.resolve(jar);
      if (!Files.exists(ja) || !Files.exists(jb)) {
        System.out.println("DIFF " + jar + ": only in " + (Files.exists(ja) ? "A" : "B"));
        differences++;
        continue;
      }
      Map<String, String> ea = entries(ja), eb = entries(jb);
      if (cli) {
        ea.keySet().removeIf(n -> !nestEntry.matcher(n).matches());
        eb.keySet().removeIf(n -> !nestEntry.matcher(n).matches());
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
      System.out.println((d == 0 ? "same " : "DIFF ") + jar + (cli ? " (the nest-hashed classes: " + ea.size() + " entries)" : " (" + ea.size() + " entries)"));
      differences += d;
    }
    System.out.println(differences == 0 ? "K: the code that the keys hash is the same" : "K: " + differences + " differences");
    System.exit(differences == 0 ? 0 : 1);
  }

  /** The simple names of the CLI's classes whose nests a key hashes: the members of OWN_CLASSES and each nestHash(X.class). */
  static Set<String> nests(Path src) throws Exception {
    Set<String> out = new TreeSet<>();
    Pattern own = Pattern.compile("OWN_CLASSES\\s*=\\s*List\\.of\\(([^)]*)\\)"), cls = Pattern.compile("(\\w+)\\.class"),
        nestHash = Pattern.compile("nestHash\\(\\s*(\\w+)\\.class\\s*\\)");
    try (Stream<Path> s = Files.walk(src)) {
      for (Path f : s.filter(p -> p.toString().endsWith(".java")).toList()) {
        String text = Files.readString(f);
        Matcher m = own.matcher(text);
        while (m.find()) {
          Matcher c = cls.matcher(m.group(1));
          while (c.find()) out.add(c.group(1));
        }
        Matcher n = nestHash.matcher(text);
        while (n.find()) out.add(n.group(1));
      }
    }
    if (out.isEmpty()) throw new IllegalStateException("no nest-hashed class found under " + src);
    return out;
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
