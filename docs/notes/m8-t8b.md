# M8-T8b — the stderr of a child is complete in its result (design)

Builder, 2026-10-25, lane L2. From M8-T8a's classification (`docs/runs/M8.md`, "M8-T8a"; `STATUS.md`, "Failures under triage"). Scope: `frontend/conformance` only (`BatchProcess.java`, its tests). Written before the change.

## The defect, in one paragraph

`BatchProcess.attempt` calls `p.destroyForcibly()` in its `finally` for every attempt that did not answer every row, also for a child that has already exited. In the JDK, `Process.destroyForcibly` closes the parent's ends of the child's stdin, stdout **and stderr**. The `drain` thread, if it has not read the pipe by then, gets `IOException: Stream closed`, swallows it, and the child's text is dropped (T8a, cause A: a 50 ms delay of the drain is enough). The `drain.join(1000)` is a second way to drop text (cause B: a drain starved for over a second). Both are decided by the order of two threads, and the result is then built from whatever the buffer holds.

## What the result waits for

`attempt` builds its `Attempt` only after one of these, in this order, and nothing is closed before the last:

1. **The child has exited.** If it answered every row (or its stdout reached end of file with rows missing) the wait is `p.waitFor(perCallMillis + startupMillis)` as it is today; the child gets one limit to exit by itself. If it is still alive then (it hung, or it never answered inside the limit: `timedOut`), it is killed.
2. **The kill does not close our streams.** The kill is `p.toHandle().destroyForcibly()` and the same on `p.descendants()`: a signal only. `Process.destroyForcibly` is not called until step 4. A process that is dead, or that was killed, closes its write ends itself; the drain reads what is in the pipe and then sees end of file. (The JDK's own reaper also moves the bytes still in the pipe into a buffer when the child exits, so a drain that starts late still reads them: T8a's table, the row "destroy only if alive, delay 300".)
3. **The drain has reached end of file on stderr** (`drain.join(deadline)` returns with the thread finished). End of file on a pipe comes when the child and every holder of its write end have exited, so no timer decides it. The writer and the reader are not part of this wait: no byte of the result comes from them (the rows come from the queue the main loop has already emptied; the writer only feeds the child), so their joins stay as bounded tidiness joins of 1 s, not lengthened, and their expiry loses nothing.
4. `p.destroyForcibly()` closes our ends, last, only to release the file descriptors.

## The one deadline

A deadline exists only for a child that has exited while another process holds the stderr pipe (a descendant that outlived it: the read never sees end of file). It starts after step 1/2, when the child is known to be gone. Default `DRAIN_DEADLINE_MILLIS = 10_000`. When it expires:

- the text read so far is kept (never dropped), and the attempt's `stderr` ends with the line `[stderr incomplete: a descendant holds the pipe]` (`BatchProcess.STDERR_INCOMPLETE`);
- `run` makes sure the final `stderr` of the `Result` ends with that line when any attempt was incomplete, also after its 2,000-character tail cut (a later attempt's text cannot push it out); the record's shape does not change (`Harness`, the review sets and `FrameBatchTest` construct and read it).

What the deadline does not do: it never decides a pass. A pass that reads a child's text sees it because the order above put it into the buffer before the result was built; a deadline expiry is visible in the text (the marker), so a test that asserts a text and meets the marker fails by saying why; and the expiry needs a drain that has had the whole deadline (10 s) after the child's exit and still has not read to the end, which the old 1 s bound and the destroy race did not need. The bound is not "the join(1000) lengthened": the old join ended a wait on a thread that was only slow, then dropped what it had not read; this wait is on a pipe that is held, and keeps what it has read.

An orphan is not killed: after the child exits, a descendant is reparented, and `ProcessHandle.descendants()` of the exited child no longer lists it (so the old code did not kill it either). The descendants alive at the kill are killed, as today. The test of the held pipe kills its own sleeper.

## Why no test can pass by a timer

- The stand-in's text is read from a buffer filled by the drain, and the result is built after the drain's end of file; a test that asserts `contains("oops")` therefore sees the text whatever the scheduling is, unless the one deadline expires, and then the marker shows.
- The forced-order test below holds the drain until the child has been waited for, so on the old order the text is lost every time, not by chance; on the new it is kept every time.

## The forced-order test (decision "M6-S1-f5"'s form for a required order)

A package-private seam on `BatchProcess` (`Seam`: what runs at the start of the drain, what runs right after the main thread's `p.waitFor()`, a wrapper of the stream the drain reads, the deadline); the public entry points use `Seam.NONE` (identity wrapper). No assertion in an existing test changes.

The seam reaches `attempt` through a thread-local that the package-private `runWith` sets for the call (`attempt` runs on the caller's thread), not through a parameter: `OutputConstructionTest` (`frontend/jvmrun`, the FR3 source census) names `BatchProcess#attempt` by its exact parameter types, requires its first statement to be the JVM dispatch, and allows `getErrorStream` only as `p.getErrorStream()` in the thread variable `drain` (a method reference `Process::getErrorStream` or a changed signature fails it; found by the first `make t0` of this branch). So the drain still calls `p.getErrorStream()` itself and the seam wraps what it returns. The census test is not edited.

1. `theDrainThatStartsAfterTheChildWasWaitedForStillGetsItsText`: `bash -c 'echo oops >&2; exit 2'` (the existing test's stand-in), rows `a b c`; the seam holds the drain on a latch that opens when the main thread has passed `p.waitFor()`. Old order: the destroy (before `p.waitFor()` returns in the old code) has closed stderr, the drain reads a closed stream, the text is lost; the plant in a copy under `build/` shows it (below). New order: kept, three times.
2. `aHeldPipeEndsAtTheDeadlineWithTheMarkerAndTheTextKept`: the wrapper puts a stream in place of the pipe that gives `late\n` and then blocks (a holder of the write end, simulated exactly); the deadline in the seam is short; the result has `late` and ends with the marker; the deadline is not waited longer than a few times over. No process timing is in the test.
3. `aRealDescendantHoldingTheStderrPipeDoesNotLoseTheText`: `bash -c 'sleep 30 >/dev/null & echo $!; echo late >&2; exit 2'` leaves a real `sleep` holding the pipe; the result has `late`, either branch is valid (the drain blocked in read: marker; started late: the JDK's buffer gives end of file), and when the marker is there it is the last line; the test kills the sleeper by the pid in the first row.

## `attemptJvm` (not changed)

The JVM path (`runJvm`) has the same shape: its `finally` destroys the process at once and `EvidenceChannel.joinDrains()` joins 1 s per drain. Its drains are `EvidenceChannel`'s, in `frontend/verify`, outside this task's scope ("the change in `frontend/conformance`, and nothing else"); `FramingBatchTest` (`contains("warning")`) reads that text. Not changed here: the diagnostics tail is pinned by review sets under `tests/fixtures/review/` (M6-P1-f1-p7's `Batch7`, `flake4/Margin7`) that a builder cannot touch. Recorded in `STATUS.md` ("Findings") for the architect: the same cure there needs `EvidenceChannel.joinDrains` to wait for end of file with a deadline and `attemptJvm` to signal rather than `destroyForcibly` first.

## The plant, run once (2026-10-25, lane L2)

A copy of the new `BatchProcess.java` under `build/t8b-plant/` (not committed) with two lines put back to the old order, the seam points kept:

```
sed -i 's/p.toHandle().destroyForcibly();/p.destroyForcibly();/; s/drainComplete = drain.join(Duration.ofMillis(seam.drainDeadlineMillis()));/drain.join(1000); drainComplete = true;/' BatchProcess.java
```

`Drive.java` (package `achates.conformance`) is the body of `aDrainThatStartsAfterTheChildWasWaitedForStillGetsItsText` 20 times: `bash -c 'echo oops >&2; exit 2'`, rows `a b c`, the drain held until the attempt has passed `p.waitFor()`, and it counts a run kept when `stderr` is `oops\noops\noops\n`. Compiled against `frontend/*/build/classes/java/main`, the plant first on the class path:

| code | kept | lost |
|---|---|---|
| plant (old destroy, old 1 s join) | 0 | 20 (`stderr` empty) |
| product (signal, wait for end of file) | 20 | 0 |

So the forced-order test fails on the old order every time and passes on the new every time; no run depends on the load.

## Runs (lane L2, 2026-10-25)

- `./gradlew :frontend:conformance:test` on the first version of the change: exit 0, 2 m 11 s. The first `make t0` after it failed at `gradle test` in `OutputConstructionTest` (the census, see "The forced-order test"); the seam was reworked (thread-local, identity wrapper) and the census left as it is.
- After the rework: `./gradlew -q :frontend:jvmrun:test --tests '*OutputConstructionTest*' :frontend:conformance:test --tests '*BatchProcess*' --tests '*HarnessTest*'`: exit 0 (`BatchProcessStderrTest` 4 tests, `BatchProcessTest` 15, `OutputConstructionTest` 6). The plant above was run on this version. The root Gradle command (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`): exit 0, 5 m 26 s at host load 15 to 19 (the whole suite).
- A change in `frontend/conformance` changes the diff memo's tool hash, so t0's `achates diff --affected --profile smoke` recomputed every method and ended at the 180 s limit twice (CPU 260 and 325 s; host load 19 and 7). The step run once standalone, as memory `gate-tests-pin-api-and-reflection` (trap 3) says: `bin/achates diff --method all --affected --profile smoke`, exit 0, 14 m 13 s at load 7 to 28: 19,598 methods in 1,486 units, 19,598 pass, 0 fail, 971,777 rows, 0 mismatches, 0 timeouts, 0 crashes, 3,474 memoized; log `build/t8b-diff-smoke.log` (526,518 bytes, not committed). Then `make t0`: ok, wall 48.7 s, the diff step 39.5 s (72.2 CPU s), f 1.05.
- `make gate` is not run in this session: it is lane T's, the operator's next session (the task's acceptance names lane T).
