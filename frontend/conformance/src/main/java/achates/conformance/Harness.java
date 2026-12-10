package achates.conformance;

import achates.value.ValueCodec;
import achates.value.ValueType;
import achates.verify.CacheKey;
import achates.verify.MemoCache;
import achates.verify.Profile;
import achates.verify.ChildOutput;
import achates.verify.LakeRoute;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.TreeSet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

/**
 * The conformance harness (PLAN §9.2, §10.2): for each operation, the JVM runs the instruction itself on the rows of the profile
 * ({@link Instruction}, {@link JvmBatch}), the Lean runner applies the {@code AchatesExec} definition to the same rows
 * ({@code lean/Conformance/Main.lean}), and the two lists of outcomes are compared row by row ({@link Verdict}).
 *
 * <p>Two results are memoized (D8, PLAN §10.3), both in {@code <cache>/conformance/}:
 * <ul>
 *   <li>the JVM's outcomes, under the JDK, the operation, the rows and the code that generates and runs the programs
 *       (PLAN §10.3 item 2): a change to the Lean side never makes the JVM run again;
 *   <li>the result of the comparison, under the case file, the rows, the profile and the seed, the JDK and Lean versions, the Lean
 *       sources ({@code AchatesExec} and the runner) and the harness code.
 * </ul>
 * A result that has a timeout or a crash in it is never stored: it says something about the machine, not about the inputs.
 */
public final class Harness {
  /** The operation name under which the round trip of the value vectors is reported. */
  public static final String VECTORS = "value-vectors";

  /** The shared vector file of docs/value-format.md section 11, relative to the repository root. */
  public static final String VECTOR_FILE = "tests/values/achates-value-0.1.ndjson";

  /**
   * @param root the repository root: {@code lean/} and {@code tests/values/} are found there
   * @param cases the directory of case files
   * @param jdkHome the JDK that gives the ground truth
   * @param cache where the memoized results are kept
   * @param perCallMillis the per-call timeout (D13), on both sides
   * @param startupMillis the extra time a process has to start and answer its first line
   * @param jobs operations run this many at a time
   * @param runner the Lean runner; {@code null} for {@code <root>/lean/.lake/build/bin/conformance}, which {@code lake build conformance}
   *     makes (tests give a stand-in)
   * @param buildCommand what makes the runner, run in {@code <root>/lean}; {@code null} for {@code lake build conformance} by the Lake route
   *     ({@link LakeRoute#command}: {@code scripts/lake.sh} of the checkout that holds the real {@code lean/} checks it before Lake starts), empty for nothing
   */
  public record Config(Path root, Path cases, Path jdkHome, Profile profile, long seed, MemoCache cache, long perCallMillis,
      long startupMillis, int jobs, Path runner, List<String> buildCommand) {
    public Config {
      if (jobs < 1) {
        throw new IllegalArgumentException("jobs must be at least 1");
      }
      runner = runner != null ? runner : root.resolve("lean/.lake/build/bin/conformance");
      buildCommand = buildCommand != null ? List.copyOf(buildCommand) : null;
    }

    /** A configuration with the real runner and the build by Lake. */
    public Config(Path root, Path cases, Path jdkHome, Profile profile, long seed, MemoCache cache, long perCallMillis,
        long startupMillis, int jobs) {
      this(root, cases, jdkHome, profile, seed, cache, perCallMillis, startupMillis, jobs, null, null);
    }
  }

  /**
   * The heap of the JVM that gives the ground truth: fixed, so that a row's outcome and the JVM's start do not depend on the
   * size of the container (the default is a quarter of it). The same as the worker JVM of {@code jvmrun}; {@code int[2^26]}
   * (256 MB) is answered, a count of {@code 2^27} or more is {@code out-of-memory}. The JVM has no address-space limit:
   * that is for the model processes ({@link BatchProcess#ADDRESS_SPACE_KIB}).
   */
  static final String JVM_MAX_HEAP = "-Xmx512m";

  private final Config config;
  private final String jdkId;
  private final String leanId;
  private final String leanSources;
  private final String harnessCode;
  private final Object buildLock = new Object();
  private String buildFailure;
  private boolean built;

  public Harness(Config config) {
    achates.verify.JdkImage.checkedTool();
    this.config = config;
    this.jdkId = jdkIdentity(config.jdkHome);
    this.leanId = leanIdentity(config.root);
    String read;
    try {
      read = Hashes.leanSources(config.root);
    } catch (RuntimeException e) {
      read = null;   // the key cannot be computed: every result is a miss and none is stored
    }
    this.leanSources = read;
    this.harnessCode = Hashes.code(Harness.class, ValueCodec.class, org.objectweb.asm.ClassWriter.class,
        achates.verify.EvidenceJvm.class, kotlin.Unit.class);
  }

  /** The checked image, before either conformance cache can be read. */
  static String jdkIdentity(Path home) {
    return achates.verify.JdkImage.checked(home);
  }

  /** The identity of the Lean toolchain: {@code lean/lean-toolchain} and what {@code lake --version} says in {@code lean/}. */
  static String leanIdentity(Path root) {
    Path lean = root.resolve("lean");
    String toolchain;
    try {
      toolchain = Files.readString(lean.resolve("lean-toolchain"), StandardCharsets.UTF_8).strip();
    } catch (IOException e) {
      throw new UncheckedIOException("cannot read lean/lean-toolchain under " + root, e);
    }
    return toolchain + "; " + capture(lean, "--version").strip();
  }

  /**
   * {@code lake <args>} in {@code lean}, by the Lake route (M8-T5s): the script checks the checkout whose {@code lean/} Lake reads ({@link LakeRoute#rootOf}: the
   * parent of its real path) before Lake starts.
   */
  private static String capture(Path lean, String... args) {
    List<String> command = List.of();
    try {
      command = LakeRoute.command(LakeRoute.rootOf(lean), lean, args);
      Process p = new ProcessBuilder(command).redirectErrorStream(true).start();
      return ChildOutput.read(p, command, (status, last) -> status == 0 && !last.isBlank());
    } catch (IOException e) {
      String shown = command.isEmpty() ? "the Lake route (" + String.join(" ", args) + ")" : String.join(" ", command);
      throw new UncheckedIOException("cannot run " + shown + ": " + e.getMessage(), e);
    } catch (InterruptedException e) {
      Thread.currentThread().interrupt();
      throw new IllegalStateException(e);
    }
  }

  /** Runs the named operations (and, when {@code vectors}, the value vectors), in the order given. */
  public List<OpResult> run(List<String> operations, boolean vectors) {
    ExecutorService pool = Executors.newFixedThreadPool(config.jobs, r -> Thread.ofPlatform().daemon().unstarted(r));
    try {
      List<Future<OpResult>> futures = new ArrayList<>();
      for (String name : operations) {
        futures.add(pool.submit(() -> runOperation(name)));
      }
      if (vectors) {
        futures.add(pool.submit(this::runVectors));
      }
      List<OpResult> results = new ArrayList<>();
      for (Future<OpResult> f : futures) {
        try {
          results.add(f.get());
        } catch (InterruptedException e) {
          Thread.currentThread().interrupt();
          throw new IllegalStateException(e);
        } catch (java.util.concurrent.ExecutionException e) {
          throw new IllegalStateException("the harness failed: " + e.getCause(), e.getCause());
        }
      }
      return results;
    } finally {
      pool.shutdownNow();
    }
  }

  // ---- one operation ----------------------------------------------------------------------------------------------

  static CacheKey resultKey(String name, Path caseFile, String rowsHash, Profile profile, long seed,
      String jdk, String lean, String sources, String code) {
    return new CacheKey().string("kind", "conformance-result/1").string("op", name).file("case", caseFile)
        .string("rows", rowsHash).string("profile", profile.canonical()).string("seed", Long.toString(seed))
        .string("jdk", jdk).string("lean", lean).string("lean-sources", sources).string("harness", code);
  }

  static CacheKey truthKey(String name, String rowsHash, String jdk, String code) {
    return new CacheKey().string("kind", "ground-truth/1").string("op", name).string("rows", rowsHash)
        .string("jdk", jdk).string("harness", code);
  }

  /** Runs one operation; every failure to run is reported in the result. */
  public OpResult runOperation(String name) {
    Optional<Op> found = Ops.find(name);
    if (found.isEmpty()) {
      return OpResult.error(name, "no such operation (docs/conformance-format.md section 3)");
    }
    Op op = found.get();
    Path caseFile = config.cases.resolve(name + CaseReader.EXTENSION);
    if (!Files.isRegularFile(caseFile)) {
      return OpResult.noCase(name);
    }
    CaseReader.Result read = CaseReader.read(caseFile);
    if (read.file().isEmpty()) {
      return OpResult.error(name, read.errors().stream().map(CaseError::toString).reduce((a, b) -> a + "; " + b).orElse("unreadable case file"));
    }
    CaseFile file = read.file().get();
    Rows.RowSet set = Rows.of(file, config.profile, config.seed);
    List<String> inputs = new ArrayList<>(set.rows().size());
    for (long[] r : set.rows()) {
      inputs.add(inputLine(op, r, set.pools()));
    }
    String rowsHash = Hashes.lines(inputs);
    CacheKey key = leanSources == null ? null : resultKey(name, caseFile, rowsHash, config.profile, config.seed, jdkId, leanId, leanSources, harnessCode);
    Optional<byte[]> hit = key == null ? Optional.empty() : config.cache.get(key);
    if (hit.isPresent()) {
      return OpResult.deserialize(hit.get()).asCached();
    }
    try {
      OpResult result = compute(op, file, set, inputs, rowsHash);
      if (key != null && result.jvmTimeouts() == 0 && result.modelTimeouts() == 0 && result.crashes() == 0
          && result.jvmNotRun() + result.modelNotRun() == 0 && result.status() != OpResult.Status.ERROR) {
        config.cache.put(key, result.serialize());
      }
      return result;
    } catch (IOException e) {
      return OpResult.error(name, e.toString());
    } catch (InterruptedException e) {
      Thread.currentThread().interrupt();
      return OpResult.error(name, "interrupted");
    }
  }

  private OpResult compute(Op op, CaseFile file, Rows.RowSet set, List<String> inputs, String rowsHash)
      throws IOException, InterruptedException {
    // the JVM side: memoized on its own
    CacheKey truthKey = truthKey(op.name(), rowsHash, jdkId, harnessCode);
    List<String> jvm;
    long jvmMillis;
    int jvmTimeouts = 0;
    int crashes = 0;
    int jvmNotRun = 0;
    int jvmStoppedAfterFailures = 0;
    Optional<byte[]> truth = config.cache.get(truthKey);
    if (truth.isPresent()) {
      String[] parts = new String(truth.get(), StandardCharsets.UTF_8).split("\n", -1);
      jvmMillis = Long.parseLong(parts[0]);
      jvm = List.of(parts).subList(1, parts.length - 1);
    } else {
      Path classes = Files.createTempDirectory("achates-conformance-" + op.name() + "-");
      try {
        Set<Long> immediates = new TreeSet<>();
        if (op.immediate() != null) {
          for (long[] r : set.rows()) {
            immediates.add(r[op.operands().size()]);
          }
        }
        Instruction.write(op, immediates, classes);
        BatchProcess.Result r = BatchProcess.runJvm(
            jvmCommand(config.jdkHome, op, classes, false),
            null, inputs, config.perCallMillis, config.startupMillis, BatchProcess.MAX_FAILURES,
            BatchProcess.NO_ADDRESS_SPACE_LIMIT);
        jvm = r.lines();
        jvmMillis = r.millis();
        jvmTimeouts = r.timeouts();
        crashes += r.crashes();
        jvmNotRun = r.notRun();
        jvmStoppedAfterFailures = r.stoppedAfterFailures();
        if (JdkInstruction.supports(op) && r.timeouts() == 0 && r.crashes() == 0) {
          BatchProcess.Result compiled = BatchProcess.runJvm(jvmCommand(config.jdkHome, op, classes, true),
              null, inputs, config.perCallMillis, config.startupMillis, BatchProcess.MAX_FAILURES,
              BatchProcess.NO_ADDRESS_SPACE_LIMIT);
          jvmMillis += compiled.millis();
          if (compiled.timeouts() != 0 || compiled.crashes() != 0) {
            return compare(op, set.counts(), inputs,
                new BatchProcess.Result(compiled.lines(), jvmMillis, compiled.timeouts(), compiled.crashes(), compiled.stderr(),
                    compiled.notRun(), compiled.stoppedAfterFailures()), notStarted(inputs.size()),
                "compiled JVM failed: " + compiled.timeouts() + " timeout(s), " + compiled.crashes() + " crash(es): " + compiled.stderr().strip());
          }
          String disagreement = jvmDisagreement(inputs, jvm, compiled.lines());
          if (disagreement != null) {
            return OpResult.error(op.name(), disagreement);
          }
        }
        if (r.timeouts() == 0 && r.crashes() == 0) {
          config.cache.put(truthKey, (jvmMillis + "\n" + String.join("\n", jvm) + "\n").getBytes(StandardCharsets.UTF_8));
        } else if (r.crashes() > 0) {
          return compare(op, set.counts(), inputs, r, notStarted(inputs.size()),
              "the JVM side crashed: " + r.stderr().strip());
        }
      } finally {
        deleteTree(classes);
      }
    }
    // the model side
    String failure = buildRunner();
    if (failure != null) {
      return compare(op, set.counts(), inputs,
          new BatchProcess.Result(jvm, jvmMillis, jvmTimeouts, crashes, "", jvmNotRun, jvmStoppedAfterFailures),
          notStarted(inputs.size()), failure);
    }
    BatchProcess.Result m = BatchProcess.run(
        List.of(runner().toString(), "run", op.name(), descriptors(op)), config.root.resolve("lean").toFile().toPath(), inputs,
        config.perCallMillis, config.startupMillis);
    String batchError = "";
    if (m.crashes() > 0 && m.timeouts() == 0 && m.lines().subList(0, m.lines().size() - m.notRun()).stream()
        .allMatch(l -> l.contains("\"fail\":\"crash\""))) {
      batchError = "the Lean runner failed: " + m.stderr().strip();
    }
    return compare(op, set.counts(), inputs,
        new BatchProcess.Result(jvm, jvmMillis, jvmTimeouts, crashes, "", jvmNotRun, jvmStoppedAfterFailures), m, batchError);
  }

  private static BatchProcess.Result notStarted(int rows) {
    return new BatchProcess.Result(java.util.Collections.nCopies(rows, BatchProcess.NOT_RUN), 0, 0, 0, "", rows, 0);
  }

  /** Retains each side's batch accounting even when a crashed runner makes the operation an error. */
  static OpResult compare(Op op, Rows.Counts rows, List<String> inputs, BatchProcess.Result jvm, BatchProcess.Result m, String error) {
    ValueType result = op.result().valueType();
    List<OpResult.Mismatch> mismatches = new ArrayList<>();
    int count = 0;
    for (int i = 0; i < inputs.size(); i++) {
      Verdict v = Verdict.of(jvm.lines().get(i), m.lines().get(i), result);
      if (!v.isPass()) {
        count++;
        if (mismatches.size() < OpResult.KEPT) {
          mismatches.add(new OpResult.Mismatch(i + 1, v, inputs.get(i), jvm.lines().get(i), m.lines().get(i)));
        }
      }
    }
    OpResult.Status status = !error.isEmpty() ? OpResult.Status.ERROR
        : count == 0 && jvm.timeouts() == 0 && m.timeouts() == 0 && jvm.crashes() + m.crashes() == 0
        && jvm.notRun() + m.notRun() == 0 ? OpResult.Status.PASS : OpResult.Status.FAIL;
    return new OpResult(op.name(), status, rows, count, mismatches, jvm.timeouts(), m.timeouts(), jvm.crashes() + m.crashes(), jvm.millis(), m.millis(),
        false, error, jvm.notRun(), m.notRun(), jvm.stoppedAfterFailures(), m.stoppedAfterFailures());
  }

  /** The modeled external rows run interpreted and with C2/intrinsics; legacy bytecode rows retain their JVM flags. */
  static List<String> jvmCommand(Path jdk, Op op, Path classes, boolean compiled) {
    List<String> command = new ArrayList<>(List.of(JVM_MAX_HEAP,
        "-XX:+UseSerialGC", "-Xshare:off", "-XX:+DisableAttachMechanism"));
    if (JdkInstruction.supports(op)) {
      command.addAll(compiled ? List.of("-XX:-TieredCompilation", "-XX:CompileThreshold=1000", "-Xbatch",
          "-XX:CompileCommand=quiet", "-XX:CompileCommand=dontinline,Conf.run") : List.of("-Xint"));
    }
    command.addAll(List.of("-cp", jvmClasspath(), JvmBatch.class.getName(), op.name(), classes.toString()));
    if (compiled) {
      command.add("warm");
    }
    return achates.verify.EvidenceJvm.command(jdk, command);
  }

  /** The JVM modes must agree before their output can enter the ground-truth cache. */
  static String jvmDisagreement(List<String> inputs, List<String> interpreted, List<String> compiled) {
    for (int k = 0; k < inputs.size(); k++) {
      if (!interpreted.get(k).equals(compiled.get(k))) {
        return "JVM modes disagree at row " + (k + 1) + ": " + inputs.get(k)
            + "; interpreted " + interpreted.get(k) + "; compiled " + compiled.get(k);
      }
    }
    return null;
  }

  /**
   * The input line of a row: the operands, then the immediate as an {@code int}. A value of an array axis is the array of the pool that the row
   * indexes.
   */
  static String inputLine(Op op, long[] row, List<List<achates.value.Datum>> pools) {
    List<achates.value.Datum> values = new ArrayList<>();
    List<Ty> axes = op.axes();
    for (int a = 0; a < axes.size(); a++) {
      Ty t = axes.get(a);
      values.add(t.isArray() ? pools.get(a).get((int) row[a]) : t == Ty.BOOLEAN ? new achates.value.Value.Bool(row[a] != 0)
          : t == Ty.LONG ? new achates.value.Value.Long(row[a]) : new achates.value.Value.Int((int) row[a]));
    }
    return ValueCodec.encodeInput(values);
  }

  /** The parameter descriptors that the Lean runner is asked to expect. */
  static String descriptors(Op op) {
    StringBuilder sb = new StringBuilder();
    for (ValueType t : JvmBatch.axisTypes(op)) {
      sb.append(t.descriptor());
    }
    return sb.toString();
  }

  // ---- the Lean runner --------------------------------------------------------------------------------------------

  private Path runner() {
    return config.runner;
  }

  /**
   * The class path of {@link JvmBatch}: where the harness, the value codec, ASM and the pinned Kotlin standard library were loaded from.
   * Not {@code java.class.path}, which a test worker or a launcher may set to a stub.
   */
  static String jvmClasspath() {
    List<String> entries = new ArrayList<>();
    for (Class<?> c : List.of(JvmBatch.class, ValueCodec.class, org.objectweb.asm.ClassWriter.class, kotlin.Unit.class)) {
      try {
        String location = Path.of(c.getProtectionDomain().getCodeSource().getLocation().toURI()).toString();
        if (!entries.contains(location)) {
          entries.add(location);
        }
      } catch (java.net.URISyntaxException e) {
        throw new IllegalStateException(e);
      }
    }
    return String.join(java.io.File.pathSeparator, entries);
  }

  /** {@code lake build conformance} once per harness; null when it worked, else the message. */
  private String buildRunner() throws IOException, InterruptedException {
    synchronized (buildLock) {
      if (!built) {
        built = true;
        List<String> command;
        try {
          command = config.buildCommand != null ? config.buildCommand : LakeRoute.command(LakeRoute.rootOf(config.root.resolve("lean")), config.root.resolve("lean"), "build", "conformance");
        } catch (IOException refused) {
          buildFailure = refused.getMessage();   // before any process starts
          return buildFailure;
        }
        if (!command.isEmpty()) {
          Process p = new ProcessBuilder(command).directory(config.root.resolve("lean").toFile()).redirectErrorStream(true)
              .start();
          var diagnostic = ChildOutput.drain(p);
          buildFailure = diagnostic.status() == 0 ? null : String.join(" ", command)
              + " failed (exit " + diagnostic.status() + "):\n" + diagnostic.text();
        }
      }
      return buildFailure;
    }
  }

  // ---- the value vectors ------------------------------------------------------------------------------------------

  /** The round trip of {@code tests/values/achates-value-0.1.ndjson} through the Lean bridge. */
  public OpResult runVectors() {
    Path file = config.root.resolve(VECTOR_FILE);
    if (!Files.isRegularFile(file)) {
      return OpResult.error(VECTORS, VECTOR_FILE + " does not exist");
    }
    CacheKey key = leanSources == null ? null : new CacheKey().string("kind", "value-vectors/1").file("vectors", file).string("lean", leanId)
        .string("lean-sources", leanSources).string("harness", harnessCode);
    Optional<byte[]> hit = key == null ? Optional.empty() : config.cache.get(key);
    if (hit.isPresent()) {
      return OpResult.deserialize(hit.get()).asCached();
    }
    try {
      String failure = buildRunner();
      if (failure != null) {
        return OpResult.error(VECTORS, failure);
      }
      long t0 = System.nanoTime();
      List<String> command = List.of(runner().toString(), "vectors", file.toString());
      Process p = new ProcessBuilder(command).directory(config.root.resolve("lean").toFile())
          .redirectErrorStream(true).start();
      // Drain concurrently: the vectors' diagnostics can exceed the pipe capacity before the child exits.
      var output = new java.util.concurrent.FutureTask<String>(() -> ChildOutput.read(p, command, Harness::vectorsClosing));
      Thread.ofPlatform().daemon().name("vectors-output").start(output);
      boolean finished = p.waitFor(config.startupMillis + 20 * config.perCallMillis, java.util.concurrent.TimeUnit.MILLISECONDS);
      if (!finished) {
        // Stop what the runner started as well, while it is still the runner's: a process of its own that outlives it holds its output open.
        List<ProcessHandle> started = p.descendants().toList();
        // The signal alone, through the handle: Process.destroyForcibly also closes this side of the runner's output, and on a
        // busy host the drain may not have read to its end what a runner that ended by itself had already written.
        p.toHandle().destroyForcibly();
        started.forEach(ProcessHandle::destroyForcibly);
        int exit = p.waitFor();
        boolean whole = false;   // the runner's own status with its valid closing record: it ended by itself, after the limit
        boolean open = false;    // a process the stop did not reach still holds the output: the drain is not waited for
        try {
          output.get(config.startupMillis + 20 * config.perCallMillis, java.util.concurrent.TimeUnit.MILLISECONDS);
          whole = true;
        } catch (java.util.concurrent.ExecutionException none) {
          // no valid status/closing-record pair
        } catch (java.util.concurrent.TimeoutException held) {
          open = true;
        }
        p.destroyForcibly();   // the runner is reaped: this only closes this side of its streams
        long millis = (System.nanoTime() - t0) / 1_000_000;
        String what = whole ? "the runner ended by itself (exit " + exit + ") with its closing record after the limit; not taken as its verdict"
            : "no closing verdict (exit " + exit + " after the forced stop" + (open ? "; its output is still held open" : "") + ")";
        return new OpResult(VECTORS, OpResult.Status.ERROR, new Rows.Counts(0, 0, 0), 0, List.of(), 0, 1, 0, 0,
            millis, false, "runner timeout after " + millis + " ms: " + what);
      }
      String out;
      try {
        out = output.get();
      } catch (java.util.concurrent.ExecutionException e) {
        return OpResult.error(VECTORS, e.getCause().toString());
      }
      long millis = (System.nanoTime() - t0) / 1_000_000;
      List<String> lines = out.lines().toList();
      int read = Integer.parseInt(lines.getLast().split(" ")[1]);
      List<OpResult.Mismatch> failures = new ArrayList<>();
      int bad = 0;
      for (String l : lines.subList(0, lines.size() - 1)) {
        if (l.startsWith("vectors: ")) {
          return OpResult.error(VECTORS, String.join(" ", command) + " failed (exit " + p.exitValue()
              + "): more than one vector closing record");
        } else {
          bad++;
          if (failures.size() < OpResult.KEPT) {
            failures.add(new OpResult.Mismatch(0, Verdict.MISMATCH, l, "", ""));
          }
        }
      }
      int declaredBad = Integer.parseInt(lines.getLast().split(" ")[3]);
      if (declaredBad != bad) return OpResult.error(VECTORS, String.join(" ", command)
          + " failed (exit " + p.exitValue() + "): vector failure count disagrees with output");
      boolean ok = p.exitValue() == 0 && bad == 0 && read > 0;
      OpResult r = new OpResult(VECTORS, ok ? OpResult.Status.PASS : OpResult.Status.FAIL, new Rows.Counts(read, 0, 0), bad, failures, 0, 0,
          0, 0, millis, false, ok ? "" : "exit " + p.exitValue());
      if (key != null) {
        config.cache.put(key, r.serialize());
      }
      return r;
    } catch (IOException e) {
      return OpResult.error(VECTORS, e.toString());
    } catch (InterruptedException e) {
      Thread.currentThread().interrupt();
      return OpResult.error(VECTORS, "interrupted");
    }
  }

  private static boolean vectorsClosing(int status, String line) {
    var match = java.util.regex.Pattern.compile("vectors: ([0-9]+) read, ([0-9]+) failed").matcher(line);
    if (!match.matches() || (status != 0 && status != 1)) return false;
    try {
      Integer.parseInt(match.group(1));
      int bad = Integer.parseInt(match.group(2));
      return (status == 0) == (bad == 0);
    } catch (NumberFormatException e) {
      return false;
    }
  }

  private static void deleteTree(Path dir) {
    try (var s = Files.walk(dir)) {
      for (Path p : s.sorted(java.util.Comparator.reverseOrder()).toList()) {
        Files.deleteIfExists(p);
      }
    } catch (IOException e) {
      // a temporary directory that stays is not an error
    }
  }
}
