# M5-timedcalls — the timed calls of the tiers: the records, the census, the rule's forms, the keys

Architect, 2026-10-10, branch `M5-timedcalls` from `main` at `bf7b6392`. The decision is "M5-timedcalls" in
`docs/decisions.md`; the tasks are in `plan/M5-tasks.md` ("Follow-ups", M5-timedcalls-f1 to f5); the proposed text for
`PLAN.md`, `CLAUDE.md`, `AGENTS.md` and two prompts is `docs/notes/plan-change-5.md`. Nothing was run but the census script
below and the commit hook's `make t0`.

**What it is about.** Since M5-cpubudget a tier's budget is judged by the container's CPU over the probe's load factor
(PLAN §10.3 item 8). The calls inside a tier still end at fixed wall-clock times, and on the busy shared host (1-minute
load 15 to 75 on four processors, the container's quota two cores) they end work that is making progress. Each such red
costs a session and often a merge-gate retry.

---

## 0. The records

Every red on record whose cause is a timed call that was still making progress. The tier's own wall-clock limit
(t0 at 180 s, the gate at 1,800 s) is item 8's and not in this list; its busy-host case already counts (`CLAUDE.md`,
"Always").

| # | Where | What ended | Its limit | Progress shown | Host load | Kind (section 2) |
|---|---|---|---|---|---|---|
| R1 | M5-T8-f1's gate, `669d013d` (`docs/runs/M5.md`, "M5-T8-f1: main after round-3 approval"; `docs/notes/m5-t8-f1-main-round3.md`) | `ConstantsRunTest.everyWidthDimensionsAndTheExtractionBoundBuildAndRun`: `lake build` of the generated package | 300 s wall (`LeanScratch.build(e, 300)`) | the elaborator's process CPU sampled 26, 43, 53, 61 s; about 0.2 of a core | 24.6 / 23.8 around the end | B |
| R2 | M5-T8-f1, `bash scripts/gate.sh --self-test` (same section) | three checks: "background steps run at the same time", "a queue stops at the first failure…", "a failure is reported when it happens…" | 2.8 s and 10 s wall | not shown (sleeps) | 59.5 to 75.1 | D (outside the tiers) |
| R3 | M5-deeprow-f2's first gate (branch `M5-deeprow-f2`, `d969f42d`; its `docs/runs/M5.md`, "Single gate and handoff") | the same `ConstantsRunTest` case, 306.9 s | 300 s wall | the same test passed in 166.8 s at the retry's lower load | about 11 to 33 | B |
| R4 | M5-deeprow-f2's retry gate (`bd4193da`; its `docs/runs/M5.md`, "authorized gate retry") | quick conformance `jdk_long_rotl`: one call of the compiled JVM; the operation is ERROR and its 12,300 model rows never run; 124 of 125 pass | 2,000 ms wall per call (`BatchProcess`) | not logged | 15.1 to 36.8 | A |
| R5 | M5-deeprow-f2's acceptance runs (same file, the first and second full acceptance) | `JdkClosureCommandTest.limitedBootLayerStillReadsTheImageWithoutReexecution` ("renderer did not finish"); `JvmRunCommandTest.writesNamesTheParametersWhoseArraysComeBackInPost` (a `timeout` line); `HarnessTest` twice (`jdk_arraycopy_j`'s compiled JVM, first row; a JVM timeout on `[1,2]`) | 15 s wall; 2,000 ms per call (twice) | the same tests pass at lower load | 47.9 to 54.4; 51.2 | B; A; A |
| R6 | M5-deeprow-f3's gate (branch `M5-deeprow-f3`, `docs/notes/m5-deeprow-f3.md`, "Single gate result"; `gate-load.log` beside it) | the same `ConstantsRunTest` case | 300 s wall | `lean` at 77 s elapsed with 23 CPU s, at 125 s with 34 CPU s: about 0.3 of a core | 23.6 to 35.9 | B |
| R7 | M5-deeprow-f3's ordinary-suite runs (same note, "Ordinary-test warming and first T0") | `JdkClosureCommandTest` twice; `JvmRunCommandTest` once | 15 s; 2,000 ms | the same tests pass at lower load | about 44; the 70s | B; A |
| R8 | M5-F3a's builder step (`docs/runs/M5.md`, "M5-F3a builder step", "Selected catalog acceptance") | the unpatched `jp:ir:diff:quick` control: `spec.NamesRuntimeRenameClash#javaPair(II)I` row 1, a JVM `timeout` against the model's `ok` | 2,000 ms per call (`Worker`) | a focused rerun passed the method's 320 rows, javac's 160 in 260 JVM ms; the record leaves the cause open | not logged | A |
| R9 | M5-T1d's affected deep (decision "M5-mutdeep", item 1); M5-F3a's resumed catalog run (same section as R8) | RunCatalog's conformance control, exit 124 after 46 of 125 operations; the `jp:ir:diff:smoke` control at its 3,600 s | 1,800 s and 3,600 s from the command's start | operations completing one by one; 10,181 smoke comparisons kept | 10 to 16; not logged | F (MC4) |

All nine are from 2026-10-09 and 2026-10-10. In each, the same work passes at a lower load or on another run, and where the call's CPU was read (R1, R6) it was progressing. Six different limits are involved, in product code (R4, R5, R7, R8), in a
trusted module's tests (R1, R3, R6), in an untrusted module's test (R5, R7), in the gate's self-test (R2) and in the
mutation runner (R9). None was shown to be a hang.

---

## 1. The census

### 1.1 How it was taken

`docs/notes/m5-timedcalls/census.sh` greps the tree; its output at `bf7b6392` is `census.txt` beside it (412 lines).

- **Files.** Every tracked file that a tier compiles, runs or reads as a program:
  - t0: Gradle's `test` of every module (`frontend/*`, `generator`), the CLI's install, `lake build`, the fixture commands
    and the affected smoke differential;
  - the gate: Gradle's `build` with `gateTest`, the CLI's commands (`conformance`, `diff`, `evidence`, `jdk-closure`,
    `mutate --self-test`, …), and every `tests/fixtures/review/*/run.sh` with the tools it runs;
  - deep: `deepTest`, the deep profiles, each set's `--deep`, `scripts/gen-step.sh`, the near-miss suite, and
    `achates mutate`, that is `mutation/RunCatalog.java`;
  - with them `scripts/`, `build-logic/`, the Gradle files, `lean/` (not `.lake/`), `conformance/` and `bin/`.

  Left out, each because no tier runs it: `ops/` (the operator's, on the host), `containers/` (the person's trial),
  `demo/`, `docs/` (code quoted in notes), and the fixtures under test (`tests/fixtures/{java,kotlin,public}`), whose
  programs are the subject, not the harness.
- **Forms.** Every primitive through which code in these languages can end, fail or judge work by elapsed time:
  - Java and Kotlin: the JDK's timed waits are exactly its methods with a timeout parameter (`Process.waitFor`,
    `Thread.join`, `BlockingQueue.poll`, `CountDownLatch` and `Condition` `await`, `Future.get`, `awaitTermination`,
    `orTimeout`, `completeOnTimeout`, `tryAcquire`, `LockSupport.parkNanos`/`parkUntil`, `Object.wait`), schedulers and
    `Timer`; JUnit's `@Timeout` and `assertTimeout*`; and any deadline that code computes itself, which must read a clock
    (`System.nanoTime`, `currentTimeMillis`, `Instant.now`, `Clock`, a CPU-time reading);
  - Bash: the `timeout` command, `read -t`, a duration read from `$SECONDS`, `EPOCHREALTIME` or `date +%s`, and a
    watchdog (a `sleep` that ends with a `kill`);
  - Python: a `timeout=` argument, `signal.alarm`, `time.time`/`monotonic`/`perf_counter`;
  - Lean: `IO.monoMsNow`, `IO.monoNanosNow`, `IO.sleep`; `maxHeartbeats` is listed and is a count, not a time;
  - Gradle: a `timeout` or `Duration` in a build or properties file. There is none: no `Test` task has a timeout, and no
    `junit-platform.properties` exists.
- **Part 2, the closure.** Some sites take their limit as an argument (`LeanScratch.run`, `BatchProcess.run`,
  `Worker.request`, `RunCatalog.run`, review/M1-T6's `Driver.run`, review/M2-T3b's `Emit.run`, review/M3-T2's
  `run_bounded`, the gate self-test's `now_us` comparisons). The script lists every call of each, with its constant,
  and every CLI option that sets a per-call limit.
- **Over-matching on purpose.** The patterns also match a word in a string, a comment, `Outcome.Timeout`, a record field
  or a constructor that ends in an integer. Every line is classified below, as a site of a kind or as one of the classes
  of section 1.3; nothing is dropped by a pattern that is too narrow.

**Why it is complete.** A tier's code can end or judge work by time only through one of the forms: a wait with a limit
is a JDK method with a timeout parameter, a JUnit timeout, the `timeout` command or `read -t`, or a deadline computed
from a clock, which must read one. The files are every program the three tiers start (the tiers' scripts and
`docs/testing.md` §7 list them; the review sets are found by `tests/fixtures/review/*/run.sh`, as the gate finds them).
Part 2 carries each helper to every call. Two things are outside the project's code and named: Lake has no build
timeout, and Gradle's wrapper reads `networkTimeout` (10 s) only when it downloads a distribution, which no tier does.
What keeps the census complete after today is task M5-timedcalls-f5: the script becomes a gate step that fails on a
timed form outside the clock and the exempt kinds (section 4).

### 1.2 The sites, by kind

The kinds are the decision's (item 2): **A**, a call whose timeout is a verdict; **B**, a limit that catches a hang of a
subprocess, a test or a command; **C**, a measured duration that is the check; **D**, a check of order or concurrency that
uses a duration as its evidence; **E**, the tier's own limit; **F**, the mutation runner's command limits.

**A — calls whose timeout is a verdict** (D13 and its relatives; product code, untrusted):

| Site | Limit | Called from, with its constants |
|---|---|---|
| `frontend/conformance/.../BatchProcess.java` 180 (`queue.poll`) and 191 (`waitFor` at the end) | per call; startup + per call for a process's first line | conformance's JVM batches (`Harness` 235; for a `jdk_*` operation interpreted, then compiled with C2 at 244), conformance's model (`Harness` 271), the differential's model (`Sides` 134), `achates run` (`RunCommand` 100; every row, `maxFailures` unbounded). Constants: `--timeout-ms` 2,000 and startup 10,000 ms (`ConformanceCommand` 68 and 166, `DiffCommand` 82 and 227, `EvidenceCommand` 66 through `DiffUnits.config`, `RunCommand` 48 and 51) |
| `frontend/jvmrun/.../Worker.java` 141 (`lines.poll`) | per call 2,000 ms (`JvmRunner.DEFAULT_TIMEOUT_MS`, `jvm-run --timeout`, `Sides` 123 through `Diff.Config`); loading, shape and input generation 60,000 ms (`PREPARE_TIMEOUT_MS`, lines 90, 98, 109) | the differential's JVM side, `jvm-run`, the evidence's differential |
| `frontend/conformance/.../Harness.java` 409 (`waitFor`) | startup + 20 × per call = 50,000 ms | the value vectors through the Lean bridge |
| `frontend/evidence/.../MonitorRun.java` 84 (`thread.join`) | 20,000 ms | each witness of `achates evidence` (a result "did not finish" is never stored: `EvidenceJudge` 330) |
| `frontend/fixture/.../WitnessRunner.java` 54 (`t.join`) | 20,000 ms | each witness of `achates fixtures build` (witness runs are not memoized) |

Tests that call these with their own constants inherit the rule through the product code: `BatchProcessTest` (100 to
5,000 ms; its "hang" script sleeps, so under the rule it ends by the no-progress limit, still a `timeout` line),
`HarnessTest`, `PlantedBugTest`, `JvmRunnerTest`, `ObjectRunnerTest` (5,000 ms), `HeapMonitorTest`, `JvmRunCommandTest`,
`RunCommandTest`; and in the review sets review/M4-T15b's `Probe15b` (10,000 ms and the default) and review/M5-diffmemo's
`Memo.java`.

**B — limits that catch a hang** (the check's own assertion is something else):

| Site | Limit | Owner |
|---|---|---|
| `frontend/emit/src/test/.../LeanScratch.java` 173, through `run`: `build` 600 s by default, `build(e, n)`, `attempt(e, n)`, `serve` 120 s, `serveOnStack(…, n)`, `serveRaw` 60 s, `list` 60 s | `build(e, 300)`: `ArraysRunTest` 83 and 209, `ConstantsRunTest` 221, `ConstructorWritesRunTest` 73, `JdkRunTest` 14, `ObjectPathsRunTest` 80, `ObjectsRunTest` 57; `build(e, 150)`: `ControlFlowRunTest` 151; default 600 s: `GeneratedCodeTest` 181 and 203, `RandomFlowRunTest` 63, `ScaleFlowTest` 90, `ScaleTest` 148 and 166; `attempt(e, 150)`: `ScaleFlowTest` 45 (a measurement that counts the timeouts); `serveOnStack(…, 120)`: `ControlFlowRunTest` 177; direct `run`: `EmitterTest` 561 and 639 (`lake env lean`, 300 s), `RandomFlowRunTest` 87 (`getconf`, 10 s) | builder-trusted (`frontend/emit/**`) |
| `frontend/lift/src/test/.../RefusedCallAnalysisTest.java` 294 and 327 (`@Timeout(10)`), 339 (`child.waitFor(8 s)`) | 10 s; 8 s | builder-trusted |
| `frontend/ir/src/test/.../DepthTest.java` 162 (`assertTimeoutPreemptively`, 10 s) | 10 s | builder-trusted |
| `frontend/conformance/src/test/.../DomainTest.java` 17, 24, 32, 38, 45 (`@Timeout(10)`: the domain parser terminates) | 10 s | builder |
| `frontend/conformance/src/test/.../JdkCompilationTest.java` 61 and 120 (`waitFor(10 s)`) | 10 s | builder |
| `frontend/cli/src/test/.../JdkClosureCommandTest.java` 37 (`waitFor(15 s)`) | 15 s (R5, R7) | builder |
| `frontend/cli/src/test/.../RuntimeImportsTest.java` 32 (`waitFor(5 min)`) | 300 s | builder |
| `generator/src/test/.../FlowGeneratorTest.java` 410, `M3GeneratorTest.java` 426 (`@Timeout(300)`) | 300 s | builder |
| `frontend/adapter/src/main/.../Upstream.java` 30 and 93 (`git` waits; reached by the adapter's `ByPathTest` and `ReadLicensesTest`) | 30 s; 120 s | builder |
| review/M1-T6 `tools/Driver.java` 274, through `run`: 60, 120, 900 s (lines 79, 107, 175, 196 to 217) | | reviewer |
| review/M2-T1a `tools/Spec2.java` 1401 (`t.join(10,000)`) | 10 s | reviewer |
| review/M2-T3b `tools/Emit.java` 627, through `run`: 900, 600, 900, 600 s (lines 226, 250, 500, 523) | | reviewer |
| review/M3-T2 `run.sh` 130 (`run_bounded 300 3000`, the `--deep` plant) | 300 s and 3,000 MB | reviewer |
| review/M5-T2a `run.sh` 480 (`timeout 300 lean`) | 300 s | reviewer |
| review/M5-T2c `run.sh` 266 (`timeout "$2"` around section 11's extraction; the CPU is already compared within one run) | the caller's | reviewer |
| review/M5-cpubudget `run.sh` 129, 202, 326, 348 (`timeout -s KILL 90` or `120` around a `java` run) | 90 s; 120 s | reviewer |
| review/M4-T2a `tools/Checker2a.java` 70 to 73: already a CPU limit (10 s of process CPU) with a wall backstop (180 s from the start) | | reviewer |
| review/M3-T6 `tools/probes/Slow.java` (`--deep`): a witness that never finishes must fail under A's 20 s | | reviewer (a check of kind A) |

**C — a measured duration that is the check:**

| Site | Bound | Owner |
|---|---|---|
| `frontend/structure/src/test/.../OutliningTest.java` 197 to 202 | 3,000 nested `if`s structured in < 20,000 ms | builder-trusted |
| `frontend/structure/src/test/.../ScaleTest.java` 73 to 77, through `timed(form, 30,000)` at 109, 118, 128, 137, 151 | < 30,000 ms each | builder-trusted |
| `frontend/emit/src/test/.../ScaleFlowTest.java` 91 to 97 (`deep`) | < 3,000 ns an iteration over 3,000,000, with the process's start | builder-trusted |
| `generator/src/test/.../FlowGeneratorTest.java` 431 to 442, `M3GeneratorTest.java` 446 to 459 | the slowest call < 500 ms | builder |
| `frontend/conformance/src/test/.../BatchProcessTest.java` 52 to 57 | a batch of 100 ms limits gives up in < 10,000 ms | builder |
| review/M1-T4b `Stress.lean` 105 to 112 (a timed set: `TIMED_REVIEW_SETS`) | each case's budget in ms (5,000 to 10,000) | reviewer |
| review/M3-T2 `run.sh` 105 and 147 (`run_bounded 8 1500`; a timed set) | the model answers within 8 s and 1.5 GB | reviewer |

**D — a check of order or concurrency that uses a duration:**

| Site | Duration | Owner |
|---|---|---|
| `scripts/gate.sh` self-test 1701 (two 1.5 s steps overlap: total < 2.8 s), 1719 (a pool of two over four 1.2 s steps: total ≥ 2.3 s), 1711, 1750, 1761, 1766 (the tier does not wait for a 30 s sleep: < 10 s), 1436 (< 10 s); `scripts/gate-budget-test.sh` 205 (< 20 s) | as listed; outside the tiers, run by sessions as acceptance (R2) | builder |
| `frontend/cli/src/test/.../DiffUnitsModulesTest.java` 27 (`secondStarted.await(2 s)`: the second unit starts while the first waits; serial work deadlocks) | 2 s | builder |

**E — the tier's own limit** (PLAN §10.3 item 8; unchanged): `scripts/GateSupervisor.java` 360 to 412 (180 s, 1,800 s,
deep none; the grace constants K = 5 s and G = 15 s after the limit); `scripts/gate.sh` 157 and 337
(`/usr/bin/timeout --kill-after=5 <the tier's remaining time>` around a step); `scripts/gen-step.sh` 58 (20 s of grace
after a stop that a person asked for, then `KILL`).

**F — the mutation runner's command limits** (decision "M5-mutdeep", MC4; M5-mutdeep-f2): `mutation/RunCatalog.java`
2566, through `run(…, seconds)` at lines 237 (600), 268 (1,800), 591 (900), 796 (1,800), 830 (3,600), 877 (1,800),
923 (300), 929 (60), 980 (120), 1009 (300), 1057 (300), 1139 (3,600), 1177 (1,800), 1355 (600), 1360 (1,800),
1494 (120), 1510 (60), 1637 (30), 1726 (30), 1727 (60), 2392 (900), 2406 (1,800).

### 1.3 The census lines that are not timed calls

- *A clock read that only prints, names a file or measures for a report:* `BatchProcess` 79 and 115, `Harness` 406 and
  416, `Sides` 122 to 124 (the `ms` columns); `RunCatalog` 574, 918, 1368, 2402; `GateSupervisor` 162, 333, 348 (the
  table); `deepverdict/Recorder.java` 34 and its two stand-ins under review/M5-T8-f1 (a file name);
  `lift/JvmVerifier.java` 207 (a canary's name); `LeanScratch` 102 to 106 (`attempt`'s seconds); emit's `ScaleTest` 147
  to 149 and `RandomFlowRunTest` 89 to 93 (printed; the latter reads the children's CPU too); review/M2-T1a `run.sh`
  113, M2-T1c `Drive.java`, M2-T2a `Structure.java`, M2-T3b `Emit.java` 267 to 587, M3-R2 `Review.java` 434, M3-T6
  `run.sh` 199, M4-F4 `Plant4.java`, M5-F3a `Plant5.java`, M5-T7b `peer-stdin.sh`, M3-T12 `run.sh` 97 (a log's name).
- *The word only:* `Outcome.Timeout`, `ValueCodec`, `Verdict`, `MutationRows`, the `D13` messages of `ConformanceCommand`
  and `Report`, `gen-step.sh` 19, test fixtures of the outcome format, `ExtractionMemoTest` 458 (a file's time stamp),
  RunCatalog's verdict constructors and its self-test's literal summaries (lines 289, 1333, 1658, 1941 to 2093).
- *A thread join after the process is ended:* `BatchProcess` 197 to 199 and `RunCatalog` 2569 stop waiting for a
  daemon reader; they end no work.
- *A period, not a limit:* `gate.sh` 305 (`read -t 0.2`, the queue's poll) and `PROBE_PERIOD_S`; review/M5-cpubudget's
  `pause`/`pause_s` (a `timeout` used as a sleep) and `probes.sh` 64, `Burn.java` (load generators of its probes);
  `gate.sh` 1767 (waits for a killed process to go).
- *Tests that pass limits to stand-ins that read no clock:* `DiffTest`, `ArrayDiffTest` (fake sides);
  `ObjectDiffTest`'s configurations (keys only).
- *Counts, not times:* the structure tests' `Interp.run` fuel, the generator's size limits, `maxHeartbeats`.
- *Outside the tiers:* `scripts/measure-t0.sh`, `scripts/measure-changes.sh` (measurements a person runs);
  review/M3-T4b's `round2/` scripts (round 2's manual runs; its `run.sh` does not call them); the gate's lock checks at
  `gate.sh` 2016 and 2020 (`timeout 5`, `timeout 10`) and the D sites above, all inside `--self-test`.

---

## 2. Why the rule takes the form it does

- **Own CPU against the same limit.** A call that does not terminate either spins, and then its own CPU grows, or blocks,
  and then nothing of it runs. Load from other work does neither: it stretches a call's wall time and leaves its CPU
  alone. The records show it: R1's elaborator had used 61 CPU s when its 300 s ended it, R6's `lean` ran at about 0.3 of
  a core. A wall-clock limit is a CPU limit plus the time the host gave to others.
- **Never faster than the wall clock.** A JVM runs its compiler threads beside the call; `lake` runs several `lean`
  processes at once. Their CPU can exceed the wall time on a quiet host, and a limit on CPU alone would end such a call
  sooner than today's limit does. Capped at the wall, the judged time is never more than today's, so no call that
  finishes today is ended, and every result stored under today's rule is one the rule would store.
- **On a quiet host, today's verdicts.** A call that keeps at least one core busy has CPU at least its wall time, so its
  judged time is its wall time, exactly as today. Every call that judges Achates's own work is of that kind: a model, a
  JVM call, `lake` and `lean`, the structurer, the generator. What a quiet host judges differently is only a call that
  waits (on input and output, or on a child that sleeps): it is judged by the CPU it used, and its waits end it through
  the no-progress limit instead. Those are hang catchers around `cp`, `git` or a sleeping test process, which detect
  hangs, not slowness, and still catch one.
- **No progress for the limit's own length.** A blocked or stopped call uses no CPU, so the CPU limit never ends it. A
  total wall-clock backstop of k times the limit would end it, but it would also end a call that the host gives less than
  1/k of a core, and the record has calls at 0.2 to 0.3 of a core at load 24 to 36, with loads to 75 seen. A limit that
  counts from the call's last CPU progress ends a blocked call after its limit, whatever the load, and never a call that
  runs. This is MC4's form (decision "M5-mutdeep"), with progress read from the CPU, not from lines.
- **No load factor for a call.** The factor is a tier's reading, and calls also run outside tiers (C1's runs,
  `achates mutate`, by hand), where a call must get the same verdict. The CPU inflation that the factor removes was at
  most 1.12 in the gates on record (decision "M5-cpubudget", item 4); it can only make the rule stricter on a busy host,
  never looser.
- **Two kinds keep another closed form.** A check of order or concurrency (D) is about the order of events, so it reads
  the order or the threads' states. The mutation runner's long commands (F) bound a suite whose work grows with the
  catalog, so their limit counts from their last progress line (MC4); their total CPU is the suite's work, not a hang.

---

## 3. The keys

**What the keys hold of the timeouts today** (`docs/testing.md`, "Memoized (D8)"; the code):

| Result | Key | A timeout number in it | Code that the rule changes, in its code hash |
|---|---|---|---|
| a differential comparison | `diff-result/5` (`Diff.java` 158 to 177) | `timeout-ms`, `startup-ms` | `tool` = the code locations of `Diff`, `Verdict` (the conformance jar, with `BatchProcess`), the codec, `JvmRunner` (the jvmrun jar, with `Worker`), `HeapMonitor`, `InputGenerator`; and `heap-monitor` |
| a JVM's outcomes (`jvm-run`, the differential's JVM side) | `JvmRunner` 141 to 152 | `timeout-ms` | `worker-code` = `HeapMonitor.codeHash()` (the jvmrun jar, the codec, the verify jar) |
| a conformance comparison, its ground truth, the vectors | `conformance-result/1`, `ground-truth/1`, `value-vectors/1` (`Harness` 190, 214, 395) | none | `harness` = the conformance jar (with `BatchProcess`), the codec, ASM |
| an evidence witness | `evidence-witness/2` (`EvidenceJudge` 308) | none | `tool` = the evidence jar (with `MonitorRun`), ASM, the jvmrun jar |
| a fixture compile | `achates-compile/1` (`CompileCache` 29) | none | none (the compiler, its flags and the source) |

**No stored result holds a timeout.** Conformance (`Harness` 199, 257), the differential (`Diff`, "a result that has a
timeout or a crash in it … is not stored"), `jvm-run` (`JvmRunner` 166 to 180) and evidence (`EvidenceJudge` 330: "did
not finish" is not stored) never store one; witness runs are not memoized. So a stored result is one in which every call
finished within its wall-clock limit. Under the rule each of those calls finishes too (its judged time is at most its
wall time, and it could not have stalled for the whole limit), and gives the same lines. Every result stored today is
the one the rule computes.

**So nothing about the keys has to change for the rule's sake.** The fields stay, with their names and numbers
(`timeout-ms` 2,000, `startup-ms` 10,000); no key version moves (`diff-result/5`, `conformance-result/1`,
`ground-truth/1`, `value-vectors/1`, `evidence-witness/2`).

**They move once all the same,** because each key hashes the whole jar of the code that waits: `BatchProcess` is in the
conformance jar, `Worker` in the jvmrun jar, `MonitorRun` in the evidence jar. Task M5-timedcalls-f3 changes all three,
and the clock joins each of those code hashes, so that a later change of the clock is a miss (a looser clock could turn a
would-be timeout into a stored pass). What is computed again, once, and what it costs on record:

| Results | Cost on record | Where it is paid |
|---|---|---|
| quick conformance, both sides, both JVM modes | 217.7 CPU s, 346.5 s wall (M5-deeprow-f2's retry, after its `BatchProcess` change) | f3's gate |
| quick differential, comparisons | about 621 CPU s, 295.3 s wall (the gate portion of M5-T2b's affected deep, after a runtime change: `docs/notes/m5-t2b-runs.md`, "Continuation after round-1 approval") | f3's gate |
| quick differential, the JVM's outcomes | not on record (no change of the jvmrun jar since they were kept); f3's gate measures it | f3's gate |
| evidence, every witness | 110.4 CPU s with the witnesses read (the same run); with them run, not on record; f3's gate measures it | f3's gate |
| smoke differential, every method (t0's affected step selects all when the differential's code changes) | about 2,700 CPU s on a cold worktree (M5-deeprow-f2's foreground preparation: 4,838.6 s wall, 1,986.7 user + 745.0 system, 750 packages built); 267.8 s wall with the packages built (M5-T3's final-source smoke refresh, `docs/runs/M5.md`) | in the foreground before f3's first T0, as M5-deeprow-f2 did; every later T0 reads the shared store |
| deep conformance | 2,316.5 to 3,391.7 CPU s at four workers | C1's step 2, which computes it anyway after M5-deeprow-f2 and M5-mutdeep-f3 (both move the conformance keys) |
| deep differential | about 10,330 CPU s for 11,509 methods (decision "M5-mutdeep", item 1) | C1's step 2; the comparisons move with M5-deeprow-f2 anyway; the JVM's outcomes move only with f3 |
| the mutation verdicts | every entry (the verdict key holds the code roots) | as for any `frontend/` change: f3 merges before M5-T6a's run starts, or after M5-T6b |

Not moved: package builds and their keys (no generated package and no runtime changes), fixture compiles, golden files,
every review set that does not read the changed jars. f1, f2, f4 and f5 move no result key: they change tests, review
sets, scripts and a module that no key reads until f3.

**Why f3 goes before C1's step 2.** After it, C1's deep would compute the deep conformance and differential a second time
under the moved keys (about 13,000 CPU s), and step 3's kill rates would be measured under a rule about to change. Before
it, C1's step 2 pays the move once, together with M5-deeprow-f2's and M5-mutdeep-f3's.

---

## 4. Precedents in the tree

- `scripts/GateSupervisor.java` reads each step's process CPU from `/proc` and adopts descendants through a child
  subreaper (M5-cpubudget): the tree's CPU is read today.
- review/M4-T2a's `Checker2a.java` (lines 29 to 80) already judges a call by its process CPU (10 s), with a wall
  backstop (180 s from its start).
- `RandomFlowRunTest` (emit) reads the CPU of the children it waited for (`/proc/self/stat`'s `cutime` and `cstime`).
- MC4 of decision "M5-mutdeep": a limit counts from the command's last progress.

`/proc/<pid>/stat`, `/proc/<pid>/task/<tid>/stat`, `/proc/<pid>/schedstat` and `/proc/thread-self` are readable in the
agent container (checked in this session: `/proc/self/schedstat` reads `455939 162430 2`); the host has four processors
(`/sys/devices/system/cpu/online` is `0-3`), the container's `cpu.max` is `200000 100000`, and the 1-minute load read
21.5 when this was written.
