package achates.conformance;

import achates.value.Outcome;
import achates.value.ValueCodec;
import achates.verify.EvidenceJvm;
import achates.verify.ChildLines;
import achates.verify.EvidenceChannel;
import achates.verify.EvidenceChannelDiagnostics;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;
import java.util.function.UnaryOperator;

/**
 * Runs one process over a batch of input lines and gets one outcome line for each (PLAN D13: every call has a timeout).
 *
 * <p>The process reads an input line at a time from stdin and writes its outcome line, flushed, to stdout. The wait for
 * the next line is at most {@code perCallMillis}; the wait for the first line of a start also has {@code startupMillis}
 * for the process to come up. When the wait runs out the process is killed, the row it was on gets the line
 * {@code {"timeout":true}}, and the rest of the batch runs in a fresh process. A process that dies on a row gets the row
 * {@code {"fail":"crash"}} and the same restart. The fourth failure stops the batch ({@link #MAX_FAILURES} restarts),
 * wherever those failures fall; successful rows do not reset the counter. The failing row keeps its outcome; remaining
 * rows are marked {@link #NOT_RUN}, apart from outcome lines. They remain mismatches, never passes.
 *
 * <p>The stderr of an attempt is complete in its result: the attempt signals a process it kills (it does not close our
 * end of the pipe), and builds its result after the stderr reader has read to end of file, which comes when the process
 * and every holder of its write end are gone. Only a holder that outlives the process makes it wait out
 * {@link #DRAIN_DEADLINE_MILLIS}, and the result then says so ({@link #STDERR_INCOMPLETE}). {@code docs/notes/m8-t8b.md}.
 */
public final class BatchProcess {
  private BatchProcess() {}

  public static final int MAX_FAILURES = 3;

  /** Report marker for an unattempted row, not an outcome or a new value-format fail code. */
  public static final String NOT_RUN = "not run";

  /**
   * The address-space limit of a process, in KiB (4 GiB). A model that allocates without bound (a `List` array of 2^27 ints
   * is about 4 GB, D4) reaches gigabytes inside the timeout, and the kernel's OOM killer would choose a victim; under the
   * limit the Lean runtime exits with `INTERNAL PANIC: out of memory`, and the row is a `fail crash` and the batch goes on.
   * Below 3 GiB the runtime cannot start (it reserves thread stacks), so this is the least that works. `docs/testing.md`.
   */
  public static final long ADDRESS_SPACE_KIB = 4L * 1024 * 1024;

  /**
   * Pass as {@code addressSpaceKiB} for a process that is not a model executable: the limit is for the compiled Lean
   * processes only. A JVM reserves heap, class space and code cache by the size of the container, so it has an explicit
   * {@code -Xmx} instead ({@link Harness#JVM_MAX_HEAP}) and no address-space limit.
   */
  public static final long NO_ADDRESS_SPACE_LIMIT = 0;
  private static final String EOF = new String("<eof>");

  /**
   * The last line of {@link Result#stderr()} when a process exited but another process still held the write end of its
   * stderr when the {@link #DRAIN_DEADLINE_MILLIS} ran out: the text before it is what was read, not all of what was written.
   */
  public static final String STDERR_INCOMPLETE = "[stderr incomplete: a descendant holds the pipe]";

  /**
   * How long a result waits for end of file on the stderr of a process that has exited. The pipe closes by itself when the
   * process and every holder of its write end are gone, so the wait only runs out for a holder that outlives the process.
   * It does not decide whether text is kept: the text read so far stays, with {@link #STDERR_INCOMPLETE}.
   */
  static final long DRAIN_DEADLINE_MILLIS = 10_000;

  /**
   * What a test may fix in the order of the threads of one attempt: code at the start of the stderr drain, code right after
   * the attempt has waited for the process, a wrapper of the stream the drain reads (identity in the product), and the
   * deadline for its end of file. It reaches {@code attempt} through {@link #SEAM}, so the signature of {@code attempt} (which
   * the source census of {@code OutputConstructionTest} names) is as it was.
   */
  record Seam(Runnable drainStart, Runnable childWaited, UnaryOperator<InputStream> stderr, long drainDeadlineMillis) {
    static final Seam NONE = new Seam(() -> {}, () -> {}, s -> s, DRAIN_DEADLINE_MILLIS);
  }

  /** The seam of the {@code runWith} call that this thread is in; {@link Seam#NONE} otherwise. */
  private static final ThreadLocal<Seam> SEAM = ThreadLocal.withInitial(() -> Seam.NONE);

  /**
   * @param lines one entry per input line: its outcome, or {@link #NOT_RUN} for an unattempted row
   * @param millis the wall time of the whole batch, processes included
   * @param timeouts rows that got {@code timeout}
   * @param crashes rows that got {@code fail crash}
   * @param stderr the end of what the process wrote to stderr, for a report; it ends with {@link #STDERR_INCOMPLETE} when a
   *     process that outlived the child still held the pipe when the {@link #DRAIN_DEADLINE_MILLIS} ran out
   * @param notRun the unattempted suffix of the batch; its rows have no outcome
   * @param stoppedAfterFailures number of failures at the cap's stop, or zero without a cap stop
   */
  public record Result(List<String> lines, long millis, int timeouts, int crashes, String stderr,
      int notRun, int stoppedAfterFailures) {
    public Result {
      lines = List.copyOf(lines);
    }
  }

  public static Result run(List<String> command, Path directory, List<String> input, long perCallMillis, long startupMillis)
      throws IOException, InterruptedException {
    return run(command, directory, input, perCallMillis, startupMillis, MAX_FAILURES);
  }

  /**
   * As {@link #run(List, Path, List, long, long)}, with {@code maxFailures} timeouts and crashes allowed before the rest of
   * the batch is marked not run. {@code achates run} passes {@link Integer#MAX_VALUE}: a call that timed out
   * must not hide the outcomes of the calls after it, and every restart consumes at least one row, so the loop ends.
   */
  public static Result run(List<String> command, Path directory, List<String> input, long perCallMillis, long startupMillis,
      int maxFailures) throws IOException, InterruptedException {
    return run(command, directory, input, perCallMillis, startupMillis, maxFailures, ADDRESS_SPACE_KIB);
  }

  /**
   * As above, with the process capped at {@code addressSpaceKiB} of address space ({@code ulimit -v}), or not capped at all
   * for {@link #NO_ADDRESS_SPACE_LIMIT}.
   */
  public static Result run(List<String> command, Path directory, List<String> input, long perCallMillis, long startupMillis,
      int maxFailures, long addressSpaceKiB) throws IOException, InterruptedException {
    return run(command, directory, input, perCallMillis, startupMillis, maxFailures, addressSpaceKiB, false);
  }

  /** The JVM side of evidence: each start and restart uses the shared environment construction. */
  public static Result runJvm(List<String> command, Path directory, List<String> input, long perCallMillis, long startupMillis,
      int maxFailures, long addressSpaceKiB) throws IOException, InterruptedException {
    return run(command, directory, input, perCallMillis, startupMillis, maxFailures, addressSpaceKiB, true);
  }

  /** The JVM evidence path with the same deterministic drain-order seam as {@link #runWith}. */
  static Result runJvmWith(Seam seam, List<String> command, Path directory, List<String> input, long perCallMillis,
      long startupMillis, int maxFailures, long addressSpaceKiB) throws IOException, InterruptedException {
    SEAM.set(seam);
    EvidenceChannelDiagnostics.set(seam.drainStart(), seam.stderr());
    try {
      return run(command, directory, input, perCallMillis, startupMillis, maxFailures, addressSpaceKiB, true);
    } finally {
      EvidenceChannelDiagnostics.clear();
      SEAM.remove();
    }
  }

  /** As {@link #run(List, Path, List, long, long, int, long)}, with the order of the threads of an attempt fixed by {@code seam}. */
  static Result runWith(Seam seam, List<String> command, Path directory, List<String> input, long perCallMillis,
      long startupMillis, int maxFailures, long addressSpaceKiB) throws IOException, InterruptedException {
    SEAM.set(seam);
    try {
      return run(command, directory, input, perCallMillis, startupMillis, maxFailures, addressSpaceKiB, false);
    } finally {
      SEAM.remove();
    }
  }

  private static Result run(List<String> command, Path directory, List<String> input, long perCallMillis, long startupMillis,
      int maxFailures, long addressSpaceKiB, boolean evidenceJvm) throws IOException, InterruptedException {
    long t0 = System.nanoTime();
    List<String> out = new ArrayList<>(input.size());
    int timeouts = 0;
    int crashes = 0;
    int failures = 0;
    int notRun = 0;
    int stoppedAfterFailures = 0;
    boolean stderrIncomplete = false;
    StringBuilder stderr = new StringBuilder();
    String timeoutLine = ValueCodec.encodeOutcome(new Outcome.Timeout());
    String crashLine = ValueCodec.encodeOutcome(new Outcome.Fail(Outcome.FailCode.CRASH));
    while (out.size() < input.size()) {
      Attempt a = attempt(capped(command, addressSpaceKiB, evidenceJvm), directory, input, out.size(), perCallMillis, startupMillis, evidenceJvm);
      out.addAll(a.lines);
      stderr.append(a.stderr);
      stderrIncomplete |= a.stderrIncomplete;
      if (out.size() >= input.size()) {
        break;
      }
      failures++;
      String line = a.timedOut ? timeoutLine : crashLine;
      out.add(line);
      if (a.timedOut) {
        timeouts++;
      } else {
        crashes++;
      }
      if (failures > maxFailures) {
        stoppedAfterFailures = failures;
        notRun = input.size() - out.size();
        out.addAll(java.util.Collections.nCopies(notRun, NOT_RUN));
        break;
      }
    }
    String tail = stderr.length() > 2000 ? stderr.substring(stderr.length() - 2000) : stderr.toString();
    String marker = STDERR_INCOMPLETE + "\n";
    if (stderrIncomplete && !tail.endsWith(marker)) {
      // a later attempt's text must not push the marker out of the tail
      String kept = stderr.toString().replace(marker, "");
      tail = kept.substring(Math.max(0, kept.length() - (2000 - marker.length()))) + marker;
    }
    return new Result(out, (System.nanoTime() - t0) / 1_000_000, timeouts, crashes, tail, notRun, stoppedAfterFailures);
  }

  /** The command under {@code sh}, which sets the limit and executes it (a limit it may not set is left as it is); as it is, with no limit. */
  private static List<String> capped(List<String> command, long kib, boolean evidenceJvm) {
    if (kib <= NO_ADDRESS_SPACE_LIMIT) {
      return command;
    }
    List<String> c = new ArrayList<>(command.size() + 4);
    // /bin/sh exports its computed PWD. Remove that shell addition before a JVM receives the fixed environment.
    String script = "ulimit -v \"$0\" 2>/dev/null; " + (evidenceJvm ? "unset PWD; " : "") + "exec \"$@\"";
    c.addAll(List.of("/bin/sh", "-c", script, Long.toString(kib)));
    c.addAll(command);
    return c;
  }

  private record Attempt(List<String> lines, boolean timedOut, String stderr, boolean stderrIncomplete) {}

  /** One process over {@code input[from..]}: the lines it answered, and whether it ended by a timeout or by dying. */
  private static Attempt attempt(List<String> command, Path directory, List<String> input, int from, long perCallMillis,
      long startupMillis, boolean evidenceJvm) throws IOException, InterruptedException {
    if (evidenceJvm) return attemptJvm(command, directory, input, from, perCallMillis, startupMillis);
    Seam seam = SEAM.get();
    ProcessBuilder pb = evidenceJvm ? EvidenceJvm.process(command) : new ProcessBuilder(command);
    if (directory != null) {
      pb.directory(directory.toFile());
    }
    Process p = pb.start();
    BlockingQueue<String> queue = new LinkedBlockingQueue<>();
    StringBuilder err = new StringBuilder();
    Thread writer = Thread.ofPlatform().daemon().start(() -> {
      try (BufferedWriter w = new BufferedWriter(new OutputStreamWriter(p.getOutputStream(), StandardCharsets.UTF_8))) {
        for (int i = from; i < input.size(); i++) {
          w.write(input.get(i));
          w.write('\n');
        }
      } catch (IOException e) {
        // the process died or was killed: the reader says so
      }
    });
    Thread reader = Thread.ofPlatform().daemon().start(() -> {
      try (ChildLines r = new ChildLines(p)) {
        for (String line; (line = r.readLine()) != null; ) {
          queue.add(line);
        }
      } catch (IOException e) {
        // killed
      }
      queue.add(EOF);
    });
    Thread drain = Thread.ofPlatform().daemon().start(() -> {
      seam.drainStart().run();
      try (BufferedReader r = new BufferedReader(new InputStreamReader(seam.stderr().apply(p.getErrorStream()), StandardCharsets.UTF_8))) {
        for (String line; (line = r.readLine()) != null; ) {
          synchronized (err) {
            if (err.length() < 4000) {
              err.append(line).append('\n');
            }
          }
        }
      } catch (IOException e) {
        // our end was closed: only after the drain was waited for, or at its deadline
      }
    });
    List<String> lines = new ArrayList<>();
    boolean timedOut = false;
    int wanted = input.size() - from;
    boolean drainComplete = false;
    try {
      while (lines.size() < wanted) {
        long wait = lines.isEmpty() ? startupMillis + perCallMillis : perCallMillis;
        String line = queue.poll(wait, TimeUnit.MILLISECONDS);
        if (line == null) {
          timedOut = true;
          break;
        }
        if (line == EOF) {
          break;
        }
        lines.add(line);
      }
    } finally {
      try {
        boolean finished = !timedOut && lines.size() >= wanted && p.waitFor(perCallMillis + startupMillis, TimeUnit.MILLISECONDS);
        if (!finished) {
          // A signal, not Process.destroyForcibly: that closes our end of the child's stderr, and a drain that has not
          // read yet would lose the text (M8-T8a). A dead child closes its own ends of the pipes.
          p.descendants().forEach(ProcessHandle::destroyForcibly);   // a child that keeps the pipes open would hold the readers
          p.toHandle().destroyForcibly();
        }
        p.waitFor();
        seam.childWaited().run();
        // The writer and the reader carry no byte of the result (the rows are already in `lines`): bounded, tidiness only.
        writer.join(1000);
        reader.join(1000);
        // The result is built after the drain's end of file, which comes when the child and every holder of its stderr are
        // gone; the deadline is only for a holder that outlives the child, and then the text read so far is kept and marked.
        drainComplete = drain.join(Duration.ofMillis(seam.drainDeadlineMillis()));
      } finally {
        p.destroyForcibly();   // closes our ends, last
      }
    }
    String stderr;
    synchronized (err) {
      stderr = err.toString();
    }
    if (!drainComplete) {
      stderr += (stderr.isEmpty() || stderr.endsWith("\n") ? "" : "\n") + STDERR_INCOMPLETE + "\n";
    }
    return new Attempt(lines, timedOut, stderr, !drainComplete);
  }

  private static Attempt attemptJvm(List<String> command, Path directory, List<String> input, int from,
      long perCallMillis, long startupMillis) throws IOException, InterruptedException {
    long startedAt = System.nanoTime();
    Seam seam = SEAM.get();
    var builder = EvidenceJvm.process(command);
    if (directory != null) builder.directory(directory.toFile());
    try (var channel = new EvidenceChannel()) {
      Process process = builder.start();
      List<String> lines = new ArrayList<>();
      boolean timedOut = false;
      String failure = "";
      var queue = new LinkedBlockingQueue<Object>();
      Thread writer = null;
      Thread reader = null;
      boolean drainsComplete = false;
      try {
        var frames = channel.connect(process, startupMillis + perCallMillis);
        writer = Thread.ofPlatform().daemon().start(() -> {
          try {
            for (int i = from; i < input.size(); i++) frames.write(i - from + 1L, input.get(i));
            frames.finishRequests();
          } catch (IOException e) { queue.add(e); }
        });
        reader = Thread.ofPlatform().daemon().start(() -> {
          try {
            for (long serial = 1; ; serial++) {
              var frame = frames.read(serial);
              if (frame == null) break;
              queue.add(frame.payload());
            }
          } catch (IOException e) { queue.add(e); }
          finally { queue.add(EOF); }
        });
        int wanted = input.size() - from;
        while (lines.size() < wanted) {
          long wait = lines.isEmpty() ? Math.max(0, startupMillis + perCallMillis
              - TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - startedAt)) : perCallMillis;
          Object reply = queue.poll(wait, TimeUnit.MILLISECONDS);
          if (reply == null) { timedOut = true; break; }
          if (reply == EOF) break;
          if (reply instanceof IOException e) { failure = e.getMessage(); break; }
          lines.add((String) reply);
        }
        if (lines.size() == wanted) {
          // No byte after the last frame is a batch reply. Assign its failure to the last row.
          Object trailing = queue.poll(perCallMillis + startupMillis, TimeUnit.MILLISECONDS);
          if (trailing != EOF) {
            lines.removeLast();
            timedOut = trailing == null;
            failure = trailing instanceof IOException e ? e.getMessage() : "bytes after last batch reply";
          }
        }
      } catch (IOException e) {
        // A failed handshake is the child's failure on the first row, never evidence.
        failure = e.getMessage();
      } finally {
        try {
          // Signal through handles first: Process.destroyForcibly closes the parent's diagnostic streams before a held
          // drain can read them. Close those streams only after EOF or the fixed drain deadline (M8-T8b, M12-T6b).
          process.descendants().forEach(ProcessHandle::destroyForcibly);
          process.toHandle().destroyForcibly();
          process.waitFor();
          seam.childWaited().run();
          if (writer != null) writer.join(1000);
          if (reader != null) reader.join(1000);
          drainsComplete = channel.joinDrains();
        } finally {
          process.destroyForcibly();
        }
      }
      String diagnostic = channel.diagnostics() + (failure.isEmpty() ? "" : "\n" + failure);
      for (Object event : queue) if (event instanceof IOException e) diagnostic += "\n" + e.getMessage();
      if (!drainsComplete) diagnostic += (diagnostic.isEmpty() || diagnostic.endsWith("\n") ? "" : "\n") + STDERR_INCOMPLETE + "\n";
      return new Attempt(lines, timedOut, diagnostic, !drainsComplete);
    }
  }
}
