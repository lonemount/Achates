package achates.gen;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assertions.fail;

import achates.gen.Ast.Const;
import achates.gen.Ast.Expr;
import achates.gen.Ast.Method;
import achates.gen.Ast.Program;
import achates.gen.Ast.Stmt;
import achates.gen.Ast.Type;
import achates.verify.Rng;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.LinkedHashSet;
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

/** The generator's feature set {@code m2}: control flow, loops, switches, calls and recursion (task M2-T5a). */
@Tag("fast")
class FlowGeneratorTest {
  @TempDir Path tmp;

  private static Generator.Result gen(long seed, int count) throws Generator.GenException {
    return Generator.generate(new Generator.Options(seed, count, "java", Generator.FEATURES_M2, false));
  }

  private static String text(byte[] b) {
    return new String(b, StandardCharsets.UTF_8);
  }

  // ---- what a run is -------------------------------------------------------------------------------------------

  @Test
  void theSameSeedGivesTheSameBytesAndACountIsAPrefix() throws Exception {
    Generator.Result a = gen(1, 50);
    Generator.Result b = gen(1, 50);
    assertEquals(a.files().keySet(), b.files().keySet());
    for (String f : a.files().keySet()) {
      assertTrue(Arrays.equals(a.files().get(f), b.files().get(f)), f);
    }
    assertNotEquals(text(a.files().get("src/gen/G0000.java")), text(gen(2, 50).files().get("src/gen/G0000.java")));
    Generator.Result ten = gen(1, 10);
    for (int i = 0; i < 10; i++) {
      String f = String.format("src/gen/G%04d.java", i);
      assertTrue(Arrays.equals(a.files().get(f), ten.files().get(f)), f);
    }
  }

  @Test
  void theHistogramHasNoZeroBinAtFiftyProgramsWhateverTheSeed() throws Exception {
    for (long seed : new long[] {1, 2, 3, 42, -7, Long.MAX_VALUE, Long.MIN_VALUE}) {
      Generator.Result r = gen(seed, 50);
      assertEquals(List.of(), r.histogram().zeroBins(), "seed " + seed);
      assertEquals(Histogram.BINS_M2.size(), r.histogram().counts().size());
    }
  }

  @Test
  void theBinsAreThoseOfTheCoverageFile() throws IOException {
    String toml = Files.readString(Path.of(System.getProperty("achates.coverage")));
    Set<String> expected = new TreeSet<>();
    for (String table : new String[] {"[M1]", "[M2]"}) {
      int at = toml.indexOf("\n" + table);
      int end = toml.indexOf("\n[M", at + 5);
      String section = toml.substring(at, end < 0 ? toml.length() : end);
      for (String key : new String[] {"opcodes", "descriptors", "constructs"}) {
        int k = section.indexOf("\n" + key + " = [");
        if (k < 0) {
          continue;
        }
        String list = section.substring(k, section.indexOf(']', k) + 1).replaceAll("#[^\n]*", "");
        Matcher m = Pattern.compile("\"([^\"]+)\"").matcher(list);
        while (m.find()) {
          // [M1]'s constructs (pitfalls and corners of the source) are the fixtures' business; the generator counts [M1]'s opcodes and descriptors.
          if (!(table.equals("[M1]") && key.equals("constructs"))) {
            expected.add(m.group(1));
          }
        }
      }
    }
    assertEquals(expected, new TreeSet<>(Histogram.BINS_M2), "bins against plan/coverage.toml [M1] opcodes and descriptors and [M2] opcodes and constructs");
  }

  /** docs/ir-spec.md L19: a call of a method with a boolean parameter is refused (UNSUPPORTED_INSN:invokestatic), and the caller with it. Only helpers are called. */
  @Test
  void noHelperHasABooleanParameter() throws Exception {
    Pattern helper = Pattern.compile("^    static \\w+ (\\w+)\\(([^)]*)\\) \\{$", Pattern.MULTILINE);
    int helpers = 0;
    for (long seed : new long[] {1, 2, 3}) {
      Generator.Result r = gen(seed, 50);
      for (int i = 0; i < 50; i++) {
        Matcher m = helper.matcher(text(r.files().get(String.format("src/gen/G%04d.java", i))));
        while (m.find()) {
          assertFalse(m.group(2).contains("boolean"), "seed " + seed + " program " + i + " " + m.group(1) + "(" + m.group(2) + ")");
          helpers++;
        }
      }
    }
    assertTrue(helpers > 100, "helpers: " + helpers);
  }

  @Test
  void featuresAndLanguagesAreChecked() {
    assertTrue(org.junit.jupiter.api.Assertions.assertThrows(Generator.GenException.class, () -> Generator.generate(new Generator.Options(1, 1, "java", "m7", false))).getMessage().contains("m6"));
    assertTrue(org.junit.jupiter.api.Assertions.assertThrows(Generator.GenException.class, () -> Generator.generate(new Generator.Options(1, 1, "cobol", "m2", false))).getMessage().contains("kotlin"));
  }

  @Test
  void aRunOfFeaturesM2IsMemoizedUnderItsOwnKey() throws Exception {
    var cache = new achates.verify.MemoCache(tmp.resolve("cache"));
    Path out = tmp.resolve("out");
    GenRun.Outcome first = GenRun.run(new Generator.Options(1, 40, "java", Generator.FEATURES_M2, false), out, cache);
    assertFalse(first.cacheHit());
    assertTrue(GenRun.run(new Generator.Options(1, 40, "java", Generator.FEATURES_M2, false), out, cache).cacheHit());
    GenRun.Outcome m1 = GenRun.run(new Generator.Options(1, 40, "java", Generator.FEATURES_M1, false), tmp.resolve("out1"), cache);
    assertFalse(m1.cacheHit());
    assertEquals(120, m1.methods());
    assertTrue(first.methods() > 160, "an M2 program has four entry methods and helpers: " + first.methods());
    assertEquals(List.of(), first.zeroBins());
  }

  // ---- the histogram is a claim about javac's bytecode ----------------------------------------------------------

  /** The bins that differ between what the generator counted for each method of program {@code i} and what the class file has: empty when none. */
  private static String difference(long seed, int i, Map<String, byte[]> classes) {
    Program program = M2Programs.program(seed, i).program();
    String name = String.format("gen/G%04d.class", i);
    Map<String, Map<String, Integer>> actual = ClassBins.binsPerMethod(Map.of(name, classes.get(name)));
    StringBuilder sb = new StringBuilder();
    for (Method m : program.methods()) {
      Histogram h = new Histogram(true);
      h.add(m);
      Map<String, Integer> counted = new TreeMap<>(h.counts());
      counted.keySet().removeIf(k -> k.startsWith("tricky:") || k.startsWith("pitfall:"));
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
      Map<String, byte[]> classes = ClassBins.compile(gen(seed, 50), tmp.resolve("s" + seed));
      for (int i = 0; i < 50; i++) {
        assertEquals("", difference(seed, i, classes), "seed " + seed + " program " + i);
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
      Map<String, byte[]> classes = ClassBins.compile(r, tmp.resolve("d" + seed));
      for (int i = 0; i < 60; i++) {
        assertEquals("", difference(seed, i, classes), "seed " + seed + " program " + i);
      }
    }
  }

  // ---- what the tokens say about the source ---------------------------------------------------------------------

  @Test
  void theConstructsAreInTheSource() throws Exception {
    Generator.Result r = gen(1, 60);
    StringBuilder all = new StringBuilder();
    r.files().forEach((k, v) -> {
      if (k.endsWith(".java")) {
        all.append(text(v));
      }
    });
    String src = all.toString();
    Map<String, Integer> counts = r.histogram().counts();
    Map<String, String> patterns =
        Map.ofEntries(
            Map.entry("tricky:do-while", "\\} while \\("),
            Map.entry("tricky:while-true-break", "while \\(true\\) \\{"),
            Map.entry("tricky:labeled-break", "break L\\d+;"),
            Map.entry("tricky:labeled-continue", "continue L\\d+;"),
            Map.entry("tricky:short-circuit-and", " && "),
            Map.entry("tricky:short-circuit-or", " \\|\\| "),
            Map.entry("tricky:ternary@int", " \\? "),
            Map.entry("tricky:switch-dense", "switch \\("),
            Map.entry("tricky:switch-sparse", "switch \\("),
            Map.entry("tricky:for-break-continue", "for \\("),
            Map.entry("tricky:switch-in-loop", "switch \\("));
    for (Map.Entry<String, String> e : patterns.entrySet()) {
      assertTrue(counts.get(e.getKey()) > 0, e.getKey());
      assertTrue(Pattern.compile(e.getValue()).matcher(src).find(), e.getKey() + " is counted and its source form is not there");
    }
    // A switch of the dense kind is a tableswitch in the class files, the sparse kind a lookupswitch (the count compares them).
    assertTrue(counts.get("TABLESWITCH") > 0 && counts.get("LOOKUPSWITCH") > 0);
  }

  @Test
  void aStatementNestsBeyondTheBoundOfTheIr() throws Exception {
    boolean found = false;
    for (int i = 0; i < 40 && !found; i++) {
      for (Method m : M2Programs.program(1, i).program().methods()) {
        found |= Flow.maxLevel(m.body(), 1) > Histogram.NESTING_BOUND;
      }
    }
    assertTrue(found, "no method nests past 32 levels in 40 programs");
  }

  // ---- what keeps the programs safe to run -----------------------------------------------------------------------

  static void constants(Expr e, Set<Long> out, List<String> shifts) {
    switch (e) {
      case Const c -> {
        if (c.type() != Type.BOOL) {
          out.add(c.value());
        }
      }
      case Ast.Var v -> { }
      case Ast.Bin b -> {
        constants(b.left(), out, shifts);
        constants(b.right(), out, shifts);
      }
      case Ast.Neg n -> constants(n.operand(), out, shifts);
      case Ast.Conv c -> constants(c.operand(), out, shifts);
      case Ast.Assign a -> constants(a.value(), out, shifts);
      case Ast.Rel r -> {
        constants(r.left(), out, shifts);
        constants(r.right(), out, shifts);
      }
      case Ast.AndAnd a -> {
        constants(a.left(), out, shifts);
        constants(a.right(), out, shifts);
      }
      case Ast.OrOr a -> {
        constants(a.left(), out, shifts);
        constants(a.right(), out, shifts);
      }
      case Ast.Cond c -> {
        constants(c.cond(), out, shifts);
        constants(c.whenTrue(), out, shifts);
        constants(c.whenFalse(), out, shifts);
      }
      case Ast.Call c -> c.args().forEach(x -> constants(x, out, shifts));
      case Ast.NarrowVar v -> { }
      case Ast.Narrow n -> constants(n.operand(), out, shifts);
      case Ast.Index i -> {
        constants(i.array(), out, shifts);
        constants(i.index(), out, shifts);
      }
      case Ast.Len l -> constants(l.array(), out, shifts);
      case Ast.NewArray n -> constants(n.count(), out, shifts);
    }
  }

  static void constants(List<Stmt> body, Set<Long> out, List<String> shifts, boolean[] loop, Set<Integer> iincs) {
    for (Stmt s : body) {
      switch (s) {
        case Ast.Decl d -> constants(d.init(), out, shifts);
        case Ast.Store st -> constants(st.assign(), out, shifts);
        case Ast.IInc i -> iincs.add(i.delta());
        case Ast.Return r -> constants(r.value(), out, shifts);
        case Ast.Eval e -> constants(e.call(), out, shifts);
        case Ast.Block b -> constants(b.body(), out, shifts, loop, iincs);
        case Ast.If i -> {
          constants(i.cond(), out, shifts);
          constants(i.then(), out, shifts, loop, iincs);
          constants(i.otherwise(), out, shifts, loop, iincs);
        }
        case Ast.While w -> {
          loop[0] = true;
          if (w.cond() != null) {
            constants(w.cond(), out, shifts);
          }
          constants(w.body(), out, shifts, loop, iincs);
        }
        case Ast.DoWhile d -> {
          loop[0] = true;
          constants(d.cond(), out, shifts);
          constants(d.body(), out, shifts, loop, iincs);
        }
        case Ast.For f -> {
          loop[0] = true;
          constants(f.init(), out, shifts, loop, iincs);
          if (f.cond() != null) {
            constants(f.cond(), out, shifts);
          }
          constants(f.update(), out, shifts, loop, iincs);
          constants(f.body(), out, shifts, loop, iincs);
        }
        case Ast.Switch sw -> {
          constants(sw.selector(), out, shifts);
          for (Ast.Group g : sw.groups()) {
            out.addAll(g.labels());
            constants(g.body(), out, shifts, loop, iincs);
          }
        }
        case Ast.ArrStore a -> {
          constants(a.array(), out, shifts);
          constants(a.index(), out, shifts);
          constants(a.value(), out, shifts);
        }
        case Ast.Compound c -> constants(c.rhs(), out, shifts);
        case Ast.ReturnVoid r -> { }
        case Ast.Break b -> { }
        case Ast.Continue c -> { }
      }
    }
  }

  @Test
  void methodsInACycleAndTheMethodsTheyCallUseSmallConstants() throws Exception {
    int checked = 0;
    for (long seed : new long[] {1, 2, 3}) {
      for (int i = 0; i < 50; i++) {
        Program p = M2Programs.program(seed, i).program();
        Map<String, Set<String>> calls = new TreeMap<>();
        Map<String, Boolean> loops = new TreeMap<>();
        Map<String, Set<Long>> consts = new TreeMap<>();
        Map<String, Set<Integer>> iincs = new TreeMap<>();
        for (Method m : p.methods()) {
          boolean[] loop = {false};
          Set<Long> cs = new HashSet<>();
          Set<Integer> is = new HashSet<>();
          constants(m.body(), cs, new ArrayList<>(), loop, is);
          CodeWalk w = new CodeWalk(true, true, (b, n) -> { });
          w.method(m.body());
          calls.put(m.name(), w.calls);
          loops.put(m.name(), loop[0]);
          consts.put(m.name(), cs);
          iincs.put(m.name(), is);
        }
        // The methods that hold a loop or are in a call cycle, and what they reach.
        Set<String> inCycle = new TreeSet<>();
        for (String m : calls.keySet()) {
          if (loops.get(m) || reaches(calls, m, m)) {
            inCycle.add(m);
          }
        }
        Set<String> reached = new LinkedHashSet<>(inCycle);
        List<String> todo = new ArrayList<>(inCycle);
        while (!todo.isEmpty()) {
          String m = todo.remove(todo.size() - 1);
          for (String c : calls.get(m)) {
            if (reached.add(c)) {
              todo.add(c);
            }
          }
        }
        for (String m : reached) {
          for (long c : consts.get(m)) {
            assertTrue(c >= 0 && c <= 1000, "seed " + seed + " program " + i + " method " + m + " has the constant " + c + " and a loop or recursion reaches it");
          }
          for (int d : iincs.get(m)) {
            assertTrue(d >= 1 && d <= 5, "seed " + seed + " program " + i + " method " + m + " has the iinc " + d);
          }
          checked++;
        }
      }
    }
    assertTrue(checked > 100, "checked " + checked);
  }

  private static boolean reaches(Map<String, Set<String>> calls, String from, String to) {
    Set<String> seen = new HashSet<>();
    List<String> todo = new ArrayList<>(calls.get(from));
    while (!todo.isEmpty()) {
      String m = todo.remove(todo.size() - 1);
      if (m.equals(to)) {
        return true;
      }
      if (seen.add(m) && calls.containsKey(m)) {
        todo.addAll(calls.get(m));
      }
    }
    return false;
  }

  /** Every method of 30 programs ends on edge inputs and on random ones, in well under a second, throwing only ArithmeticException. */
  @Test
  @Timeout(300)
  void everyMethodEndsOnEveryInputWeTry() throws Exception {
    for (long seed : new long[] {1, 7}) {
      Path classes = tmp.resolve("run" + seed);
      ClassBins.compile(gen(seed, 30), classes);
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
              Object[] args = new Object[m.getParameterCount()];
              for (int k = 0; k < args.length; k++) {
                Class<?> t = m.getParameterTypes()[k];
                args[k] = t == boolean.class ? (Object) rng.chance(50) : t == int.class ? (Object) (int) edgeOrRandom(rng, true) : (Object) edgeOrRandom(rng, false);
              }
              long start = System.nanoTime();
              try {
                m.invoke(null, args);
              } catch (InvocationTargetException e) {
                if (!(e.getCause() instanceof ArithmeticException)) {
                  fail("seed " + seed + " " + m + " " + Arrays.toString(args) + ": " + e.getCause());
                }
              }
              slowest = Math.max(slowest, System.nanoTime() - start);
            }
          }
        }
        assertTrue(slowest < 500_000_000L, "a call took " + slowest / 1_000_000 + " ms");
      }
    }
  }

  private static long edgeOrRandom(Rng rng, boolean isInt) {
    long[] edges = isInt
        ? new long[] {0, 1, -1, 2, 3, 7, 8, 100, 1000, Integer.MAX_VALUE, Integer.MIN_VALUE, Integer.MAX_VALUE - 1}
        : new long[] {0, 1, -1, 2, 3, 7, 8, 100, 1000, Long.MAX_VALUE, Long.MIN_VALUE, Integer.MAX_VALUE};
    if (rng.chance(60)) {
      return edges[rng.nextInt(edges.length)];
    }
    return isInt ? rng.nextInt() : rng.nextLong();
  }
}
