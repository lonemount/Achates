package achates.gen;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.verify.MemoCache;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class GeneratorTest {
  @TempDir Path tmp;

  private static Generator.Options java(long seed, int count) {
    return new Generator.Options(seed, count, "java", Generator.FEATURES_M1, false);
  }

  private static Generator.Result gen(long seed, int count) throws Generator.GenException {
    return Generator.generate(java(seed, count));
  }

  @Test
  void theSameSeedGivesTheSameBytes() throws Exception {
    Generator.Result a = gen(1, 50);
    Generator.Result b = gen(1, 50);
    assertEquals(a.files().keySet(), b.files().keySet());
    for (String f : a.files().keySet()) {
      assertTrue(Arrays.equals(a.files().get(f), b.files().get(f)), f);
    }
    Generator.Result c = gen(2, 50);
    assertNotEquals(new String(a.files().get("src/gen/G0000.java")), new String(c.files().get("src/gen/G0000.java")));
  }

  @Test
  void aSmallerCountIsAPrefixOfALargerOne() throws Exception {
    Generator.Result five = gen(9, 5);
    Generator.Result ten = gen(9, 10);
    for (int i = 0; i < 5; i++) {
      String f = String.format("src/gen/G%04d.java", i);
      assertTrue(Arrays.equals(five.files().get(f), ten.files().get(f)), f);
    }
  }

  @Test
  void theHistogramHasNoZeroBinAtFiftyPrograms() throws Exception {
    for (long seed : new long[] {1, 2, 3, 42, -7, Long.MAX_VALUE, Long.MIN_VALUE}) {
      Generator.Result r = gen(seed, 50);
      assertEquals(List.of(), r.histogram().zeroBins(), "seed " + seed);
      assertEquals(0, Histogram.zeroBinsOf(text(r.files().get("histogram.json"))).size());
    }
  }

  @Test
  void theHistogramBinsAreThoseOfTheCoverageFile() throws IOException {
    String toml = Files.readString(Path.of(System.getProperty("achates.coverage")));
    int m1 = toml.indexOf("\n[M1]");
    int end = toml.indexOf("\n[M", m1 + 5);
    String section = toml.substring(m1, end < 0 ? toml.length() : end);
    Set<String> expected = new HashSet<>();
    for (String key : new String[] {"opcodes", "descriptors"}) {
      int at = section.indexOf("\n" + key + " = [");
      String list = section.substring(at, section.indexOf("\n]", at) + 2 > at ? section.indexOf(']', at) + 1 : at);
      String noComments = list.replaceAll("#[^\n]*", "");
      Matcher m = Pattern.compile("\"([^\"]+)\"").matcher(noComments);
      while (m.find()) {
        expected.add(m.group(1));
      }
    }
    assertFalse(expected.isEmpty());
    Set<String> bins = new HashSet<>(Histogram.BINS);
    Set<String> missing = new HashSet<>(expected);
    missing.removeAll(bins);
    Set<String> extra = new HashSet<>(bins);
    extra.removeAll(expected);
    assertEquals(Set.of(), missing, "bins plan/coverage.toml [M1] needs");
    assertEquals(Set.of(), extra, "bins that plan/coverage.toml [M1] does not list");
  }

  @Test
  void requestsM1CannotServeAreRefused() {
    var cobol = assertThrows(Generator.GenException.class, () -> Generator.generate(new Generator.Options(1, 1, "cobol", "m1", false)));
    assertTrue(cobol.getMessage().contains("java, kotlin or both"), cobol.getMessage());
    var near = assertThrows(Generator.GenException.class, () -> Generator.generate(new Generator.Options(1, 1, "java", "m1", true)));
    assertTrue(near.getMessage().contains("from M4"), near.getMessage());
    assertThrows(Generator.GenException.class, () -> Generator.generate(new Generator.Options(1, 1, "java", "m7", false)));
    assertThrows(Generator.GenException.class, () -> Generator.generate(new Generator.Options(1, 0, "java", "m1", false)));
  }

  private Map<String, byte[]> compile(Generator.Result r, Path dir) throws IOException {
    return ClassBins.compile(r, dir);
  }

  @Test
  void everyProgramCompilesWithJavac() throws Exception {
    Map<String, byte[]> classes = compile(gen(1, 50), tmp);
    assertEquals(50, classes.size());
  }

  private static Map<String, Integer> binsOf(Map<String, byte[]> classes) {
    return ClassBins.binsOf(classes);
  }

  @Test
  void theHistogramIsTheCountOfTheInstructionsJavacEmits() throws Exception {
    for (long seed : new long[] {1, 5, 99, -3}) {
      Map<String, byte[]> classes = compile(gen(seed, 50), tmp.resolve("s" + seed));
      for (int i = 0; i < 50; i++) {
        Histogram h = new Histogram();
        h.add(ProgramGenerator.program(seed, i));
        Map<String, Integer> counted = new java.util.TreeMap<>(h.counts());
        counted.values().removeIf(n -> n == 0);
        String name = String.format("gen/G%04d.class", i);
        assertEquals(counted, binsOf(Map.of(name, classes.get(name))), "seed " + seed + " program " + i);
      }
    }
  }

  /** Many seeds: the abstract programs and the class files agree, and no seed leaves a zero bin. */
  @Test
  @Tag("deep")
  void manySeedsAgreeWithJavac() throws Exception {
    for (long seed = 100; seed < 400; seed++) {
      Generator.Result r = gen(seed, 60);
      assertEquals(List.of(), r.histogram().zeroBins(), "seed " + seed);
      Map<String, Integer> counted = new java.util.TreeMap<>(r.histogram().counts());
      counted.values().removeIf(n -> n == 0);
      assertEquals(counted, binsOf(compile(r, tmp.resolve("d" + seed))), "seed " + seed);
    }
  }

  @Test
  void methodIdsAndFocusesAreListed() throws Exception {
    Generator.Result r = gen(3, 4);
    assertEquals(12, r.methods().size());
    assertTrue(r.methods().get(0).id().startsWith("gen.G0000#m0("), r.methods().get(0).id());
    assertEquals(ProgramGenerator.BOOL_METHOD, r.methods().get(2).focus());
    String manifest = text(r.files().get(Generator.MANIFEST));
    assertTrue(manifest.contains("\"schema\": \"achates-gen/0.1\""));
    assertEquals(List.of("histogram.json", "histogram.md"), GenRun.listedFiles(manifest).stream().filter(f -> !f.startsWith("src/")).toList());
    assertTrue(manifest.endsWith("\n"));
  }

  @Test
  void aRunIsMemoizedAndRewritesItsOwnOutputDirectory() throws Exception {
    MemoCache cache = new MemoCache(tmp.resolve("cache"));
    Path out = tmp.resolve("out");
    GenRun.Outcome first = GenRun.run(java(1, 30), out, cache);
    assertFalse(first.cacheHit());
    byte[] g0 = Files.readAllBytes(out.resolve("src/gen/G0000.java"));
    GenRun.Outcome second = GenRun.run(java(1, 30), out, cache);
    assertTrue(second.cacheHit());
    assertTrue(Arrays.equals(g0, Files.readAllBytes(out.resolve("src/gen/G0000.java"))));
    // A smaller run in the same directory leaves none of the larger run's classes behind.
    GenRun.run(java(1, 3), out, cache);
    assertFalse(Files.exists(out.resolve("src/gen/G0010.java")));
    assertTrue(Files.exists(out.resolve("src/gen/G0002.java")));
    // A directory with other content is refused.
    Path other = tmp.resolve("other");
    Files.createDirectories(other);
    Files.writeString(other.resolve("precious.txt"), "x");
    assertThrows(Generator.GenException.class, () -> GenRun.run(java(1, 3), other, cache));
    assertTrue(Files.exists(other.resolve("precious.txt")));
    // Another seed is another key.
    assertFalse(GenRun.run(java(2, 30), tmp.resolve("out2"), cache).cacheHit());
  }

  private static String text(byte[] b) {
    return new String(b, StandardCharsets.UTF_8);
  }
}
