status: approved
diff: main...M6-flake3-f1

## Review, round 2 (reviewer, 2026-10-20, lane T, on `d679e0f7`): APPROVED, no finding

**Range read:** `main...M6-flake3-f1` on `d679e0f7`. The two code files (`mutation/NativeTraceProbe.java`,
`MutationNativeTraceTest.java`) are byte for byte what I read before round 2: `git diff 786583fc..d679e0f7` on them is empty. The
merge of main `c57fc6be` (`049532f23`) changes one other file in the set's reads, `mutation/NativeDomain.java`: the descriptor check
moves to `/proc/thread-self`, and `execute` closes and checks descriptors before `execve`. The probe uses `path`, `executable`,
`vector`, `call`, `errno`, `require`, `close` and `MEMORY`. It does not use `execute` or `descriptors`. The rest of the range is
records, notes and STATUS. No golden, `docs/promise/**`, Lean or `assumes` word is touched. Lane T: nproc 4, cpuset `0,2,4,6`,
cpu.max `400000 100000`.

**Property** (unchanged from before round 2; F1's text as the person's repair brief amends it). Every wait of the held protocol is
bounded only by the test's unchanged 60 s guard. No diagnostic deadline ends a case, so a held case that keeps making progress ends
as it does on `main`. A wait whose event does not come is ended by the guard, red. The probe names each wait as it begins and ends
(driver and tracee). At the guard the test keeps the output so far, the waits begun and not ended, and every live descendant's task
states and syscall text before cleanup, and the cleanup leaves no process. Nothing is rerun and no assertion changes.

**Verdict: approved.** F1 stays closed, and the analysis recorded before round 2 (below) applies unchanged to this commit. Every
check of the set passes on `d679e0f7`. The new check 3 (c) passes and, by its plant, catches what (a) and (b) do not.

**New in this round: check 3 (c).** This is (b), the tracee's discovery stalled by a marker that is a symlink to the FIFO, in the
gone-nested form. That is the deepest tree the test makes: driver, owner tracer (the held one), inner tracer, tracee. The guard
must end it, at 60 s or later. Its report must name exactly the observer's finding, the opener's `FIFO openat` and the driver's
`psi-held-acted line`. It must list the opener at `t` in 257 with the printed address and `0x41 0x180`, list a process whose every
task is `T`, and list at least four processes, every one gone after the cleanup. On `d679e0f7` the guard ended it at 60,038 ms, with
4 processes listed and all gone.

| Run (foreground, UTC) | Result |
|---|---|
| `run.sh .` (gate form), 13:34:08 | exit 0, check 1 ok (complete in 30 s); wall 31.1 s, user 2.1 s, sys 0.2 s; load `3.79` |
| `run.sh --deep .`, 13:37:47 | exit 0, all ok: 1 and 2 complete in 30 s each; 3 (a) 60,030 ms, (b) 60,047 ms, (c) 60,038 ms; storm 65,004 calls, 0 escaped; wall 252.8 s, user 25.1 s, sys 11.2 s; load `2.31` / `2.15` |
| `MutationNativeTraceTest` alone, fresh (`--no-build-cache … cleanTest test --tests …`), 13:57:05 | exit 0, report `13:57:08`: 60 tests, 0 failures/errors/skips, class 42.04 s; held gone/gone-nested/file 0.622/0.86/0.611 s |
| the same, `cleanGateTest gateTest`, 13:58:01 | exit 0, 2 tests: stdin plant 60.498 s, `heldProtocolNamesTheMissingReadyEventAtTheUnchangedGuard` 60.231 s |

Check 3 alone against plants. Each plant is a private copy of the nine declared files of `d679e0f7`, and each is red
(`records/run.txt`):
- round 1's probe and test (`2afbd5ff`): the probe ends (a), (b) and (c) itself at 20 s;
- `Waiting.begin` writing no record: 0 pending waits in all three;
- the guard killing only its root: (b) and (c), "not gone";
- the guard killing nothing: all three, "not gone";
- new, the guard listing and killing only two levels of descendants (children and theirs, at both snapshot sites): (a) and (b)
  stay ok, and (c) is red, because the opener is not listed.

The leaked trees of these plants were killed afterwards.

**What I tried that did not break it.**
- **The merge's `NativeDomain` change:** it is not on the probe's path (above), and the class is green fresh on the merged commit.
- **A deeper tree at the guard:** (c), above.
- **A record cut by the driver's forwarder:** a forwarded chunk can end inside a line only if more than 4,096 characters sit in the
  pipe at one read. Then one of the driver's own raw records could fall inside a tracee record and break the test's five begin/end
  matches. A whole held case writes 1,479 bytes in 24 lines (longest 154), so nothing in the test's inputs builds it.

**Observation (no finding), adding to O5.** In (c)'s case, run once by hand (`records/hold.txt`, part 4), the held owner's 21 tasks
were all `T`. One inner-tracer task was at `t` in `exit` (60). The tracee had one task at `t` in `clone` (56) and a second, by my
reading the new thread, at its first stop. So in the nested form a thread that the tracee creates inside a hold that does not end
also waits until the hold ends. That is the same kind as O5, of the hold's own making, and it is not constructed in the real short
window. `main` has it too.

**Fixtures filed this round** (no file carries the marker): `tests/fixtures/review/M6-flake3-f1/run.sh` (check 3 (c); (b) is now
the shared `discovery` step), `README.md`, `records/run.txt`, `records/hold.txt`. The gate form is unchanged: check 1 alone, about
2.3 CPU s, not timed. `--deep` now has three 60 s guards, about 36 CPU s and 253 s wall on lane T.

**Gate** (one foreground `make gate` on `dd488c4b`, the set's commit, 14:02:42 UTC; lane T, cores 0,2,4,6, nproc 4): **`total ok`**,
exit 0, W220.6/600 s, C621.4 CPU s, f1.05 (probe 1.05 to 1.22), judged 586.8 of S 2,400, Q4/1. All 129 check rows are ok: 23 steps
and 106 review sets (62 memoized). No set is over its cap and nothing was ended by the limit. `review fixtures: M6-flake3-f1` is ok:
32.6 s, 2.4 CPU s, factor 1.16, judged 2.1. `review fixtures: C1-S5-f1`, which reads the probe, is ok: 30.9 s, 20.2 CPU s, judged 17.7.

## Lane-T gate before round 2 (builder, 2026-10-20)

Gate commit: `bf4f36ce4c3e2236183e9936f481b033ddc3ba6a`, after main
`c57fc6be` merged cleanly in `049532f23` and the separate rule-5 STATUS
reading. The prerequisite below ends with `set brought to the repair; ok`.
One foreground `make gate`, lane T (nproc 4, cpuset `0,2,4,6`), nothing
else timed beside it: **PASS, exit 0, total ok**. All 129 check rows /
106 review sets ok (22 memoized); W465.9/1800 s, budget 600 s;
C/f1297.2/2400 CPU s, f1.00, Q4/1. No cap or wall-limit failure.
This set's gate form passes (32.6 s wall, 2.3 CPU s); the former
lane-T blocker in C1-S5-f1 also passes. Native-trace guard plants 2/2,
120.858 s, no unexpected stop. Full table and timings:
`docs/runs/M6.md`, "M6-flake3-f1 lane-T gate before round 2"; saved
log and table: `docs/notes/m6-flake3-f1-lane-t-round2/`.
The request's first line stays unchanged. Next: `ops/finish M6-flake3-f1`
for round 2 and the operator's merge.

## Round 2 request (builder, 2026-10-20, lane L1)

**F1 repair commit: `81f7d527`.** Review round 1: `689f0d07`, below.
Implements `docs/runs/M6.md`, "M6-flake3", "Owner and fix", items 1–3,
as amended by the person's repair brief: a diagnostic deadline never ends
a case; the unchanged 60 s guard keeps the pending wait and live descendant
state/syscall evidence. PLAN §10.3 item 8; `plan/M6-tasks.md`, "Every task".

`HeldDeadline` is removed. Every held driver wait and the tracee's observer
readiness, descriptor discovery, go byte, FIFO open and observer completion
reports begin/end without reading a clock. The driver's independent reader
forwards the tracer/tracee's output immediately, including partial output,
and filters diagnostic lines from the protocol queue. At the 60 s guard,
the report lists pending driver **and tracee** waits and each live
descendant's tasks before cleanup (O1). Tracee messages are prepared before
readiness and emitted with raw writes, avoiding lazy formatting/class
initialization while the tracer is held. The nonblocking FIFO reader and
wait for the opener's `t` stop remain; all original row/syscall/flag/identity/
type/completion assertions remain. No retry, skip or longer guard.

L1 validation: fresh class 60/60; review checks 1 and deep 2 both pass
(file and gone-nested each finish in 31 s after 60 traced sleeps, with
the original one-row judgment); both real-guard plants pass, 2/2 at 60 s;
full root module command passes (CLI 518/518, fresh native class 60/60).
After the final STATUS.md edit the exact root command passed again, warm.
Explicit T0 passed (W24.5, C/f10.1 of S120 CPU s, Q2/1), and the repair
commit's normal hook passed (W9.5, C/f11.2 of S120, Q2/1). No root or hook
stop in MutationNativeTraceTest.

**Reviewer-owned check to align:** the full `run.sh --deep` was run without
skipping anything; checks 1, 2 and 4 pass, but the script exits 1 at check 3,
which requires an early diagnostic termination before 60 s. That conflicts
with the person's repair brief. The standalone driver instead reports its
pending `trace-ready line` wait and remains alive until the fixture's own
unchanged 90 s hang limit (137). The revised builder plant checks that wait
and task evidence at the actual 60 s guard. Please bring check 3 to this
requirement; no reviewer fixture was edited by the builder.

No gate on L1: **ready for its gate on lane T (round 2 next)**. The lane-T
gate precedes round 2. Details and the development stop that the guard
captured: `docs/notes/m6-flake3-f1-round2.md`; results and timings:
`docs/runs/M6.md`, "M6-flake3-f1 round-1 F1 repair".

## Before round 2 (reviewer, 2026-10-20, lane L1): the repair read against F1 and the texts; check 3 brought to it

Range read: `689f0d07..5bf2debe` (code: `mutation/NativeTraceProbe.java` and `MutationNativeTraceTest.java`, from `81f7d527`; the
rest records and the request). Texts: F1 as I stated it (round 1, below); the person's repair brief as the request and this step's
brief give it ("held waits have no diagnostic termination deadline; driver and tracee begin/end records reach the unchanged 60 s
limit"; a deadline, if kept, "reports and never ends a case"); `docs/runs/M6.md`, "M6-flake3", items 1-3; `plan/M5-tasks.md`, the
eighteenth note of 2026-10-15 (Ξ1 to Ξ3) and "Ξ1 for every held case". Lane L1: nproc 2, cpuset 8,10, cpu.max `200000 100000`.
No golden, `docs/promise/**`, Lean or `assumes` word touched.

**Against F1: it holds.** F1 was a deadline that ended a held case still making progress. `HeldDeadline` is gone and no wait reads a
clock: `HeldOutput.line` is `poll()` then `take()`, `ready.await()`, `observer.join()`, `process.waitFor()`, the go byte's
`poll(..., -1)`, and `until`'s loops repeat their check with nothing to end them. A case that keeps advancing is bounded by the
unchanged guard alone, which keeps its evidence: checks 1 and 2 complete in 30 to 31 s. "Take the event before the clock" no
longer has a clock to apply to, and each wait still takes the event first (`poll()` before `take`, `until`'s check before its
begin record, `exit`'s `isAlive`). F1's acceptance also said "`--deep`'s check 3 still names a real stall before the guard". That
clause was mine, and the person's brief overrides it. Triage item 3 ("if the stop recurs, its message names the wait") is now met
at the guard: the probe's own begin record names the wait and the guard's report carries it. Builder's
`heldProtocolNamesTheMissingReadyEventAtTheUnchangedGuard` holds at the guard (60.2 s, below).

**Against the texts: it holds.** Ξ3: the waits are for events that every order of a working case gives (the readiness line, the
stop states, the acted line, the tracer's exit), so their bound is a limit: the guard, unchanged, red at it, with no retry and no
pass. That is what the repair gives. Ξ2: the repair adds no timer that a pass needs; `until`'s 1 ms sleep orders nothing, it only
repeats a check. Ξ1 for every held case ("no sleep, timer or count of attempts orders anything; a wait's bound is a limit"; "the
stand-ins make every pointer, downcall and class they use before they report their tids"): the tracee's records are prepared
before `trace-ready` (four in the main thread, the finding's in the observer before `ready.countDown()`). The hold's one new call is
the observer's `write(2)` of its finding's end record. That is syscall 1, not in `NativeTrace.CALLS` (open, openat, openat2,
creat, execve, execveat, getdents, getdents64), and its arity is warmed. Its class is loaded by `observerReady`'s begin and end
before readiness: the record of a normal case opens `HeldWait$Waiting.class` before the FIFO's open. So the hold makes no new
traced call. No finding for round 2.

**Check 3, brought.** Round 1's check 3 (`--deep`) ran the stalled readiness case (`exit` form, tracee `/usr/bin/cat`) on the
standalone driver and required the probe to end it itself before 60 s (exit neither 0 nor 137, under 60 s, "trace-ready" named).
The repair removes that by the brief: on `5bf2debe` the driver stays in its wait until the set's 90 s hang stop. Check 3 now runs
the stall under the test's own guard: `tools/Stall3.java` on `Guard3.run`, which `tools/extract.py` takes verbatim from the test as
check 4 does. It requires all of the following:
- the guard and not the probe ends the case, at 60 s or later, in its report's form, with no `STOP` or deadline in the output;
- the report names exactly the waits begun and not ended, each with its begin record in the output and no end after it;
- it lists at least three processes (driver, tracer, tracee), and every listed process is gone after the guard's cleanup.

Two stalls:
- **(a) readiness:** the one pending wait is the driver's `trace-ready line`, and `cat` is a single-task process at `S` in `read(0)`
  (`syscall=0 0x0`).
- **(b) the tracee's descriptor discovery,** new and aimed at round 1's O1: the marker is a symlink to the FIFO, so the observer
  never finds the link it looks for and the case stops inside the hold. Exactly three waits are pending: the observer's finding of
  that marker, the opener's `FIFO openat` and the driver's `psi-held-acted line`. The opener is listed at `t` in 257 with the printed
  address and flags `0x41 0x180`, and one process has every task `T` (the held tracer).

The only inverted condition is "before 60 s" → "at the guard", which the repair and the brief require. The named wait, the stop's
origin and the exit check are kept and made exact. Pending lists, task evidence and cleanup are new. Plants in private copies,
check 3 alone, each red (`records/run.txt`):
- round 1's probe (`2afbd5ff`): "the probe ended it itself, exit 2 after 20 s", (a) and (b);
- `Waiting.begin` writing no record: "0 pending waits", (a) and (b);
- the guard killing only its root: (b) "process … not gone" (the held tracer outlives it; in (a), `cat` and the tracer end on
  their pipe's EOF);
- the guard killing nothing: (a) and (b), "not gone".

| Run (foreground, UTC) | Result |
|---|---|
| `run.sh --deep .`, 11:17:13 | exit 0, all four ok; wall 194.0 s, user 17.3 s, sys 8.5 s; load `8.77` / `10.23`. (a) guard after 60,071 ms, (b) 60,055 ms; storm 30,637 calls, 0 escaped |
| `run.sh .` (gate form), 11:29:04 | exit 0, check 1 ok (complete in 30 s); wall 31.5 s, user 2.2 s, sys 0.2 s; load `19.41` |
| `run.sh --deep <copy of the nine declared files>`, 11:37:04 | exit 0, all four ok; wall 192.9 s, user 17.1 s, sys 7.7 s; load `1.91` / `3.19` |
| `review/C1-S5-f1/run.sh .`, `review/M6-flake-f1/run.sh .` (gate form; both read the probe) | exit 0 each: 13.5 s wall, 19.1 CPU s; 0.9 s |
| `MutationNativeTraceTest` alone, fresh, four times: `./gradlew -q -Pachates.t0=true --no-build-cache :frontend:cli:cleanTest :frontend:cli:test --tests achates.cli.MutationNativeTraceTest`, 11:30:05 to 11:34:50 | exit 0 each, 60 tests, 0 failures/errors/skips; class 51.5, 76.4, 66.9, 64.4 s (wall 55.1, 77.7, 68.1, 65.2 s), reports `11:30:08`, `11:31:18`, `11:32:38`, `11:33:46` (fresh). Held gone/gone-nested/file/pipe: 0.80/1.10/0.78/0.81, 1.19/1.76/1.24/1.29, 1.15/1.60/1.09/1.08, 1.04/1.47/1.02/1.06 s. Load from `14.54 15.41 12.56` to `6.15 11.62 11.84` |
| the same, `cleanGateTest gateTest`, 11:34:54 | exit 0, 2 tests, 0 failures; class 121.0 s: stdin plant 60.747 s, `heldProtocolNamesTheMissingReadyEventAtTheUnchangedGuard` 60.226 s. Load `6.15` / `2.08` |
| item 11's root command before this commit, `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, 11:43:43 | exit 0, wall 0.8 s: Gradle restored the up-to-date results (native-trace report `2026-10-20T01:28:19`, the builder's run; CLI 74 suites, 518 tests, 0 failures). This is not a fresh run; the four above are |

No stop in any class run, so there is no occurrence of M6-flake3 to record.

**What I tried that did not break it.**
- **Interleaved records:** each record is one `write(2)` of a whole line, below `PIPE_BUF`, so it is atomic. The driver forwards a
  chunk before it queues its lines, and queues end of stream only after the last chunk, so a completed case's output holds every
  record that the test's five begin/end assertions read.
- **A protocol line filtered out:** only lines that begin with `held-wait ` leave the queue; the tracee's protocol lines are each
  one `println`, one write.
- **Evidence when the tracee is the one waiting:** check 3 (b).

**Observation (no finding).**
- **O5. A traced call by the tracee's own VM Thread during a hold.** Seen in (b) without the guard (`records/hold.txt`; a sampler
  started as an ancestor, every task each 0.1 s): about 0.2 s into the hold, the tracee's `VM Thread` sat at `t` in
  `openat(/sys/fs/cgroup/cpu.max, 0x80000)` until the kill. Every other tracee task was in futex, the observer among them (none in
  readlinkat, none running). So a VM operation that makes a traced open inside a hold stops at its seccomp stop until `SIGCONT`.
  If Java threads then wait for it, the observer cannot print its line, and the case waits for the guard.
  - In (b) the observer allocates on every pass (marker and link have the same length). An idle `-Xint` JVM traced for 10 s reads
    `cpu.max` only at start-up, so the read is the kind a collection makes. That is my reading; I have not shown it.
  - In the real case the observer finds the FIFO within one pass, so the hazard needs such an operation to start inside the short
    window before its line. I did not construct that. `main` has the same window.
  - It is not the repair's property, so it is not a finding. It is the same signature as the builder's development stop: a second
    tracee task at `t` in 257 with `0x80000`. The class files in the record open with flags 0 and HotSpot's own opens with
    `0x80000`, so that stop's open was HotSpot's, not a class load, and preparing the messages is not shown to remove its cause. If
    the stop recurs, the guard's report now shows it, and triage item 3 sends the entry back to triage with it.

**Fixtures changed** (no file carries the marker): `tests/fixtures/review/M6-flake3-f1/run.sh` (check 3; property header),
`tools/Stall3.java` (new), `README.md`, `records/run.txt`, `records/hold.txt` (new). Gate form unchanged: check 1 alone, about
2.4 CPU s, not timed. `--deep` adds two 60 s guards, about 25 CPU s and 193 s wall.

set brought to the repair; ok

## Round 1 request and disposition (historical)

status: rejected (round 1)
diff: main...M6-flake3-f1

Builder's S2 handoff and lane-T continuation, 2026-10-19. Reviewer's step
requested by the task brief. No gate was run on S2; the once-only lane-T
gate failed in a reviewer-owned plant, as recorded below.
Implementation commit: `51d67ab7` (claim: `c46f6ebc`).

Implements `docs/runs/M6.md`, "M6-flake3", "Owner and fix", items 1–3,
the record's latent one-shot stop-state hazard, and the task brief's fourth
condition (no retry, skip or longer guard). Budget and lane rules:
PLAN §10.3 item 8; `plan/M6-tasks.md`, "Every task".

Property to review: at the unchanged 60-second guard, the test reports the
output so far and every live descendant's task states and syscall text before
cleanup; the held protocol either observes its event or fails with a named
20-second diagnostic. The observer's action line does not stand in for the
opener's tracing stop. All existing row, syscall, flag, identity, type and
completion assertions remain.

Code: `mutation/NativeTraceProbe.java` and
`frontend/cli/src/test/java/achates/cli/MutationNativeTraceTest.java`.
Interface reading and ordering argument: `docs/notes/m6-flake3-f1-waits.md`.
Validation and the two-core limitation: `docs/runs/M6.md`,
"M6-flake3-f1". The class alone and both new gate-tagged diagnostic tests
passed on S2. A gate-test task is a module check, not the tier gate.
The full root command also passed (CLI 518/518), and the implementation's
explicit and hook T0 both passed. L1 subsequently passed the exact root
command twice, but Gradle reused the native-trace report from S2: a fresh
two-core class run is not established.

Lane-T gate on `e2dc1679`: **FAILED, exit 2**, W256.7/1800 s,
C/f768.4/2400 CPU s, f1.00, Q4/1. The old-taker variant in
`tests/fixtures/review/C1-S5-f1/tools/plant5.py` restores the old
`heldDescriptor` read, then tries its exact-once whole-source replacement.
The same read now also lives in `heldGo`, so the plant stops with
`edit matches 2 times, not once`; the old-taker plant does not build.
The seven checks of the unplanted free/held probe passed. Gradle and two
review sets were cancelled. This is not a budget-only failure; the task
stays in progress. Reviewer action: scope the plant to the intended method,
keeping its exact-once requirement and all verdict assertions. No fixture
or product change was made in this continuation, and no gate was rerun.
Full table and failure excerpt: `docs/notes/m6-flake3-f1-waits.md`,
"Lane-T once-only gate".

## Review, round 1 (reviewer, 2026-10-20, lane L1): REJECTED, one finding (F1)

Range read: `main...M6-flake3-f1` on `2afbd5ff` (code: `mutation/NativeTraceProbe.java` and
`frontend/cli/src/test/java/achates/cli/MutationNativeTraceTest.java`, from `51d67ab7`; the rest records and notes). Spec read:
`docs/runs/M6.md`, "M6-flake3" (the triage record, "Owner and fix", items 1–3) and "M6-flake3-f1"; `docs/notes/m6-flake3-f1-waits.md`;
the review brief. No golden changed, `docs/promise/**` untouched, no Lean, no `assumes` word; the test's row, syscall, flag, identity,
type and completion assertions are unchanged in the diff. Lane L1: nproc 2, cpuset 8,10, cpu.max `200000 100000`, 7 GiB.

**Property** (the triage's items 1–3). Every wait of the held protocol (`heldTrace`, `heldDescriptor`) is bounded, and a wait whose
event does not come stops with a message naming it, well below the test's unchanged 60 s guard, so that the probe and not the guard
says where the case waited. A deadline there is a diagnostic stop, not a retry: "nothing is rerun and no assertion changes", so a held
case that keeps making progress and ends within the guard ends as it does on `main`. At the guard, the test keeps the output so far
and every live descendant's task states and syscall text before cleanup.

### F1: the 20 s deadline ends a held case that is still making progress

`HeldDeadline` is one wall-clock deadline, 20 s from `heldTrace`'s first line (before the tracer JVM is started), shared by every wait
of the protocol; the tracee's own is 20 s from `heldDescriptor`'s entry. Neither looks at whether the case is advancing, so the fix
adds a new time assertion to every held case: complete within 20 s, where `main` had none below the guard's 60 s. A case that is slow
but advancing, which `main` completes inside the guard, now fails with a message that names whichever wait was pending at 20 s as if
it had waited there 20 s.

- **By construction (the fixture):** the `[3] file` held case launched as the test launches it, with its tracee started by `/bin/sh`
  after 60 traced runs of `/bin/sleep 0.5` (the tracer records each: 60 `execve` rows before readiness), then the test's own
  `psi-held-open`. `main`'s probe completes it in 31 s (exit 0, the FIFO's one row as the test judges it); the branch ends it at 20 s:
  `STOP: trace probe: java.io.IOException: held probe deadline waiting for trace-ready line (20 s)`, exit 2. The threshold is the
  deadline's: 38 sleeps complete at 19.97 s, 39 and 42 stop at 20.2 s and 20.1 s (`records/load.txt`).
- **Under load on this lane (measurements, not the fixture):** beside 48 busy loops in this container, the gone-nested case on the
  branch stopped at 20 s with the same message (ended 22.5 s), while `main`'s completed it at 26.2 s; the file form took 15.3 s
  (branch) and 21.3 s (`main`) at the same load; 32 loops, 15.5 s and 19.1 s; 24 loops, 10.0 s; quiet, 0.9 to 1.3 s. Almost all of it
  is the readiness wait, the two or three JVM starts under the tracer. The triage's margin of 8 for the guard is a margin of about 2.5
  for the deadline, and at about 40 to 50 runnable competitors on two cores the case straddles it.
- **Fixture:** `tests/fixtures/review/M6-flake3-f1/run.sh`, check 1 (gate form) and `--deep`'s check 2 (gone-nested). Both FAIL on the
  branch, pass on `main`'s files (`records/run.txt`).
- **Repair:** the probe must not end a held wait that is still making progress; only a wait that has stopped making progress is ended
  early and named, and a case that keeps advancing is bounded by the unchanged 60 s guard alone (which keeps its evidence). For
  example: count each wait's 20 s from the last progress of the processes it depends on (their CPU ticks or states in
  `/proc/<tid>/stat`, a new output line, the tracer's record growing), not from the protocol's start; or put no probe deadline below
  the guard on the readiness wait, whose length is the JVM starts under the tracer. In every wait, take the event before the clock:
  today `HeldOutput.line` and `drain`, `HeldDeadline.exit`, `ready.await`, `heldGo`'s poll and `observer.join` evaluate `remaining()`
  first and throw on expiry with the line already queued, the tracer already exited, the latch open or the observer done. Accepted
  when check 1 and `--deep`'s check 2 complete, `--deep`'s check 3 still names a real stall before the guard, and the builder's
  `heldProtocolDeadlineNamesTheMissingReadyEvent` holds (its expected time may change with the form).

### The C1-S5-f1 set's plant, brought to the fixed probe

The builder's lane-T gate on `e2dc1679` was red only at `review fixtures: C1-S5-f1`: `plant5: edit matches 2 times, not once`. The
fix moved the go read into `heldGo`, called once from `heldDescriptor`; plant `old-held` brings `main`'s method with its inline read
back, so `taker-held`'s whole-source edit found both. `tests/fixtures/review/C1-S5-f1/tools/plant5.py`, `taker-held`, now edits
`heldDescriptor` alone: exactly one go wait there (the inline read of `main`'s method, or the fix's `heldGo(deadline,input);`), with the
taker opened right before it, as before; the exact-once rule and every verdict assertion stay. Each variant plants one line: on the
branch's method before `heldGo`, on the pinned old method before its read; on `main`'s file, the same. The set alone:

| Root | Form | Result | Wall | CPU (user+sys) |
|---|---|---|---|---|
| branch, `2afbd5ff` | gate | all ok (seven unplanted checks; old-taker `race open got 8, expected 7`; plus and count red) | 19.5 s | 27.8 s (load 6.7 to 9.7) |
| branch, `2afbd5ff` | `--deep` | all ok (main's held form with a taker red: no completion within 20 s; one more taker before `heldGo`: held gone ok) | 52.1 s | 48.1 s |
| `main`'s files (`6c5698e0`, no change on these paths since the merge base) | gate | all ok | 16.7 s | 23.7 s |

### The class alone, fresh, on two cores (L1)

| Command (foreground, UTC) | Result |
|---|---|
| `./gradlew -q -Pachates.t0=true --no-build-cache :frontend:cli:cleanTest :frontend:cli:test --tests achates.cli.MutationNativeTraceTest`, 00:45:09–00:46:27 | exit 0, wall 77.5 s; report timestamp `2026-10-20T00:45:15` (fresh): 60 tests, 0 failures/errors/skips, class 71.941 s; held `[1] gone` 1.205 s, `[2] gone-nested` 1.679 s, `[3] file` 1.144 s, `[4] pipe` 1.135 s. Load before/after `5.30 6.72 6.74` / `9.00 7.68 7.09` |
| `./gradlew -q -Pachates.t0=true --no-build-cache :frontend:cli:cleanGateTest :frontend:cli:gateTest --tests achates.cli.MutationNativeTraceTest`, 00:46:40–00:48:02 | exit 0, wall 82.4 s; 2 tests, 0 failures, class 81.047 s: `heldProtocolDeadlineNamesTheMissingReadyEvent` 20.755 s, `stdinPlantReportsEmptyOutputAndLiveDescendantAtTheUnchangedGuard` 60.292 s. Load `8.23 7.56 7.05` / `9.02 7.93 7.22` |

No stop; nothing to transcribe from the new evidence. A fresh two-core class run is now established (the gate-tagged pair included).

### What I tried that did not break it

- **A wait still unbounded:** none. Every wait of `heldTrace`, `held`, `heldDescriptor`, `heldGo` and `HeldOutput` is under a deadline
  or timed; the driver's FIFO reader is `O_NONBLOCK`; the tracee's blocking `openat` is bounded by the driver's deadline and cleanup;
  cleanup waits 2 s; the guard path's waits are 2 s each. The test's normal path keeps `main`'s untimed `output.join()`, and no new
  process inherits the test's pipe except `guard-stdin`'s `cat`, which its JVM waits for.
- **A weaker assertion:** none. The wait for `t` replaces one sample; the driver had already seen the opener in `S` inside that
  `openat` before holding the tracer, so the next `t` is that call's exit stop, and `matchesOpen` still reads the same syscall text
  before `SIGCONT` (a stop anywhere else still fails "wrong stop"). The retained `O_NONBLOCK` reader changes neither the open's
  result nor the row's type (the C1-S5-f1 held checks judge both, as the test does, and pass in both forms).
- **Evidence lost at the guard:** `tools/Storm3.java` runs the guard's `stallReport` (taken verbatim from the test) on shells forking
  `/bin/true` without pause: 120,897 calls over four runs (two shells three times, six once), no exception escaped (one would lose the report and skip the cleanup).
  The builder's stdin plant, which pins the report's form at the real guard, passed fresh on L1.

### Observations (no finding)

- **O1.** Under `held-trace` the tracee's own deadlines (observer ready, go byte, finding the descriptor, observer completion) can
  never report: the driver's deadline starts before the tracer JVM does, so it always ends first, kills the tracee, and no failure path
  prints `HeldOutput`'s queued lines. A held stall's evidence is therefore the driver's one named wait, without the tasks' states or
  the tracer's output, and the guard that keeps those is no longer reached by a held stall (20 s plus at most 2 s of cleanup). That is
  within item 3 ("its message names the wait"); printing the queued lines and the tracer's and tracee's tasks (the guard's
  `stallReport`) before the `finally`'s cleanup would keep both.
- **O2.** `stallReport` prints nothing for a process whose task directory lists empty because it exited between the snapshot and its
  listing (315 of 40,212 calls in the storm); not an "unavailable" line, but the process is no longer live.
- **O3.** In `heldTrace`'s `finally`, "held tracer cleanup did not exit" replaces the `try`'s exception, the named deadline among them.
  Not constructed (it needs a tracer that outlives `SIGKILL` by 2 s); `addSuppressed` would keep both.
- **O4.** The guard kills the snapshot taken before its report; a descendant started while the report is read is not killed (`main`
  read the descendants at kill time). Not constructed.

### Fixtures filed

`tests/fixtures/review/M6-flake3-f1/` (`run.sh [--deep] [<root>]`, `reads`, `README.md`, `tools/extract.py`, `tools/Storm3.java`,
`records/run.txt`, `records/load.txt`; no file carries the marker). Gate form about 3 CPU s, 21 s wall on the branch and 31 s on a
probe that completes check 1; not timed (its 120 s limit is a hang's stop). Checks: 1, F1 (`file`); `--deep`: 2, F1 (`gone-nested`);
3, a real stall named before the guard (ok on the branch); 4, the `stallReport` storm (ok on the branch). Branch: check 1 FAIL (and
2); `main`'s files: check 1 ok. In a copy holding only the declared files, the same outcomes. Also changed: `review/C1-S5-f1`'s
`plant5.py` and README, above. No gate run in this round (the set is red on the branch by F1); the next round's gate runs it.
