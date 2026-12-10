package achates.conformance;

import achates.verify.MemoCache;
import achates.verify.Profile;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.PosixFilePermissions;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.TimeUnit;

/**
 * M12-T7m's review driver: runs of {@code Harness.runVectors} against the real Lean runner and against planted runners, each
 * judged by the two honest forms a vector run has.
 *
 * <p>Usage: {@code Vec7m <repo root> <scratch dir> [<check name>...]} (no name: every check). Exit 0 when every check holds.
 * One line a check: {@code ok <name>: <what was seen>} or {@code FAIL <name>: <what was seen>}.
 *
 * <p>The honest forms. A run with the runner's verdict on a bad vector: {@code FAIL}, at least one mismatch, one entry in the
 * store, and the next run is that entry ({@code cached}). A run without the runner's verdict: {@code ERROR}, a note that says
 * why, nothing in the store, and the next run starts the runner again. Never {@code PASS}; never a {@code FAIL} with no
 * mismatch; never a stored result without the runner's closing record and its exit status.
 */
public final class Vec7m {
  private Vec7m() {}

  /** RealVectorFailureTest's vector, byte for byte: canonical input {} against the valid input supplied. */
  static final String BAD_VECTOR =
      "{\"name\":\"bad\",\"dir\":\"in\",\"sig\":\"(I)I\",\"line\":\"{\\\"v\\\":\\\"achates-value/0.1\\\",\\\"args\\\":[0]}\",\"canonical\":\"{}\"}\n";

  /**
   * How long after the harness's own limit a run may take to come back before it counts as not ending. Fifty times the planted
   * limit of 300 ms, so that a loaded gate does not decide; the planted processes that hold a run sleep four times as long.
   */
  static final long RETURN_SLACK_MILLIS = 15_000;

  static Path repo;
  static Path scratch;
  static Path real;
  static int failures;

  public static void main(String[] args) throws Exception {
    repo = Path.of(args[0]).toAbsolutePath().normalize();
    scratch = Path.of(args[1]).toAbsolutePath().normalize();
    real = repo.resolve("lean/.lake/build/bin/conformance");
    if (!Files.isExecutable(real)) {
      System.out.println("FAIL prerequisite: " + real + " is not built (scripts/lake.sh build conformance)");
      System.exit(1);
    }
    List<String> only = List.of(args).subList(2, args.length);
    List<Check> checks = System.getProperty("vec7m.late") != null ? LATE : CHECKS;
    for (Check c : checks) {
      if (!only.isEmpty() && !only.contains(c.name)) continue;
      String verdict;
      try {
        verdict = c.body.run(root(c.name));
      } catch (Throwable t) {
        verdict = "threw " + t;
      }
      boolean ok = verdict.startsWith("ok");
      if (!ok) failures++;
      System.out.println((ok ? "ok " : "FAIL ") + c.name + ": " + (ok ? verdict.substring(2).strip() : verdict));
    }
    for (String name : only) {
      if (checks.stream().noneMatch(c -> c.name.equals(name))) {
        System.out.println("FAIL " + name + ": no such check");
        failures++;
      }
    }
    System.exit(failures == 0 ? 0 : 1);
  }

  interface Body { String run(Path root) throws Exception; }
  record Check(String name, Body body) {}

  // ---- roots, runners, stores -------------------------------------------------------------------------------------

  /** A root as RealVectorFailureTest makes it: the checkout's lean/ by a link, and the bad vector. */
  static Path root(String name) throws Exception {
    Path tmp = Files.createDirectories(scratch.resolve(name));
    Files.createSymbolicLink(tmp.resolve("lean"), repo.resolve("lean"));
    Files.createDirectories(tmp.resolve("tests/values"));
    Files.writeString(tmp.resolve(Harness.VECTOR_FILE), BAD_VECTOR);
    return tmp;
  }

  static Path script(Path root, String name, String body) throws Exception {
    Path runner = Files.writeString(root.resolve(name), "#!/bin/bash\n" + body + "\n");
    Files.setPosixFilePermissions(runner, PosixFilePermissions.fromString("rwx------"));
    return runner;
  }

  /** The control's configuration (2,000 ms a call, 10,000 ms to start: a limit of 50,000 ms), with the given runner. */
  static Harness.Config ordinary(Path root, Path store, Path runner) {
    return new Harness.Config(root, root, Path.of(System.getProperty("java.home")), Profile.SMOKE, 7, new MemoCache(store),
        2000, 10_000, 1, runner, List.of());
  }

  /** The same with a limit of {@code limit} ms (as the builder's test shortens it: startup + 20 * per call). */
  static Harness.Config limited(Path root, Path store, Path runner, long limit) {
    return new Harness.Config(root, root, Path.of(System.getProperty("java.home")), Profile.SMOKE, 7, new MemoCache(store),
        0, limit, 1, runner, List.of());
  }

  static List<Path> entries(Path store) throws Exception {
    if (!Files.exists(store)) return List.of();
    try (var paths = Files.walk(store)) {
      return paths.filter(Files::isRegularFile).toList();
    }
  }

  /** A run that must come back within the bound; null when it did not. */
  static OpResult bounded(Harness harness, long millis) throws Exception {
    CompletableFuture<OpResult> run = new CompletableFuture<>();
    Thread.ofPlatform().daemon().start(() -> {
      try {
        run.complete(harness.runVectors());
      } catch (Throwable t) {
        run.completeExceptionally(t);
      }
    });
    try {
      return run.get(millis, TimeUnit.MILLISECONDS);
    } catch (java.util.concurrent.TimeoutException e) {
      return null;
    }
  }

  // ---- the two honest forms ---------------------------------------------------------------------------------------

  /** Empty when {@code r} is a stored failure with its mismatches; else what is wrong. */
  static String storedFail(OpResult r, Path store) throws Exception {
    List<String> wrong = new ArrayList<>();
    if (r.status() != OpResult.Status.FAIL) wrong.add("status " + r.status() + " (" + r.note() + ")");
    if (r.mismatchCount() < 1 || r.mismatches().isEmpty()) wrong.add("no mismatch kept (count " + r.mismatchCount() + ")");
    if (r.modelTimeouts() + r.jvmTimeouts() + r.crashes() != 0) wrong.add("a timeout or crash count on a verdict");
    List<Path> files = entries(store);
    if (files.size() != 1) {
      wrong.add(files.size() + " store entries");
    } else {
      OpResult kept = OpResult.deserialize(Files.readAllBytes(files.getFirst()));
      if (!kept.equals(r.withCached(false))) wrong.add("the store's entry is not this result");
      if (new String(Files.readAllBytes(files.getFirst()), StandardCharsets.UTF_8).contains("timeout")) wrong.add("the entry names a timeout");
    }
    return String.join("; ", wrong);
  }

  /**
   * Empty when {@code r} is an unstored error whose note says the runner gave no verdict by the limit ("runner timeout", and
   * either "no closing verdict" or, for a runner that ended by itself with its record just past the limit, "after the limit");
   * else what is wrong.
   */
  static String timedOut(OpResult r, Path store) throws Exception {
    List<String> wrong = new ArrayList<>();
    if (r.status() != OpResult.Status.ERROR) wrong.add("status " + r.status() + ", " + r.mismatchCount() + " mismatch(es), note '" + r.note() + "'");
    if (!(r.note().contains("runner timeout") && (r.note().contains("no closing verdict") || r.note().contains("after the limit")))) {
      wrong.add("note '" + r.note() + "'");
    }
    if (r.passed() || r.cached()) wrong.add("passed or cached");
    if (r.mismatchCount() != 0 || !r.mismatches().isEmpty()) wrong.add("mismatches on a run without a verdict");
    if (!entries(store).isEmpty()) wrong.add(entries(store).size() + " store entries");
    return String.join("; ", wrong);
  }

  /** Empty when {@code r} is an unstored error of any cause; else what is wrong. */
  static String unstoredError(OpResult r, Path store) throws Exception {
    List<String> wrong = new ArrayList<>();
    if (r.status() != OpResult.Status.ERROR) wrong.add("status " + r.status() + ", " + r.mismatchCount() + " mismatch(es), note '" + r.note() + "'");
    if (r.note().isBlank()) wrong.add("an empty note");
    if (r.passed() || r.cached()) wrong.add("passed or cached");
    if (!entries(store).isEmpty()) wrong.add(entries(store).size() + " store entries");
    return String.join("; ", wrong);
  }

  /** The exit status a note names, "" when it names none. */
  static String exitNamed(String note) {
    var m = java.util.regex.Pattern.compile("exit (-?[0-9]+)").matcher(note);
    return m.find() ? m.group(1) : "";
  }

  static String verdict(String wrong, String shown) {
    return wrong.isEmpty() ? "ok " + shown : wrong;
  }

  static boolean alive(Path pidFile) throws Exception {
    if (!Files.exists(pidFile)) return false;
    long pid = Long.parseLong(Files.readString(pidFile).strip());
    return ProcessHandle.of(pid).map(ProcessHandle::isAlive).orElse(false);
  }

  /** Stops every process whose pid the planted runners appended to the file. */
  static void stopAll(Path pidFile) throws Exception {
    if (!Files.exists(pidFile)) return;
    for (String line : Files.readAllLines(pidFile)) {
      if (!line.isBlank()) ProcessHandle.of(Long.parseLong(line.strip())).ifPresent(ProcessHandle::destroyForcibly);
    }
  }

  static void signal(String name, Path pidFile) throws Exception {
    new ProcessBuilder("/bin/kill", "-" + name, Files.readString(pidFile).strip()).inheritIO().start().waitFor();
  }

  static void awaitFile(Path file, long millis) throws Exception {
    long end = System.nanoTime() + millis * 1_000_000;
    while (!(Files.exists(file) && Files.size(file) > 0) && System.nanoTime() < end) Thread.sleep(5);
  }

  /** Waits until the process whose pid the file holds is stopped (state T in /proc/<pid>/stat). */
  static boolean awaitStopped(Path pidFile, long millis) throws Exception {
    awaitFile(pidFile, millis);
    long end = System.nanoTime() + millis * 1_000_000;
    while (System.nanoTime() < end) {
      String pid = Files.exists(pidFile) ? Files.readString(pidFile).strip() : "";
      Path stat = Path.of("/proc", pid, "stat");
      if (!pid.isEmpty() && Files.exists(stat)) {
        String text = Files.readString(stat);
        if (text.substring(text.lastIndexOf(')') + 1).strip().startsWith("T")) return true;
      }
      Thread.sleep(5);
    }
    return false;
  }

  /** One planted runner at a limit of 300 ms: the run must come back as the timeout form, soon after the limit. */
  static String plantedTimeout(Path root, String body) throws Exception {
    Path store = root.resolve("store");
    Harness harness = new Harness(limited(root, store, script(root, "runner", body), 300));
    long t0 = System.nanoTime();
    OpResult r = bounded(harness, 300 + RETURN_SLACK_MILLIS);
    long took = (System.nanoTime() - t0) / 1_000_000;
    if (r == null) return "the run had not come back " + took + " ms after its start (limit 300 ms): no result, no note";
    String wrong = timedOut(r, store);
    if (!wrong.isEmpty()) return wrong;
    OpResult again = bounded(harness, 300 + RETURN_SLACK_MILLIS);
    if (again == null) return "the retry did not come back";
    if (again.cached() || !timedOut(again, store).isEmpty()) return "the retry: cached " + again.cached() + ", " + timedOut(again, store);
    return "ok ERROR, unstored, retried; back after " + took + " ms; note '" + r.note() + "'";
  }

  /**
   * The real runner at limits within a few ms of its own time. A timeout's note may say "no closing verdict" and name an exit
   * after the forced stop only when the runner was stopped (137, SIGKILL): the bad vector's runner ends by itself with 1, and
   * what it wrote before it ended is its whole closing record.
   *
   * <p>{@code lateDrain} (round 3; only with run.sh's twin of ChildOutput before the install, which sleeps
   * {@code m12t7m.drain.late} ms before it reads): the thread that reads the runner's output is behind by a quarter of the limit,
   * as a busy host makes it. The runner's record is in the pipe all the same.
   */
  static String boundary(Path root, boolean lateDrain) throws Exception {
    System.clearProperty("m12t7m.drain.late");
    System.clearProperty("m12t7m.drain.seen");
    List<Long> times = new ArrayList<>();
    for (int k = 0; k < 5; k++) {
      Path sub = root(root.getFileName() + "/measure-" + k);
      OpResult r = new Harness(ordinary(sub, sub.resolve("results"), real)).runVectors();
      if (r.status() != OpResult.Status.FAIL) return "measuring: " + r.status() + " '" + r.note() + "'";
      times.add(r.modelMillis());
    }
    times.sort(null);
    long own = times.get(2);
    int reps = Integer.getInteger("vec7m.reps", 6);
    int verdicts = 0;
    int timeouts = 0;
    List<String> untrue = new ArrayList<>();
    int late = 0;
    for (int rep = 0; rep < reps; rep++) {
      for (long limit = Math.max(1, own - 4); limit <= own + 4; limit++) {
        Path sub = root(root.getFileName() + "/" + rep + "-" + limit);
        Path store = sub.resolve("results");
        // Late by a quarter of the limit past it: after the stop on the branch, well inside the second limit the arm gives the drain.
        if (lateDrain) System.setProperty("m12t7m.drain.late", Long.toString(limit + Math.max(3, limit / 4)));
        OpResult r = bounded(new Harness(limited(sub, store, real, limit)), limit + RETURN_SLACK_MILLIS);
        System.clearProperty("m12t7m.drain.late");
        if (r == null) return "limit " + limit + " ms: the run did not come back";
        if (r.status() == OpResult.Status.FAIL) {
          String wrong = storedFail(r, store);
          if (!wrong.isEmpty()) return "limit " + limit + " ms: " + wrong;
          verdicts++;
        } else {
          String wrong = timedOut(r, store);
          if (!wrong.isEmpty()) return "limit " + limit + " ms: " + wrong;
          timeouts++;
          if (r.note().contains("after the limit")) late++;
          if (r.note().contains("no closing verdict") && !exitNamed(r.note()).equals("137")) untrue.add("limit " + limit + " ms: '" + r.note() + "'");
        }
      }
    }
    if (lateDrain && System.getProperty("m12t7m.drain.seen") == null) {
      return "no drain was late: run.sh's twin of ChildOutput is not before the install on the class path";
    }
    String counts = (lateDrain ? "each drain late by a quarter of its limit; " : "") + (verdicts + timeouts) + " runs at limits " + Math.max(1, own - 4) + " to " + (own + 4) + " ms (the runner's own time " + own
        + " ms): " + verdicts + " stored FAIL, " + timeouts + " timeout ERROR";
    if (!untrue.isEmpty()) {
      return counts + "; " + untrue.size() + " note(s) say no closing verdict and a forced exit of a runner that ended by itself with its closing record: "
          + untrue.getFirst();
    }
    if (lateDrain && late == 0) {
      return "ok no judgement: " + counts + ", none of a runner that ended by itself after the limit";
    }
    return "ok " + counts + " (" + late + " say the record came after the limit); every note that says no closing verdict names the stop's exit, 137";
  }

  /** Round 3: run alone, in a JVM that has run.sh's twin of ChildOutput before the install ({@code -Dvec7m.late=1}). */
  static final List<Check> LATE = List.of(
      new Check("real-timeout-note-with-a-late-drain", root -> boundary(root, true)));

  // ---- the checks -------------------------------------------------------------------------------------------------

  static final List<Check> CHECKS = List.of(
      // A. the real runner
      new Check("real-control", root -> {
        Path store = root.resolve("results");
        Harness harness = new Harness(ordinary(root, store, real));
        OpResult first = harness.runVectors();
        String wrong = storedFail(first, store);
        if (!wrong.isEmpty()) return wrong;
        if (first.cached()) return "the first run is cached";
        OpResult second = harness.runVectors();
        if (!second.equals(first.asCached())) return "the second run is not the first, cached: " + second;
        OpResult fresh = new Harness(ordinary(root, store, real)).runVectors();
        if (!fresh.equals(first.asCached())) return "another harness on the store does not replay it: " + fresh;
        return "ok FAIL, " + first.mismatchCount() + " mismatch(es), stored, replayed twice; " + first.modelMillis() + " ms";
      }),
      new Check("real-two-harnesses-one-store", root -> {
        Path store = root.resolve("results");
        Harness a = new Harness(ordinary(root, store, real));
        Harness b = new Harness(ordinary(root, store, real));
        var ra = CompletableFuture.supplyAsync(a::runVectors);
        var rb = CompletableFuture.supplyAsync(b::runVectors);
        OpResult x = ra.get(120, TimeUnit.SECONDS);
        OpResult y = rb.get(120, TimeUnit.SECONDS);
        for (OpResult r : List.of(x, y)) {
          if (r.status() != OpResult.Status.FAIL || r.mismatchCount() < 1) return "a run gave " + r.status() + ", " + r.mismatchCount() + " mismatch(es), '" + r.note() + "'";
        }
        if (!x.mismatches().equals(y.mismatches())) return "the two runs kept different mismatches";
        if (entries(store).size() != 1) return entries(store).size() + " store entries";
        OpResult kept = OpResult.deserialize(Files.readAllBytes(entries(store).getFirst()));
        if (kept.status() != OpResult.Status.FAIL || !kept.mismatches().equals(x.mismatches())) return "the entry is not the verdict";
        OpResult replay = a.runVectors();
        if (!replay.cached() || !replay.equals(kept.asCached())) return "no replay of the entry";
        return "ok both FAIL with the same mismatches, one entry, replayed";
      }),
      new Check("real-slow-start-inside-limit", root -> {
        Path store = root.resolve("results");
        Path slow = script(root, "slow", "read -t 0.4 -u 3 3<>\"$0.fifo\"\nexec " + real + " \"$@\"");
        new ProcessBuilder("mkfifo", slow + ".fifo").inheritIO().start().waitFor();
        Harness harness = new Harness(ordinary(root, store, slow));
        OpResult first = harness.runVectors();
        String wrong = storedFail(first, store);
        if (!wrong.isEmpty()) return wrong;
        if (first.modelMillis() < 400) return "the start was not slow (" + first.modelMillis() + " ms)";
        if (!harness.runVectors().equals(first.asCached())) return "no replay";
        return "ok FAIL, " + first.mismatchCount() + " mismatch(es), stored, replayed; " + first.modelMillis() + " ms";
      }),
      new Check("real-stopped-start-continued", root -> {
        Path store = root.resolve("results");
        Path pid = root.resolve("pid");
        Path stopped = script(root, "stopped", "echo $$ > " + pid + "\nkill -STOP $$\nexec " + real + " \"$@\"");
        Harness harness = new Harness(ordinary(root, store, stopped));
        var run = CompletableFuture.supplyAsync(harness::runVectors);
        if (!awaitStopped(pid, 30_000)) return "the planted runner did not stop itself";
        Thread.sleep(300);
        signal("CONT", pid);
        OpResult first = run.get(60, TimeUnit.SECONDS);
        String wrong = storedFail(first, store);
        if (!wrong.isEmpty()) return wrong;
        if (!harness.runVectors().equals(first.asCached())) return "no replay";
        return "ok FAIL, " + first.mismatchCount() + " mismatch(es), stored, replayed; " + first.modelMillis() + " ms";
      }),
      new Check("real-stopped-start-then-honest-retry", root -> {
        Path store = root.resolve("results");
        Path pid = root.resolve("pid");
        Path stopped = script(root, "stopped", "echo $$ > " + pid + "\nkill -STOP $$\nexec " + real + " \"$@\"");
        Harness stalled = new Harness(limited(root, store, stopped, 400));
        OpResult first = bounded(stalled, 400 + RETURN_SLACK_MILLIS);
        if (first == null) return "the run with a stopped runner did not come back";
        String wrong = timedOut(first, store);
        if (!wrong.isEmpty()) return wrong;
        if (alive(pid)) return "the stopped runner is still there after the run";
        // the same store, the real runner at the control's limit: the timeout left nothing that could be replayed
        Harness honest = new Harness(ordinary(root, store, real));
        OpResult second = honest.runVectors();
        if (second.cached()) return "the run after the timeout was a replay";
        wrong = storedFail(second, store);
        if (!wrong.isEmpty()) return "after the timeout: " + wrong;
        // and now the stalled configuration replays the runner's verdict without starting its runner
        Files.delete(pid);
        OpResult third = stalled.runVectors();
        if (!third.equals(second.asCached())) return "the stalled harness does not replay the verdict: " + third;
        if (Files.exists(pid)) return "a replay started the runner";
        return "ok ERROR '" + first.note() + "', unstored, runner gone; then FAIL with " + second.mismatchCount() + " mismatch(es), stored; then replayed";
      }),
      new Check("real-boundary-limits", root -> {
        // limits around the real runner's own time: whichever side of the limit a run falls, it is one of the two forms
        int verdicts = 0;
        int timeouts = 0;
        for (long limit : new long[] {1, 5, 10, 15, 20, 30, 40, 60, 80, 120, 200, 400}) {
          Path sub = root(root.getFileName() + "/" + limit);
          Path store = sub.resolve("results");
          Harness harness = new Harness(limited(sub, store, real, limit));
          OpResult r = bounded(harness, limit + RETURN_SLACK_MILLIS);
          if (r == null) return "limit " + limit + " ms: the run did not come back";
          if (r.status() == OpResult.Status.FAIL) {
            String wrong = storedFail(r, store);
            if (!wrong.isEmpty()) return "limit " + limit + " ms: " + wrong;
            if (!harness.runVectors().equals(r.asCached())) return "limit " + limit + " ms: no replay";
            verdicts++;
          } else {
            String wrong = timedOut(r, store);
            if (!wrong.isEmpty()) return "limit " + limit + " ms: " + wrong;
            timeouts++;
          }
        }
        return "ok 12 limits from 1 to 400 ms: " + verdicts + " stored FAIL with mismatches, " + timeouts + " unstored timeout ERROR";
      }),
      new Check("real-killed-mid-answer", root -> {
        Path store = root.resolve("results");
        Path cut = script(root, "cut", real + " \"$@\" | head -c 30\nkill -9 $$");
        OpResult r = new Harness(ordinary(root, store, cut)).runVectors();
        return verdict(unstoredError(r, store), "ERROR, unstored: " + r.note());
      }),
      new Check("real-answer-without-closing-record", root -> {
        Path store = root.resolve("results");
        Path cut = script(root, "cut", real + " \"$@\" | grep -v '^vectors: '\nexit 1");
        OpResult r = new Harness(ordinary(root, store, cut)).runVectors();
        return verdict(unstoredError(r, store), "ERROR, unstored: " + r.note());
      }),
      new Check("real-answer-with-another-status", root -> {
        Path store = root.resolve("results");
        Path cut = script(root, "cut", real + " \"$@\"\nexit 0");
        OpResult r = new Harness(ordinary(root, store, cut)).runVectors();
        return verdict(unstoredError(r, store), "ERROR, unstored: " + r.note());
      }),
      new Check("runner-absent", root -> {
        Path store = root.resolve("results");
        OpResult r = new Harness(ordinary(root, store, root.resolve("no-such-runner"))).runVectors();
        return verdict(unstoredError(r, store), "ERROR, unstored: " + r.note());
      }),
      new Check("real-timeout-note-at-the-boundary", root -> boundary(root, false)),
      new Check("runner-half-written", root -> {
        // a build beside the run: the runner's file holds only its first 4096 bytes
        Path store = root.resolve("results");
        Path cut = root.resolve("cut");
        try (var in = Files.newInputStream(real)) {
          Files.write(cut, in.readNBytes(4096));
        }
        Files.setPosixFilePermissions(cut, PosixFilePermissions.fromString("rwx------"));
        OpResult r = bounded(new Harness(ordinary(root, store, cut)), 60_000);
        if (r == null) return "the run did not come back";
        return verdict(unstoredError(r, store), "ERROR, unstored: " + r.note());
      }),
      new Check("runner-open-for-writing", root -> {
        // a build beside the run: the runner's file is open for writing when the harness starts it (ETXTBSY)
        Path store = root.resolve("results");
        Path busy = script(root, "busy", "echo 'vector 1 x: wrong'\necho 'vectors: 1 read, 1 failed'\nexit 1");
        OpResult r;
        try (var held = java.nio.channels.FileChannel.open(busy, java.nio.file.StandardOpenOption.WRITE)) {
          r = bounded(new Harness(ordinary(root, store, busy)), 60_000);
        }
        if (r == null) return "the run did not come back";
        String wrong = unstoredError(r, store);
        if (!wrong.isEmpty()) return wrong;
        // the same harness once the writer is gone: the runner's verdict, stored
        OpResult after = new Harness(ordinary(root, store, busy)).runVectors();
        wrong = storedFail(after, store);
        if (!wrong.isEmpty()) return "after the writer closed: " + wrong;
        return "ok ERROR, unstored: " + r.note() + "; then FAIL, stored";
      }),
      // B. the timeout arm, planted runners of one process
      new Check("timeout-sleeping", root -> plantedTimeout(root, "exec sleep 60")),
      new Check("timeout-after-a-whole-failing-answer", root ->
          plantedTimeout(root, "echo 'vector 1 x: wrong'\necho 'vectors: 1 read, 1 failed'\nexec sleep 60")),
      new Check("timeout-after-a-whole-passing-answer", root ->
          plantedTimeout(root, "echo 'vectors: 1 read, 0 failed'\nexec sleep 60")),
      new Check("timeout-stopped-inside-its-answer", root ->
          plantedTimeout(root, "echo 'vector 1 x: wrong'\nprintf 'vectors: 1 re'\nkill -STOP $$")),
      new Check("timeout-busy-and-deaf", root ->
          plantedTimeout(root, "trap '' TERM INT HUP QUIT\nwhile :; do :; done")),
      new Check("timeout-after-a-megabyte", root ->
          plantedTimeout(root, "head -c 1048576 /dev/zero | tr '\\0' 'x'\necho\nexec sleep 60")),
      // B'. the timeout arm, a runner that is two processes: the one the harness started, and one it started
      new Check("timeout-runner-with-a-child", root -> {
        Path pid = root.resolve("pid");
        String wrong;
        try {
          wrong = plantedTimeout(root, "sleep 60 &\necho $! >> " + pid + "\nwait");
        } finally {
          stopAll(pid);
        }
        return wrong;
      }),
      new Check("timeout-runner-with-an-orphan", root -> {
        // the child is started by a subshell that ends at once: it is no longer the runner's descendant when the limit expires
        Path pid = root.resolve("pid");
        String wrong;
        try {
          wrong = plantedTimeout(root, "(sleep 60 & echo $! >> " + pid + ")\nexec sleep 60");
        } finally {
          stopAll(pid);
        }
        return wrong;
      }),
      // C. the boundary and a shared store, planted
      new Check("planted-boundary-limits", root -> {
        int verdicts = 0;
        int timeouts = 0;
        for (long limit : new long[] {200, 240, 270, 285, 295, 300, 305, 315, 330, 360, 400, 50_000}) {
          Path sub = root(root.getFileName() + "/" + limit);
          Path store = sub.resolve("results");
          Path runner = script(sub, "runner",
              "read -t 0.3 -u 3 3<>\"$0.fifo\"\necho 'vector 1 x: wrong'\necho 'vectors: 1 read, 1 failed'\nexit 1");
          new ProcessBuilder("mkfifo", runner + ".fifo").inheritIO().start().waitFor();
          Harness harness = new Harness(limited(sub, store, runner, limit));
          OpResult r = bounded(harness, limit + RETURN_SLACK_MILLIS);
          if (r == null) return "limit " + limit + " ms: the run did not come back";
          if (r.status() == OpResult.Status.FAIL) {
            String wrong = storedFail(r, store);
            if (!wrong.isEmpty()) return "limit " + limit + " ms: " + wrong;
            verdicts++;
          } else {
            String wrong = timedOut(r, store);
            if (!wrong.isEmpty()) return "limit " + limit + " ms: " + wrong;
            timeouts++;
          }
        }
        if (verdicts == 0 || timeouts == 0) return "the limits did not straddle the runner: " + verdicts + " verdicts, " + timeouts + " timeouts";
        return "ok 12 limits around a 300 ms runner (200 ms to the control's 50,000 ms): " + verdicts + " stored FAIL with its mismatch, " + timeouts + " unstored timeout ERROR";
      }),
      new Check("timeout-beside-a-verdict-one-store", root -> {
        Path store = root.resolve("results");
        Path pid = root.resolve("pid");
        Harness stalled = new Harness(limited(root, store, script(root, "hang", "echo $$ > " + pid + "\nexec sleep 60"), 1_500));
        Harness honest = new Harness(ordinary(root, store, real));
        var slow = CompletableFuture.supplyAsync(stalled::runVectors);   // misses the store, starts its runner
        awaitFile(pid, 30_000);
        if (!Files.exists(pid)) return "the stalled harness did not start its runner";
        OpResult verdict = honest.runVectors();                           // stores while the other waits
        OpResult timeout = slow.get(60, TimeUnit.SECONDS);
        String wrong = storedFail(verdict, store);
        if (!wrong.isEmpty()) return "the verdict: " + wrong;
        if (timeout.status() != OpResult.Status.ERROR || !timeout.note().contains("runner timeout") || timeout.cached()) {
          return "the stalled run: " + timeout.status() + " '" + timeout.note() + "'";
        }
        wrong = storedFail(verdict, store);   // the timeout wrote nothing over or beside it
        if (!wrong.isEmpty()) return "after the timeout returned: " + wrong;
        if (!stalled.runVectors().equals(verdict.asCached())) return "the stalled harness does not replay the verdict";
        return "ok the verdict stored once; the run beside it ERROR '" + timeout.note() + "'; then it replays the verdict";
      }));
}
