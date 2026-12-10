# M5-t0cost: t0 on a tree whose code changed, every result kept

Architect, 2026-10-11, branch `M5-t0cost` from `main` at `36309747`. The evidence for decision "M5-t0cost". It holds the records read, the code read (with line numbers at `36309747`), and this session's measurements. Every command ran in the foreground, at `nice -n 19`, in this worktree's agent container: two cores (`cpu.max` 200000/100000, cpuset 2-3), `cpu.weight` 21. M5-T6a's second run was on the host the whole time.

## 1. The records

| tree | t0 judged CPU s (share 120) | smoke step CPU s | results read from the memo | source |
|---|---|---|---|---|
| trees where only plans changed | 12 to 21 | 0 to 1 | nothing affected | the operator's brief |
| this branch, first t0 (claim commit `756c50c0`, fresh worktree) | 43.5 | 0.6 | nothing affected | the hook's table: Lake build 12.4, the gate's own shell 25.7 |
| M5-T7d (`git show M5-T7d:docs/runs/M5.md`, "recorded starts") | 111.2, passes | 88.4 | 11,662 of 11,662 | its table |
| M5-deeprow-f1 (its STATUS line) | 107.1, passes | not in the line | 11,509 of 11,509 | `STATUS.md` |
| M5-mutdeep-f3, retry after the preparation | 180.2 | 165.1 | 11,509 of 11,509 | its note (staged) |
| M5-mutdeep-f3, start at host load 0.99 | 132.0 | 117.7 | 11,509 of 11,509 | its note and table (staged) |
| M5-mutdeep-f3, repeated lower-load retry | 168.5 | 153.1 | 11,509 of 11,509 | its note (staged) |

Every one of these finished every step `ok`. All of t0 but the smoke step is 14 to 25 CPU s on these trees. On M5-mutdeep-f3's tree its first t0 had to compute every smoke result, since its change moves every differential key (section 4). It met its 180 s limit with the smoke step 60.6 s in. Its builder then ran `bin/achates diff --method all --affected --profile smoke` by hand: 3,509.7 s wall, 2,464.3 + 790.4 CPU s, 11,509 computed.

M5-mutdeep-f3's work is staged in its worktree and not committed. I read its note and run record from a copy of that worktree's index (`cp .git/worktrees/M5-mutdeep-f3/index /tmp/...`, then `GIT_INDEX_FILE=<copy> git show :<path>`). Nothing in that worktree was opened or changed. Its staged paths are `STATUS.md`, `docs/notes/m5-mutdeep-f3.md`, `docs/runs/M5.md`, `frontend/conformance/build.gradle.kts`, `frontend/conformance/src/main/java/achates/conformance/Rows.java`, and three files under `frontend/conformance/src/test/`.

## 2. The code: why a kept result costs a worker JVM

- `Diff.runMethod` (`frontend/diff/.../Diff.java`, lines 128 to 218) builds the key from the recipe: method, writes, shape, classpath hash, Lean package, runtime, Lean and JDK identities, profile, seed, timeouts, pins, ranges, lengths and nullability. The comment at lines 175 and 176 explains the next step.
- When the method has an object parameter, or a receiver for an instance shape (lines 184 to 192), it generates the inputs first: `inputs()` (lines 220 to 236) asks `Sides.objectInput` for `count` candidates per object parameter. `count` is `maxCuratedPerTarget + randomPerMethod`: 60 at smoke, 160 at quick, 5,060 at deep (`Profile.java`, lines 23 to 25). It then adds `Hashes.lines(inputs)` to the key. Only after that does it look up (line 193).
- `JvmRunner.objectInput` (lines 221 to 226) uses `worker(classpath, hash, shape)` (lines 208 to 216). That is one worker JVM per classpath hash, so one per unit, started by `new Worker(classpath)` (`Worker.java`, lines 37 to 55: fixed flags, `ProcessBuilder` with the caller's environment, stderr discarded, **stdout is the protocol**). The worker answers `generate` with `ObjectValues.generate`, which calls `ObjectInputs.build`: the `gen(int)` hook, or the no-argument constructor and the fields filled by reflection. Then come the checks: the exact runtime classes, nonnull, and `HeapMonitor.inputViolations` (forest, reachable from a static, reuse of an earlier input). Then it serializes.
- So for a method with an object input, a kept result is read only after its unit's worker has started and generated every candidate again. A method with only scalar and array inputs is looked up from its recipe, with no worker (decision M5-diffmemo, round 2).
- Why the lines are in the key (`docs/reviews/M5-diffmemo.md`): round 1 keyed object methods on the recipe and was rejected on two findings.
  - F1: the candidates depend on the worker's history, through the order of class initialization and through JVM-wide state that an earlier hook set. Its check 1 shows a stale PASS where a fresh run FAILs.
  - F2: they depend on the environment that the worker inherits (`TZ`, `_JAVA_OPTIONS`). Its check 2 shows the same.
  
  The review's narrowing options were a fresh loader, a fresh JVM, and a cleared environment. Each was named as a list of cases that still leaves the machine: `/etc/localtime`, the working directory, `user.home`, `os.version`, the processor count. Round 2 keyed the lines, and N4 (a hit changes the history that a later hook sees) stays as a pre-existing note.
- The hooks are not judged by the pipeline. `gen` is no part of its fixture: for example, `tests/fixtures/expected/manifest/javac/java/ownership/OwnDispatchLeaf.manifest.json` lists six methods, and `gen` is not among them. `docs/fixture-format.md` 9.1 asks the hook to be "deterministic in `seed`" and to share no mutable state with an earlier result. The harness checks that within one worker only.
- `achates affected` (`frontend/affected/.../Affected.java`): line 83 drops every path with `src/test/`. Lines 63 and 64 (`DIFF_TOOL`) select every method when any other path under `frontend/diff/`, `frontend/jvmrun/`, `frontend/verify/`, `frontend/value/` or `frontend/conformance/` changes, or when `DiffCommand.java` or `LeanBuild.java` changes. `Diff.toolHash` (line 61) hashes the whole jars of `Diff`, `Verdict` (in `frontend/conformance`), `ValueCodec`, `JvmRunner`, `HeapMonitor` and `InputGenerator` (`Hashes.code`, lines 43 to 65). So a change in `frontend/conformance/src/main` both selects every method and moves every differential key. M5-mutdeep-f3's `Rows.java` does both.

## 3. This session's measurements

Helper: `/tmp/t0cost/measure.sh <label> <command>` reads the container's `cpu.stat` `usage_usec` before and after a `nice -n 19` foreground command, along with the wall time and `/proc/loadavg`. Every run of the differential below reads results only; none was computed or stored.

| # | command | exit | wall s | container CPU s | host load (1 min) before → after |
|---|---|---|---|---|---|
| 1 | `bin/achates fixtures build --out build/fixtures` (needed by the next line in a fresh worktree; memoized compiles) | 0 | 7.1 | 7.2 | 5.54 → 5.82 |
| 2 | `bin/achates diff --method all --profile smoke` | 0 | 112.8 | 107.5 | 5.76 → 10.22 |
| 3 | the same, `ACHATES_OPTS="-XX:StartFlightRecording=filename=/tmp/t0cost/smoke.jfr,settings=profile"` (JFR in the CLI's JVM only) | 0 | 104.2 | 107.2 | 10.47 → 10.22 |
| 4 | 20 starts of a bare worker (`java <Worker's fixed flags> -cp <jvmrun, value, verify jars> achates.jvmrun.WorkerMain <empty dir> < /dev/null`) | 0 | 3.15 | 1.04 (0.052 each) | 9.26 |
| 5 | the same 20 with `-XX:SharedArchiveFile` of an archive of a bare start's classes | 0 | 1.08 | 0.85 (0.043 each) | 8.76 |
| 6 | line 2 with `JAVA_TOOL_OPTIONS=-XX:StartFlightRecording=...` (JFR in every worker): **not valid** | 1 | 508.5 | 723.4 | 4.48 → 7.50 |

Lines 2 and 3 cover the same work: 14,122 methods in 1,310 units, 676,380 rows, all pass, 14,122 memoized. That is main's whole smoke selection, which a change under `DIFF_TOOL` selects. It is larger than the 11,509 and 11,662 of section 1, which were on older bases.

Line 3's recording:
- **220 `jdk.ProcessStart` events of a worker JVM, and every one has `Diff.inputs → JvmRunner.objectInput → JvmRunner.worker → Worker.<init>` in its stack.** The only other process is one `lake --version`. So 220 of the 1,310 units have a method with an object input, and each of them starts its worker only to regenerate the candidates.
- The CLI's own JVM: `jdk.CPULoad` averages 6.0 % user and 0.7 % system of the host's four CPUs (`/proc/stat`; four processors), over 103 s. That is about 28 CPU s, with 0.65 s of it in GC. So about 80 of the 107 CPU s are in the 220 workers, about 0.36 CPU s each.
- Line 4 puts a worker's start and exit at about 0.05 CPU s. So about 0.31 CPU s of each worker is its work: the `shape` request (the class table read, the unit's classes loaded), 60 `generate` requests per object parameter per method, their checks, and the encoding.
- In the CLI's 590 execution samples: 329 have `GoldenIr` in their stack and 257 `DiffUnits` (overlapping). Both prepare the units from the kept extractions; the top frames are the IR's JSON reader and `IrValidator`. 83 have `Diff.runMethod`, 46 of them in `Diff.inputs` (waiting on the workers), 16 `MemoCache.get` and 6 `classpathHash`.

By class, on main's tree with every result kept:

| class | CPU s of about 107 | what it is |
|---|---|---|
| A. work done to make the key before the lookup | about 80 | 220 worker JVMs that regenerate object candidates: about 11 in their starts, about 69 in their work |
| B. units prepared from kept extractions | about 14 | the CLI reads, parses and validates every document again to know the methods, shapes and packages |
| the rest of the CLI | about 14 | the JVM, JIT and GC; the keys and the lookups; the report |

Line 6 is not a measurement. JFR's startup message ("Started recording 1 …") goes to the JVM's standard output, which is the worker's protocol. 1,528 methods ended as `error` ("error: [0.583s][info][jfr,startup] Started recording 1…"). An error is never stored (`Diff.java`, lines 211 to 216), so the store kept nothing of that run. The JFR recordings of the workers are empty. A second run, with the JVM's log moved to standard error, was not run. So a profile inside a worker is step 1 of M5-t0cost-f1, with this pitfall named.

## 4. What a change of the differential's code costs, in t0 and in the gate

- **Every result kept** (the class of this note): any change under `DIFF_TOOL` outside `src/test` selects every method. t0 then pays line 2's 107 CPU s, plus 14 to 25 for the rest of t0, which is over its share of 120 on main's tree today. M5-T7d (111.2) and M5-deeprow-f1 (107.1) passed on older and smaller selections, at quiet moments. M5-mutdeep-f3 did not pass at a host load of 0.99. The same tree's smoke step varied from 117.7 to 165.1 CPU s, with the probe reading 1.00 each time.
- **Keys moved** (`Diff.toolHash`'s jars; `HeapMonitor.codeHash` and the worker's code for the JVM's own memo): the first t0 computes every smoke result, about 3,250 CPU s, measured by M5-mutdeep-f3's preparation. The builder runs that step by hand, in the foreground, before the first T0. M5-deeprow-f2 and M5-mutdeep-f3 did, and M5-timedcalls-f3's plan names it. The first gate on such a tree computes the quick differential once. On M5-mutdeep-f3's busy gate that step took 1,038.0 s wall and 474.4 CPU s, with the JVM's own memo kept.
- **In the gate** the same regeneration runs at quick (160 candidates per object parameter). M5-T7d's gate shows `diff --profile quick` at 131.4 CPU s with its results kept. On a tree whose CLI changed, the review sets whose key holds `cli` run again; that is M5-T10's class (its reducer).

## 5. The review sets near their cap

- Judged CPU, read at the lowest probe factor of the readings that overlap the set's run (`scripts/gate.sh`, lines 251 to 264 and 415 to 429). The cap is 60 s.
  - **M3-R2**: 56.1 on `main`'s merge gate at `ce3c3b6c` (quiet host, f 1.00; the operator's record). It read 56.9 in M5-F3b-f1's counted gate (`docs/runs/M5.md`, line 9912) and 61.1 in M5-mutdeep-f3's red gate (staged record). Over time: about 27 at M3 (`docs/runs/M3.md`, lines 467 to 621), 37.5 to 39.5 at M4 (`docs/notes/M4-T1c-gate.md` and others), 51.0 at M4-T16d, 48 to 50 at M5-T1b to T1d, and 54 to 58.6 at M5-T2c (the notes listed by `grep 'review fixtures: M3-R2 '`). Its `run.sh` says "about 25 CPU s in the gate". Its check 2 reads every valid document of the repository with two readers and two writers. Its check 3 fuzzes every one of them (`tools/Review.java`, lines 23 to 36), now 1,869 IR goldens and more.
  - **M3-T4a**: 55.2 in M5-F3b-f1's gate and 59.2 in M5-mutdeep-f3's. Its check 1 runs a second emitter over every Lean golden (`run.sh`, lines 9 to 12: "532 at this review"). The fixtures' goldens now hold 9,657 Lean modules.
  - Then, in M5-F3b-f1's gate: M5-F3b 45.3, M2-T3b 43.7, M4-T4b 40.6, M3-D2spike 39.9, M5-T2c 39.6, M1-T6 39.5, M3-T3b 37.4.
- **M5-mutdeep-f3's three cap failures** (M3-T3b 72.2, M3-R2 61.1, M2-T3b 65.8) were judged at factor 1.00. The gate's probe readings went from 1.00 to 3.22 while they ran, with the host load at 9.21 at the limit: the lowest overlapping reading was 1.00. On `main`'s quiet merge gate the same three read 37.7, 56.1 and 48.0.
- Sets whose files name the golden tree (`grep` over `reads`, `run.sh` and `tools/`): M1-S1, M1-T1a, M2-S1, M2-T6a, M3-D2spike, M3-R2, M3-T3c, M3-T4a, M3-T6, M4-F2, M4-T2a, M5-F3b, M5-F3b-f1, M5-F4, M5-T10a, M5-T1d-d3, M5-T2c. Not every one of them walks it whole in the gate: the census is M5-t0cost-f2's.

## 6. Not measured, and why

- **No profile inside a worker** (section 3, line 6). It is the first step of M5-t0cost-f1, which must be measured before any change.
- **No review set was run.** The brief allowed `make t0` and the smoke differential, and the sets' numbers are the gates' records.
- **No gate.** This branch holds plans, decisions and notes only. A gate here cannot change the decision, and M5-T6a's long run has the host. M5-timedcalls and M5-F3b-order are the precedent.
