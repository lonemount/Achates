status: approved

# M8-T8b: the stderr of a child is complete in its result (review request)

**Range:** `main...M8-T8b` (builder, 2026-10-25, lane L2). Files: `frontend/conformance/src/main/java/achates/conformance/BatchProcess.java`, `frontend/conformance/src/test/java/achates/conformance/BatchProcessStderrTest.java` (new), `docs/notes/m8-t8b.md` (the design, first commit), `STATUS.md`. Untrusted tooling; no trusted path is touched. The reviewer step is the plan's ("M8-T8b", `plan/M8-tasks.md`): it reads the design and the diff.

**Implements:** `plan/M8-tasks.md`, "M8-T8b", from M8-T8a's classification (`docs/runs/M8.md`, "M8-T8a"; `STATUS.md`, "Failures under triage": a lost-stderr race in `BatchProcess.attempt`, PLAN §9.6 has no row; PLAN D13, every call has a timeout, unchanged). Design: `docs/notes/m8-t8b.md`.

## What to check

1. **The order in `attempt`'s `finally`.** A killed child is signalled (`p.toHandle().destroyForcibly()`, and the descendants), never closed first; `p.waitFor()`; then the writer and reader joins (1 s as before: no byte of the result comes from them); then `drain.join(deadline)`; `p.destroyForcibly()` last, in an inner `finally`. Is there a path on which our end of the child's stderr is closed before the drain has read (the old cause A), or on which a pass is decided by the 1 s join (cause B)? `finished` is unchanged (a child that answered every row gets one limit to exit by itself).
2. **The one deadline** (`DRAIN_DEADLINE_MILLIS = 10_000`, only after the child is gone): text read so far kept, the attempt's `stderr` ends with `STDERR_INCOMPLETE`, and `run` keeps the marker as the last line of the 2,000-character tail when any attempt was incomplete (`theMarkerOfAnEarlierAttemptStaysAtTheEndOfTheTail`). The `Result` record is unchanged (`Harness` and the review sets construct and read it). Is 10 s the right default for the one case it covers, a holder that outlives the child? An orphan is not killed (not listed by `descendants()` of the exited child; neither did the old code).
3. **The forced-order test** (`aDrainThatStartsAfterTheChildWasWaitedForStillGetsItsText`): the drain waits on a semaphore that the attempt releases right after `p.waitFor()`. On the old order it loses the text 20 of 20 and on the new keeps it 20 of 20 (`docs/notes/m8-t8b.md`, "The plant"). Does the seam (`BatchProcess.Seam`, package-private, passed by a thread-local that only `runWith` sets; `Seam.NONE` for the public entries) leave the public behaviour as it was? `OutputConstructionTest`'s census of `BatchProcess#attempt` (signature, first statement, `p.getErrorStream()` in the `drain` thread) is unedited and green.
4. **The tests of the held pipe.** `aHeldPipeEndsAtTheDeadlineWithTheTextKeptAndTheMarker` uses a stream that gives `late` and then blocks (exact, no process timing; its 1.5 s deadline is what it tests). `aRealDescendantHoldingTheStderrPipeLeavesTheTextAndEndsTheRun` leaves a real `sleep`; its two valid results (marker, or the JDK's buffer to end of file) are both asserted, and it kills the sleeper. Is any assertion looser than the property?
5. **Not changed, on purpose:** `attemptJvm` (the `runJvm` path) has the same shape (an immediate `destroyForcibly`, `EvidenceChannel.joinDrains` joins 1 s); its drains are in `frontend/verify` and the review sets under `tests/fixtures/review/` pin its diagnostics tail. Recorded in `STATUS.md`, "Findings". No existing assertion changed; no `join(1000)` lengthened.

## Runs

The root Gradle command (every test): exit 0, 5 m 26 s at host load 15 to 19. `BatchProcessStderrTest` 4, `BatchProcessTest` 15, `OutputConstructionTest` 6, all green. The standalone `bin/achates diff --method all --affected --profile smoke` (the diff memo's tool hash moves with `frontend/conformance`): 19,598 of 19,598 pass, 0 mismatches; then `make t0` ok (48.7 s). The plant: lost 20 of 20 on the old order, kept 20 of 20 on the new. The gate on lane T is the next session's (the "gradle build" row executes every test). Records: `docs/notes/m8-t8b.md`, "Runs"; `docs/runs/M8.md`, "M8-T8b".

## Round 1 (reviewer)

Reviewer, 2026-10-25, lane L2 (cores 9 and 11), on `0f1e7222c`. **Approved, no finding.** No review set is filed: nothing I built fails on the branch, and the forced-order test that keeps the order caught is already in the product suite. Scratch under `build/rv8b/` (not committed).

**Property.** The text a child writes to stderr before it exits is in `Result.stderr` whatever the thread order is. The one exception is a pipe that still has no end of file after `DRAIN_DEADLINE_MILLIS` from the moment the child is gone. Then the text read so far is kept and the result ends with `STDERR_INCOMPLETE`. No test passes by a timer.

**What is waited for before the result is built.** The child's exit comes first: a signal, then `p.waitFor()`. Then the drain's end of file, bounded by the deadline. `Process.destroyForcibly` is called only after that, in the inner `finally`. Nothing between `p.waitFor()` and `drain.join` closes a stream. The writer and the reader carry no byte of the result. The main loop only reaches the `finally` after the reader has reported EOF or the row has timed out, so their 1 s joins drop nothing. Checked against JDK 21.0.12.1 (`javap -c 'java.lang.ProcessImpl$ProcessPipeInputStream'`):
- `processExited` takes the stream's monitor first, then `closeLock`. `close()` takes only `closeLock`. So the last `destroyForcibly` cannot block behind a drain held in `read`, and the reaper's copy of the bytes left in the pipe is what a late drain reads.

**Checks (driver `build/rv8b/tools/achates/conformance/Drive8b.java`, which runs each test method of `BatchProcessStderrTest` reflectively):**

| code | forced order | held pipe | marker in tail | real descendant |
|---|---|---|---|---|
| `main`'s `BatchProcess.java` plus the seam's three hook points only (my plant, not the builder's) | 0/20, `stderr` empty | 0/3 (no marker) | 0/3 | 5/5 |
| branch | 20/20 | 3/3 | 3/3 | 5/5 |
| branch, `p.destroyForcibly()` right after `childWaited` | 0/20 | 2/2 | 2/2 | 3/3 |
| branch, `drain.join(1000); drainComplete = true` (the old bound) | 20/20 | 0/2 | 0/2 | 3/3 |
| branch, the tail fix in `run` off | 20/20 | 2/2 | 0/2 | 3/3 |
| branch, result built without the drain join | 0/20 | 0/2 | 0/2 | 3/3 |
| branch, 12 busy loops in the container (load 10 to 15), 10 runs each | 10/10 | 10/10 | 10/10 | 10/10 |

- So the forced-order test fails on the old code every time, independently of the builder's plant, and passes on the new.
- Every mutant is caught by at least one test.
- T8a's drain-delay table, repeated on the branch's public path (`Seam.NONE`, `bash -c 'echo oops >&2; exit 2'`, rows `a b c`): the text is kept 5/5 at delays of 0, 50, 300, 1,500 and 3,000 ms. On `main` it was lost from 50 ms on.

**Assertions and bounds.** No existing test file is in the diff. `writer.join(1000)` and `reader.join(1000)` are unchanged. `drain.join(1000)` became the deadline after the child is gone: the text is kept and the result is marked, which is T8a's hand-off item 3, not a lengthened drop. The `Result` record is unchanged. `Harness`, `Diff`, `Sides` and `RunCommand` use `stderr` only in report text, so the marker cannot change a verdict. No existing conformance, diff or CLI test leaves an orphan holding stderr: every `sleep` there is `exec`'d and killed at its timeout. The new class adds about 3.4 s of wall time.

**Observations (no finding, for the builder or the architect):**
- **O1, the marker can name the wrong cause.** The deadline also ends the wait of a drain that is only slow, with no holder at all. I held the drain 11 s by the seam on the public path's deadline. The result was three markers (one per attempt), no text, and no descendant, and the batch took 30 s. The text says "a descendant holds the pipe", but nothing held it.
  - The property still holds: nothing is dropped silently, and a test that asserts the text fails and shows the marker.
  - The wording is T8a's (hand-off item 3). The note's "A deadline exists only for a child that has exited while another process holds the stderr pipe" is stronger than the code.
  - A neutral text, for example `[stderr incomplete: no end of file 10 s after the process exited]`, would be exact.
- **O2, the three short deadlines can fail a test.** The seams of the held-pipe, tail and real-descendant tests use deadlines of 1,500, 800 and 1,000 ms. Each test's text assertion needs the drain to have read before that deadline, so a drain starved that long fails the test (never passes it), with the marker visible. This was 10/10 green under load.
  - An order-forced form would remove that: the `Held` stream, or a counting wrapper, opens `childWaited` once `late` has been read.
- **O3, the note's test names have drifted.** In `docs/notes/m8-t8b.md`, "The forced-order test", items 1 to 3 name `theDrainThat...`, `...WithTheMarkerAndTheTextKept` and `...DoesNotLoseTheText`, while the code has `aDrainThat...`, `...WithTheTextKeptAndTheMarker` and `...LeavesTheTextAndEndsTheRun`. Item 2's "not waited longer than a few times over" is not asserted; the class's `@Timeout(60)` is the only bound.
- **O4, `attemptJvm` still has the same shape.** This is recorded by the builder in `STATUS.md`, "Findings". It is outside this task: the hand-off's "if it shares the reading" does not apply, because its drains are `EvidenceChannel`'s.

**Runs.** The root Gradle command (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`) ran first, in the foreground: exit 0, 3 s (the builder's outputs were up to date), load 10.2. `make gate` is lane T's (the task's acceptance; the operator).

**After the gate (reviewer, 2026-10-25, lane L2).** The gate record below is lane T's `make gate` on `6c2009c64`, committed in `a716b591e`: every step `ok`, 144 review sets `ok`, failed only over its budget (wall 966.5 s, budget 600 s), which counts. Nothing under `frontend/` changed between `0f1e7222c` and `a716b591e` (`git diff 0f1e7222c..a716b591e -- frontend/` is empty; the merge brought only `main`'s M8-T4 files), so the code is the one approved above. Root Gradle command first: exit 0, 3 s.

## Gate (builder, 2026-10-25, lane T)

`make gate` on lane T (`nproc` 4, `cpuset.cpus.effective` 0,2,4,6, nothing else timed beside it) on `6c2009c64` (this branch with `main` `74bb07dc7` merged; the review above is of `0f1e7222c`, whose `BatchProcess.java` and `BatchProcessStderrTest.java` the merge did not touch). Result: every step `ok`, 144 review sets `ok`, none over its cap, nothing ended by the limit; `total FAILED, over budget wall=966.5 budget=600 limit=1800.0 C=3529.7 f=1.00 judged=3529.7 Q=4/1 S=2400.0 (wall over the budget)`. It fails only over its budget and counts (CLAUDE.md); it was not rerun. The table and why it is over (the cold worktree's one full rerun of the differentials, the conformance and evidence results) are in `docs/runs/M8.md`, "M8-T8b — the gate". The root Gradle command after the merge: exit 0.
