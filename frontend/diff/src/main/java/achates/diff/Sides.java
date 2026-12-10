package achates.diff;

import achates.conformance.BatchProcess;
import achates.jvmrun.JvmRunner;
import achates.jvmrun.RunShape;
import achates.value.Datum;
import achates.value.ValueType;
import achates.value.Outcome;
import achates.value.ValueCodec;
import achates.verify.MemoCache;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;

/** The two sides of a comparison: the JVM and the model, each answering input lines with outcome lines. */
public interface Sides extends AutoCloseable {

  /**
   * Outcomes and accounting for a batch; unattempted rows carry {@link BatchProcess#NOT_RUN} as report metadata.
   *
   * @param lines one outcome line per input line
   * @param millis the wall time of the batch
   * @param crashes rows where the process died
   * @param stderr the end of what the process wrote to stderr
   * @param violations one entry per line: what the heap-shape monitor found in that call, or {@code ""}; empty strings for a side that has no monitor
   * @param notRun rows left unattempted after the batch's cap
   * @param stoppedAfterFailures failures that stopped the batch (zero without a stop)
   */
  record Answers(List<String> lines, long millis, int crashes, String stderr, List<String> violations,
      int notRun, int stoppedAfterFailures) {
    public Answers {
      lines = List.copyOf(lines);
      violations = List.copyOf(violations);
    }

    public Answers(List<String> lines, long millis, int crashes, String stderr, List<String> violations) {
      this(lines, millis, crashes, stderr, violations, 0, 0);
    }

    /** The answers of a side with no monitor. */
    public Answers(List<String> lines, long millis, int crashes, String stderr) {
      this(lines, millis, crashes, stderr, java.util.Collections.nCopies(lines.size(), ""));
    }
  }

  /**
   * The JVM's outcomes of a static method on {@code inputs}; a call past the timeout is a {@code timeout} line (D13). The {@code ok} lines carry the
   * arrays of the parameters {@code writes} as {@code post} (docs/value-format.md section 6).
   * The real side runs under the heap-shape monitor (PLAN §9.2, check 3) and reports what it found in {@link Answers#violations}; a parameter outside
   * {@code writes} is one the summary says is unwritten.
   */
  Answers jvm(List<Path> classpath, String methodId, List<Integer> writes, List<String> inputs, long timeoutMs) throws Exception;

  /**
   * As above, for a caller that has the content hash of {@code classpath} ({@link JvmRunner#classpathHash}): a side that keys results on it uses this one, and
   * does not read every file of the classpath at each call. The default ignores it.
   */
  default Answers jvm(List<Path> classpath, String classpathHash, String methodId, List<Integer> writes, List<String> inputs, long timeoutMs) throws Exception {
    return jvm(classpath, methodId, writes, inputs, timeoutMs);
  }

  default Answers jvm(List<Path> classpath, String classpathHash, String methodId, List<Integer> writes, List<String> inputs,
      long timeoutMs, RunShape shape) throws Exception {
    return jvm(classpath, classpathHash, methodId, writes, inputs, timeoutMs);
  }

  default java.util.Optional<Datum> objectInput(List<Path> classpath, String hash, RunShape shape, ValueType.Obj type, int seed) throws Exception {
    throw new IllegalStateException("this JVM side supplies no object input builder");
  }

  /** The model's outcomes: the executable {@code exe} serves {@code methodId} (docs/naming.md, "The registry protocol"). */
  Answers model(Path exe, String methodId, List<String> inputs, long timeoutMs, long startupMs) throws Exception;

  /**
   * A second model used only to classify a mismatch of {@link #model}: {@code null} when this is an ordinary two-side
   * differential. The semantics differential supplies the generated model here, so every semantics mismatch is classified
   * as the model's too or the semantics' alone.
   */
  default Answers classificationModel(Path exe, String methodId, List<String> inputs, long timeoutMs, long startupMs) throws Exception {
    return null;
  }

  /** Called when a thread has finished with a unit: the JVM side lets go of the worker JVMs it kept for it. */
  default void endUnit() {}

  @Override
  void close();

  /**
   * The real sides: {@link JvmRunner}, one for each thread that calls (it is not thread-safe), memoizing its results in
   * {@code jvmCache}, and {@link BatchProcess} on the generated executable.
   */
  final class Real implements Sides {
    private final MemoCache jvmCache;
    private final List<String> modelArguments;
    private final List<String> classificationArguments;
    private final List<JvmRunner> runners = new ArrayList<>();
    private final ThreadLocal<JvmRunner> runner = new ThreadLocal<>();

    public Real(MemoCache jvmCache) {
      this(jvmCache, List.of(), null);
    }

    /** The model arguments before the method id, and an optional second model used to classify its mismatches. */
    public Real(MemoCache jvmCache, List<String> modelArguments, List<String> classificationArguments) {
      this.jvmCache = jvmCache;
      this.modelArguments = List.copyOf(modelArguments);
      this.classificationArguments = classificationArguments == null ? null : List.copyOf(classificationArguments);
    }

    private JvmRunner runner() {
      JvmRunner r = runner.get();
      if (r == null) {
        r = new JvmRunner(jvmCache);
        runner.set(r);
        synchronized (runners) {
          runners.add(r);
        }
      }
      return r;
    }

    @Override
    public void endUnit() {
      JvmRunner r = runner.get();
      if (r != null) {
        runner.remove();
        r.close();
        synchronized (runners) {
          runners.remove(r);
        }
      }
    }

    @Override
    public Answers jvm(List<Path> classpath, String methodId, List<Integer> writes, List<String> inputs, long timeoutMs) throws Exception {
      return jvm(classpath, null, methodId, writes, inputs, timeoutMs);
    }

    @Override
    public Answers jvm(List<Path> classpath, String classpathHash, String methodId, List<Integer> writes, List<String> inputs, long timeoutMs) throws Exception {
      return jvm(classpath, classpathHash, methodId, writes, inputs, timeoutMs, RunShape.STATIC);
    }

    @Override
    public Answers jvm(List<Path> classpath, String classpathHash, String methodId, List<Integer> writes, List<String> inputs, long timeoutMs, RunShape shape) throws Exception {
      long t0 = System.nanoTime();
      JvmRunner.Result r = runner().run(classpath, classpathHash, methodId, writes, inputs, timeoutMs, true, shape);
      return new Answers(r.lines(), (System.nanoTime() - t0) / 1_000_000, 0, "", r.violations());
    }

    @Override
    public java.util.Optional<Datum> objectInput(List<Path> classpath, String hash, RunShape shape, ValueType.Obj type, int seed) throws Exception {
      return runner().objectInput(classpath, hash, shape, type, seed);
    }

    @Override
    public Answers model(Path exe, String methodId, List<String> inputs, long timeoutMs, long startupMs) throws Exception {
      return runModel(exe, modelArguments, methodId, inputs, timeoutMs, startupMs);
    }

    @Override
    public Answers classificationModel(Path exe, String methodId, List<String> inputs, long timeoutMs, long startupMs) throws Exception {
      return classificationArguments == null ? null : runModel(exe, classificationArguments, methodId, inputs, timeoutMs, startupMs);
    }

    private static Answers runModel(Path exe, List<String> beforeMethod, String methodId, List<String> inputs,
        long timeoutMs, long startupMs) throws Exception {
      List<String> command = new ArrayList<>(beforeMethod.size() + 2);
      command.add(exe.toString());
      command.addAll(beforeMethod);
      command.add(methodId);
      BatchProcess.Result r = BatchProcess.run(command, null, inputs, timeoutMs, startupMs);
      return new Answers(r.lines(), r.millis(), r.crashes(), r.stderr(),
          java.util.Collections.nCopies(r.lines().size(), ""), r.notRun(), r.stoppedAfterFailures());
    }

    @Override
    public void close() {
      synchronized (runners) {
        runners.forEach(JvmRunner::close);
        runners.clear();
      }
    }
  }

  /** The line of a call that timed out. */
  String TIMEOUT_LINE = ValueCodec.encodeOutcome(new Outcome.Timeout());
}
