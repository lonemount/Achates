package achates.diff;

import static org.junit.jupiter.api.Assertions.*;
import achates.jvmrun.RunShape;
import achates.value.*;
import achates.verify.*;
import java.nio.file.*;
import java.util.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** JVM integration with a value-level test oracle; emitted object models are exercised at M4-T2a activation. */
@Tag("fast")
class ObjectDiffTest {
  @TempDir Path tmp;
  static final String CLS = "ex.DiffBox", METHOD = CLS + "#bump(I)Lex/DiffBox;", CTOR = CLS + "#<init>(I)V";
  static RunShape shape() {
    return new RunShape(true, List.of(new ClassTable.Layout(CLS, ClassTable.Kind.FINAL,
        List.of(new ClassTable.FieldDecl("x", "I"), new ClassTable.FieldDecl("data", "[I")))), Set.of(CLS));
  }
  static Datum box(int x) {
    return shape().classes().object(new ValueType.Obj(CLS), List.of(new Value.Int(x), new Datum.Arr(List.of(new Value.Int(x)))));
  }
  Unit unit(String method, List<Integer> writes) throws Exception {
    var cp = List.of(Path.of(ex.DiffBox.class.getProtectionDomain().getCodeSource().getLocation().toURI()));
    return new Unit("objects", cp, "model-v1", List.of(method), () -> new Unit.Prepared(tmp.resolve("fake-model"), Set.of(method)),
        Map.of(), null, null, Map.of(), Map.of(), Map.of(method, new Unit.Shape(writes, DiffInputs.ArrayOptions.NONE, shape())));
  }
  Diff.Config config() {
    return new Diff.Config(Profile.SMOKE, 7, new MemoCache(tmp.resolve("cache")), tmp.resolve("pins"), "runtime", "lean", "jdk", 5000, 5000, 1);
  }
  static final class Oracle implements Sides {
    final Sides.Real real = new Sides.Real(null);
    final boolean stalePost;
    int generated, jvmBatches, modelBatches;
    List<String> lastInputs;
    boolean lookupOnly;
    int candidateShift;
    boolean generationFails;
    Oracle(boolean stalePost) { this.stalePost = stalePost; }
    @Override public Answers jvm(List<Path> cp, String method, List<Integer> writes, List<String> in, long timeout) throws Exception {
      throw new AssertionError("object metadata must reach the JVM side");
    }
    @Override public Answers jvm(List<Path> cp, String hash, String method, List<Integer> writes, List<String> in, long timeout, RunShape metadata) throws Exception {
      assertFalse(lookupOnly, "a hit must not run the JVM");
      jvmBatches++;
      lastInputs = List.copyOf(in);
      return real.jvm(cp, hash, method, writes, in, timeout, metadata);
    }
    @Override public Optional<Datum> objectInput(List<Path> cp, String hash, RunShape metadata, ValueType.Obj type, int seed) throws Exception {
      generated++;
      if (generationFails) throw new IllegalStateException("object generation failed");
      if (candidateShift != 0) return Optional.of(box(seed + candidateShift));
      return real.objectInput(cp, hash, metadata, type, seed);
    }
    @Override public Answers model(Path exe, String method, List<String> lines, long timeout, long startup) throws Exception {
      assertFalse(lookupOnly, "a hit must not run the model");
      modelBatches++;
      var id = achates.jvmrun.MethodId.parse(method, shape());
      var answers = new ArrayList<String>();
      for (String line : lines) {
        var args = ValueCodec.decodeInput(line, id.params(), shape().classes());
        Outcome out;
        if (method.equals(CTOR)) {
          int n = ((Value.Int) args.getFirst()).value();
          out = n < 0 ? new Outcome.Threw("java.lang.IllegalArgumentException") : new Outcome.Ok(box(n), List.of());
        } else {
          var before = (Datum.Obj) args.getFirst();
          int n = ((Value.Int) args.get(1)).value();
          int x = ((Value.Int) before.get("x")).value() + n;
          out = new Outcome.Ok(box(x), List.of(stalePost ? before : box(x)));
        }
        answers.add(ValueCodec.encodeOutcome(out));
      }
      return new Answers(answers, 0, 0, "");
    }
    @Override public void endUnit() { real.endUnit(); }
    @Override public void close() { real.close(); }
  }

  @Test void objectInputsAndWholeReceiverPostsCompareAndMemoize() throws Exception {
    var unit = unit(METHOD, List.of(0));
    try (var sides = new Oracle(false)) {
      var first = new Diff(config(), sides).run(List.of(unit)).getFirst();
      assertEquals(MethodResult.Status.PASS, first.status(), first.toString());
      assertTrue(first.rows() > 0);
      assertEquals(60, sides.generated);
      var candidates = java.util.stream.IntStream.range(0, 60).mapToObj(ObjectDiffTest::box).toList();
      var id = achates.jvmrun.MethodId.parse(METHOD, shape());
      assertEquals(DiffInputs.lines(METHOD, id.params(), Profile.SMOKE, 7, List.of(), List.of(),
          DiffInputs.ArrayOptions.NONE, Map.of(0, candidates)), sides.lastInputs, "the miss must keep exactly the same input lines");
      sides.lookupOnly = true;
      var again = new Diff(config(), sides).run(List.of(unit)).getFirst();
      assertTrue(again.cached());
      assertEquals(first.rows(), again.rows());
      assertEquals(120, sides.generated, "object candidates must be regenerated before lookup");
      assertEquals(1, sides.jvmBatches);
      assertEquals(1, sides.modelBatches);
    }
    try (var sides = new Oracle(false)) {
      var changedSummary = new Diff(config(), sides).run(List.of(unit(METHOD, List.of()))).getFirst();
      assertEquals(MethodResult.Status.FAIL, changedSummary.status());
      assertFalse(changedSummary.cached());
    }
  }

  @Test void changedObjectCandidatesMissAndFailedGenerationCannotHit() throws Exception {
    var unit = unit(METHOD, List.of(0));
    try (var sides = new Oracle(false)) {
      var cfg = config();
      var first = new Diff(cfg, sides).run(List.of(unit)).getFirst();
      assertEquals(MethodResult.Status.PASS, first.status());
      var original = sides.lastInputs;
      sides.candidateShift = 1;
      var changed = new Diff(cfg, sides).run(List.of(unit)).getFirst();
      assertEquals(MethodResult.Status.PASS, changed.status(), changed.toString());
      assertFalse(changed.cached(), "the same recipe with other candidate values must miss");
      assertNotEquals(original, sides.lastInputs);
      sides.candidateShift = 0;
      sides.lookupOnly = true;
      assertTrue(new Diff(cfg, sides).run(List.of(unit)).getFirst().cached());
      sides.generationFails = true;
      var failed = new Diff(cfg, sides).run(List.of(unit)).getFirst();
      assertEquals(MethodResult.Status.ERROR, failed.status());
      assertFalse(failed.cached());
      assertEquals(2, sides.jvmBatches);
      assertEquals(2, sides.modelBatches);
    }
  }

  @Test void inputRecipeAndComparisonDependenciesInvalidate() throws Exception {
    var base = config();
    var unit = unit(METHOD, List.of(0));
    try (var sides = new Oracle(false)) {
      assertEquals(MethodResult.Status.PASS, new Diff(base, sides).run(List.of(unit)).getFirst().status());
      var variants = List.of(
          new Diff.Config(Profile.QUICK, base.seed(), base.cache(), base.pins(), base.execHash(), base.leanId(), base.jdkId(), base.timeoutMs(), base.startupMs(), 1),
          new Diff.Config(base.profile(), 8, base.cache(), base.pins(), base.execHash(), base.leanId(), base.jdkId(), base.timeoutMs(), base.startupMs(), 1),
          new Diff.Config(base.profile(), base.seed(), base.cache(), base.pins(), "runtime-2", base.leanId(), base.jdkId(), base.timeoutMs(), base.startupMs(), 1),
          new Diff.Config(base.profile(), base.seed(), base.cache(), base.pins(), base.execHash(), "lean-2", base.jdkId(), base.timeoutMs(), base.startupMs(), 1),
          new Diff.Config(base.profile(), base.seed(), base.cache(), base.pins(), base.execHash(), base.leanId(), "jdk-2", base.timeoutMs(), base.startupMs(), 1),
          new Diff.Config(base.profile(), base.seed(), base.cache(), base.pins(), base.execHash(), base.leanId(), base.jdkId(), 6000, base.startupMs(), 1),
          new Diff.Config(base.profile(), base.seed(), base.cache(), base.pins(), base.execHash(), base.leanId(), base.jdkId(), base.timeoutMs(), 6000, 1));
      for (var cfg : variants) {
        int generated = sides.generated;
        var result = new Diff(cfg, sides).run(List.of(unit)).getFirst();
        assertFalse(result.cached());
        assertEquals(MethodResult.Status.PASS, result.status(), result.toString());
        assertTrue(sides.generated > generated);
      }
      var changedUnits = List.of(
          recipeUnit(unit, "model-2", Map.of(), DiffInputs.ArrayOptions.NONE),
          recipeUnit(unit, unit.leanHash(), Map.of(METHOD, Arrays.asList(null, new DiffInputs.Range(-2, 2))), DiffInputs.ArrayOptions.NONE),
          recipeUnit(unit, unit.leanHash(), Map.of(), new DiffInputs.ArrayOptions(List.of(new DiffInputs.Range(1, 2)), Set.of())),
          recipeUnit(unit, unit.leanHash(), Map.of(), new DiffInputs.ArrayOptions(List.of(), Set.of(0))));
      for (var changed : changedUnits) {
        int generated = sides.generated;
        assertFalse(new Diff(base, sides).run(List.of(changed)).getFirst().cached());
        assertTrue(sides.generated > generated);
      }
      Files.createDirectories(base.pins());
      String a = ValueCodec.encodeInput(List.of(box(17), new Value.Int(3)));
      String b = ValueCodec.encodeInput(List.of(box(18), new Value.Int(4)));
      Path pin = base.pins().resolve(Pins.fileName(METHOD));
      Files.writeString(pin, a + "\n" + b + "\n");
      assertFalse(new Diff(base, sides).run(List.of(unit)).getFirst().cached());
      assertEquals(List.of(a, b), sides.lastInputs.subList(0, 2));
      Files.writeString(pin, b + "\n" + a + "\n");
      assertFalse(new Diff(base, sides).run(List.of(unit)).getFirst().cached(), "pin order affects row order");
      assertEquals(List.of(b, a), sides.lastInputs.subList(0, 2));
      Files.writeString(pin, "invalid\n");
      int generated = sides.generated;
      assertEquals(MethodResult.Status.ERROR, new Diff(base, sides).run(List.of(unit)).getFirst().status());
      assertEquals(generated, sides.generated, "bad pins fail before generation or lookup");
      Files.delete(pin);
      sides.lookupOnly = true;
      assertTrue(new Diff(base, sides).run(List.of(unit)).getFirst().cached(), "restoring the recipe restores its result");
    }
  }

  Unit recipeUnit(Unit original, String lean, Map<String, List<DiffInputs.Range>> ranges, DiffInputs.ArrayOptions arrays) {
    return new Unit(original.name(), original.classpath(), lean, original.methods(),
        () -> new Unit.Prepared(tmp.resolve("fake-model"), Set.of(METHOD)), Map.of(), null, null, Map.of(), ranges,
        Map.of(METHOD, new Unit.Shape(List.of(0), arrays, shape())));
  }

  @Test void changedMethodAtTheSameClasspathIsComparedAgain() throws Exception {
    Path cp = Files.createDirectories(tmp.resolve("changed-classes"));
    Path cls = Files.createDirectories(cp.resolve("ex")).resolve("DiffBox.class");
    byte[] original;
    try (var in = ex.DiffBox.class.getResourceAsStream("DiffBox.class")) { original = in.readAllBytes(); }
    Files.write(cls, original);
    var unit = new Unit("changed", List.of(cp), "model-v1", List.of(METHOD),
        () -> new Unit.Prepared(tmp.resolve("fake-model"), Set.of(METHOD)), Map.of(), null, null, Map.of(), Map.of(),
        Map.of(METHOD, new Unit.Shape(List.of(0), DiffInputs.ArrayOptions.NONE, shape())));
    try (var sides = new Oracle(false)) {
      var cfg = config();
      assertEquals(MethodResult.Status.PASS, new Diff(cfg, sides).run(List.of(unit)).getFirst().status());
      sides.lookupOnly = true;
      assertTrue(new Diff(cfg, sides).run(List.of(unit)).getFirst().cached());
      Path source = tmp.resolve("DiffBox.java");
      Files.writeString(source, """
          package ex;
          public final class DiffBox {
            public int x;
            public int[] data = new int[1];
            public static DiffBox gen(int seed) {
              var out = new DiffBox(); out.x = seed; out.data[0] = seed; return out;
            }
            public DiffBox bump(int n) {
              x += n + 1; data[0] += n + 1;
              var out = new DiffBox(); out.x = x; out.data = data.clone(); return out;
            }
          }
          """);
      assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "-d", cp.toString(), source.toString()));
      sides.lookupOnly = false;
      int generated = sides.generated;
      var changed = new Diff(cfg, sides).run(List.of(unit)).getFirst();
      assertFalse(changed.cached());
      assertEquals(MethodResult.Status.FAIL, changed.status(), changed.toString());
      assertTrue(changed.mismatchCount() > 0);
      assertEquals(generated + 60, sides.generated);
      Files.write(cls, original);
      sides.lookupOnly = true;
      assertTrue(new Diff(cfg, sides).run(List.of(unit)).getFirst().cached());
    }
  }

  @Test void constructorsUseDeclaredInputsAndTheObjectResultIncludingThrows() throws Exception {
    try (var sides = new Oracle(false)) {
      var result = new Diff(config(), sides).run(List.of(unit(CTOR, List.of()))).getFirst();
      assertEquals(MethodResult.Status.PASS, result.status(), result.toString());
      assertTrue(result.rows() > 0);
    }
  }

  @Test void incorrectObjectPostsAreMismatchesAndPinsReadWithTheClassTable() throws Exception {
    var cfg = config();
    Files.createDirectories(cfg.pins());
    String pin = ValueCodec.encodeInput(List.of(box(17), new Value.Int(3)));
    Files.writeString(cfg.pins().resolve(Pins.fileName(METHOD)), pin + "\n");
    var id = achates.jvmrun.MethodId.parse(METHOD, shape());
    assertEquals(List.of(pin), Pins.load(cfg.pins(), METHOD, id.params(), shape().classes()));
    try (var sides = new Oracle(true)) {
      var result = new Diff(cfg, sides).run(List.of(unit(METHOD, List.of(0)))).getFirst();
      assertEquals(MethodResult.Status.FAIL, result.status());
      assertFalse(result.mismatches().isEmpty());
    }
  }

  @Test void objectArrayAndNarrowScalarShapesAreDeterministicAndBounded() throws Exception {
    var types = List.of(new ValueType.Obj(CLS), new ValueType.Array(ValueType.BYTE), ValueType.CHAR, ValueType.LONG);
    var choices = Map.of(0, List.of(box(0), box(7)));
    var ranges = Arrays.asList(null, new DiffInputs.Range(-2, 2), new DiffInputs.Range(4, 7), new DiffInputs.Range(-3, 3));
    var lines = DiffInputs.lines("objects", types, Profile.QUICK, 1, List.of(), ranges, DiffInputs.ArrayOptions.NONE, choices);
    assertEquals(lines, DiffInputs.lines("objects", types, Profile.QUICK, 1, List.of(), ranges, DiffInputs.ArrayOptions.NONE, choices));
    for (String line : lines) {
      var args = ValueCodec.decodeInput(line, types, shape().classes());
      assertTrue(args.getFirst() instanceof Datum.Obj);
      assertTrue(((Value.Int) args.get(2)).value() >= 4 && ((Value.Int) args.get(2)).value() <= 7);
      assertTrue(((Value.Long) args.get(3)).value() >= -3 && ((Value.Long) args.get(3)).value() <= 3);
    }
  }
}
