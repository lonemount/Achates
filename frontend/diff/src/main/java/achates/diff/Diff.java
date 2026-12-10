package achates.diff;

import achates.conformance.Hashes;
import achates.conformance.Verdict;
import achates.jvmrun.HeapMonitor;
import achates.jvmrun.JvmRunner;
import achates.jvmrun.MethodId;
import achates.value.ValueCodec;
import achates.value.ValueFormatException;
import achates.verify.CacheKey;
import achates.verify.MemoCache;
import achates.verify.Profile;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * The method differential (PLAN §9.2, §10.3, D13): for each method of each unit, the same input lines go to the JVM and to the
 * model, and the outcome lines are compared row by row under the table of {@code docs/value-format.md} section 8
 * ({@link Verdict}): the return value, the exception class and, from M3, the updated parameters. From M3 the JVM side runs under the heap-shape monitor
 * ({@link HeapMonitor}, PLAN §9.2): a row on which it finds a violation is a mismatch, whatever the values say. A timeout is a mismatch, and
 * so is a JVM timeout paired with a model {@code div} ("both diverge").
 *
 * <p>The result of a method is memoized under the hash of the classes, the generated Lean ({@link LeanKeys}: the unit's whole package), the
 * runtime ({@link achates.verify.RuntimeKey}), the complete input recipe (ordered pins, bounds, array options, shape, profile, seed,
 * classpath and generator code), plus the generated lines for object parameters or receivers, the timeout, the JDK and Lean versions and the code of the
 * comparison and of the JVM side, in {@code config.cache}. A key that cannot be computed is a miss, and nothing is stored under it. A result that
 * has a timeout or a crash in it, or none (an error), is not stored: the machine can cause the first two. Units run at the same time,
 * {@code config.jobs} of them; the methods of one unit run one after the other.
 *
 * @param pins directory of the pinned regression inputs ({@link Pins}), or {@code null} for none
 * @param execHash {@link achates.verify.RuntimeKey#of}, or {@code null} when it could not be computed (every result is then a miss)
 * @param lean the Lean part of the key of a method ({@link LeanKeys})
 * @param leanId {@link Fingerprints#leanIdentity}
   * @param jdkId {@link Fingerprints#evidenceJdkIdentity}
 * @param timeoutMs the per-call timeout of each side (D13)
 * @param startupMs the time a model process has to come up, on top of the first call
 */
public final class Diff {
  public record Config(Profile profile, long seed, MemoCache cache, Path pins, String execHash, String leanId, String jdkId,
      long timeoutMs, long startupMs, int jobs, LeanKeys lean) {
    /** A configuration whose Lean part is the unit's whole package. */
    public Config(Profile profile, long seed, MemoCache cache, Path pins, String execHash, String leanId, String jdkId, long timeoutMs, long startupMs, int jobs) {
      this(profile, seed, cache, pins, execHash, leanId, jdkId, timeoutMs, startupMs, jobs, LeanKeys.whole());
    }
  }

  private final Config config;
  private final Sides sides;
  private final String toolHash = Hashes.code(Diff.class, Verdict.class, ValueCodec.class, JvmRunner.class, HeapMonitor.class,
      achates.verify.InputGenerator.class);
  private final Map<List<Path>, String> classpathHashes = new ConcurrentHashMap<>();

  /** With {@link #stopAtFirstMismatch}: the rows of the first batch of a method; each next batch is twice as large. */
  static final int FIRST_BATCH = 8;

  private boolean stopAtFirst;
  private final AtomicBoolean stopped = new AtomicBoolean();

  public Diff(Config config, Sides sides) {
    this.config = config;
    this.sides = sides;
  }

  /**
   * The run ends at its first mismatch (for a caller that only asks whether there is one, the mutation harness): a method stops after
   * the first batch of rows that has a mismatch, and no method is started after a method has failed. The methods not started are not
   * in the results; a method that stopped early reports the rows it ran and is not memoized. A run without a mismatch is complete
   * and identical to one without this option.
   */
  public Diff stopAtFirstMismatch() {
    this.stopAtFirst = true;
    return this;
  }

  /** Runs every method of every unit; the results are in the order of the units and of their methods. */
  public List<MethodResult> run(List<Unit> units) throws InterruptedException {
    ExecutorService pool = Executors.newFixedThreadPool(Math.max(1, Math.min(config.jobs, Math.max(1, units.size()))));
    try {
      List<Future<List<MethodResult>>> futures = new ArrayList<>();
      for (Unit u : units) {
        futures.add(pool.submit(() -> runUnit(u)));
      }
      List<MethodResult> all = new ArrayList<>();
      for (Future<List<MethodResult>> f : futures) {
        try {
          all.addAll(f.get());
        } catch (ExecutionException e) {
          throw new IllegalStateException(e.getCause());
        }
      }
      return all;
    } finally {
      pool.shutdownNow();
    }
  }

  private List<MethodResult> runUnit(Unit unit) {
    List<MethodResult> out = new ArrayList<>();
    try {
      for (String method : unit.methods()) {
        if (stopAtFirst && stopped.get()) {
          break;
        }
        MethodResult r = runMethod(unit, method);
        if (stopAtFirst && r.status() == MethodResult.Status.FAIL) {
          stopped.set(true);
        }
        out.add(r);
      }
    } finally {
      sides.endUnit();
    }
    return out;
  }

  private MethodResult runMethod(Unit unit, String methodId) {
    String name = unit.name();
    Unit.Shape shape = unit.shape(methodId).orElse(null);
    achates.jvmrun.RunShape run = shape == null ? achates.jvmrun.RunShape.STATIC : shape.run();
    MethodId id;
    try {
      id = MethodId.parse(methodId, run);
    } catch (ValueFormatException | IllegalArgumentException e) {
      return MethodResult.error(name, methodId, "not a method of the value format: " + e.getMessage());
    }
    if (shape == null && id.params().stream().anyMatch(t -> t instanceof achates.value.ValueType.Array)) {
      return MethodResult.error(name, methodId, "the unit does not say which parameters the method writes, and the post-state of an array parameter cannot be left out (docs/value-format.md section 6)");
    }
    List<Integer> writes = shape == null ? List.of() : shape.writes();
    List<achates.value.ValueType> post;
    try {
      post = id.postTypes(writes);
    } catch (IllegalArgumentException e) {
      return MethodResult.error(name, methodId, e.getMessage());
    }
    String classpath;
    List<String> pins;
    try {
      classpath = classpathHash(unit.classpath());
      pins = Pins.load(config.pins(), methodId, id.params(), run.classes());
    } catch (Exception e) {
      return MethodResult.error(name, methodId, e.getMessage());
    }
    CacheKey key;   // a key that cannot be computed counts as a miss: the method runs and nothing is stored
    try {
      key = new CacheKey()
          .string("kind", "diff-result/5")
          .string("tool", toolHash)
          .string("method", methodId)
          .string("writes", writes.toString())   // the summary the monitor read: the parameters the manifest says are written; the others are unwritten (rule 4)
          .string("shape", run.wire())
          .string("heap-monitor", HeapMonitor.codeHash())
          .string("classpath", classpath)
          .string("lean-package", config.lean().of(unit, methodId))
          .string("lean-sources", Objects.requireNonNull(config.execHash(), "the runtime's key"))
          .string("lean", config.leanId())
          .string("jdk", config.jdkId())
          .profile(config.profile())
          .string("seed", Long.toString(config.seed()))
          .string("timeout-ms", Long.toString(config.timeoutMs()))
          .string("startup-ms", Long.toString(config.startupMs()))
          .string("pins", Hashes.lines(pins));
      // Scalar and array inputs are functions of this recipe. Object hooks also read worker state and
      // environment, so their actual input lines must be generated and hashed before lookup below.
      inputBounds(key, "ranges", unit.ranges(methodId));
      var arrays = shape == null ? DiffInputs.ArrayOptions.NONE : shape.arrays();
      inputBounds(key, "lengths", arrays.lengths());
      key.set("nullable", arrays.nullable().stream().map(String::valueOf).toList());
    } catch (RuntimeException e) {
      key = null;
    }
    List<String> inputs = null;
    if (id.params().stream().anyMatch(t -> t instanceof achates.value.ValueType.Obj)) {
      try {
        inputs = inputs(unit, methodId, id, shape, run, classpath, pins);
      } catch (Exception e) {
        return MethodResult.error(name, methodId, e.getMessage());
      }
      if (key != null) key.string("inputs", Hashes.lines(inputs));
    }
    Optional<byte[]> hit = config.cache() == null || key == null ? Optional.empty() : config.cache().get(key);
    if (hit.isPresent()) {
      return MethodResult.deserialize(name, methodId, hit.get()).asCached();
    }
    try {
      if (inputs == null) inputs = inputs(unit, methodId, id, shape, run, classpath, pins);
    } catch (Exception e) {
      return MethodResult.error(name, methodId, e.getMessage());
    }
    MethodResult result;
    try {
      result = compute(unit, id, methodId, writes, post, inputs);
    } catch (InterruptedException e) {
      Thread.currentThread().interrupt();
      return MethodResult.error(name, methodId, "interrupted");
    } catch (Exception e) {
      return MethodResult.error(name, methodId, String.valueOf(e.getMessage()));
    }
    boolean storable = result.status() == MethodResult.Status.PASS
        || result.status() == MethodResult.Status.NOT_MODELED
        || result.status() == MethodResult.Status.FAIL && result.rows() == inputs.size() && result.jvmTimeouts() == 0 && result.modelTimeouts() == 0 && result.crashes() == 0 && result.modelNotRun() == 0;
    if (config.cache() != null && key != null && storable) {
      config.cache().put(key, result.serialize());
    }
    return result;
  }

  private List<String> inputs(Unit unit, String methodId, MethodId id, Unit.Shape shape, achates.jvmrun.RunShape run,
      String classpath, List<String> pins) throws Exception {
    var objects = new java.util.LinkedHashMap<Integer, List<achates.value.Datum>>();
    for (int k = 0; k < id.params().size(); k++) {
      if (id.params().get(k) instanceof achates.value.ValueType.Obj object) {
        var candidates = new java.util.LinkedHashSet<achates.value.Datum>();
        int count = config.profile().maxCuratedPerTarget() + config.profile().randomPerMethod();
        for (int seed = 0; seed < count; seed++) {
          sides.objectInput(unit.classpath(), classpath, run, object, seed).ifPresent(candidates::add);
        }
        if (shape != null && shape.arrays().nullable().contains(k)) candidates.add(achates.value.Datum.NULL);
        objects.put(k, List.copyOf(candidates));
      }
    }
    return DiffInputs.lines(methodId, id.params(), config.profile(), config.seed(), pins, unit.ranges(methodId),
        shape == null ? DiffInputs.ArrayOptions.NONE : shape.arrays(), objects, run.nullable(), run.unsigned());
  }

  private static void inputBounds(CacheKey key, String name, List<DiffInputs.Range> bounds) {
    key.string(name + "-size", Integer.toString(bounds.size()));
    for (int k = 0; k < bounds.size(); k++) {
      var bound = bounds.get(k);
      key.string(name + "-" + k, bound == null ? "none" : bound.lo() + ":" + bound.hi());
    }
  }

  private MethodResult compute(Unit unit, MethodId id, String methodId, List<Integer> writes, List<achates.value.ValueType> post, List<String> inputs)
      throws Exception {
    String name = unit.name();
    Unit.Prepared model = unit.prepared();
    if (!model.registry().contains(methodId)) {
      return MethodResult.notModeled(name, methodId, "no function for it in the generated model (the IR records it as refused, or it is not in the registry)");
    }
    List<MethodResult.Mismatch> kept = new ArrayList<>();
    int mismatches = 0;
    int bothDiverge = 0;
    int jvmTimeouts = 0;
    int modelTimeouts = 0;
    int crashes = 0;
    int modelNotRun = 0;
    int modelStoppedAfterFailures = 0;
    int modelToo = 0;
    int semanticsAlone = 0;
    long jvmMillis = 0;
    long modelMillis = 0;
    String stderr = "";
    int from = 0;
    int batch = stopAtFirst ? FIRST_BATCH : inputs.size();
    while (from < inputs.size()) {
      int to = (int) Math.min(inputs.size(), (long) from + batch);
      List<String> part = inputs.subList(from, to);
      var shape = unit.shape(methodId).map(Unit.Shape::run).orElse(achates.jvmrun.RunShape.STATIC);
      Sides.Answers jvm = sides.jvm(unit.classpath(), classpathHash(unit.classpath()), methodId, writes, part, config.timeoutMs(), shape);
      Sides.Answers mod = sides.model(model.exe(), methodId, part, config.timeoutMs(), config.startupMs());
      if (jvm.lines().size() != part.size() || mod.lines().size() != part.size()) {
        return MethodResult.error(name, methodId, "a side answered " + jvm.lines().size() + " / " + mod.lines().size() + " lines for " + part.size() + " inputs");
      }
      boolean needsClassification = false;
      for (int k = 0; k < part.size(); k++) {
        Verdict v = Verdict.of(jvm.lines().get(k), mod.lines().get(k), id.ret(), post, shape.classes());
        if (!v.isPass() || !jvm.violations().get(k).isEmpty()) {
          needsClassification = true;
          break;
        }
      }
      Sides.Answers classification = needsClassification
          ? sides.classificationModel(model.exe(), methodId, part, config.timeoutMs(), config.startupMs())
          : null;
      if (classification != null && classification.lines().size() != part.size()) {
        return MethodResult.error(name, methodId, "the classification model answered " + classification.lines().size() + " lines for " + part.size() + " inputs");
      }
      jvmMillis += jvm.millis();
      modelMillis += mod.millis();
      crashes += mod.crashes();
      modelNotRun += mod.notRun();
      modelStoppedAfterFailures += mod.stoppedAfterFailures();
      if (mod.crashes() > 0 && !mod.stderr().isBlank()) {
        stderr = mod.stderr();
      }
      int before = mismatches;
      for (int k = 0; k < part.size(); k++) {
        int i = from + k;
        String j = jvm.lines().get(k);
        String m = mod.lines().get(k);
        jvmTimeouts += j.equals(Sides.TIMEOUT_LINE) ? 1 : 0;
        modelTimeouts += m.equals(Sides.TIMEOUT_LINE) ? 1 : 0;
        Verdict v = Verdict.of(j, m, id.ret(), post, shape.classes());
        String violation = jvm.violations().get(k);   // the monitor's findings in the JVM's call: a row fails on them, whatever the values say
        if (v.isPass() && violation.isEmpty()) {
          continue;
        }
        mismatches++;
        bothDiverge += v == Verdict.BOTH_DIVERGE ? 1 : 0;
        String classified = m;
        if (classification != null) {
          String reference = classification.lines().get(k);
          boolean referenceFails = !Verdict.of(j, reference, id.ret(), post, shape.classes()).isPass() || !violation.isEmpty();
          if (referenceFails) {
            modelToo++;
            classified += "  [sem-diff: model too]";
          } else {
            semanticsAlone++;
            classified += "  [sem-diff: semantics alone]";
          }
        }
        if (kept.size() < MethodResult.KEPT) {
          kept.add(new MethodResult.Mismatch(i + 1, v.isPass() ? Verdict.HEAP_VIOLATION : v, inputs.get(i),
              violation.isEmpty() ? j : j + "  [heap-shape: " + violation + "]", classified));
        }
      }
      from = to;
      if (stopAtFirst && mismatches > before) {
        break;
      }
      batch = stopAtFirst ? batch * 2 : batch;
    }
    String note = classificationNote(modelToo, semanticsAlone);
    if (!stderr.isBlank()) note = (note.isEmpty() ? "" : note + "; ") + "the model's process: " + stderr.strip();
    return new MethodResult(name, methodId, mismatches == 0 ? MethodResult.Status.PASS : MethodResult.Status.FAIL, from, mismatches,
        bothDiverge, kept, jvmTimeouts, modelTimeouts, crashes, jvmMillis, modelMillis, false, note,
        modelNotRun, modelStoppedAfterFailures);
  }

  private static String classificationNote(int modelToo, int semanticsAlone) {
    return modelToo + semanticsAlone == 0 ? ""
        : "sem-diff classification: " + modelToo + " model too (lifter or words), " + semanticsAlone + " semantics alone (AchatesExec semantics)";
  }

  private String classpathHash(List<Path> classpath) {
    String known = classpathHashes.get(classpath);
    if (known != null) {
      return known;
    }
    try {
      String h = JvmRunner.classpathHash(classpath);
      classpathHashes.put(classpath, h);
      return h;
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    } catch (achates.jvmrun.JvmRunException e) {
      throw new IllegalStateException(e.getMessage(), e);
    }
  }
}
