package review;

import achates.gen.Generator;
import achates.gen.Reduction;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.HexFormat;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/**
 * Review M6-T6 (docs/reviews/M6-T6.md): the generator's output by content, through its public API only.
 *
 * <p>{@code java review.Pin6 r11}: one line per request of a fixed grid of the feature sets m1 to m5 (every language, seven seeds
 * with both extreme longs, counts 1 and 13, the near misses of m4, and selected generation of single programs): the request and the
 * SHA-256 of its file map (path, NUL, the file's hex SHA-256, LF; paths sorted). expected/r11.tsv is this output from main's generator
 * at the branch's merge base ddae3a8cc (tools/pin-r11.sh); run.sh compares the branch's lines with it (R11, plan/M6-tasks.md M6-T6).
 *
 * <p>{@code java review.Pin6 reduce}: for every feature set m1 to m6, both languages and three programs of two seeds, whether
 * {@code Reduction.original(options, index).source(language)} (what `achates reduce` requires an original source to equal,
 * docs/generator.md section 13) equals the file that the same options generate. One line each: {@code same} or {@code DIFFERS}.
 */
public final class Pin6 {
  private Pin6() {}

  static final List<String> FEATURES = List.of("m1", "m2", "m3", "m4", "m5");
  static final List<String> LANGS = List.of("java", "kotlin", "both");
  static final long[] SEEDS = {1, -7, 0, 2, Long.MIN_VALUE, Long.MAX_VALUE, 20261021L};

  public static void main(String[] args) throws Exception {
    switch (args[0]) {
      case "r11" -> r11();
      case "reduce" -> reduce();
      default -> throw new IllegalArgumentException(args[0]);
    }
  }

  static void r11() throws Exception {
    for (String f : FEATURES) {
      for (String lang : LANGS) {
        for (long seed : SEEDS) {
          for (int count : new int[] {1, 13}) {
            line(f, lang, seed, count, -1, false);
          }
          if (f.equals("m4")) line(f, lang, seed, 5, -1, true);
          line(f, lang, seed, 13, 0, false);
          line(f, lang, seed, 13, 12, false);
        }
      }
    }
  }

  static void line(String f, String lang, long seed, int count, int index, boolean near) throws Exception {
    var o = new Generator.Options(seed, count, lang, f, near);
    String digest;
    try {
      digest = digest(Generator.generate(o, index).files());
    } catch (Generator.GenException e) {
      digest = "refused: " + e.getMessage();
    }
    System.out.println(f + "\t" + lang + "\t" + seed + "\t" + count + "\t" + index + "\t" + (near ? "near" : "-") + "\t" + digest);
  }

  static String digest(Map<String, byte[]> files) throws Exception {
    MessageDigest all = MessageDigest.getInstance("SHA-256");
    for (var file : new TreeMap<>(files).entrySet()) {
      all.update(file.getKey().getBytes(StandardCharsets.UTF_8));
      all.update((byte) 0);
      all.update(HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(file.getValue())).getBytes(StandardCharsets.UTF_8));
      all.update((byte) '\n');
    }
    return HexFormat.of().formatHex(all.digest());
  }

  static void reduce() throws Exception {
    for (String f : List.of("m1", "m2", "m3", "m4", "m5", "m6")) {
      for (long seed : new long[] {1, -7}) {
        var o = new Generator.Options(seed, 3, "both", f, false);
        Map<String, byte[]> files = Generator.generate(o).files();
        for (int i = 0; i < 3; i++) {
          for (String lang : List.of("java", "kotlin")) {
            String name = "src/gen/G%04d.%s".formatted(i, lang.equals("java") ? "java" : "kt");
            String generated = new String(files.get(name), StandardCharsets.UTF_8);
            String rebuilt;
            try {
              rebuilt = Reduction.original(o, i).source(lang);
            } catch (Exception e) {
              rebuilt = null;
            }
            System.out.println(f + "\t" + seed + "\t" + name + "\t" + (generated.equals(rebuilt) ? "same" : "DIFFERS"));
          }
        }
      }
    }
  }
}
