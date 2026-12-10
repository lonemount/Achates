status: approved

Diff range: `main...M6-flake5` (builder base `da7f45ae4`).

Implements: PLAN §10.3 and §11.6 (no rule relaxed); `plan/M5-tasks.md` C8 (one
starter, one table-C row per check), Ξ1 to Ξ3 and M5-mutdeep-f2's eighteenth
note (a JVM's own files, the reverse race); `docs/decisions.md` S5 (the JVM's
perf file, and why the worker's flags are not changed: they are in the
differential's key — the structural checks are not the worker).

The change: `mutation/RunCatalog.java` (`structuralCheckCommand`, `commandRow`):
every structural check JVM starts with `-XX:-UsePerfData`, as the tracer, judge
and native helpers already did; the ordinary table-C match requires the flag.
`frontend/cli/src/test/java/achates/cli/MutationCheckLaunchTest.java` runs a
child for every helper name, reads the real option, and checks each row.
Record and evidence: `docs/notes/m6-flake5.md`, `docs/notes/m6-flake5-data/`.
No trusted path, fixture, golden, promise file, budget or limit changed.

Gate prerequisite after the reviewer triage: one new foreground lane-T gate on
`4a02c3df8` passed, exit 0, `total ok`. All 138 check rows / 115 review sets
were ok (25 memoized rows), including `review/M3-T12` in 36.7 s. The total was
W622.8/600 s (limit 1,800 s), raw C1764.0, f1.00, judged1764.0/2400 CPU s,
Q4/1. The wall exceeded the budget but CPU stayed within its share; nothing
failed, exceeded a set cap, was cancelled, lacked a verdict or reached the
wall limit. This counts under CLAUDE.md and was not rerun. The first line stays
`status: requested`; round 1 may now resume against `main...M6-flake5`.

Ask of the reviewer: whether any trace row, expected-open set or table-C entry
depended on a check JVM opening its own perf file (the new flag removes that
open), and whether the forced-order probe
(`m6-flake5-data/PerfLeaseReproduction.java`) is a sound reproduction.

## Round 1 (reviewer, 2026-10-21, lane T, cores 0,2,4,6, on `7485724dc`): waits for a green lane-T gate; no verdict

The brief's first check fails, so this round stops here. The first line stays `status: requested`. No diff attack was made, no
fixture was filed, and `tests/fixtures/review/M6-flake5/` does not exist.

- **The request is committed:** `7839330b5`, first line `status: requested`.
- **The branch's last lane-T gate after the request is red.** It is the builder's once-only foreground gate on `e8a250ea4`
  (`build/m6-flake5-gate.log`, ended 06:06:44 UTC): exit 2, `total FAILED, wall-clock limit wall=1800.0 limit=1800 C=1475.9
  f=1.00 judged=1475.9 Q=4/1 S=2400.0 tier=gate host-load=10.48`. Its one red row is `review fixtures: M3-T12  OVER LIMIT
  1478.2  1478.2  9.0`. Every other row is ok.
- **The red is a failure, not a busy-host pass.** CLAUDE.md counts a step ended at the limit only if it was still making
  progress, and this one had stopped. M3-T12 used 9.0 CPU s in 1,478 s, and its normal work is about 9 CPU s: twelve probes
  done in 33 s, then nothing for about 1,445 s.

### What the M3-T12 stall was (reviewer's triage; the set is this role's own)

- **Timeline,** from the Gradle daemon's log (`.gradle-user/daemon/8.10/daemon-1188.out.log`; the step started at gate
  second 321.8, 05:42:06):
  - 05:42:06: check 2's probe in the checkout.
  - 05:42:11: check 3's probe in the copy (`/tmp/tmp.m6PFvO7Xst/copy`).
  - 05:42:17 to 05:42:39: check 4's probes for roots 1 to 10 of `expected/roots.tsv`, ending with
    `frontend/lift/src/main/java/`. Each one is `BUILD FAILED` with "No tests found", as the set expects.
  - After that, the set sent no request. Root 11 (`tests/fixtures/review/M3-T1a/`, file `Calls.java`) never reached the daemon.
  - The daemon received only M5-t0warm's three builds (05:43:23 to 05:43:27) before the gate's end.
- **No new daemon** was started in that Gradle home: there is no `daemon-*.out.log` after 05:30.
- **No evidence survives:** the set's tmp directory is gone (its EXIT trap ran), so no probe log is left.
- **The stall therefore sits** between the end of probe 10 (keys.py on its log, `find`/`cp -p`/`printf` for root 11) and the
  first contact of probe 11's Gradle client. That client is a wrapper JVM with perf data on: only `org.gradle.jvmargs`, the
  daemon's, has `-XX:-UsePerfData`.
- **Alone on the branch it passes:** `tests/fixtures/review/M3-T12/run.sh . </dev/null` exited 0 in 39.6 s at load 2.5, with all
  checks ok (9 tasks, 15 roots, 18 Gradle runs). The log is `build/rv-flake5/m3t12-alone.log`.
- **The diff is not involved:** M3-T12 runs nothing it changes. `mutation/RunCatalog.java` and a `frontend/cli` test are no input
  of the emit/lift/structure test tasks it probes.
- **Second occurrence:** the gate on M6-S1-f2's `09db96f8c` (2026-10-21) stalled the same way: 1,253.6 s with 3.4 CPU s.
- **A lead, not verified:** during startup cleanup, a JVM with perf data on does a blocking `open(O_RDONLY|O_CLOEXEC)` on every
  pid-named file in `/tmp/hsperfdata_<user>`. This is the open the builder's note describes. Two things there would block it:
  a write lease (until `lease-break-time`, 45 s on this host) or a FIFO (forever). The gate's steps around gate second 355
  (M3-T3b, M3-T6's end, evidence --all, M6-T1b's start) show no lease, FIFO or STOP signal in their scripts that I found.
  `scripts/GateSupervisor.java` signals only processes it ends.
- **What would leave evidence next time** (a change to `review/M3-T12`, the reviewer's set, when someone is told to triage it):
  - a watchdog on each probe that records the stuck tree before failing: `/proc/<pid>/stat`, `wchan`, `syscall` and `fd/*`
    targets;
  - keeping the probe's log under `build/`.

  It would not change the gate's limit or the set's checks. This round made no such change: its brief stops here.

**When resumed:** first check that a lane-T gate is recorded green after the request (or that the person says how M3-T12's
stall is counted). Then attack `main...M6-flake5`, as the request asks:
- `mutation/RunCatalog.java`: `structuralCheckCommand`, `commandRow`, and the strict table-C match with `-XX:-UsePerfData`.
- `MutationCheckLaunchTest`.
- Whether any trace row, expected-open set or table-C entry needed a check JVM's own perf-file open.
- Whether `docs/notes/m6-flake5-data/PerfLeaseReproduction.java` is a sound forced-order reproduction.

The task is untrusted (no trusted path changed), so no affected deep follows an approval.

## Round 1, resumed (reviewer, 2026-10-21, lane S2, cores 16-19, on `b3c189e2a`): approved, no finding

**Prerequisites.**
- The request `7839330b5` is committed, with first line `status: requested`.
- The branch's last lane-T gate is green, and it ran after both the request and the wait above. It is the builder's foreground gate on
  `4a02c3df8` (`build/m6-flake5-gate2.log`): exit 0, `total ok wall=622.8 budget=600 limit=1800.0 C=1764.0 f=1.00 judged=1764.0 Q=4/1
  S=2400.0 (wall over the budget)`. Every row is ok, including `review fixtures: M3-T12  ok  36.7`.
- `b3c189e2a` changes only `STATUS.md` and this file, so that gate ran on the code under review.
- There is no earlier finding to check against a repair: the wait above stopped before any attack.

**The property** (`plan/M5-tasks.md` C8; the eighteenth note's Ξ1; `docs/decisions.md` S5):
- RunCatalog's one starter launches every structural check JVM as its row of table C, with `-XX:-UsePerfData`.
- A traced check JVM therefore opens no file of `/tmp/hsperfdata_<user>`: neither its own nor, in the startup cleanup, another JVM's,
  whose name can be gone before the tracer's naming read.
- The ordinary row requires the flag, and the native rows keep their words. No rule of the tracer or the judge moves, and the worker's
  flags stay as S5 has them.

**Fixtures filed:** the set `tests/fixtures/review/M6-flake5/`, run by `run.sh`; its README has a file table. It passes on the branch:
exit 0, about 21 s wall and 33 CPU s at load 11-13. `scripts/gate.sh --prove-reads M6-flake5` passes.
- `tools/Perf5.java` calls the product's starter and matcher from RunCatalog's own unnamed package:
  - W1: the exact words of all eleven checks. Ordinary: `java -XX:-UsePerfData --class-path <cp> <main> <args>`. Native: as before.
  - W2: the row of table C for all twelve commands (References in both modes).
  - W3: no check row for the form without the flag, nor for the flag after the class, where it is an argument (17 cases).
  - T1-T3: each of the eleven checks, run by `RunCatalog.structuralCommand` with E1's missing input under the real tracer and judge, gives
    its own STOP. Its record holds 0 rows under `/tmp/hsperfdata_` (of 66 to 86 rows) and holds the JVM's rows under `java.home`.
  - T2 needs no race: with the flag, no row at any order; without it, the JVM's own file at every order.
- `tools/plant5.py` plants, each red where stated:
  - **no-flag** (main's launch): T2, 7 perf rows each for ClassFiles and StoreWalk (the first the `O_DIRECTORY` open of
    `/tmp/hsperfdata_agent`), and W1.
  - **main-matcher**: W2 (the branch's words give `SELF_TEST`) and W3.
  - **optional-flag** (the flag skipped when present): W3 alone.

**The request's two questions.**
1. *Did any trace row, expected-open set or table-C entry depend on a check JVM opening its own perf file?* No.
   - `TraceKinds` requires the presence of one thing only, the nest reader's class load. It typed `/tmp/hsperfdata_*` as `jdk`, a place
     every check's table allows, and nothing counts those rows.
   - Nothing reads the starter's `mutation-check` lines (`frontend`, `mutation`, `scripts`, the review sets).
   - MC7's command-family map holds no check row. Check rows are pinned by `MutationCheckLaunchTest` and now by W1-W3.
   - T1 runs the judge on all eleven checks with the flag and finds no difference. The gate's `MutateCommandTest` self-test passed.
2. *Is `PerfLeaseReproduction.java` a sound forced-order reproduction?* Yes, as a reproduction of the mechanism, in Ξ1's form: it holds its
   own tracer, and the lease's SIGIO is the handshake. Its red row in `main-lease.xml.gz` names the leased file
   (`unnamed openat 524288 9 file:///tmp/hsperfdata_agent/169096`) on main's flagless ClassFiles command.
   - Between the lease's release and the tracer's read, the state is the natural race's state: a descriptor to a file whose name is gone.
   - Limits, none a finding:
     - It finds the opener by syscall number and state, not by path (the row confirms the path afterwards).
     - A lease broken by a JVM outside the trace makes it fail a guard, never pass. That is what happened on the fixed tree.
     - A write lease in the user's shared perf directory blocks every perf-data JVM start in the container for up to `lease-break-time`
       (45 s), so it must not run beside a gate.
   - As the note says, it shows the mechanism, not the cause of the original StoreWalk red.

**Tried, did not break it:**
- **Overriding the flag through the environment:** the check's environment is E_D's exact name set, so `_JAVA_OPTIONS`,
  `JDK_JAVA_OPTIONS` and `JAVA_TOOL_OPTIONS` cannot reach it.
- **A JVM inside a check:** the eight ordinary helpers start no process and read no management or perf counters. The native checks'
  children are `/usr/bin/true`, and T2 covers the whole traced tree.
- **Review sets that read `RunCatalog.java`** (M5-F3a, M3-T18, M4-F4, M5-F3b-f2) ran unmemoized in the gate and were ok.
- **Protected paths:** the diff touches no trusted path, fixture, golden, promise file, budget or limit, and adds no `assumes` word.

**Observation O1** (outside this diff; for the architect, not a finding). Under T, the traced CLI JVM (`DEFAULT_JVM_OPTS=""`) and the
worker keep perf data on, as S5 decides.
- Their startup cleanup can meet the same reverse race, and `TestReads.kind` types such a row `red-unnamed`.
- The eighteenth note's Z4 line already makes a raced red row under T a stop to the architect, never a rerun.
- Measured here under the branch's tracer, `java -version` makes 7 perf rows with `+UsePerfData` and 0 with `-XX:+PerfDisableSharedMem`
  (decision "M6-P1, round 12", item 6's recommendation for a later version) or `-XX:-UsePerfData`.

The task is untrusted, so no affected deep follows this approval.
