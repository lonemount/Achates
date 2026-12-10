package review;

import achates.verify.RuntimeKey;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.stream.Stream;

/**
 * The reviewer's driver for M3-T13a, adapted to M3-T13d: the runtime part of every key is the one function
 * {@code achates.verify.RuntimeKey.of(lean dir)} (the product's own class), and this driver gives that key against two versions
 * of the runtime that differ in one definition's body. The property under review: a change after which a fresh result differs must
 * change the key. Each probe under probes/ is a runtime module in two versions, {@code <name>.A.lean} and {@code <name>.B.lean};
 * {@code run.sh} shows with {@code lake env lean} that Lean computes different values from the two, and this driver shows what the
 * key does. A check passes when the key differs between A and B, and fails when it is the same: the result read the changed
 * definition, the key did not.
 *
 * <p>Under M3-T13d's function (the hash of the whole runtime) every probe moves the key by construction. The probes stay: each is a
 * road from a piece of generated Lean to a definition that a reader of the text missed in M3-T13a's three rounds, and M4-T10 replaces
 * the body of the function with dependencies from Lean's environment, which must follow every one of them.
 *
 * <pre>
 *   java review.Keys &lt;lean dir&gt; &lt;probes dir&gt; [&lt;probe name&gt;...]
 * </pre>
 * The runtime read is the checkout's {@code lean/AchatesExec.lean}, {@code lean/AchatesExec/**} and the Lake files, copied to a
 * scratch directory, plus the probe as {@code AchatesExec/Review/&lt;Name&gt;.lean}, imported by the root: the probe stands where a
 * runtime module of the next task stands. Exit 0 when every check passes, 1 otherwise, 2 on a usage error.
 */
public final class Keys {
  /** The roads of the probes: what a piece of generated Lean reaches through, which the key must follow (M3-T13a, rounds 1 to 3). */
  private static final Map<String, String> ROADS = new LinkedHashMap<>();

  static {
    ROADS.put("notation", "twiceN reaches plusN through `infixl \" +++ \"`");
    ROADS.put("instance", "twiceI reaches plusI through an instance of Combine");
    ROADS.put("macro", "twiceM reaches plusM through `dbl!`");
    ROADS.put("where", "scaled names scale.go, declared by `where`");
    ROADS.put("sealedReal", "viaReal names plusS.real, declared by the `sealed def` macro");
    ROADS.put("universe", "first names pick, written `pick.{u}`");
    ROADS.put("guillemets", "viaQ names plusQ, written `«plusQ»`");
    ROADS.put("indentedDef", "useHidden names hidden, an indented `def`");
    ROADS.put("indentedInstance", "seeded reads an indented instance of Seed");
    ROADS.put("commandMacro", "viaC names plusC, declared by the command `java_op plusC ...`");
    ROADS.put("elabRules", "twiceE reaches plusE through `elab_rules` only");
    ROADS.put("indentedCommand", "viaIC names plusIC, declared by an indented `java_op`");
    ROADS.put("upperCommand", "viaU names plusU, declared by `JavaOp plusU ...`");
    ROADS.put("hashCommand", "viaH names plusH, declared by `#java_op plusH ...`");
    ROADS.put("openIn", "twiceO's body is `open Inner in plusO a a` in column 0");
    ROADS.put("rawString", "twiceR names plusR after `r\"\\\"` and `\"--\"`");
    ROADS.put("multilineString", "twiceS names plusS2 after a string literal whose second line starts with `def`");
    ROADS.put("variableDefault", "viaV reads k, a `variable` whose default is `plusV 1 1`");
    ROADS.put("strictBinder", "viaB names plusB, written `def plusB⦃α : Type⦄`");
  }

  public static void main(String[] args) throws IOException {
    if (args.length < 2) {
      System.err.println("usage: java review.Keys <lean dir> <probes dir> [<probe name>...]");
      System.exit(2);
    }
    Path lean = Path.of(args[0]).toAbsolutePath().normalize();
    Path probes = Path.of(args[1]).toAbsolutePath().normalize();
    List<String> only = List.of(args).subList(2, args.length);
    Map<String, String> runtime = readRuntime(lean);
    Path scratch = Files.createTempDirectory("review-keys");
    int fails = 0;
    int checks = 0;
    try {
      for (Map.Entry<String, String> road : ROADS.entrySet()) {
        String probe = road.getKey();
        if (!only.isEmpty() && !only.contains(probe)) {
          continue;
        }
        String a = Files.readString(probes.resolve(probe + ".A.lean"), StandardCharsets.UTF_8);
        String b = Files.readString(probes.resolve(probe + ".B.lean"), StandardCharsets.UTF_8);
        if (a.equals(b)) {
          System.out.println("FAIL " + probe + ": A and B ARE THE SAME TEXT");
          fails++;
          continue;
        }
        checks++;
        String keyA = key(runtime, scratch, probe, a);
        String keyB = key(runtime, scratch, probe, b);
        boolean moved = !keyA.equals(keyB);
        System.out.println((moved ? "ok   " : "FAIL ") + probe + " (" + road.getValue() + "; A and B differ at line " + firstDiff(a, b) + "): the key "
            + (moved ? "moves" : "is the same") + " (" + keyA.substring(0, 12) + " / " + keyB.substring(0, 12) + ")");
        if (!moved) {
          fails++;
        }
      }
    } finally {
      try (Stream<Path> s = Files.walk(scratch)) {
        s.sorted(Comparator.reverseOrder()).forEach(p -> p.toFile().delete());
      }
    }
    System.out.println("Keys: " + checks + " check(s), " + fails + " failure(s)");
    System.exit(fails == 0 ? 0 : 1);
  }

  /** The key of the runtime with the probe {@code text} as {@code AchatesExec/Review/<Name>.lean}, imported by the root. */
  private static String key(Map<String, String> runtime, Path scratch, String probe, String text) throws IOException {
    String module = "Review/" + Character.toUpperCase(probe.charAt(0)) + probe.substring(1);
    Map<String, String> files = new TreeMap<>(runtime);
    files.put("AchatesExec/" + module + ".lean", text);
    files.put("AchatesExec.lean", runtime.get("AchatesExec.lean") + "\nimport AchatesExec." + module.replace('/', '.') + "\n");
    Path dir = scratch.resolve(probe);
    if (Files.exists(dir)) {
      try (Stream<Path> s = Files.walk(dir)) {
        s.sorted(Comparator.reverseOrder()).forEach(p -> p.toFile().delete());
      }
    }
    for (Map.Entry<String, String> f : files.entrySet()) {
      Path p = dir.resolve(f.getKey());
      Files.createDirectories(p.getParent());
      Files.writeString(p, f.getValue(), StandardCharsets.UTF_8);
    }
    return RuntimeKey.of(dir);
  }

  private static Map<String, String> readRuntime(Path lean) throws IOException {
    Map<String, String> files = new TreeMap<>();
    Path root = lean.resolve("AchatesExec.lean");
    if (!Files.isRegularFile(root)) {
      throw new IOException("no " + root);
    }
    files.put("AchatesExec.lean", Files.readString(root, StandardCharsets.UTF_8));
    for (String f : List.of("lakefile.toml", "lean-toolchain", "lake-manifest.json")) {
      if (Files.isRegularFile(lean.resolve(f))) {
        files.put(f, Files.readString(lean.resolve(f), StandardCharsets.UTF_8));
      }
    }
    try (Stream<Path> s = Files.walk(lean.resolve("AchatesExec"))) {
      for (Path p : s.filter(Files::isRegularFile).filter(p -> p.toString().endsWith(".lean")).sorted().toList()) {
        files.put(lean.relativize(p).toString().replace('\\', '/'), Files.readString(p, StandardCharsets.UTF_8));
      }
    }
    return files;
  }

  private static int firstDiff(String a, String b) {
    String[] la = a.split("\n", -1);
    String[] lb = b.split("\n", -1);
    for (int i = 0; i < Math.min(la.length, lb.length); i++) {
      if (!la[i].equals(lb[i])) {
        return i + 1;
      }
    }
    return Math.min(la.length, lb.length) + 1;
  }
}
