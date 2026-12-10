package achates.jvmrun;

import java.nio.ByteBuffer;
import java.nio.channels.SocketChannel;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;

/**
 * M12-T7m's review driver, round 2: {@code Worker.request}'s timeout arm (the JVM runner's side of D13), against planted
 * worker children and against the real worker.
 *
 * <p>Usage: {@code Wrk7m <scratch dir> <probe class dir> [<check name>...]} (no name: every check). Exit 0 when every check
 * holds. One line a check: {@code ok <name>: <what was seen>} or {@code FAIL <name>: <what was seen>}. The same class is the
 * planted child: {@code Wrk7m child <mode> [<pid file>]}.
 *
 * <p>The honest forms. A call the worker did not answer within its limit is a timeout: {@code Worker.call} returns empty,
 * {@code JvmRunner.run} writes D13's {@code timeout} line, the worker is gone and the next call is served by a new one. What
 * the harness's own stop does to the connection (it cuts a frame the worker had begun, it resets a socket that still held the
 * unread request) is not the worker's failure and does not change that. Bytes the worker did send that are no frame are a
 * protocol failure: a {@code JvmRunException} that names them, never an outcome and never a message of {@code null}.
 *
 * <p>The driver's own processes (round 4). A check that needs the real worker's pid takes it as the one live child of the
 * driver that was not there before its runner was made ({@link #startedSince}), the runner counting one worker: never as
 * "the only live child", because a child that was sent its stop a moment ago ({@code JvmRunner.close} signals its worker
 * and does not wait; a helper shell) is listed, alive, until it has ended and the JDK has reaped it. Every check ends by
 * waiting for what the driver started during it ({@link #left}): a process that outlives its check is that check's failure.
 */
public final class Wrk7m {
  private Wrk7m() {}

  /** As Vec7m's: how long after a limit of 300 ms a call may take to come back before it counts as not ending. */
  static final long RETURN_SLACK_MILLIS = 15_000;
  static final long LIMIT = 300;

  static final String V = "{\"v\":\"achates-value/0.1\",";
  static final String TIMEOUT_LINE = V + "\"timeout\":true}";

  static Path scratch;
  static List<Path> probe;
  static int failures;

  public static void main(String[] args) throws Exception {
    if (args[0].equals("child")) {
      child(args[1], args.length > 2 ? Path.of(args[2]) : null);
      return;
    }
    scratch = Files.createDirectories(Path.of(args[0]).toAbsolutePath().normalize());
    probe = List.of(Path.of(args[1]).toAbsolutePath().normalize());
    List<String> only = List.of(args).subList(2, args.length);
    for (Check c : CHECKS) {
      if (!only.isEmpty() && !only.contains(c.name)) continue;
      Set<Long> before = children();
      String verdict;
      try {
        verdict = c.body.run();
      } catch (Throwable t) {
        verdict = "threw " + t;
      }
      String left;
      try {
        left = left(before);
      } catch (Throwable t) {
        left = "waiting for the check's processes threw " + t;
      }
      if (left != null) verdict = (verdict.startsWith("ok") ? "the check held (" + verdict.substring(2).strip() + "), but " : verdict + "; ") + left;
      boolean ok = verdict.startsWith("ok");
      if (!ok) failures++;
      System.out.println((ok ? "ok " : "FAIL ") + c.name + ": " + (ok ? verdict.substring(2).strip() : verdict));
    }
    for (String name : only) {
      if (CHECKS.stream().noneMatch(c -> c.name.equals(name))) {
        System.out.println("FAIL " + name + ": no such check");
        failures++;
      }
    }
    System.exit(failures == 0 ? 0 : 1);
  }

  interface Body { String run() throws Exception; }
  record Check(String name, Body body) {}

  // ---- the driver's own processes ---------------------------------------------------------------------------------------

  /** The pids of the driver's live children. A child that was sent its stop is among them until it has ended and been reaped. */
  static Set<Long> children() {
    return ProcessHandle.current().children().filter(ProcessHandle::isAlive).map(ProcessHandle::pid).collect(Collectors.toSet());
  }

  /** The driver's live children that are not among {@code before}: what it started since. */
  static List<ProcessHandle> startedSince(Set<Long> before) {
    return ProcessHandle.current().children().filter(ProcessHandle::isAlive).filter(h -> !before.contains(h.pid())).toList();
  }

  /** Each one's pid, state (the letter of /proc/pid/stat; Z: ended, not reaped yet) and command, for a failure's line. */
  static String describe(List<ProcessHandle> handles) {
    var sb = new StringBuilder();
    for (ProcessHandle h : handles) {
      String state;
      String command;
      try {
        String stat = Files.readString(Path.of("/proc/" + h.pid() + "/stat"));
        state = stat.substring(stat.lastIndexOf(')') + 2, stat.lastIndexOf(')') + 3);
      } catch (Exception gone) {
        state = "gone";
      }
      try {
        command = Files.readString(Path.of("/proc/" + h.pid() + "/cmdline")).replace('\0', ' ').strip();
        if (command.length() > 80) command = "..." + command.substring(command.length() - 80);
      } catch (Exception gone) {
        command = "";
      }
      sb.append(sb.isEmpty() ? "" : ", ").append("pid ").append(h.pid()).append(" state ").append(state).append(" [").append(command).append("]");
    }
    return sb.isEmpty() ? "none" : sb.toString();
  }

  /**
   * A runner after its warm call: null when it counts one worker and the driver has one live child started since
   * {@code before} (that child is the worker); else what was found, each child named.
   */
  static String notOneWorker(JvmRunner r, List<ProcessHandle> started) {
    if (r.workersStarted() == 1 && started.size() == 1) return null;
    return "after the warm call the runner counts " + r.workersStarted() + " worker(s) and the driver has " + started.size()
        + " live child(ren) it did not have before the runner: " + describe(started);
  }

  /**
   * The end of a check: every process the driver started since {@code before} ends (a runner's or a worker's close stops
   * its JVM; the check stops its own helpers), and is waited for, so that no check leaves a process to the next one. Null
   * when all ended; else the ones that had not {@link #RETURN_SLACK_MILLIS} ms later (they are stopped here).
   */
  static String left(Set<Long> before) throws Exception {
    var still = new java.util.ArrayList<ProcessHandle>();
    for (ProcessHandle h : startedSince(before)) {
      try {
        h.onExit().get(RETURN_SLACK_MILLIS, TimeUnit.MILLISECONDS);
      } catch (java.util.concurrent.TimeoutException alive) {
        still.add(h);
      }
    }
    if (still.isEmpty()) return null;
    String what = describe(still);
    still.forEach(ProcessHandle::destroyForcibly);
    return "still alive " + RETURN_SLACK_MILLIS + " ms after the check: " + what;
  }

  /**
   * Waits until the runner itself has seen that none of its workers is alive. A worker the driver ended by its handle is
   * known to the runner's own {@code Process} object a moment after the exit is reaped ({@code onExit} can complete first);
   * a call made in that moment would be written to the dead worker. The runner's map is read by reflection; when it is not
   * there under that name the wait is skipped.
   */
  @SuppressWarnings("unchecked")
  static void seenDead(JvmRunner r) throws Exception {
    java.util.Map<String, Worker> workers;
    try {
      var field = JvmRunner.class.getDeclaredField("workers");
      field.setAccessible(true);
      workers = (java.util.Map<String, Worker>) field.get(r);
    } catch (ReflectiveOperationException | RuntimeException renamed) {
      return;
    }
    long until = System.nanoTime() + TimeUnit.MILLISECONDS.toNanos(RETURN_SLACK_MILLIS);
    while (workers.values().stream().anyMatch(Worker::alive) && System.nanoTime() < until) Thread.sleep(1);
  }

  // ---- the planted child ------------------------------------------------------------------------------------------------

  /** A worker's stand-in: the real handshake, then one way of not answering request 1. It never ends by itself unless the mode says so. */
  static void child(String mode, Path pidFile) throws Exception {
    var frames = achates.value.EvidenceFrames.child();
    var field = achates.value.EvidenceFrames.class.getDeclaredField("socket");
    field.setAccessible(true);
    var socket = (SocketChannel) field.get(frames);
    if (!mode.equals("unread")) frames.read(1);
    String wire = switch (mode) {
      case "silent", "unread", "late", "with-a-child" -> "";
      case "header-begun" -> "1 2";                    // the header's line is not ended
      case "payload-begun", "payload-begun-then-dies" -> "1 20\nok";   // 2 of 20 payload bytes
      case "closing-missing" -> "1 2\nok";             // the whole payload, no closing newline
      case "no-frame" -> "1 two\n";                    // FramePlants' "header": a whole line that is no header
      default -> throw new IllegalArgumentException(mode);
    };
    var bytes = ByteBuffer.wrap(wire.getBytes(StandardCharsets.UTF_8));
    while (bytes.hasRemaining()) socket.write(bytes);
    if (mode.equals("with-a-child")) {
      var sleeper = new ProcessBuilder("sleep", "60").inheritIO().start();   // a process of the worker's own that outlives it
      Files.writeString(pidFile, Long.toString(sleeper.pid()));
    }
    if (mode.equals("late")) {
      Thread.sleep(2 * LIMIT);
      frames.write(1, "ok");
    }
    if (mode.equals("payload-begun-then-dies")) Runtime.getRuntime().halt(0);
    Thread.sleep(600_000);
  }

  static Worker planted(String mode, String... more) throws Exception {
    var command = new java.util.ArrayList<>(List.of("-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-cp",
        System.getProperty("java.class.path"), Wrk7m.class.getName(), "child", mode));
    command.addAll(List.of(more));
    return new Worker(List.of(), command);
  }

  /** What one call gave: its reply, or the exception's message. */
  record Seen(Optional<String> reply, String threw, long millis) {
    boolean timeout() { return threw == null && reply.isEmpty(); }
    @Override public String toString() {
      return (threw != null ? "threw \"" + threw + "\"" : reply.isEmpty() ? "the timeout" : "reply \"" + reply.get() + "\"") + " after " + millis + " ms";
    }
  }

  static Seen call(Worker w, long limit) {
    long t0 = System.nanoTime();
    try {
      var reply = w.call("m", "-", "x", limit, false);
      return new Seen(reply, null, (System.nanoTime() - t0) / 1_000_000);
    } catch (JvmRunException e) {
      return new Seen(Optional.empty(), String.valueOf(e.getMessage()), (System.nanoTime() - t0) / 1_000_000);
    }
  }

  /**
   * The timeout form of one planted child: empty, not long after the limit, the worker gone. (No lower bound: a worker's
   * first request has the worker's start taken off its limit.)
   */
  static String timeoutForm(String mode) throws Exception {
    try (var w = planted(mode)) {
      Seen first = call(w, LIMIT);
      if (!first.timeout()) return "the call the worker did not answer within " + LIMIT + " ms: " + first + "; want the timeout";
      if (first.millis() > LIMIT + RETURN_SLACK_MILLIS) return "the timeout came back after " + first.millis() + " ms";
      if (w.alive()) return "the worker is still alive after the timeout";
      return "ok " + first;
    }
  }

  // ---- the real worker --------------------------------------------------------------------------------------------------

  static String in(Object... args) {
    var sb = new StringBuilder(V).append("\"args\":[");
    for (int k = 0; k < args.length; k++) sb.append(k == 0 ? "" : ",").append(args[k]);
    return sb.append("]}").toString();
  }

  static String ok(Object v) { return V + "\"ok\":" + v + ",\"post\":[]}"; }

  static final String ADD = "p7m.Probe7m#add(II)I";
  static final String SPIN = "p7m.Probe7m#spin(I)I";
  static final String BIG = "p7m.Probe7m#big(I)[I";

  /** One run of one input: its line, or the exception's message after "threw ". */
  static String line(JvmRunner r, String method, long limit, String input) throws Exception {
    try {
      return r.run(probe, method, List.of(input), limit).lines().get(0);
    } catch (JvmRunException e) {
      return "threw \"" + e.getMessage() + "\"";
    }
  }

  static String brief(String line) { return line.length() <= 120 ? line : line.substring(0, 60) + "... (" + line.length() + " chars)"; }

  static boolean stopped(long pid) throws Exception {
    return Files.readString(Path.of("/proc/" + pid + "/stat")).matches("(?s).*\\) T .*");
  }

  // ---- the checks -------------------------------------------------------------------------------------------------------

  static final List<Check> CHECKS = List.of(
      // Controls: what the timeout is when nothing of a reply is on the connection.
      new Check("worker-silent-is-the-timeout", () -> timeoutForm("silent")),
      new Check("worker-late-is-the-timeout", () -> timeoutForm("late")),

      // F3: the worker had begun its reply and was still alive at the limit; the frame's end is the harness's stop.
      new Check("worker-inside-its-reply-header-is-the-timeout", () -> timeoutForm("header-begun")),
      new Check("worker-inside-its-reply-payload-is-the-timeout", () -> timeoutForm("payload-begun")),
      new Check("worker-before-its-closing-newline-is-the-timeout", () -> timeoutForm("closing-missing")),

      // F3: the worker had not read the request at the limit; the reset is the harness's stop.
      new Check("worker-request-unread-is-the-timeout", () -> timeoutForm("unread")),

      // F1's kind on the new, unbounded reader.join(): a process of the worker's own that outlives it does not hold the socket.
      new Check("worker-with-a-child-comes-back", () -> {
        Path pid = scratch.resolve("with-a-child.pid");
        try (var w = planted("with-a-child", pid.toString())) {
          Seen first = call(w, LIMIT);
          boolean lives = Files.exists(pid) && ProcessHandle.of(Long.parseLong(Files.readString(pid).strip())).map(ProcessHandle::isAlive).orElse(false);
          if (!first.timeout()) return "want the timeout: " + first;
          if (first.millis() > LIMIT + RETURN_SLACK_MILLIS) return "came back after " + first.millis() + " ms";
          return "ok " + first + "; the worker's child " + (lives ? "still lives" : "is gone") + " and held nothing";
        } finally {
          if (Files.exists(pid)) ProcessHandle.of(Long.parseLong(Files.readString(pid).strip())).ifPresent(ProcessHandle::destroyForcibly);
        }
      }),

      // The protocol-failure form: bytes the worker sent that are no frame. Well inside the limit ...
      new Check("worker-no-frame-is-a-protocol-failure", () -> {
        try (var w = planted("no-frame")) {
          Seen first = call(w, 20_000);
          if (first.threw() == null || !first.threw().contains("invalid frame header")) return "want a failure that names the header: " + first;
          if (w.alive()) return "the worker is still alive";
          return "ok " + first;
        }
      }),
      // ... and when the limit expires before the reader has said so (the builder's gate failure, with a worker that is
      // still alive): the request waits until the reader is where it records the failure, and the reader is held there
      // until the request's wait has expired (the order of the builder's FrameReplyOrderTest, by the same seam).
      new Check("worker-no-frame-at-the-limit-is-a-protocol-failure", () -> {
        var held = new CountDownLatch(1);
        var expired = new CountDownLatch(1);
        try (var w = planted("no-frame")) {
          w.seam = new Worker.Seam(() -> {}, () -> await(held), () -> {}, () -> { held.countDown(); await(expired); }, expired::countDown);
          Seen first = call(w, 1);
          Seen second = call(w, LIMIT);
          if (first.threw() == null || !first.threw().contains("invalid frame header")) return "want a failure that names the header: " + first;
          if (second.threw() == null || !second.threw().contains("invalid frame header")) return "the next request: " + second;
          return "ok " + first;
        }
      }),
      // A worker that cut its own frame by dying, the limit expiring before the reader has said so: FrameReplyTest's
      // "long" rows in the order a loaded gate gives them. The first request is the failure or the timeout; the next one
      // names the cut; neither is a reply, and neither says "null" (a local close in the failure's place).
      new Check("worker-cut-its-own-frame-at-the-limit", () -> {
        var held = new CountDownLatch(1);
        var expired = new CountDownLatch(1);
        try (var w = planted("payload-begun-then-dies")) {
          w.seam = new Worker.Seam(() -> {}, () -> await(held), () -> {}, () -> { held.countDown(); await(expired); }, expired::countDown);
          Seen first = call(w, 1);
          Seen second = call(w, LIMIT);
          boolean firstOk = first.timeout() || (first.threw() != null && first.threw().contains("cut line/frame in payload"));
          if (!firstOk) return "the first request: " + first;
          if (second.threw() == null || !second.threw().contains("cut line/frame in payload")) return "the next request: " + second;
          if (w.alive()) return "the worker is still alive";
          return "ok the first request: " + first + "; the next: " + second;
        }
      }),

      // The real worker. A loop that never ends: D13's line, and the runner recovers.
      new Check("real-loop-is-the-timeout-line", () -> {
        try (var r = new JvmRunner(null)) {
          String a = line(r, SPIN, 20_000, in(-5));
          String b = line(r, SPIN, LIMIT, in(1));
          String c = line(r, SPIN, 20_000, in(-6));
          if (!a.equals(ok(-5)) || !b.equals(TIMEOUT_LINE) || !c.equals(ok(-6))) return "want ok, timeout, ok: " + a + " | " + b + " | " + c;
          if (r.workersStarted() != 2) return r.workersStarted() + " workers";
          return "ok ok, timeout, ok; 2 workers";
        }
      }),
      // F3 with the real worker: it is stopped (SIGSTOP) when the request is written, so the request is still unread at the limit.
      // Round 4: the driver has another live child all the while (the gate's run of the next check found two), and the worker
      // is found all the same.
      new Check("real-stopped-worker-is-the-timeout-line", () -> {
        Process bystander = new ProcessBuilder("sleep", "600").start();
        Set<Long> before = children();
        try (var r = new JvmRunner(null)) {
          String warm = line(r, ADD, 20_000, in(2, 3));
          if (!warm.equals(ok(5))) return "the warm call: " + warm;
          var workers = startedSince(before);
          String notOne = notOneWorker(r, workers);
          if (notOne != null) return notOne;
          long pid = workers.get(0).pid();
          new ProcessBuilder("kill", "-STOP", Long.toString(pid)).start().waitFor();
          long until = System.nanoTime() + TimeUnit.MILLISECONDS.toNanos(RETURN_SLACK_MILLIS);
          while (!stopped(pid)) {
            if (System.nanoTime() > until) { workers.get(0).destroyForcibly(); return "the worker did not stop"; }
            Thread.sleep(5);
          }
          String during = line(r, ADD, LIMIT, in(4, 5));
          workers.get(0).onExit().get(RETURN_SLACK_MILLIS, TimeUnit.MILLISECONDS);
          String after = line(r, ADD, 20_000, in(6, 7));
          if (!during.equals(TIMEOUT_LINE)) return "the call on the stopped worker: " + during + "; want " + TIMEOUT_LINE;
          if (!after.equals(ok(13)) || r.workersStarted() != 2) return "afterwards: " + after + ", " + r.workersStarted() + " workers";
          if (!bystander.isAlive()) return "the driver's other child ended (exit " + bystander.exitValue() + ")";
          return "ok the timeout line; the stopped worker is gone; the next call is served by a new one; the driver's other child was left alone";
        } finally {
          bystander.destroyForcibly();
          bystander.waitFor();
        }
      }),
      // F3 with the real worker and a real method: the worker is stopped (SIGSTOP) while a reply of 22 MB is on its way, so
      // that part of the frame has arrived when the limit expires. The stop is given when the harness's reader thread has
      // read a quarter of a megabyte of it (the thread's /proc io count), by a shell that was started before the call and
      // only waits for a line. A stop that came after the whole reply judges nothing: the run is made again, three times at most.
      // The worker is the one child started since before this run's runner (a run's closed worker and its shell may still be
      // listed when the next run looks).
      new Check("real-stopped-inside-its-reply-is-the-timeout-line", () -> {
        long limit = 6_000;
        String last = "";
        for (int run = 1; run <= 3; run++) {
          Set<Long> had = children();
          try (var r = new JvmRunner(null)) {
            String warm = line(r, BIG, 20_000, in(3));
            if (!warm.equals(V + "\"ok\":[-1000000007,-999999976,-999999945],\"post\":[]}")) return "the warm call: " + brief(warm);
            var workers = startedSince(had);
            String notOne = notOneWorker(r, workers);
            if (notOne != null) return "run " + run + ": " + notOne;
            long pid = workers.get(0).pid();
            Path io = readerIo();
            long before = count(io, "rchar");
            var stopper = new ProcessBuilder("/bin/sh", "-c", "read go; kill -STOP " + pid).redirectErrorStream(true).start();
            long[] at = {-1};
            var watcher = Thread.ofPlatform().daemon().start(() -> {
              try {
                while (count(io, "rchar") - before < 250_000) Thread.onSpinWait();
                stopper.getOutputStream().write('\n');
                stopper.getOutputStream().flush();
                while (!stopped(pid)) Thread.onSpinWait();
                at[0] = count(io, "rchar") - before;
              } catch (Exception gone) {
                // the reader or the worker ended first: the call's result says what happened
              }
            });
            String during = line(r, BIG, limit, in(2_000_000));
            watcher.join(RETURN_SLACK_MILLIS);
            stopper.destroyForcibly();
            workers.get(0).destroyForcibly();
            workers.get(0).onExit().get(RETURN_SLACK_MILLIS, TimeUnit.MILLISECONDS);
            seenDead(r);
            String after = line(r, ADD, 20_000, in(6, 7));
            if (!after.equals(ok(13)) || r.workersStarted() != 2) return "afterwards: " + brief(after) + ", " + r.workersStarted() + " workers";
            boolean inside = at[0] >= 0 && at[0] < 22_000_000;
            last = "run " + run + ": " + (inside ? "stopped when " + at[0] + " bytes of its reply had been read" : "not stopped inside its reply") + ", the call: " + brief(during);
            if (inside && during.equals(TIMEOUT_LINE)) return "ok " + last + "; the next call is served by a new worker";
            if (inside) return last + "; want " + TIMEOUT_LINE;
            if (!during.equals(TIMEOUT_LINE) && !during.startsWith(V + "\"ok\":[-1000000007,")) return last;
          }
        }
        return "ok no judgement in three runs (" + last + ")";
      }));

  /** The io counts of this process's one live reader thread ({@code jvm-run-reader}, Worker's name for it). */
  static Path readerIo() throws Exception {
    Path found = null;
    try (var tasks = Files.newDirectoryStream(Path.of("/proc/self/task"))) {
      for (Path task : tasks) {
        String name;
        try {
          name = Files.readString(task.resolve("comm")).strip();
        } catch (java.io.IOException ended) {
          continue;
        }
        if (!name.equals("jvm-run-reader")) continue;
        if (found != null) throw new IllegalStateException("two reader threads");
        found = task.resolve("io");
      }
    }
    if (found == null) throw new IllegalStateException("no reader thread");
    return found;
  }

  /** One count of a /proc io file. */
  static long count(Path io, String name) throws Exception {
    for (String l : Files.readAllLines(io)) {
      if (l.startsWith(name + ": ")) return Long.parseLong(l.substring(name.length() + 2).strip());
    }
    throw new IllegalStateException("no " + name + " in " + io);
  }

  static void await(CountDownLatch latch) {
    try {
      if (!latch.await(60, TimeUnit.SECONDS)) throw new AssertionError("a latch was not released");
    } catch (InterruptedException e) {
      Thread.currentThread().interrupt();
      throw new AssertionError(e);
    }
  }
}
