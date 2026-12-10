package achates.gen;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assertions.fail;

import achates.gen.Ast.Method;
import achates.gen.Ast.Program;
import achates.gen.Ast.Type;
import achates.verify.Rng;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.Timeout;
import org.junit.jupiter.api.io.TempDir;

/** The generator's feature set {@code m3}: arrays, narrow types, constants of any size (task M3-T8, docs/generator.md section 9). */
@Tag("fast")
class M3GeneratorTest {
  @TempDir Path tmp;

  private static Generator.Result gen(long seed, int count, String lang) throws Generator.GenException {
    return Generator.generate(new Generator.Options(seed, count, lang, Generator.FEATURES_M3, false));
  }

  private static String text(byte[] b) {
    return new String(b, StandardCharsets.UTF_8);
  }

  // ---- what a run is ---------------------------------------------------------------------------------------------

  @Test
  void theSameSeedGivesTheSameBytesAndACountIsAPrefix() throws Exception {
    Generator.Result a = gen(1, 50, "both");
    Generator.Result b = gen(1, 50, "both");
    assertEquals(a.files().keySet(), b.files().keySet());
    for (String f : a.files().keySet()) {
      assertTrue(Arrays.equals(a.files().get(f), b.files().get(f)), f);
    }
    assertNotEquals(text(a.files().get("src/gen/G0000.java")), text(gen(2, 50, "java").files().get("src/gen/G0000.java")));
    Generator.Result ten = gen(1, 10, "both");
    for (int i = 0; i < 10; i++) {
      for (String ext : new String[] {".java", ".kt"}) {
        String f = String.format("src/gen/G%04d", i) + ext;
        assertTrue(Arrays.equals(a.files().get(f), ten.files().get(f)), f);
      }
    }
  }

  @Test
  void aProgramIsTheProgramOfM2WithArrayMethodsAfterIt() throws Exception {
    for (int i = 0; i < 20; i++) {
      List<String> base = M2Programs.program(1, i, false).program().methods().stream().map(Method::name).toList();
      List<String> names = M3Programs.program(1, i).program().methods().stream().map(Method::name).toList();
      assertEquals(base, names.subList(0, base.size()), "program " + i);
      assertEquals(List.of("a0", "a1", "a2"), names.subList(base.size(), names.size()), "program " + i);
    }
  }

  @Test
  void theHistogramHasNoZeroBinAtFiftyProgramsWhateverTheSeed() throws Exception {
    for (long seed : new long[] {1, 2, 3, 42, -7, Long.MAX_VALUE, Long.MIN_VALUE}) {
      Generator.Result r = gen(seed, 50, "java");
      assertEquals(List.of(), r.histogram().zeroBins(), "seed " + seed);
      assertEquals(Histogram.BINS_M3.size(), r.histogram().counts().size());
    }
  }

  @Test
  void aProgramHasThreeArrayMethodsWithAFocusEach() throws Exception {
    for (int i = 0; i < 30; i++) {
      M2Programs.Composed c = M3Programs.program(5, i);
      for (int j = 0; j < 3; j++) {
        assertEquals(ArrayGenerator.focus(5, i, j), c.foci().get("a" + j));
      }
    }
    // 15 programs make every focus: the rotation walks the 43 bins three at a time
    Set<String> seen = new TreeSet<>();
    for (int i = 0; i < 15; i++) {
      for (int j = 0; j < 3; j++) {
        seen.add(ArrayGenerator.focus(9, i, j));
      }
    }
    assertEquals(new TreeSet<>(ArrayGenerator.FOCI), seen);
  }

  /** The bins are those of {@code [M3]} that a generator can write; the rest are named, with the reason. */
  @Test
  void theBinsAreThoseOfTheCoverageFileAndTheRestAreNamed() throws IOException {
    String toml = Files.readString(Path.of(System.getProperty("achates.coverage")));
    toml = toml.replaceAll("#[^\n]*", "");
    int at = toml.indexOf("\n[M3]");
    int end = toml.indexOf("\n[M", at + 5);
    String section = toml.substring(at, end < 0 ? toml.length() : end);
    Set<String> expected = new TreeSet<>();
    for (String key : new String[] {"opcodes", "descriptors", "constructs"}) {
      int k = section.indexOf("\n" + key + " = [");
      String list = section.substring(k, section.indexOf(']', k) + 1);
      Matcher m = Pattern.compile("\"([^\"]+)\"").matcher(list);
      while (m.find()) {
        // the rule: tokens are verdicts on fixtures, not something a generated program is
        if (!m.group(1).startsWith("rule:")) {
          expected.add(m.group(1));
        }
      }
    }
    Set<String> actual = new TreeSet<>();
    actual.addAll(Histogram.M3_OPCODES);
    actual.addAll(Histogram.M3_DESCRIPTORS);
    actual.addAll(Histogram.M3_CONSTRUCTS);
    Set<String> overlap = new TreeSet<>(actual);
    overlap.retainAll(Histogram.M3_NOT_GENERATED.keySet());
    assertEquals(Set.of(), overlap, "a bin is both generated and left out");
    actual.addAll(Histogram.M3_NOT_GENERATED.keySet());
    assertEquals(expected, actual, "bins and left-out tokens against plan/coverage.toml [M3] opcodes, descriptors and constructs");
  }

  // ---- the histogram is a claim about javac's bytecode ----------------------------------------------------------

  /** The bins that differ between what the generator counted for each method of program {@code i} and what the class file has. */
  private static String difference(long seed, int i, Map<String, byte[]> classes) {
    Program program = M3Programs.program(seed, i).program();
    String name = String.format("gen/G%04d.class", i);
    Map<String, Map<String, Integer>> actual = ClassBins.binsPerMethod(Map.of(name, classes.get(name)));
    StringBuilder sb = new StringBuilder();
    for (Method m : program.methods()) {
      Histogram h = new Histogram(true, true);
      h.add(m);
      Map<String, Integer> counted = new TreeMap<>(h.counts());
      counted.keySet().removeIf(k -> k.startsWith("tricky:") || k.startsWith("pitfall:") || k.startsWith("corner:"));
      counted.values().removeIf(n -> n == 0);
      Map<String, Integer> real = actual.get(program.className() + "#" + m.name());
      for (String bin : new TreeSet<>(Stream.concat(counted.keySet().stream(), real.keySet().stream()).toList())) {
        int c = counted.getOrDefault(bin, 0);
        int r = real.getOrDefault(bin, 0);
        if (c != r) {
          sb.append(m.name()).append(' ').append(bin).append(": generator ").append(c).append(", javac ").append(r).append("; ");
        }
      }
    }
    return sb.toString();
  }

  @Test
  void theHistogramIsTheCountOfTheInstructionsJavacEmitsMethodByMethod() throws Exception {
    for (long seed : new long[] {1, 5, 99, -3}) {
      Map<String, byte[]> classes = ClassBins.compile(gen(seed, 50, "java"), tmp.resolve("s" + seed));
      for (int i = 0; i < 50; i++) {
        assertEquals("", difference(seed, i, classes), "seed " + seed + " program " + i);
      }
    }
  }

  /** Many seeds: the abstract programs and the class files agree, and no seed leaves a zero bin. */
  @Test
  @Tag("deep")
  void manySeedsAgreeWithJavac() throws Exception {
    for (long seed = 100; seed < 300; seed++) {
      Generator.Result r = gen(seed, 60, "java");
      assertEquals(List.of(), r.histogram().zeroBins(), "seed " + seed);
      Map<String, byte[]> classes = ClassBins.compile(r, tmp.resolve("d" + seed));
      for (int i = 0; i < 60; i++) {
        assertEquals("", difference(seed, i, classes), "seed " + seed + " program " + i);
      }
    }
  }

  // ---- what the tokens say about the source ---------------------------------------------------------------------

  @Test
  void theConstructsAreInTheSource() throws Exception {
    Generator.Result r = gen(1, 60, "java");
    StringBuilder all = new StringBuilder();
    r.files().forEach((k, v) -> {
      if (k.endsWith(".java")) {
        all.append(text(v));
      }
    });
    String src = all.toString();
    Map<String, Integer> counts = r.histogram().counts();
    Map<String, String> patterns =
        Map.of(
            "tricky:narrow-compound", "\\b[bp] [-+*&|^]= ",
            "pitfall:narrow-cast", "\\(\\((byte|short|char)\\) ",
            "pitfall:boolean-array", "boolean\\[\\] a",
            "corner:byte-array-load", "byte\\[\\] a",
            "corner:negative-array-size", "new int\\[\\(n & 7\\) - \\d\\]",
            "NEWARRAY", "new (int|long|byte|short|char|boolean)\\[",
            "ARRAYLENGTH", "\\.length\\b",
            "AASTORE", "m\\[i\\] = new int\\[");
    patterns.forEach((bin, regex) -> {
      assertTrue(counts.get(bin) > 0, bin);
      assertTrue(Pattern.compile(regex).matcher(src).find(), bin + " is counted and its source form is not there");
    });
  }

  /** Every narrow cast has a variable below it, so javac does not fold it; every cast operand is an int that is not itself narrow. */
  @Test
  void aCastIsNeverFoldedAndNeverOfANarrowValue() throws Exception {
    int casts = 0;
    for (long seed : new long[] {1, 2, 3}) {
      for (int i = 0; i < 50; i++) {
        for (Method m : M3Programs.program(seed, i).program().methods()) {
          for (Ast.Narrow n : narrows(m.body())) {
            assertTrue(n.operand().hasVar(), "seed " + seed + " " + m.name() + ": a cast of a constant");
            assertTrue(n.operand() instanceof Ast.Bin || n.operand() instanceof Ast.Var || n.operand() instanceof Ast.Call, "seed " + seed + " " + m.name() + ": " + n.operand());
            casts++;
          }
        }
      }
    }
    assertTrue(casts > 100, "casts: " + casts);
  }

  private static List<Ast.Narrow> narrows(List<Ast.Stmt> body) {
    java.util.ArrayList<Ast.Narrow> out = new java.util.ArrayList<>();
    for (Ast.Stmt s : body) {
      collect(s, out);
    }
    return out;
  }

  private static void collect(Ast.Stmt s, List<Ast.Narrow> out) {
    switch (s) {
      case Ast.Decl d -> collect(d.init(), out);
      case Ast.Store st -> collect(st.assign(), out);
      case Ast.Return r -> collect(r.value(), out);
      case Ast.ArrStore a -> {
        collect(a.array(), out);
        collect(a.index(), out);
        collect(a.value(), out);
      }
      case Ast.Compound c -> collect(c.rhs(), out);
      case Ast.If i -> {
        collect(i.cond(), out);
        i.then().forEach(x -> collect(x, out));
        i.otherwise().forEach(x -> collect(x, out));
      }
      case Ast.Block b -> b.body().forEach(x -> collect(x, out));
      case Ast.While w -> {
        if (w.cond() != null) {
          collect(w.cond(), out);
        }
        w.body().forEach(x -> collect(x, out));
      }
      case Ast.DoWhile d -> {
        collect(d.cond(), out);
        d.body().forEach(x -> collect(x, out));
      }
      case Ast.For f -> {
        f.init().forEach(x -> collect(x, out));
        if (f.cond() != null) {
          collect(f.cond(), out);
        }
        f.update().forEach(x -> collect(x, out));
        f.body().forEach(x -> collect(x, out));
      }
      case Ast.Switch sw -> {
        collect(sw.selector(), out);
        sw.groups().forEach(g -> g.body().forEach(x -> collect(x, out)));
      }
      case Ast.Eval e -> collect(e.call(), out);
      case Ast.IInc i -> { }
      case Ast.Break b -> { }
      case Ast.Continue c -> { }
      case Ast.ReturnVoid r -> { }
    }
  }

  private static void collect(Ast.Expr e, List<Ast.Narrow> out) {
    switch (e) {
      case Ast.Narrow n -> {
        out.add(n);
        collect(n.operand(), out);
      }
      case Ast.Bin b -> {
        collect(b.left(), out);
        collect(b.right(), out);
      }
      case Ast.Neg n -> collect(n.operand(), out);
      case Ast.Conv c -> collect(c.operand(), out);
      case Ast.Assign a -> collect(a.value(), out);
      case Ast.Rel r -> {
        collect(r.left(), out);
        collect(r.right(), out);
      }
      case Ast.AndAnd a -> {
        collect(a.left(), out);
        collect(a.right(), out);
      }
      case Ast.OrOr a -> {
        collect(a.left(), out);
        collect(a.right(), out);
      }
      case Ast.Cond c -> {
        collect(c.cond(), out);
        collect(c.whenTrue(), out);
        collect(c.whenFalse(), out);
      }
      case Ast.Call c -> c.args().forEach(x -> collect(x, out));
      case Ast.Index i -> {
        collect(i.array(), out);
        collect(i.index(), out);
      }
      case Ast.Len l -> collect(l.array(), out);
      case Ast.NewArray n -> collect(n.count(), out);
      case Ast.Const c -> { }
      case Ast.Var v -> { }
      case Ast.NarrowVar v -> { }
    }
  }

  // ---- the small-constant rule is gone (decision "M3-T8") -----------------------------------------------------------

  /** The methods of M2's kinds that hold a loop use constants outside 0 to 1000 and `iinc` steps outside 1 to 5: the rule of decision "M2-T5a" item 3 does not hold in m3 (it still holds in m2: {@code FlowGeneratorTest}). */
  @Test
  void methodsWithLoopsUseConstantsOfAnySize() throws Exception {
    boolean large = false;
    boolean negative = false;
    boolean iinc = false;
    for (int i = 0; i < 50; i++) {
      for (Method m : M3Programs.program(1, i).program().methods()) {
        if (m.name().startsWith("a")) {
          continue;
        }
        boolean[] loop = {false};
        Set<Long> cs = new java.util.HashSet<>();
        Set<Integer> is = new java.util.HashSet<>();
        FlowGeneratorTest.constants(m.body(), cs, new java.util.ArrayList<>(), loop, is);
        if (loop[0]) {
          large |= cs.stream().anyMatch(c -> c > 1000);
          negative |= cs.stream().anyMatch(c -> c < 0);
          iinc |= is.stream().anyMatch(d -> d < 1 || d > 5);
        }
      }
    }
    assertTrue(large && negative && iinc, "a loop method with a constant above 1000: " + large + ", below 0: " + negative + ", an iinc outside 1..5: " + iinc);
  }

  // ---- what keeps the programs safe to run -----------------------------------------------------------------------

  private static Object[] arguments(java.lang.reflect.Method m, Rng rng) {
    Class<?>[] types = m.getParameterTypes();
    Object[] args = new Object[types.length];
    for (int k = 0; k < args.length; k++) {
      Class<?> t = types[k];
      int n = rng.chance(20) ? rng.nextInt(2) : rng.nextInt(18);
      if (t == int[].class) {
        int[] a = new int[n];
        for (int j = 0; j < n; j++) {
          a[j] = rng.chance(50) ? rng.nextInt(9) - 4 : rng.nextInt();
        }
        args[k] = a;
      } else if (t == long[].class) {
        long[] a = new long[n];
        for (int j = 0; j < n; j++) {
          a[j] = rng.nextLong();
        }
        args[k] = a;
      } else if (t == byte[].class) {
        byte[] a = new byte[n];
        for (int j = 0; j < n; j++) {
          a[j] = (byte) rng.nextInt();
        }
        args[k] = a;
      } else if (t == short[].class) {
        short[] a = new short[n];
        for (int j = 0; j < n; j++) {
          a[j] = (short) rng.nextInt();
        }
        args[k] = a;
      } else if (t == char[].class) {
        char[] a = new char[n];
        for (int j = 0; j < n; j++) {
          a[j] = (char) rng.nextInt();
        }
        args[k] = a;
      } else if (t == boolean[].class) {
        boolean[] a = new boolean[n];
        for (int j = 0; j < n; j++) {
          a[j] = rng.chance(50);
        }
        args[k] = a;
      } else if (t == int[][].class) {
        int[][] a = new int[Math.min(n, 4)][];
        for (int j = 0; j < a.length; j++) {
          a[j] = new int[rng.nextInt(5)];
        }
        args[k] = a;
      } else if (t == boolean.class) {
        args[k] = rng.chance(50);
      } else if (t == byte.class) {
        args[k] = (byte) rng.nextInt();
      } else if (t == short.class) {
        args[k] = (short) rng.nextInt();
      } else if (t == char.class) {
        args[k] = (char) rng.nextInt();
      } else if (t == int.class) {
        args[k] = rng.chance(60) ? rng.nextInt(20) - 4 : rng.nextInt();
      } else {
        args[k] = rng.nextLong();
      }
    }
    return args;
  }

  /** Every method of 30 programs ends on edge inputs and on random ones, in well under a second, throwing only what the program means to. */
  @Test
  @Timeout(300)
  void everyMethodEndsOnEveryInputWeTry() throws Exception {
    Set<String> expected = Set.of("ArithmeticException", "ArrayIndexOutOfBoundsException", "NegativeArraySizeException");
    int calls = 0;
    int threw = 0;
    for (long seed : new long[] {1, 7}) {
      Path classes = tmp.resolve("run" + seed);
      ClassBins.compile(gen(seed, 30, "java"), classes);
      try (URLClassLoader loader = new URLClassLoader(new URL[] {classes.resolve("classes").toUri().toURL()})) {
        Rng rng = Rng.forStream(seed, "inputs");
        long slowest = 0;
        for (int i = 0; i < 30; i++) {
          Class<?> c = Class.forName(String.format("gen.G%04d", i), true, loader);
          for (java.lang.reflect.Method m : c.getDeclaredMethods()) {
            if (m.isSynthetic()) {
              continue;
            }
            m.setAccessible(true);
            for (int row = 0; row < 40; row++) {
              Object[] args = arguments(m, rng);
              long start = System.nanoTime();
              try {
                m.invoke(null, args);
              } catch (InvocationTargetException e) {
                threw++;
                if (!expected.contains(e.getCause().getClass().getSimpleName())) {
                  fail("seed " + seed + " " + m + ": " + e.getCause());
                }
              }
              calls++;
              slowest = Math.max(slowest, System.nanoTime() - start);
            }
          }
        }
        assertTrue(slowest < 500_000_000L, "a call took " + slowest / 1_000_000 + " ms");
      }
    }
    assertTrue(calls > 1000, "calls " + calls);
    assertTrue(threw > 0 && threw < calls, "threw " + threw + " of " + calls);
  }

  // ---- the twin --------------------------------------------------------------------------------------------------

  @Test
  void everyJavaMethodHasItsKotlinFunctionWithTheSameShape() throws Exception {
    Generator.Result r = gen(3, 40, "both");
    Pattern java = Pattern.compile("^    (?:public )?static (\\S+) (\\w+)\\(([^)]*)\\) \\{$", Pattern.MULTILINE);
    Pattern kotlin = Pattern.compile("^fun (\\w+)\\(([^)]*)\\): (\\S+) \\{$", Pattern.MULTILINE);
    int arrayMethods = 0;
    for (int i = 0; i < 40; i++) {
      String j = text(r.files().get(String.format("src/gen/G%04d.java", i)));
      String k = text(r.files().get(String.format("src/gen/G%04d.kt", i)));
      Matcher jm = java.matcher(j);
      Matcher km = kotlin.matcher(k);
      while (jm.find()) {
        assertTrue(km.find(), "program " + i + " has no Kotlin function for " + jm.group(2));
        assertEquals(jm.group(2), km.group(1), "program " + i);
        assertEquals(jm.group(3).split(",").length, km.group(2).split(",").length, "program " + i + " " + jm.group(2));
        if (jm.group(2).startsWith("a")) {
          arrayMethods++;
        }
      }
      assertFalse(km.find(), "program " + i + " has a Kotlin function that Java lacks");
    }
    assertEquals(120, arrayMethods);
  }

  /** An array method returns an `int[]`, a scalar or nothing: the descriptors of [M3] have no other array result, and the histogram has no bin for one. */
  @Test
  void noMethodReturnsAnArrayThatHasNoBin() {
    for (int i = 0; i < 60; i++) {
      for (Method m : M3Programs.program(11, i).program().methods()) {
        assertTrue(m.ret() != Type.LONG_ARR && m.ret() != Type.BYTE_ARR && m.ret() != Type.SHORT_ARR && m.ret() != Type.CHAR_ARR && m.ret() != Type.BOOL_ARR && m.ret() != Type.INT_ARR2, m.name());
      }
    }
  }
}
