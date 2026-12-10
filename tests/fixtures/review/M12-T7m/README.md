# Review set M12-T7m — a vector run with and without the runner's verdict; a JVM call with and without the worker's answer

Review of `main...M12-T7m` (`docs/reviews/M12-T7m.md`): `Harness.runVectors`' timeout arm (round 1) and `Worker.request`'s
timeout arm (round 2, below: "Round 2"); the vector run's arm again when the thread that reads the runner's output is behind
(round 3, below: "Round 3").

**The property.** A real Lean runner's failure on a bad vector is a stored `FAIL` with its mismatches, replayed from the
store. A run that ends without the runner's verdict is an `ERROR` whose note says so truly; it is never a pass, never stored,
never replayed, and it comes back when the harness's limit has expired. The command reports such a run as the harness's
failure (`error`), never as a catch (`fail`). The harness's limits are not changed: the planted limits here are test
configurations, as the builder's own test shortens them.

`run.sh [<repo root>]` runs the three tools against the CLI's install; 39 checks, about 25 CPU s, no `achates` command, no
Lake start. It needs `lean/.lake/build/bin/conformance` (the gate's Lake step builds it before the review sets). No file here is a
judged fixture: none carries the fixture marker. The set has no `reads` file: it runs the real runner, which no declaration
names.

| file | what it is |
|---|---|
| `run.sh` | compiles the two tools, runs them in a scratch directory, fails on any failed check |
| `tools/Vec7m.java` | package `achates.conformance`: `Harness.runVectors` on the real runner and on planted runners, 23 checks |
| `tools/Cli7m.java` | package `achates.cli`: `ConformanceCommand.report` and the `--mutation-rows` records, 2 checks |
| `tools/Wrk7m.java` | package `achates.jvmrun`: `Worker.call` on planted worker children (the same class, `child <mode>`) and `JvmRunner.run` on the real worker, 13 checks |
| `tools/probe/p7m/Probe7m.java` | the three methods the real worker runs (`add`, `spin`, `big`); a helper |

Every run has a root of its own (`lean/` by a link, `RealVectorFailureTest`'s vector, a store of its own unless sharing is
the check). The two honest forms are judged by `storedFail` and `timedOut` in `Vec7m`.

## The checks

The real runner (`real-*`, `runner-*`):

- `real-control`: the control's own run: `FAIL`, two mismatches, one store entry that is the result, replayed by the same
  harness and by another on the store.
- `real-two-harnesses-one-store`: two harnesses at once on one store: the same verdict, one entry.
- `real-slow-start-inside-limit`, `real-stopped-start-continued`: a start delayed by 400 ms, and a runner stopped (SIGSTOP) at
  its start and continued: inside the control's limit both are still the stored verdict.
- `real-stopped-start-then-honest-retry`: a runner stopped and never continued, limit 400 ms: the timeout form, the stopped
  process gone; the real runner on the same store then stores its verdict (not a replay), and the stalled configuration replays
  it without starting its runner.
- `real-boundary-limits`: limits from 1 to 400 ms around the runner's own 20 ms: each run is one of the two forms.
- `real-timeout-note-at-the-boundary` (**F2**): 54 runs at limits within 4 ms of the runner's own time. A note that says
  "no closing verdict" names the stop's exit, 137; a runner that ended by itself with its closing record just past the limit
  is said to have done so ("after the limit").
- `real-killed-mid-answer`, `real-answer-without-closing-record`, `real-answer-with-another-status`, `runner-absent`,
  `runner-half-written` (the first 4,096 bytes of the binary), `runner-open-for-writing` (ETXTBSY, then the verdict once the
  writer is gone): an unstored `ERROR` with a note.

Planted runners at a limit of 300 ms (`timeout-*`), each: the timeout form, back within 15 s, and the retry starts the runner
again:

- `timeout-sleeping`; `timeout-after-a-whole-failing-answer` and `timeout-after-a-whole-passing-answer` (the whole answer on
  the output, no exit: neither a stored `FAIL` nor a `PASS`); `timeout-stopped-inside-its-answer`; `timeout-busy-and-deaf`
  (ignores TERM, INT, HUP, QUIT); `timeout-after-a-megabyte`.
- `timeout-runner-with-a-child` (**F1**): the runner started `sleep 60 &` and waits for it.
- `timeout-runner-with-an-orphan` (**F1**): the child was started by a subshell that ended, so it is not the runner's
  descendant when the limit expires.
- `planted-boundary-limits`: a 300 ms runner at limits from 200 ms to the control's 50,000 ms: both forms occur, each whole.
- `timeout-beside-a-verdict-one-store`: a stalled harness and the real runner at once on one store: the verdict is stored
  once, the stalled run is the timeout form, and afterwards it replays the verdict.

The command (`Cli7m`):

- `cli-timeout-is-the-harness's`: exit 1, the row `error`, the note and D13's line on standard error, `mutation-close
  conformance error` with 0 `fail` and 1 `error`.
- `cli-verdict-is-the-code's`: exit 1, the row `fail` with 2 mismatches of 1 vector, `mutation-close conformance fail`.

## Round 2: the JVM runner's call (`Wrk7m`)

**The property.** A call the worker did not answer within its limit is a timeout (D13): `Worker.call` returns empty,
`JvmRunner.run` writes the `timeout` line, the worker is gone and the next call is served by a new one. What the harness's
own stop does to the connection is not the worker's failure and does not change that. Bytes the worker did send that are no
frame are a protocol failure: a `JvmRunException` that names them, never an outcome, never a message of `null`.

Planted worker children (the real handshake, then one way of not answering; limit 300 ms):

- `worker-silent-is-the-timeout`, `worker-late-is-the-timeout`: nothing of a reply on the connection at the limit.
- `worker-inside-its-reply-header-is-the-timeout`, `worker-inside-its-reply-payload-is-the-timeout`,
  `worker-before-its-closing-newline-is-the-timeout` (**F3**): the worker had begun its reply (`1 2`, `1 20\nok`, `1 2\nok`)
  and was alive at the limit; the frame's end is the harness's stop.
- `worker-request-unread-is-the-timeout` (**F3**): the worker had not read the request at the limit; the reset is the
  harness's stop.
- `worker-with-a-child-comes-back`: F1's kind on the arm's unbounded `reader.join()`: a process of the worker's own that
  outlives it holds nothing, the call comes back.
- `worker-no-frame-is-a-protocol-failure`; `worker-no-frame-at-the-limit-is-a-protocol-failure` (by `Worker`'s seam, the
  order of the builder's gate failure with a worker that is still alive): `invalid frame header`.
- `worker-cut-its-own-frame-at-the-limit` (the seam again): a worker that died inside its frame, the limit expiring before
  the reader has said so: the first request is the failure or the timeout, the next one names the cut, neither says `null`.

The real worker (`JvmRunner.run` on `Probe7m`):

- `real-loop-is-the-timeout-line`: ok, `timeout`, ok; two workers.
- `real-stopped-worker-is-the-timeout-line` (**F3**): the worker is stopped (SIGSTOP) when the request is written. Since
  round 4 the driver has another live child all the while (a `sleep`), which the timeout leaves alone.
- `real-stopped-inside-its-reply-is-the-timeout-line` (**F3**): the worker is stopped while a reply of 22 MB is on its way
  (when the harness's reader thread has read a quarter of a megabyte: its `/proc/self/task/<tid>/io`), limit 6,000 ms. A stop
  that came after the whole reply judges nothing and the run is made again, three times at most; three such runs are reported
  `ok no judgement`.

## Round 4: the driver's own processes (a repair of the set, no new check)

The round-4 gate of the builder (a busy host) stopped in this set only: `FAIL
real-stopped-inside-its-reply-is-the-timeout-line: 2 children of the driver`. That line was the check's own guard, not a
judgement of the product: the two real-worker checks took the worker's pid as "the only live child of the driver". A child
that was sent its stop a moment ago is still a live child until it has ended and the JDK has reaped it: `JvmRunner.close`
(`Worker.kill`) signals its worker and does not wait (the closed worker of the runner before is still listed after 30 of 30
closes on an idle lane, for 1.5 ms; for 13 to 23 ms on average and 55 ms at most beside busy loops), and so does the check's
helper shell. The guard held only while every such child was gone before the next runner's warm call came back. Which child
the gate's run counted its line does not say, and 59 runs of the old driver beside sixteen busy loops did not show it again;
any other live child gives the same line (a `sleep` started by the driver: both checks red, every run).

`tools/Wrk7m.java` since then:

- the worker is the one live child of the driver that was not there before the check's runner was made (`startedSince`),
  the runner counting one worker (`notOneWorker`); a failure names each child (pid, state, command);
- every check ends by waiting for each process the driver started during it (`left`, in `main`): one that is still alive
  15 s later is that check's failure. So no check leaves a process to the next, and a worker that outlived its runner's
  close, which the old count would have met by chance, is now met by rule;
- before the call that follows a worker the driver ended by its handle (a stop that came after the whole reply), the driver
  waits until the runner has seen the exit (`seenDead`): `onExit` can complete a moment before the runner's `Process` object
  knows, and the call would be written to the dead worker.

What each check judges of the product is as before. Proved alone on the lane and beside sixteen busy loops
(`docs/reviews/M12-T7m.md`, "Round 4").

## Round 3: the vector run's timeout note when the drain is late

**The property** is round 1's, for the note: a timeout's note says `no closing verdict` only of a runner the stop ended
(exit 137); of a runner that ended by itself with its closing record just past the limit it says that the record came
`after the limit`. On a busy host too: the task is the control's meaning there.

- `real-timeout-note-with-a-late-drain` (**F4**): `real-timeout-note-at-the-boundary`'s 54 runs of the real runner at
  limits within 4 ms of its own time, with the thread that reads the runner's output behind by a quarter of the limit, as
  sixteen busy loops on the lane's four cores make it. `run.sh` makes a twin of `achates.verify.ChildOutput` from the
  product's source with one line added (`drain` sleeps `m12t7m.drain.late` ms before it reads; the check sets it for each
  run) and runs this one check in a JVM of its own with the twin before the install (`-Dvec7m.late=1`). The record is in the
  pipe all the same; `Process.destroyForcibly` closes this side of the pipe, the late drain throws `Stream closed`, and the
  note says `no closing verdict (exit 1 after the forced stop)`. Red when the twin is not on the class path (no drain was
  late) or cannot be made (the `sed` finds no line); `ok no judgement` when no run had a runner end by itself after the
  limit: not on an idle lane (round 4: 24 timeouts of 54 runs, 6 of them after the limit), but usual beside busy loops
  (round 4: the builder's gate and two of two set runs), where the runner's time varies by more than the 9 ms of limits
  tried; there `real-timeout-note-at-the-boundary` met such runners in 4 of 9 runs (11 timeouts, 10 said so truly `after
  the limit`, one was the stop's, 137).
- `real-timeout-note-at-the-boundary` (round 1) is the same judgement without the twin: ok on an idle lane, red on the
  branch in 8 of 9 runs beside the sixteen busy loops.

`Harness`, round 3: the branch at `c894f4ddc` 38 ok, 1 red on an idle lane, 37 ok and 2 red beside the busy loops; the
round-3 repair of `docs/reviews/M12-T7m.md` (the stop through the runner's handle), from a scratch copy: 39 ok on an idle
lane and three times beside the busy loops.

## Twins

`M12T7M_HARNESS=<class directories> run.sh` puts compiled classes before the install (a `Harness`, a `Worker`). `Worker`,
round 2: the branch at `f518bc1c3` 7 ok, 6 red (the F3 checks); the base's `Worker` 11 ok, 2 red (the two seam checks do not
link against the base's three-hook seam); the round-2 repair of `docs/reviews/M12-T7m.md` 13 ok, also beside sixteen busy
loops on the lane's four cores.

`Harness`, round 1. The base's (`main` at `d95cafe33`):
11 ok, 14 red (every timeout is `FAIL`, no mismatch, note `timeout`; the command closes `fail`). The round-1 repair of
`docs/reviews/M12-T7m.md`, compiled from a scratch copy: 25 ok.
