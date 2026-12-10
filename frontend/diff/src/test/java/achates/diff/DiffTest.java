package achates.diff;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.conformance.Verdict;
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
import java.util.Set;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.BiFunction;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** The engine, with sides that are functions: no JVM worker and no Lean process. */
@Tag("fast")
class DiffTest {
  private static final String ADD = "ex.Q#add(II)I";
  private static final List<ValueType> II = List.of(ValueType.INT, ValueType.INT);

  @TempDir Path tmp;

  /** Sides whose answers are computed by functions of the decoded arguments. */
  private static class Fake implements Sides {
    final AtomicInteger jvmBatches = new AtomicInteger();
    final AtomicInteger modelBatches = new AtomicInteger();
    final BiFunction<Integer, Integer, String> jvm;
    final BiFunction<Integer, Integer, String> model;
    int crashes;

    Fake(BiFunction<Integer, Integer, String> jvm, BiFunction<Integer, Integer, String> model) {
      this.jvm = jvm;
      this.model = model;
    }

    static List<String> answer(List<String> inputs, BiFunction<Integer, Integer, String> f) throws ValueFormatException {
      List<String> out = new ArrayList<>();
      for (String in : inputs) {
        List<Datum> args = ValueCodec.decodeInput(in, II);
        out.add(f.apply(((Value.Int) args.get(0)).value(), ((Value.Int) args.get(1)).value()));
      }
      return out;
    }

    @Override
    public Answers jvm(List<Path> classpath, String methodId, List<Integer> writes, List<String> inputs, long timeoutMs) throws Exception {
      jvmBatches.incrementAndGet();
      return new Answers(answer(inputs, jvm), 3, 0, "");
    }

    @Override
    public Answers model(Path exe, String methodId, List<String> inputs, long timeoutMs, long startupMs) throws Exception {
      modelBatches.incrementAndGet();
      return new Answers(answer(inputs, model), 4, crashes, "");
    }

    @Override
    public void close() {}
  }

  private static String ok(int v) {
    return ValueCodec.encodeOutcome(new Outcome.Ok(new Value.Int(v), List.of()));
  }

  private static String threw(String cls) {
    return ValueCodec.encodeOutcome(new Outcome.Threw(cls));
  }

  private static final BiFunction<Integer, Integer, String> ADDER = (a, b) -> ok(a + b);

  @Test
  void aRealCappedModelBatchReportsItsUnrunRowsAndNeverMemoizesThem() throws Exception {
    Fake sides = new Fake(ADDER, ADDER) {
      @Override
      public Answers model(Path exe, String methodId, List<String> inputs, long timeoutMs, long startupMs) throws Exception {
        List<String> good = Fake.answer(inputs, ADDER);
        StringBuilder body = new StringBuilder("#!/usr/bin/env bash\nwhile IFS= read -r line; do case \"$line\" in\n");
        for (int k = 0; k < inputs.size(); k++) {
          body.append("'").append(inputs.get(k)).append("') ")
              .append(List.of(1, 4, 8, 13).contains(k) ? "exit 3" : "echo '" + good.get(k) + "'").append(";;\n");
        }
        body.append("esac; done\n");
        Files.writeString(exe, body);
        Files.setPosixFilePermissions(exe, java.nio.file.attribute.PosixFilePermissions.fromString("rwx------"));
        try (Sides.Real real = new Sides.Real(null)) {
          return real.model(exe, methodId, inputs, timeoutMs, startupMs);
        }
      }
    };
    MemoCache cache = new MemoCache(tmp.resolve("cache"));
    Diff diff = new Diff(config(Profile.SMOKE, cache, null), sides);
    MethodResult r = diff.run(List.of(unit("h", Set.of(ADD)))).getFirst();
    assertEquals(MethodResult.Status.FAIL, r.status());
    assertEquals(4, r.crashes());
    assertEquals(0, r.modelTimeouts());
    assertEquals(r.rows() - 14, r.modelNotRun());
    assertEquals(4, r.modelStoppedAfterFailures());
    assertEquals(r.modelNotRun() + 4, r.mismatchCount());
    assertEquals("not run", r.mismatches().stream().filter(m -> m.row() == 15).findFirst().orElseThrow().model());
    assertEquals(r, MethodResult.deserialize(r.unit(), r.method(), r.serialize()));
    assertEquals(r.modelNotRun(), r.asCached().modelNotRun());
    assertEquals(r.modelStoppedAfterFailures(), r.asCached().modelStoppedAfterFailures());
    assertFalse(diff.run(List.of(unit("h", Set.of(ADD)))).getFirst().cached());
    java.io.StringWriter out = new java.io.StringWriter();
    java.io.StringWriter err = new java.io.StringWriter();
    Report.print(List.of(r), "smoke", 20, new java.io.PrintWriter(out), new java.io.PrintWriter(err));
    assertTrue(out.toString().contains("not run"));
    assertTrue(out.toString().contains("4 failure(s) stopped batches"));
    assertTrue(err.toString().contains("model: not run"));
    assertTrue(err.toString().contains("batch stopped after 4 failure(s)"));
    out.getBuffer().setLength(0);
    Report.print(java.util.Collections.nCopies(Report.METHOD_LINES + 1, r), "smoke", 0,
        new java.io.PrintWriter(out), new java.io.PrintWriter(err));
    assertTrue(out.toString().contains("not run"));
    assertTrue(out.toString().contains((r.modelNotRun() * (Report.METHOD_LINES + 1)) + " model row(s) not run"));
  }

  private Unit unit(String leanHash, Set<String> registry) throws IOException {
    Path classes = Files.createDirectories(tmp.resolve("classes"));
    Files.writeString(classes.resolve("A.class"), "stand-in for a class file");
    return new Unit("javac/ex/Q", List.of(classes), leanHash, List.of(ADD), () -> new Unit.Prepared(tmp.resolve("main"), registry));
  }

  private Diff.Config config(Profile profile, MemoCache cache, Path pins) {
    return new Diff.Config(profile, 7, cache, pins, "exec-1", "lean-1", "jdk-1", 2000, 10_000, 2);
  }

  @Test
  void aModelThatAgreesPasses() throws Exception {
    Fake sides = new Fake(ADDER, ADDER);
    List<MethodResult> r = new Diff(config(Profile.QUICK, null, null), sides).run(List.of(unit("h", Set.of(ADD))));
    assertEquals(1, r.size());
    assertEquals(MethodResult.Status.PASS, r.get(0).status());
    assertEquals(0, r.get(0).mismatchCount());
    assertTrue(r.get(0).rows() > 100);
    assertEquals(3, r.get(0).jvmMillis());
    assertEquals(4, r.get(0).modelMillis());
    assertTrue(Report.passed(r));
  }

  @Test
  void theJvmSideIsGivenTheClasspathHashTheKeyUses() throws Exception {
    List<String> hashes = new ArrayList<>();
    Fake sides = new Fake(ADDER, ADDER) {
      @Override
      public Answers jvm(List<Path> classpath, String classpathHash, String methodId, List<Integer> writes, List<String> inputs, long timeoutMs) throws Exception {
        hashes.add(classpathHash);
        return jvm(classpath, methodId, writes, inputs, timeoutMs);
      }
    };
    Unit u = unit("h", Set.of(ADD));
    new Diff(config(Profile.QUICK, null, null), sides).run(List.of(u));
    assertFalse(hashes.isEmpty());
    assertEquals(List.of(achates.jvmrun.JvmRunner.classpathHash(u.classpath())), hashes.stream().distinct().toList());
  }

  @Test
  void aPlantedBugInTheModelIsFoundAndReportedWithItsInput() throws Exception {
    // iadd that subtracts: wrong on every row where b is not 0
    Fake sides = new Fake(ADDER, (a, b) -> ok(a - b));
    List<MethodResult> r = new Diff(config(Profile.QUICK, null, null), sides).run(List.of(unit("h", Set.of(ADD))));
    MethodResult m = r.get(0);
    assertEquals(MethodResult.Status.FAIL, m.status());
    assertTrue(m.mismatchCount() > 100);
    assertEquals(MethodResult.KEPT, m.mismatches().size());
    MethodResult.Mismatch first = m.mismatches().get(0);
    assertEquals(Verdict.MISMATCH, first.verdict());
    assertTrue(first.input().startsWith("{\"v\":\"achates-value/0.1\",\"args\":["));
    assertFalse(Report.passed(r));
  }

  @Test
  void aSemanticsMismatchIsClassifiedAgainstTheGeneratedModel() throws Exception {
    Fake sides = new Fake(ADDER, (a, b) -> ok(a - b)) {
      @Override
      public Answers classificationModel(Path exe, String methodId, List<String> inputs, long timeoutMs, long startupMs) throws Exception {
        return new Answers(answer(inputs, (a, b) -> a == 0 ? ok(a - b) : ok(a + b)), 2, 0, "");
      }
    };
    MethodResult result = new Diff(config(Profile.QUICK, null, null), sides).run(List.of(unit("h", Set.of(ADD)))).getFirst();
    assertEquals(MethodResult.Status.FAIL, result.status());
    assertTrue(result.note().matches("sem-diff classification: [1-9][0-9]* model too \\(lifter or words\\), [1-9][0-9]* semantics alone \\(AchatesExec semantics\\)"), result.note());
    assertTrue(result.mismatches().stream().allMatch(m -> m.model().matches(".*\\[sem-diff: (?:model too|semantics alone)]")));
    java.io.StringWriter err = new java.io.StringWriter();
    Report.print(List.of(result), "quick", MethodResult.KEPT, new java.io.PrintWriter(new java.io.StringWriter()), new java.io.PrintWriter(err));
    assertTrue(err.toString().contains(result.note()), err.toString());
  }

  @Test
  void stoppingAtTheFirstMismatchRunsTheRowsOfTheBatchesUpToIt() throws Exception {
    Fake full = new Fake(ADDER, (a, b) -> ok(a - b));
    MethodResult all = new Diff(config(Profile.QUICK, null, null), full).run(List.of(unit("h", Set.of(ADD)))).get(0);
    Fake sides = new Fake(ADDER, (a, b) -> ok(a - b));
    MethodResult r = new Diff(config(Profile.QUICK, null, null), sides).stopAtFirstMismatch().run(List.of(unit("h", Set.of(ADD)))).get(0);
    assertEquals(MethodResult.Status.FAIL, r.status());
    assertTrue(r.rows() < all.rows() / 2, "ran " + r.rows() + " of " + all.rows());
    assertTrue(r.mismatchCount() > 0 && r.mismatchCount() < all.mismatchCount());
    assertTrue(sides.modelBatches.get() >= 1 && sides.modelBatches.get() < 10);
    assertEquals(all.mismatches().get(0), r.mismatches().get(0));
  }

  @Test
  void stoppingAtTheFirstMismatchStartsNoMethodAfterAFailedOneAndAPassIsComplete() throws Exception {
    Path classes = Files.createDirectories(tmp.resolve("classes"));
    Files.writeString(classes.resolve("A.class"), "stand-in for a class file");
    String sub = "ex.Q#sub(II)I";
    Unit two = new Unit("javac/ex/Q", List.of(classes), "h", List.of(ADD, sub), () -> new Unit.Prepared(tmp.resolve("main"), Set.of(ADD, sub)));
    List<MethodResult> r = new Diff(config(Profile.SMOKE, null, null), new Fake(ADDER, (a, b) -> ok(a - b))).stopAtFirstMismatch().run(List.of(two));
    assertEquals(1, r.size());
    assertEquals(ADD, r.get(0).method());
    MethodResult complete = new Diff(config(Profile.SMOKE, null, null), new Fake(ADDER, ADDER)).run(List.of(unit("h", Set.of(ADD)))).get(0);
    MethodResult stopMode = new Diff(config(Profile.SMOKE, null, null), new Fake(ADDER, ADDER)).stopAtFirstMismatch().run(List.of(unit("h", Set.of(ADD)))).get(0);
    assertEquals(MethodResult.Status.PASS, stopMode.status());
    assertEquals(complete.rows(), stopMode.rows());
  }

  @Test
  void aResultThatStoppedEarlyIsNotStored() throws Exception {
    MemoCache cache = new MemoCache(tmp.resolve("memo"));
    Fake sides = new Fake(ADDER, (a, b) -> ok(a - b));
    new Diff(config(Profile.SMOKE, cache, null), sides).stopAtFirstMismatch().run(List.of(unit("h", Set.of(ADD))));
    MethodResult again = new Diff(config(Profile.SMOKE, cache, null), new Fake(ADDER, (a, b) -> ok(a - b))).run(List.of(unit("h", Set.of(ADD)))).get(0);
    assertFalse(again.cached());
  }

  @Test
  void anExceptionClassIsComparedAndAReturnedValueNeverEqualsAThrownOne() throws Exception {
    Fake same = new Fake((a, b) -> b == 0 ? threw("java.lang.ArithmeticException") : ok(a), (a, b) -> b == 0 ? threw("java.lang.ArithmeticException") : ok(a));
    assertTrue(new Diff(config(Profile.SMOKE, null, null), same).run(List.of(unit("h", Set.of(ADD)))).get(0).passed());
    Fake otherClass = new Fake((a, b) -> b == 0 ? threw("java.lang.ArithmeticException") : ok(a), (a, b) -> b == 0 ? threw("java.lang.RuntimeException") : ok(a));
    assertFalse(new Diff(config(Profile.SMOKE, null, null), otherClass).run(List.of(unit("h", Set.of(ADD)))).get(0).passed());
    Fake returnedInstead = new Fake((a, b) -> b == 0 ? threw("java.lang.ArithmeticException") : ok(a), (a, b) -> ok(a));
    assertFalse(new Diff(config(Profile.SMOKE, null, null), returnedInstead).run(List.of(unit("h", Set.of(ADD)))).get(0).passed());
  }

  @Test
  void aTimeoutIsAMismatchAndAJvmTimeoutWithAModelDivIsBothDiverge() throws Exception {
    String timeout = Sides.TIMEOUT_LINE;
    String div = ValueCodec.encodeOutcome(new Outcome.Div());
    Fake bothDiverge = new Fake((a, b) -> a == 0 ? timeout : ok(a + b), (a, b) -> a == 0 ? div : ok(a + b));
    MethodResult r = new Diff(config(Profile.SMOKE, null, null), bothDiverge).run(List.of(unit("h", Set.of(ADD)))).get(0);
    assertEquals(MethodResult.Status.FAIL, r.status());
    assertTrue(r.bothDiverge() > 0);
    assertEquals(r.bothDiverge(), r.mismatchCount());
    assertEquals(Verdict.BOTH_DIVERGE, r.mismatches().get(0).verdict());
    assertTrue(r.jvmTimeouts() > 0);

    Fake modelTimeout = new Fake(ADDER, (a, b) -> a == 1 ? timeout : ok(a + b));
    MethodResult t = new Diff(config(Profile.SMOKE, null, null), modelTimeout).run(List.of(unit("h", Set.of(ADD)))).get(0);
    assertEquals(MethodResult.Status.FAIL, t.status());
    assertTrue(t.modelTimeouts() > 0);

    Fake both = new Fake((a, b) -> timeout, (a, b) -> timeout);
    MethodResult bt = new Diff(config(Profile.SMOKE, null, null), both).run(List.of(unit("h", Set.of(ADD)))).get(0);
    assertEquals(bt.rows(), bt.mismatchCount());
    assertEquals(Verdict.BOTH_TIMEOUT, bt.mismatches().get(0).verdict());
  }

  @Test
  void aMethodThatTheModelLacksIsReportedAndFailsTheRun() throws Exception {
    Fake sides = new Fake(ADDER, ADDER);
    List<MethodResult> r = new Diff(config(Profile.SMOKE, null, null), sides).run(List.of(unit("h", Set.of("ex.Q#other(II)I"))));
    assertEquals(MethodResult.Status.NOT_MODELED, r.get(0).status());
    assertEquals(0, sides.jvmBatches.get());
    assertFalse(Report.passed(r));
  }

  @Test
  void aPackageThatDoesNotBuildIsAnErrorForEveryMethodOfItsUnit() throws Exception {
    Path classes = Files.createDirectories(tmp.resolve("classes"));
    Files.writeString(classes.resolve("A.class"), "x");
    Unit broken = new Unit("javac/ex/Q", List.of(classes), "h", List.of(ADD, "ex.Q#sub(II)I"), () -> {
      throw new IOException("lake build failed");
    });
    List<MethodResult> r = new Diff(config(Profile.SMOKE, null, null), new Fake(ADDER, ADDER)).run(List.of(broken));
    assertEquals(2, r.size());
    assertTrue(r.stream().allMatch(x -> x.status() == MethodResult.Status.ERROR && x.note().contains("lake build failed")));
  }

  @Test
  void aSecondRunTakesEveryResultFromTheMemoStoreAndBuildsNothing() throws Exception {
    MemoCache cache = new MemoCache(tmp.resolve("cache"));
    AtomicInteger builds = new AtomicInteger();
    Path classes = Files.createDirectories(tmp.resolve("classes"));
    Files.writeString(classes.resolve("A.class"), "x");
    java.util.function.Supplier<Unit> make = () -> new Unit("javac/ex/Q", List.of(classes), "h1", List.of(ADD), () -> {
      builds.incrementAndGet();
      return new Unit.Prepared(tmp.resolve("main"), Set.of(ADD));
    });
    Fake first = new Fake(ADDER, ADDER);
    MethodResult a = new Diff(config(Profile.QUICK, cache, null), first).run(List.of(make.get())).get(0);
    assertFalse(a.cached());
    Fake second = new Fake(ADDER, ADDER);
    MethodResult b = new Diff(config(Profile.QUICK, cache, null), second).run(List.of(make.get())).get(0);
    assertTrue(b.cached());
    assertEquals(0, second.jvmBatches.get() + second.modelBatches.get());
    assertEquals(1, builds.get());
    assertEquals(a.rows(), b.rows());
    assertEquals(a.jvmMillis(), b.jvmMillis());
    assertEquals(a.modelMillis(), b.modelMillis());
  }

  @Test
  void everyInputOfTheKeyMakesTheResultRunAgain() throws Exception {
    MemoCache cache = new MemoCache(tmp.resolve("cache"));
    Path classes = Files.createDirectories(tmp.resolve("classes"));
    Files.writeString(classes.resolve("A.class"), "x");
    Diff.Config base = config(Profile.QUICK, cache, null);
    new Diff(base, new Fake(ADDER, ADDER)).run(List.of(unit("h1", Set.of(ADD))));
    List<Diff.Config> others = List.of(
        new Diff.Config(base.profile(), base.seed() + 1, cache, null, "exec-1", "lean-1", "jdk-1", 2000, 10_000, 2),
        new Diff.Config(Profile.SMOKE, base.seed(), cache, null, "exec-1", "lean-1", "jdk-1", 2000, 10_000, 2),
        new Diff.Config(base.profile(), base.seed(), cache, null, "exec-2", "lean-1", "jdk-1", 2000, 10_000, 2),
        new Diff.Config(base.profile(), base.seed(), cache, null, "exec-1", "lean-2", "jdk-1", 2000, 10_000, 2),
        new Diff.Config(base.profile(), base.seed(), cache, null, "exec-1", "lean-1", "jdk-2", 2000, 10_000, 2),
        new Diff.Config(base.profile(), base.seed(), cache, null, "exec-1", "lean-1", "jdk-1", 3000, 10_000, 2));
    for (Diff.Config c : others) {
      Fake sides = new Fake(ADDER, ADDER);
      assertFalse(new Diff(c, sides).run(List.of(unit("h1", Set.of(ADD)))).get(0).cached(), c.toString());
      assertEquals(1, sides.modelBatches.get());
    }
    Fake lean = new Fake(ADDER, ADDER);
    assertFalse(new Diff(base, lean).run(List.of(unit("h2", Set.of(ADD)))).get(0).cached(), "the generated Lean changed");
    Unit changed = unit("h1", Set.of(ADD));
    Files.writeString(classes.resolve("A.class"), "a different class file");
    assertFalse(new Diff(base, new Fake(ADDER, ADDER)).run(List.of(changed)).get(0).cached(), "the class file changed");
    Path pins = Files.createDirectories(tmp.resolve("pins"));
    Files.writeString(pins.resolve(Pins.fileName(ADD)), "{\"v\":\"achates-value/0.1\",\"args\":[123456,654321]}\n");
    Fake pinned = new Fake(ADDER, ADDER);
    assertFalse(new Diff(config(Profile.QUICK, cache, pins), pinned).run(List.of(unit("h1", Set.of(ADD)))).get(0).cached(), "a pin was added");
  }

  // ---- the parts of the key that are the runtime's and the Lean's (M3-T13d) ----------------------------------------------------

  @Test
  void aKeyThatCannotBeComputedIsAMissAndNothingIsStored() throws Exception {
    MemoCache cache = new MemoCache(tmp.resolve("cache"));
    List<Diff.Config> broken = List.of(
        new Diff.Config(Profile.SMOKE, 7, cache, null, "exec", "lean-1", "jdk-1", 2000, 10_000, 2, (u, m) -> {
          throw new IllegalStateException("no key");
        }),
        new Diff.Config(Profile.SMOKE, 7, cache, null, null, "lean-1", "jdk-1", 2000, 10_000, 2));   // the runtime's key could not be computed
    for (Diff.Config c : broken) {
      for (int i = 0; i < 2; i++) {
        MethodResult r = new Diff(c, new Fake(ADDER, ADDER)).run(List.of(unit("h", Set.of(ADD)))).get(0);
        assertEquals(MethodResult.Status.PASS, r.status());
        assertFalse(r.cached(), "run " + i);
      }
    }
    assertFalse(Files.exists(tmp.resolve("cache")) && Files.walk(tmp.resolve("cache")).anyMatch(Files::isRegularFile), "nothing is stored");
  }

  @Test
  void theLeanPartOfTheKeyCanBeSwappedAndTheRuntimeIsNotPartOfIt() throws Exception {
    MemoCache cache = new MemoCache(tmp.resolve("cache"));
    String[] methodKey = {"k1"};
    Diff.Config c = new Diff.Config(Profile.SMOKE, 7, cache, null, "exec-1", "lean-1", "jdk-1", 2000, 10_000, 2, (u, m) -> methodKey[0]);
    assertFalse(new Diff(c, new Fake(ADDER, ADDER)).run(List.of(unit("h1", Set.of(ADD)))).get(0).cached());
    assertTrue(new Diff(c, new Fake(ADDER, ADDER)).run(List.of(unit("h2", Set.of(ADD)))).get(0).cached(), "the unit's hash is not read: the Lean part says what it says");
    methodKey[0] = "k2";
    assertFalse(new Diff(c, new Fake(ADDER, ADDER)).run(List.of(unit("h1", Set.of(ADD)))).get(0).cached(), "the Lean part changed");
    Diff.Config otherRuntime = new Diff.Config(Profile.SMOKE, 7, cache, null, "exec-2", "lean-1", "jdk-1", 2000, 10_000, 2, (u, m) -> "k2");
    assertFalse(new Diff(otherRuntime, new Fake(ADDER, ADDER)).run(List.of(unit("h1", Set.of(ADD)))).get(0).cached(), "the runtime's key");
  }

  @Test
  void theUnitsWholePackageIsTheDefaultLeanPart() throws Exception {
    MemoCache cache = new MemoCache(tmp.resolve("cache"));
    Diff.Config c = config(Profile.SMOKE, cache, null);
    assertFalse(new Diff(c, new Fake(ADDER, ADDER)).run(List.of(unit("h1", Set.of(ADD)))).get(0).cached());
    assertTrue(new Diff(c, new Fake(ADDER, ADDER)).run(List.of(unit("h1", Set.of(ADD)))).get(0).cached());
    assertFalse(new Diff(c, new Fake(ADDER, ADDER)).run(List.of(unit("h2", Set.of(ADD)))).get(0).cached(), "the package's hash");
  }

  @Test
  void aResultWithATimeoutOrACrashIsNotStored() throws Exception {
    MemoCache cache = new MemoCache(tmp.resolve("cache"));
    Fake timing = new Fake(ADDER, (a, b) -> a == 1 ? Sides.TIMEOUT_LINE : ok(a + b));
    assertFalse(new Diff(config(Profile.SMOKE, cache, null), timing).run(List.of(unit("h", Set.of(ADD)))).get(0).passed());
    Fake again = new Fake(ADDER, ADDER);
    MethodResult r = new Diff(config(Profile.SMOKE, cache, null), again).run(List.of(unit("h", Set.of(ADD)))).get(0);
    assertFalse(r.cached());
    assertTrue(r.passed());
  }

  @Test
  void aPinnedInputRunsFirstAndAPinThatDoesNotReadIsAnError() throws Exception {
    Path pins = Files.createDirectories(tmp.resolve("pins"));
    String pin = "{\"v\":\"achates-value/0.1\",\"args\":[123456,654321]}";
    Files.writeString(pins.resolve(Pins.fileName(ADD)), pin + "\n");
    List<String> lines = DiffInputs.lines(ADD, II, Profile.SMOKE, 1, Pins.load(pins, ADD, II));
    assertEquals(pin, lines.get(0));
    Files.writeString(pins.resolve(Pins.fileName(ADD)), pin + "\n{\"v\":\"achates-value/0.1\",\"args\":[1]}\n");
    MethodResult r = new Diff(config(Profile.SMOKE, null, pins), new Fake(ADDER, ADDER)).run(List.of(unit("h", Set.of(ADD)))).get(0);
    assertEquals(MethodResult.Status.ERROR, r.status());
    assertTrue(r.note().contains("line 2"), r.note());
  }

  @Test
  void inputsAreEdgeValuesFirstThenTheExhaustiveDomainThenRandomAndTheSameEveryTime() throws Exception {
    List<ValueType> one = List.of(ValueType.INT);
    List<String> smoke = DiffInputs.lines("ex.Q#f(I)I", one, Profile.SMOKE, 5, List.of());
    List<String> quick = DiffInputs.lines("ex.Q#f(I)I", one, Profile.QUICK, 5, List.of());
    assertEquals(smoke.size(), 60);
    assertEquals("{\"v\":\"achates-value/0.1\",\"args\":[0]}", smoke.get(0));
    assertEquals(smoke, quick.subList(0, 60), "quick starts with smoke");
    assertTrue(quick.size() > 60 + 100, "the exhaustive byte domain and 100 random inputs follow");
    assertEquals(quick, DiffInputs.lines("ex.Q#f(I)I", one, Profile.QUICK, 5, List.of()));
    assertFalse(quick.equals(DiffInputs.lines("ex.Q#f(I)I", one, Profile.QUICK, 6, List.of())));
    assertEquals(quick.size(), new java.util.HashSet<>(quick).size(), "no input twice");
    // a method with no parameter has the one empty row, whatever the profile
    assertEquals(1, DiffInputs.lines("ex.Q#k()I", List.of(), Profile.DEEP, 1, List.of()).size());
    // a boolean has two inputs and no more
    assertEquals(2, DiffInputs.lines("ex.Q#b(Z)Z", List.of(ValueType.BOOLEAN), Profile.QUICK, 1, List.of()).size());
  }

  @Test
  void deepDrawsAtLeastItsRandomInputsAndEveryChunkUsesItsOwnSeed() {
    List<ValueType> two = List.of(ValueType.LONG, ValueType.LONG);
    List<String> deep = DiffInputs.lines("ex.Q#f(JJ)J", two, Profile.DEEP, 3, List.of());
    assertTrue(deep.size() >= Profile.DEEP.randomPerMethod() + 60, "deep has " + deep.size());
  }

  /** The arguments of an input line of two ints. */
  private static int[] ints(String line) throws ValueFormatException {
    List<Datum> args = ValueCodec.decodeInput(line, II);
    return new int[] {((Value.Int) args.get(0)).value(), ((Value.Int) args.get(1)).value()};
  }

  @Test
  void aBoundKeepsEveryGeneratedValueOfItsParameterInsideTheRangeAndLeavesTheOthersFree() throws Exception {
    List<DiffInputs.Range> ranges = java.util.Arrays.asList(new DiffInputs.Range(-6, 6), null);
    boolean otherOutside = false;
    for (Profile profile : new Profile[] {Profile.SMOKE, Profile.QUICK}) {
      List<String> lines = DiffInputs.lines(ADD, II, profile, 4, List.of(), ranges);
      assertTrue(lines.size() > 50, "rows: " + lines.size());
      for (String line : lines) {
        int[] r = ints(line);
        assertTrue(r[0] >= -6 && r[0] <= 6, line);
        otherOutside |= r[1] > 6 || r[1] < -6;
      }
      List<Integer> first = new ArrayList<>();
      for (String line : lines) {
        first.add(ints(line)[0]);
      }
      for (int edge : new int[] {-6, -5, 0, 5, 6}) {
        assertTrue(first.contains(edge), "the edge " + edge + " of the range is used");
      }
    }
    assertTrue(otherOutside, "the parameter with no bound still takes the edge values of its type");
  }

  @Test
  void noRangeGivesTheLinesOfBefore() {
    assertEquals(DiffInputs.lines(ADD, II, Profile.QUICK, 4, List.of()), DiffInputs.lines(ADD, II, Profile.QUICK, 4, List.of(), java.util.Arrays.asList(null, null)));
    assertEquals(DiffInputs.lines(ADD, II, Profile.QUICK, 4, List.of()), DiffInputs.lines(ADD, II, Profile.QUICK, 4, List.of(), List.of()));
  }

  @Test
  void aPinIsNotBoundedAndABoundOnALongOrTheWholeRangeIsAccepted() throws Exception {
    String pin = ValueCodec.encodeInput(List.of(new Value.Int(1_000_000), new Value.Int(9)));
    List<String> lines = DiffInputs.lines(ADD, II, Profile.SMOKE, 1, List.of(pin), java.util.Arrays.asList(new DiffInputs.Range(0, 3), new DiffInputs.Range(0, 3)));
    assertEquals(pin, lines.get(0));
    for (String line : lines.subList(1, lines.size())) {
      int[] r = ints(line);
      assertTrue(r[0] >= 0 && r[0] <= 3 && r[1] >= 0 && r[1] <= 3, line);
    }
    List<ValueType> one = List.of(ValueType.LONG);
    List<String> longs = DiffInputs.lines("ex.Q#f(J)J", one, Profile.QUICK, 2, List.of(), List.of(new DiffInputs.Range(Long.MIN_VALUE, Long.MAX_VALUE)));
    assertEquals(DiffInputs.lines("ex.Q#f(J)J", one, Profile.QUICK, 2, List.of()).size(), longs.size());
    assertEquals(new DiffInputs.Range(-3, 9), new DiffInputs.Range(-3, 2).hull(new DiffInputs.Range(1, 9)));
  }

  @Test
  void theRangesOfAUnitReachTheInputsAndChangeTheMemoKey() throws Exception {
    List<String> seen = new ArrayList<>();
    Fake sides = new Fake(ADDER, ADDER) {
      @Override
      public Answers jvm(List<Path> classpath, String methodId, List<Integer> writes, List<String> inputs, long timeoutMs) throws Exception {
        seen.addAll(inputs);
        return super.jvm(classpath, methodId, writes, inputs, timeoutMs);
      }
    };
    Path classes = Files.createDirectories(tmp.resolve("classes"));
    Files.writeString(classes.resolve("A.class"), "stand-in for a class file");
    Unit bounded = new Unit("javac/ex/Q", List.of(classes), "h", List.of(ADD), () -> new Unit.Prepared(tmp.resolve("main"), Set.of(ADD)), java.util.Map.of(), null, null, java.util.Map.of(),
        java.util.Map.of(ADD, java.util.Arrays.asList(new DiffInputs.Range(-2, 2), new DiffInputs.Range(-2, 2))));
    MethodResult r = new Diff(config(Profile.SMOKE, new MemoCache(tmp.resolve("memo")), null), sides).run(List.of(bounded)).get(0);
    assertEquals(MethodResult.Status.PASS, r.status());
    assertFalse(seen.isEmpty());
    for (String line : seen) {
      int[] v = ints(line);
      assertTrue(Math.abs(v[0]) <= 2 && Math.abs(v[1]) <= 2, line);
    }
    assertFalse(new Diff(config(Profile.SMOKE, new MemoCache(tmp.resolve("memo")), null), sides).run(List.of(unit("h", Set.of(ADD)))).get(0).cached(), "the unbounded method is another result");
  }

  @Test
  void aResultSurvivesTheMemoStore() {
    MethodResult r = new MethodResult("u", "m", MethodResult.Status.FAIL, 10, 2, 1,
        List.of(new MethodResult.Mismatch(3, Verdict.BOTH_DIVERGE, "in", "j", "m")), 1, 0, 0, 12, 34, false, "a note");
    assertEquals(r, MethodResult.deserialize("u", "m", r.serialize()));
    MethodResult none = new MethodResult("u", "m", MethodResult.Status.PASS, 10, 0, 0, List.of(), 0, 0, 0, 1, 2, false, "");
    assertEquals(none, MethodResult.deserialize("u", "m", none.serialize()));
  }

  @Test
  void pinFileNamesAreTheMethodIdWithEveryOddCharacterAnUnderscore() {
    assertEquals("review.Bools_mix_ZZ_Z.ndjson", Pins.fileName("review.Bools#mix(ZZ)Z"));
  }
}
