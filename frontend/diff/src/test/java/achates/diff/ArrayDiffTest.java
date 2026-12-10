package achates.diff;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.value.Datum;
import achates.value.Outcome;
import achates.value.Value;
import achates.value.ValueCodec;
import achates.value.ValueFormatException;
import achates.value.ValueType;
import achates.verify.MemoCache;
import achates.verify.Profile;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** The inputs of array parameters, narrow scalars, and the differential run with post-states (M3-T16a). */
@Tag("fast")
class ArrayDiffTest {
  @TempDir Path tmp;

  private static List<ValueType> types(String descriptors) throws ValueFormatException {
    return ValueCodec.parseTypes(descriptors);
  }

  private static List<List<Datum>> rows(List<String> lines, String descriptors) throws ValueFormatException {
    List<List<Datum>> out = new ArrayList<>();
    for (String line : lines) {
      out.add(ValueCodec.decodeInput(line, types(descriptors)));
    }
    return out;
  }

  /** Every array found in {@code d}, the nested ones too. */
  private static void arrays(Datum d, List<Datum.Arr> out) {
    if (d instanceof Datum.Arr a) {
      out.add(a);
      a.elements().forEach(e -> arrays(e, out));
    }
  }

  /** The lengths of the arrays {@code dims} levels down. */
  private static void innermostLengths(Datum d, int dims, Set<Integer> out) {
    if (d instanceof Datum.Arr a) {
      if (dims == 1) {
        out.add(a.elements().size());
      } else {
        a.elements().forEach(e -> innermostLengths(e, dims - 1, out));
      }
    }
  }

  private static String id(String descriptor) {
    return "ex.A#f" + descriptor;
  }

  @Test
  void anArrayParameterGetsLengthsZeroOneAFewAndALargerOneWithEdgeValuesFirst() throws Exception {
    List<String> lines = DiffInputs.lines(id("([I)I"), types("[I"), Profile.SMOKE, 1, List.of());
    Set<Integer> lengths = new java.util.TreeSet<>();
    Set<Integer> elements = new java.util.HashSet<>();
    for (List<Datum> row : rows(lines, "[I")) {
      Datum.Arr a = (Datum.Arr) row.get(0);
      lengths.add(a.elements().size());
      a.elements().forEach(e -> elements.add(((Value.Int) e).value()));
    }
    assertEquals(Set.of(0, 1, 2, 3, 5, 8, 17), lengths);
    for (int edge : new int[] {0, 1, -1, 2, Integer.MIN_VALUE, Integer.MAX_VALUE}) {
      assertTrue(elements.contains(edge), "the edge value " + edge);
    }
    assertEquals("{\"v\":\"achates-value/0.1\",\"args\":[[]]}", lines.get(0));
    assertEquals("{\"v\":\"achates-value/0.1\",\"args\":[[0]]}", lines.get(1));
  }

  @Test
  void theInputsOfAnArrayMethodAreTheSameOnEveryRunAndQuickAddsRandomRows() throws Exception {
    List<ValueType> t = types("I[J[[B");
    List<String> a = DiffInputs.lines(id("(I[J[[B)V"), t, Profile.QUICK, 5, List.of());
    assertEquals(a, DiffInputs.lines(id("(I[J[[B)V"), t, Profile.QUICK, 5, List.of()));
    assertFalse(a.equals(DiffInputs.lines(id("(I[J[[B)V"), t, Profile.QUICK, 6, List.of())));
    List<String> smoke = DiffInputs.lines(id("(I[J[[B)V"), t, Profile.SMOKE, 5, List.of());
    assertTrue(a.size() >= smoke.size() + Profile.QUICK.randomPerMethod(), a.size() + " against " + smoke.size());
    assertEquals(a.size(), new java.util.HashSet<>(a).size(), "no row twice");
    rows(a, "I[J[[B");   // every line reads against the descriptor
  }

  @Test
  void pinsComeFirstAndStayAsTheyAre() throws Exception {
    String pin = ValueCodec.encodeInput(List.of(new Datum.Arr(List.of(new Value.Int(9), new Value.Int(9), new Value.Int(9), new Value.Int(9)))));
    List<String> lines = DiffInputs.lines(id("([I)I"), types("[I"), Profile.SMOKE, 1, List.of(pin));
    assertEquals(pin, lines.get(0));
  }

  @Test
  void noNullIsGeneratedUnlessTheParameterMayBeNull() throws Exception {
    for (String d : new String[] {"[I", "[[I", "[[[Z"}) {
      for (Profile p : new Profile[] {Profile.SMOKE, Profile.QUICK}) {
        for (String line : DiffInputs.lines(id("(" + d + ")V"), types(d), p, 3, List.of())) {
          assertFalse(line.contains("null"), line);
        }
      }
    }
    DiffInputs.ArrayOptions nullable = new DiffInputs.ArrayOptions(List.of(), Set.of(0));
    List<String> lines = DiffInputs.lines(id("([[I[I)V"), types("[[I[I"), Profile.QUICK, 3, List.of(), List.of(), nullable);
    boolean nullArray = false;
    boolean nullRow = false;
    boolean secondNull = false;
    for (List<Datum> row : rows(lines, "[[I[I")) {
      nullArray |= row.get(0) == Datum.NULL;
      secondNull |= row.get(1) == Datum.NULL;
      if (row.get(0) instanceof Datum.Arr a) {
        nullRow |= a.elements().contains(Datum.NULL);
      }
    }
    assertTrue(nullArray && nullRow, "the nullable parameter sees a null array and a null row");
    assertFalse(secondNull, "the other parameter is not nullable");
    assertEquals(Datum.NULL, rows(lines, "[[I[I").get(0).get(0), "null is the first edge");
  }

  @Test
  void aLengthBoundAndAnElementBoundHold() throws Exception {
    List<DiffInputs.Range> elements = java.util.Arrays.asList(new DiffInputs.Range(-3, 3));
    DiffInputs.ArrayOptions lens = new DiffInputs.ArrayOptions(List.of(new DiffInputs.Range(2, 4)), Set.of());
    for (Profile p : new Profile[] {Profile.SMOKE, Profile.QUICK}) {
      List<String> lines = DiffInputs.lines(id("([[I)V"), types("[[I"), p, 2, List.of(), elements, lens);
      Set<Integer> seen = new java.util.TreeSet<>();
      for (List<Datum> row : rows(lines, "[[I")) {
        innermostLengths(row.get(0), 2, seen);
        List<Datum.Arr> all = new ArrayList<>();
        arrays(row.get(0), all);
        for (Datum.Arr a : all) {
          for (Datum e : a.elements()) {
            if (e instanceof Value.Int i) {
              assertTrue(i.value() >= -3 && i.value() <= 3, "element " + i.value());
            }
          }
        }
      }
      assertTrue(seen.contains(2) && seen.contains(4) && seen.stream().allMatch(l -> l >= 2 && l <= 4), "the innermost lengths are " + seen);
    }
  }

  @Test
  void narrowArraysStayInTheirTypeAndScalarsOfNarrowTypesToo() throws Exception {
    Object[][] cases = {{"B", -128L, 127L}, {"S", -32768L, 32767L}, {"C", 0L, 65535L}};
    for (Object[] c : cases) {
      String d = (String) c[0];
      long lo = (Long) c[1];
      long hi = (Long) c[2];
      Set<Long> seen = new java.util.HashSet<>();
      for (String line : DiffInputs.lines(id("([" + d + d + ")V"), types("[" + d + d), Profile.QUICK, 4, List.of())) {
        List<Datum> row = ValueCodec.decodeInput(line, types("[" + d + d));   // the codec enforces the range
        ((Datum.Arr) row.get(0)).elements().forEach(e -> seen.add((long) ((Value.Int) e).value()));
        seen.add((long) ((Value.Int) row.get(1)).value());
      }
      assertTrue(seen.contains(lo) && seen.contains(hi) && seen.contains(0L), d + " reaches " + lo + ", " + hi + " and 0");
      List<String> scalars = DiffInputs.lines(id("(" + d + ")V"), types(d), Profile.QUICK, 4, List.of());
      assertTrue(scalars.size() >= 256, d + " has its exhaustive small domain: " + scalars.size());
      for (String line : scalars) {
        ValueCodec.decodeInput(line, types(d));
      }
    }
  }

  @Test
  void booleanArraysHaveBothValues() throws Exception {
    boolean t = false;
    boolean f = false;
    for (List<Datum> row : rows(DiffInputs.lines(id("([Z)V"), types("[Z"), Profile.SMOKE, 1, List.of()), "[Z")) {
      for (Datum e : ((Datum.Arr) row.get(0)).elements()) {
        t |= ((Value.Bool) e).value();
        f |= !((Value.Bool) e).value();
      }
    }
    assertTrue(t && f);
  }

  // ---- the differential run with post-states ------------------------------------------------------------------------

  private static final String FILL = "ex.A#fill([II)V";

  /** Sides whose JVM and model answer an input line by a function of its first argument (an {@code int[]}) and its second (an {@code int}). */
  private static final class ArraySides implements Sides {
    final Function<List<Datum>, Outcome> jvm;
    final Function<List<Datum>, Outcome> model;
    final List<List<Integer>> writesSeen = new ArrayList<>();

    ArraySides(Function<List<Datum>, Outcome> jvm, Function<List<Datum>, Outcome> model) {
      this.jvm = jvm;
      this.model = model;
    }

    private static List<String> answer(List<String> inputs, Function<List<Datum>, Outcome> f) throws ValueFormatException {
      List<String> out = new ArrayList<>();
      for (String in : inputs) {
        out.add(ValueCodec.encodeOutcome(f.apply(ValueCodec.decodeInput(in, types("[II")))));
      }
      return out;
    }

    @Override
    public Answers jvm(List<Path> classpath, String methodId, List<Integer> writes, List<String> inputs, long timeoutMs) throws Exception {
      writesSeen.add(writes);
      return new Answers(answer(inputs, jvm), 1, 0, "");
    }

    @Override
    public Answers model(Path exe, String methodId, List<String> inputs, long timeoutMs, long startupMs) throws Exception {
      return new Answers(answer(inputs, model), 1, 0, "");
    }

    @Override
    public void close() {}
  }

  /** {@code fill(a, v)}: every element of {@code a} becomes {@code v}; {@code a} is the one written parameter. */
  private static Outcome fill(List<Datum> args, int offset) {
    Datum.Arr a = (Datum.Arr) args.get(0);
    int v = ((Value.Int) args.get(1)).value();
    List<Datum> post = new ArrayList<>();
    for (int k = 0; k < a.elements().size(); k++) {
      post.add(new Value.Int(v + offset));
    }
    return new Outcome.Ok(null, List.of(new Datum.Arr(post)));
  }

  private Unit unit(Map<String, Unit.Shape> shapes) throws IOException {
    Path classes = Files.createDirectories(tmp.resolve("classes"));
    Files.writeString(classes.resolve("A.class"), "stand-in for a class file");
    return new Unit("javac/ex/A", List.of(classes), "h", List.of(FILL), () -> new Unit.Prepared(tmp.resolve("main"), Set.of(FILL)), Map.of(), null, null,
        Map.of(), Map.of(), shapes);
  }

  private static Diff.Config config(MemoCache cache) {
    return new Diff.Config(Profile.SMOKE, 7, cache, null, "exec-1", "lean-1", "jdk-1", 2000, 10_000, 1);
  }

  private static final Map<String, Unit.Shape> WRITES_FIRST = Map.of(FILL, new Unit.Shape(List.of(0), DiffInputs.ArrayOptions.NONE));

  @Test
  void aModelWhosePostStateAgreesPassesAndTheJvmIsToldWhichParametersAreWritten() throws Exception {
    ArraySides sides = new ArraySides(a -> fill(a, 0), a -> fill(a, 0));
    MethodResult r = new Diff(config(null), sides).run(List.of(unit(WRITES_FIRST))).get(0);
    assertEquals(MethodResult.Status.PASS, r.status(), r.note());
    assertTrue(r.rows() > 10);
    assertEquals(List.of(List.of(0)), sides.writesSeen);
  }

  @Test
  void aPostStateThatDiffersIsAMismatchEvenWhenTheResultsAreEqual() throws Exception {
    ArraySides sides = new ArraySides(a -> fill(a, 0), a -> fill(a, 1));
    MethodResult r = new Diff(config(null), sides).run(List.of(unit(WRITES_FIRST))).get(0);
    // an empty array has the same (empty) post-state on both sides; every other row differs
    assertEquals(MethodResult.Status.FAIL, r.status());
    assertTrue(r.mismatchCount() > 0 && r.mismatchCount() < r.rows());
    assertFalse(r.mismatches().get(0).input().contains("[],"), "a row with an empty array agrees: " + r.mismatches().get(0).input());
  }

  @Test
  void aMethodWithAnArrayParameterNeedsItsWrittenParametersDeclared() throws Exception {
    ArraySides sides = new ArraySides(a -> fill(a, 0), a -> fill(a, 0));
    MethodResult r = new Diff(config(null), sides).run(List.of(unit(Map.of()))).get(0);
    assertEquals(MethodResult.Status.ERROR, r.status());
    assertTrue(r.note().contains("which parameters the method writes"), r.note());
  }

  @Test
  void aWrittenParameterThatIsNotAnArrayIsAnErrorOfTheRun() throws Exception {
    ArraySides sides = new ArraySides(a -> fill(a, 0), a -> fill(a, 0));
    MethodResult r = new Diff(config(null), sides).run(List.of(unit(Map.of(FILL, new Unit.Shape(List.of(1), DiffInputs.ArrayOptions.NONE))))).get(0);
    assertEquals(MethodResult.Status.ERROR, r.status());
    assertTrue(r.note().contains("not an array"), r.note());
  }

  @Test
  void theWrittenParametersAreAPartOfTheMemoKey() throws Exception {
    MemoCache cache = new MemoCache(tmp.resolve("memo"));
    ArraySides sides = new ArraySides(a -> fill(a, 0), a -> fill(a, 0));
    assertFalse(new Diff(config(cache), sides).run(List.of(unit(WRITES_FIRST))).get(0).cached());
    assertTrue(new Diff(config(cache), sides).run(List.of(unit(WRITES_FIRST))).get(0).cached());
    Map<String, Unit.Shape> none = Map.of(FILL, new Unit.Shape(List.of(), DiffInputs.ArrayOptions.NONE));
    // with no written parameter the same sides answer lines whose post is not empty: the run reads them against no post type and finds them unreadable
    MethodResult other = new Diff(config(cache), sides).run(List.of(unit(none))).get(0);
    assertFalse(other.cached());
    assertEquals(MethodResult.Status.FAIL, other.status());
  }

  /** Sides whose model answers what the JVM did (so the values always agree) and whose JVM reports the violations {@code found} gives for a row's index. */
  private static final class MonitoredSides implements Sides {
    final Sides jvmSide;
    final Function<Integer, String> found;
    final Map<String, List<String>> jvmLines = new java.util.HashMap<>();

    MonitoredSides(Sides jvmSide, Function<Integer, String> found) {
      this.jvmSide = jvmSide;
      this.found = found;
    }

    @Override
    public Answers jvm(List<Path> classpath, String methodId, List<Integer> writes, List<String> inputs, long timeoutMs) throws Exception {
      Answers a = jvmSide == null ? null : jvmSide.jvm(classpath, methodId, writes, inputs, timeoutMs);
      List<String> lines = a == null ? inputs.stream().map(i -> ValueCodec.encodeOutcome(new Outcome.Ok(null, List.of(new Datum.Arr(List.of()))))).toList() : a.lines();
      jvmLines.put(String.join("\n", inputs), lines);
      List<String> violations = a != null ? a.violations() : new ArrayList<>();
      if (a == null) {
        for (int k = 0; k < inputs.size(); k++) {
          violations.add(found.apply(k));
        }
      }
      return new Answers(lines, 1, 0, "", violations);
    }

    @Override
    public Answers model(Path exe, String methodId, List<String> inputs, long timeoutMs, long startupMs) {
      return new Answers(jvmLines.get(String.join("\n", inputs)), 1, 0, "");
    }

    @Override
    public void close() {}
  }

  @Test
  void aRowWithAViolationFailsWhateverTheValuesSay() throws Exception {
    MonitoredSides sides = new MonitoredSides(null, k -> k % 2 == 0 ? "" : "rule 1: arg1[0] is the array of arg0[0] (footprints are not disjoint)");
    MethodResult r = new Diff(config(null), sides).run(List.of(unit(WRITES_FIRST))).get(0);
    assertEquals(MethodResult.Status.FAIL, r.status());
    assertEquals(r.rows() / 2, r.mismatchCount());
    MethodResult.Mismatch m = r.mismatches().get(0);
    assertEquals(achates.conformance.Verdict.HEAP_VIOLATION, m.verdict());
    assertTrue(m.jvm().contains("[heap-shape: rule 1:"), m.jvm());
    assertEquals(0, r.bothDiverge());
    // a run with no violation passes on the same values
    MethodResult quiet = new Diff(config(null), new MonitoredSides(null, k -> "")).run(List.of(unit(WRITES_FIRST))).get(0);
    assertEquals(MethodResult.Status.PASS, quiet.status());
  }

  @Test
  void aValueMismatchStaysItsOwnVerdictAndCarriesTheViolationToo() throws Exception {
    ArraySides inner = new ArraySides(a -> fill(a, 0), a -> fill(a, 0));
    Sides sides = new Sides() {
      @Override
      public Answers jvm(List<Path> classpath, String methodId, List<Integer> writes, List<String> inputs, long timeoutMs) throws Exception {
        Answers a = inner.jvm(classpath, methodId, writes, inputs, timeoutMs);
        return new Answers(a.lines(), 1, 0, "", a.lines().stream().map(l -> "rule 4: arg0[0] is 1 and was 0").toList());
      }

      @Override
      public Answers model(Path exe, String methodId, List<String> inputs, long timeoutMs, long startupMs) throws Exception {
        return new ArraySides(a -> fill(a, 1), a -> fill(a, 1)).model(exe, methodId, inputs, timeoutMs, startupMs);
      }

      @Override
      public void close() {}
    };
    MethodResult r = new Diff(config(null), sides).run(List.of(unit(WRITES_FIRST))).get(0);
    assertEquals(r.rows(), r.mismatchCount());
    // the empty array's row agrees in value and still fails by its violation
    assertTrue(r.mismatches().stream().anyMatch(m -> m.verdict() == achates.conformance.Verdict.HEAP_VIOLATION));
    assertTrue(r.mismatches().stream().anyMatch(m -> m.verdict() == achates.conformance.Verdict.MISMATCH && m.jvm().contains("[heap-shape: rule 4:")));
  }

  @Test
  void theRealJvmSideRunsTheMonitorAndTheDifferentialFailsOnItsFinding() throws Exception {
    Path src = tmp.resolve("src/ex/M.java");
    Files.createDirectories(src.getParent());
    Files.writeString(src, "package ex; public class M {"
        + " public static void alias(int[][] a, int[][] b) { if (a.length > 0 && b.length > 0) a[0] = b[0]; }"
        + " public static void copy(int[][] a, int[][] b) { if (a.length > 0 && b.length > 0) a[0] = b[0].clone(); } }\n");
    Path classes = Files.createDirectories(tmp.resolve("mclasses"));
    assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "-d", classes.toString(), src.toString()));
    String alias = "ex.M#alias([[I[[I)V";
    String copy = "ex.M#copy([[I[[I)V";
    Map<String, Unit.Shape> shapes = Map.of(alias, new Unit.Shape(List.of(0), DiffInputs.ArrayOptions.NONE), copy, new Unit.Shape(List.of(0), DiffInputs.ArrayOptions.NONE));
    Unit unit = new Unit("javac/ex/M", List.of(classes), "h", List.of(alias, copy), () -> new Unit.Prepared(tmp.resolve("main"), Set.of(alias, copy)), Map.of(), null, null,
        Map.of(), Map.of(), shapes);
    try (Sides.Real real = new Sides.Real(null); MonitoredSides sides = new MonitoredSides(real, k -> "")) {
      List<MethodResult> out = new Diff(config(null), sides).run(List.of(unit));
      MethodResult a = out.get(0);
      assertEquals(MethodResult.Status.FAIL, a.status(), a.note());
      assertTrue(a.mismatches().stream().allMatch(m -> m.verdict() == achates.conformance.Verdict.HEAP_VIOLATION), a.mismatches().toString());
      assertTrue(a.mismatches().get(0).jvm().contains("rule 1:"), a.mismatches().get(0).jvm());
      assertEquals(MethodResult.Status.PASS, out.get(1).status(), out.get(1).mismatches().toString());
    }
  }

  @Test
  void theMonitorsCodeAndTheSummaryArePartsOfTheMemoKey() throws Exception {
    MemoCache cache = new MemoCache(tmp.resolve("memo"));
    MonitoredSides violating = new MonitoredSides(null, k -> "rule 1: x");
    MethodResult first = new Diff(config(cache), violating).run(List.of(unit(WRITES_FIRST))).get(0);
    assertEquals(MethodResult.Status.FAIL, first.status());
    // the violation is a part of the stored result: a second run reads it back
    MethodResult second = new Diff(config(cache), violating).run(List.of(unit(WRITES_FIRST))).get(0);
    assertTrue(second.cached());
    assertEquals(first.mismatchCount(), second.mismatchCount());
    assertEquals(first.mismatches().get(0).jvm(), second.mismatches().get(0).jvm());
    // the summary the monitor read is in the key: the same classes and inputs under another summary are a miss (the key's "writes" and "heap-monitor" parts)
    Map<String, Unit.Shape> other = Map.of(FILL, new Unit.Shape(List.of(), DiffInputs.ArrayOptions.NONE));
    assertFalse(new Diff(config(cache), violating).run(List.of(unit(other))).get(0).cached());
  }
}
