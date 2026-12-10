import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.security.MessageDigest;
import java.util.*;

/** Read-only acceptance (b): compare the actual witness memos named by --mutation-rows. */
public class WitnessCounts {
  record Run(String name, String key, String bytes) {}

  static List<Run> read(Path trace, Path above, Path below) throws Exception {
    var paths = new HashMap<String, String>();
    var runs = new ArrayList<Run>();
    String records;
    try (var raw = Files.newInputStream(trace);
         var input = trace.toString().endsWith(".gz") ? new java.util.zip.GZIPInputStream(raw) : raw) {
      records = new String(input.readAllBytes(), StandardCharsets.UTF_8);
    }
    // Stored fields may contain CR; only LF separates records.
    for (String line : records.split("\n", -1)) {
      String[] f = line.split("\t", -1);
      if (f[0].equals("mutation-read") && f[3].startsWith("evidence/")) {
        String previous = paths.put(f[1], f[3]);
        if (previous != null && !previous.equals(f[3])) throw new AssertionError("multiple witness keys in a bracket");
      }
      if (!f[0].equals("mutation-hit") || !f[3].equals("evidence")) continue;
      String key = Objects.requireNonNull(paths.get(f[2]), "witness key absent from trace");
      Path file = Files.isRegularFile(above.resolve(key)) ? above.resolve(key) : below.resolve(key);
      byte[] bytes = Files.readAllBytes(file);
      String hash = HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes));
      if (!hash.equals(f[6])) throw new AssertionError("memo differs from the CLI result: " + key);
      String text = new String(bytes, StandardCharsets.UTF_8);
      if (!text.startsWith("achates-evidence-witness/2\nfailure\t\n")) throw new AssertionError("failed witness: " + key);
      runs.add(new Run(f[4], key, text));
    }
    return runs;
  }

  static int findings(String bytes) {
    return bytes.split("rule 5:", -1).length - 1;
  }

  public static void main(String[] args) throws Exception {
    List<Run> before = read(Path.of(args[0]), Path.of(args[1]), Path.of(args[4]));
    List<Run> after = read(Path.of(args[2]), Path.of(args[3]), Path.of(args[4]));
    if (before.size() != after.size()) throw new AssertionError("witness count changed");
    var pairs = new HashMap<String, String>();
    int oldFindings = 0, newFindings = 0, changed = 0, increased = 0;
    for (int i = 0; i < before.size(); i++) {
      Run a = before.get(i), b = after.get(i);
      if (!a.name.equals(b.name)) throw new AssertionError("witness order/name changed");
      if (a.key.equals(b.key)) throw new AssertionError("witness key did not change");
      String previous = pairs.putIfAbsent(a.key, b.key);
      if (previous != null) {
        if (!previous.equals(b.key)) throw new AssertionError("key pair changed");
        continue;
      }
      int x = findings(a.bytes), y = findings(b.bytes);
      if (y < x) throw new AssertionError("lost check-5 finding: " + a.name);
      oldFindings += x; newFindings += y;
      if (!a.bytes.equals(b.bytes)) changed++;
      if (x != y) {
        increased++;
        System.out.println("increased\t" + a.name + "\t" + x + "\t" + y + "\t" + a.key + "\t" + b.key);
      }
    }
    if (new HashSet<>(pairs.values()).size() != pairs.size()) throw new AssertionError("key pairs not one-to-one");
    System.out.println("witness-result-events\t" + before.size());
    System.out.println("unique-witness-memos\t" + pairs.size());
    System.out.println("changed-witness-payloads\t" + changed);
    System.out.println("memos-with-added-check-5\t" + increased);
    System.out.println("check-5-findings-before\t" + oldFindings);
    System.out.println("check-5-findings-after\t" + newFindings);
    System.out.println("additional-check-5-findings\t" + (newFindings - oldFindings));
  }
}
