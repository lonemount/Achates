package achates.jvmrun;

import achates.value.Outcome;
import achates.value.ValueCodec;
import achates.value.ValueFormatException;
import achates.value.ValueType;
import achates.verify.CacheKey;
import achates.verify.MemoCache;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;

/**
 * The JVM ground truth (PLAN §9.2, §10.3 item 2): runs a static method on a list of input lines and returns one
 * outcome line per input line.
 *
 * <p>A runner keeps one warm worker JVM per classpath content hash, each with its own class loader, so the first call
 * pays for the JVM and later calls on the same classes do not. A call that passes its timeout is reported as a
 * timeout and its worker is replaced (D13). Results are memoized in the {@link MemoCache} under the classpath content
 * hash, the method id, the canonical input lines, the timeout and the JDK; a result that holds a {@code timeout} or a
 * {@code fail} line is not stored, because the machine can cause either.
 *
 * <p>Not thread-safe: use one runner per thread, or synchronize.
 */
public final class JvmRunner implements AutoCloseable {
  public static final long DEFAULT_TIMEOUT_MS = 2000;

  /** Changes when the protocol, the worker's flags or the meaning of a result change; part of every cache key. */
  static final String IMPL = "jvm-run/4";

  /**
   * The outcome lines, in input order, and whether they came from the cache.
   *
   * @param violations one entry per line: what the heap-shape monitor found in that call (rule by rule, joined by {@code "; "}), or {@code ""}; all empty
   *     when the run was not under the monitor
   */
  public record Result(List<String> lines, boolean cached, List<String> violations) {
    public Result {
      lines = List.copyOf(lines);
      violations = List.copyOf(violations);
    }

    /** A run under no monitor. */
    public Result(List<String> lines, boolean cached) {
      this(lines, cached, java.util.Collections.nCopies(lines.size(), ""));
    }

    /** The rows whose call left a violation. */
    public int violationCount() {
      return (int) violations.stream().filter(v -> !v.isEmpty()).count();
    }
  }

  private final MemoCache cache;
  private final Map<String, Worker> workers = new HashMap<>();
  private int workersStarted;

  /** @param cache where results are memoized, or {@code null} for no memoization */
  public JvmRunner(MemoCache cache) {
    this.cache = cache;
  }

  /** How many worker JVMs this runner has started (a worker reused across calls counts once). */
  public int workersStarted() {
    return workersStarted;
  }

  /** As below, for a method that writes no parameter (every method of M1 and M2). */
  public Result run(List<Path> classpath, String methodId, List<String> inputLines, long timeoutMs)
      throws ValueFormatException, JvmRunException, IOException {
    return run(classpath, methodId, List.of(), inputLines, timeoutMs);
  }

  /**
   * @param writes the written parameters of the method, as indices into its parameter list, strictly ascending (docs/value-format.md section 6): the
   *     {@code post} list of every {@code ok} line holds the array of each, as the call left it, in this order. They come from the method summary
   *     (the manifest'"'"'s {@code writes}); a parameter that is not an array cannot be written
   * @param inputLines lines of {@code achates-value/0.1}, typed by the descriptor of {@code methodId}
   * @throws ValueFormatException a line that does not read against the descriptor ({@link ValueFormatException#atLine}
   *     gives its number), or a descriptor type the format does not read; nothing has run then
   * @throws JvmRunException the method cannot be run at all (bad id, class or method not found, instance method, a
   *     worker that died)
   */
  public Result run(List<Path> classpath, String methodId, List<Integer> writes, List<String> inputLines, long timeoutMs)
      throws ValueFormatException, JvmRunException, IOException {
    return run(classpath, methodId, writes, inputLines, timeoutMs, false);
  }

  /**
   * As above, and with {@code heapCheck} every call runs under the heap-shape monitor ({@link HeapMonitor}; PLAN §9.2): a parameter that is not in {@code writes}
   * is an unwritten parameter, whose deep copy the monitor compares after the call. The violations of each call are in {@link Result#violations}; the result is
   * memoized under the monitor's code as well as under the summary ({@code writes}).
   */
  public Result run(List<Path> classpath, String methodId, List<Integer> writes, List<String> inputLines, long timeoutMs, boolean heapCheck)
      throws ValueFormatException, JvmRunException, IOException {
    return run(classpath, null, methodId, writes, inputLines, timeoutMs, heapCheck);
  }

  /**
   * As above, with {@code classpathHash} the {@link #classpathHash} of {@code classpath} when the caller has it already, or {@code null} to compute it. The
   * hash reads every file of the classpath, so a caller that makes thousands of calls on one classpath (the differential, over the class directory of a
   * whole generated seed set) computes it once and passes it; it must be the hash of the files as they are now.
   */
  public Result run(List<Path> classpath, String classpathHash, String methodId, List<Integer> writes, List<String> inputLines, long timeoutMs,
      boolean heapCheck) throws ValueFormatException, JvmRunException, IOException {
    return run(classpath, classpathHash, methodId, writes, inputLines, timeoutMs, heapCheck, RunShape.STATIC);
  }

  public Result run(List<Path> classpath, String classpathHash, String methodId, List<Integer> writes, List<String> inputLines, long timeoutMs,
      boolean heapCheck, RunShape shape) throws ValueFormatException, JvmRunException, IOException {
    achates.verify.JdkImage.checkedTool();
    MethodId id;
    try {
      id = MethodId.parse(methodId, shape);
    } catch (IllegalArgumentException e) {
      throw new JvmRunException(e.getMessage());
    }
    List<ValueType> post;
    try {
      post = id.postTypes(writes);
    } catch (IllegalArgumentException e) {
      throw new JvmRunException(e.getMessage());
    }
    var writesText = writesText(writes);
    var canonical = new ArrayList<String>(inputLines.size());
    for (int n = 0; n < inputLines.size(); n++) {
      try {
        canonical.add(ValueCodec.encodeInput(ValueCodec.decodeInput(inputLines.get(n), id.params(), shape.classes())));
      } catch (ValueFormatException e) {
        throw e.atLine(n + 1);
      }
    }
    String jdk = achates.verify.JdkImage.checked();
    var hash = classpathHash != null ? classpathHash : classpathHash(classpath);
    CacheKey key = null;
    if (cache != null) {
      key = resultKey(jdk, hash, methodId, writesText, heapCheck, shape, canonical, timeoutMs);
      var hit = cache.get(key);
      if (hit.isPresent()) {
        return split(splitLines(new String(hit.get(), StandardCharsets.UTF_8)), true);
      }
    }
    var out = new ArrayList<String>(canonical.size());
    boolean storable = true;
    for (var line : canonical) {
      var worker = worker(classpath, hash, shape);
      worker.prepare(methodId, writesText);
      var reply = worker.call(methodId, writesText, line, timeoutMs, heapCheck);
      String outcomeLine;
      String violation = "";
      if (reply.isEmpty()) {
        outcomeLine = ValueCodec.encodeOutcome(new Outcome.Timeout());
        storable = false;
      } else {
        var tab = reply.get().indexOf('\t');
        outcomeLine = tab < 0 ? reply.get() : reply.get().substring(0, tab);
        violation = tab < 0 ? "" : reply.get().substring(tab + 1);
        Outcome o = readOutcome(outcomeLine, id, post, shape);
        storable &= o instanceof Outcome.Ok || o instanceof Outcome.Threw;
      }
      out.add(violation.isEmpty() ? outcomeLine : outcomeLine + "\t" + violation);
    }
    if (cache != null && storable) {
      cache.put(key, (out.isEmpty() ? "" : String.join("\n", out) + "\n").getBytes(StandardCharsets.UTF_8));
    }
    return split(out, false);
  }

  /** Fixed-code identity boundary; the live runner and replay plants build the same complete key. */
  static CacheKey resultKey(String jdk, String hash, String methodId, String writesText, boolean heapCheck,
      RunShape shape, List<String> canonical, long timeoutMs) {
    return new CacheKey()
          .string("tool", IMPL)
          .string("format", ValueCodec.VERSION)
          .string("worker-code", HeapMonitor.codeHash())
          .string("shape", shape.wire())
          .string("jdk", jdk)
          .string("classpath", hash)
          .string("method", methodId)
          .string("writes", writesText)
          .string("heap-check", heapCheck ? HeapMonitor.codeHash() : "off")
          .string("inputs", String.join("\n", canonical))
          .string("timeout-ms", Long.toString(timeoutMs));
  }

  /** Lines as stored and as the worker wrote them (an outcome line, a tab and the violations when there are any) split into the two lists of a result. */
  private static Result split(List<String> raw, boolean cached) {
    var lines = new ArrayList<String>(raw.size());
    var violations = new ArrayList<String>(raw.size());
    for (var r : raw) {
      var tab = r.indexOf('\t');
      lines.add(tab < 0 ? r : r.substring(0, tab));
      violations.add(tab < 0 ? "" : r.substring(tab + 1));
    }
    return new Result(lines, cached, violations);
  }

  /** The worker's answer must be a line of the format for this method; anything else is a bug of the harness. */
  private static Outcome readOutcome(String line, MethodId id, List<ValueType> post, RunShape shape) throws JvmRunException {
    try {
      var o = ValueCodec.decodeOutcome(line, id.ret(), post, shape.classes());
      if (!ValueCodec.encodeOutcome(o).equals(line)) {
        throw new JvmRunException("the worker wrote a line that is not canonical: " + line);
      }
      return o;
    } catch (ValueFormatException e) {
      throw new JvmRunException("the worker wrote a line that is not an outcome of " + id.descriptor() + ": " + e.getMessage(), e);
    }
  }

  private Worker worker(List<Path> classpath, String hash, RunShape shape) throws JvmRunException {
    var worker = workers.get(hash);
    if (worker == null || !worker.alive()) {
      worker = new Worker(classpath);
      workersStarted++;
      workers.put(hash, worker);
    }
    worker.shape(shape);
    return worker;
  }

  /** Hook/default candidates built in the same loader as the calls; their seeds remain in that worker. */
  public java.util.Optional<achates.value.Datum> objectInput(List<Path> classpath, String hash, RunShape shape, ValueType.Obj type, int seed)
      throws IOException, JvmRunException, ValueFormatException {
    achates.verify.JdkImage.checkedTool();
    var line = worker(classpath, hash == null ? classpathHash(classpath) : hash, shape).generate(type, seed);
    return line.isEmpty() ? java.util.Optional.empty()
        : java.util.Optional.of(ValueCodec.decodeInput(line.get(), List.of(type), shape.classes()).getFirst());
  }

  /** The written parameters as the worker protocol and the cache key spell them: {@code 0,2}, or {@code -} for none. */
  static String writesText(List<Integer> writes) {
    return writes.isEmpty() ? "-" : String.join(",", writes.stream().map(String::valueOf).toList());
  }

  private static List<String> splitLines(String text) {
    return text.isEmpty() ? List.of() : List.of(text.substring(0, text.length() - 1).split("\n", -1));
  }

  /**
   * The SHA-256 over the content of every classpath entry, in order: a directory by the relative path and bytes of
   * each file under it, a jar by its bytes. A path that does not exist is an error, not an empty entry.
   */
  public static String classpathHash(List<Path> classpath) throws JvmRunException, IOException {
    var key = new CacheKey();
    for (int e = 0; e < classpath.size(); e++) {
      var entry = classpath.get(e);
      if (Files.isDirectory(entry)) {
        List<Path> files;
        try (Stream<Path> s = Files.walk(entry)) {
          files = s.filter(Files::isRegularFile).sorted().toList();
        }
        key.string("entry-" + e, "dir");
        for (var f : files) {
          key.file("entry-" + e + "/" + entry.relativize(f).toString().replace('\\', '/'), f);
        }
      } else if (Files.isRegularFile(entry)) {
        key.string("entry-" + e, "file").file("entry-" + e + "/content", entry);
      } else {
        throw new JvmRunException("classpath entry not found: " + entry);
      }
    }
    return key.hex();
  }

  @Override
  public void close() {
    workers.values().forEach(Worker::close);
    workers.clear();
  }
}
