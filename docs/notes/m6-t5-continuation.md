# M6-T5 — post-merge continuation

2026-10-18, builder-trusted, worktree `wt/M6-T5`. This continuation merges `main` at `01e9ae53` (the M6 switch), without conflicts, in `58a96a73`. The branch changes notes and status only; no trusted component, fixture, golden or promise file changes, so no affected deep is required.

## Main merge and rule 5

`git merge-tree --write-tree main HEAD` reported no conflict before the merge. Reading `git diff main -- STATUS.md` after it found the old C1 review/gate header and the completed plan/host-move entries restored by the union driver. The dedicated cleanup commit `e00b83e9` removes those entries and the extra blank line: 20 lines removed, no additions. The task's own catalog and availability finding are retained.

The required once-only foreground command, before the first ordinary commit after the merge, is:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

The command **passed, exit 0**, wall **646.000 s**, before the cleanup commit. Its quiet stdout/stderr log is empty. The normal test reports were all written during that command: **2,778 tests in 270 suites across 19 modules, zero failures, errors or skipped tests**. The retained [timing](kotlin-intrinsics/continuation/gradle.time) uses the shell's `time` keyword; its user/system figures cover the wrapper process, not the daemon's full CPU usage. The [report summary](kotlin-intrinsics/continuation/gradle-tests.txt) comes from the module JUnit XML. No tier budget or resource setting changes.

The cleanup commit's normal pre-commit **T0 passed**, exit 0, on the first attempt: W **10.5/180 s**, C **11.7 CPU s**, f **1.84**, judged **6.3/240.0 CPU s**, Q **4/1**; every row ok. Its complete output/table is [cleanup-commit.txt](kotlin-intrinsics/continuation/cleanup-commit.txt). No hook failure, bypass or retry occurred. The hand-off commit uses the same normal hook.

## Catalog acceptance

The merged plan's KI1 assigns `Intrinsics.compare(II)I` to KU1's K row (task 2), without classifying it here. Its exact descriptor remains in the table with every evidence column filled; it has no linked model in this tree. `compare(JJ)I` remains rejected. The acceptance check enforces this exact distinction; it still checks every descriptor, access, count, standing-condition cell, oldest release and pinned class hash. This changes no admission.

```sh
python3 docs/notes/kotlin-intrinsics/check.py frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar
```

Result, exit 0 (also retained in `kotlin-intrinsics/acceptance.txt`):

```text
class_method_count=46 catalog_rows=46 exact_descriptors=PASS filled_columns=PASS
classifications: modeled=3 no-op-under-assumptions-only=0 rejected=42 KU1-task2=1; census and oldest-release columns=PASS
```

The 2026-10-13 fixture census and historical evidence are retained as dated evidence. The catalog's uncached fixture build, full census and historical downloads are not repeated here.

## Lane-T hand-off (completed below)

This container has cpuset **16–19**, `cpu.max=400000 100000`, and `memory.max=7516192768` (7 GiB): lane S2. `plan/M6-tasks.md`, “Every task”, requires every gate record on lane T, cores **0,2,4,6**. The requested completion gate therefore remains for that lane. No gate is run or reported as fresh on S2, and no resource setting is changed.

The earlier lane-T gate on `7132b752` remains a PASS at its original checkpoint: `m6-t5-gate.md` and `kotlin-intrinsics/gate.txt`. Its 43 rejected rows predate KI1's ownership annotation. It is not a gate result on the post-merge tree. No T1/T2 run was made in that lane-S2 step. The lane-T completion below supplies the new run record.

At the hand-off in `9a9a4078`, `STATUS.md` kept the task under “Tasks in progress”. The remaining work was on lane T: run the acceptance command and one foreground `make gate`, record its full table/output and timings, move the task to “Done this milestone” with that result, update `docs/reviews/M6-T5.md` on `main...M6-T5`, and commit through the normal T0 hook. The existing review request keeps first line `status: requested`; its classifications are read with the nullable text. The availability-example correction remains with the architect/person, independently of this task's completion.

## Lane-T completion (2026-10-18)

The continuation resumed on catalog head `9a9a4078c7253c69a70a00c92ff439d055c5b575`, with `main` at `01e9ae53` already merged. The required checks passed before the gate: **nproc 4**, cpuset **0,2,4,6**, `cpu.max=400000 100000`, `memory.max=7516192768` (7 GiB). No tool JVM option variable was set. The container had no other test or benchmark running; this was the operator's lane-T continuation, with nothing else timed beside the gate. The [preflight record](kotlin-intrinsics/continuation/lane-t-preflight.json) retains the exact head, resource readings and initial load.

The acceptance command ran once in the foreground and **passed, exit 0**:

```sh
python3 docs/notes/kotlin-intrinsics/check.py frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar
```

```text
class_method_count=46 catalog_rows=46 exact_descriptors=PASS filled_columns=PASS
classifications: modeled=3 no-op-under-assumptions-only=0 rejected=42 KU1-task2=1; census and oldest-release columns=PASS
```

Then one foreground `make gate` **passed, exit 0**, with every step complete: **113 check rows / 89 review sets ok**, **60 memo hits**. Wall **160.0 s** against budget **600 s** and limit **1,800 s**; raw C and judged C/f **382.0 CPU s** against share **2,400 CPU s**, f **1.00**, Q **4/1**. No set exceeded its cap; no cancellation or wall-limit end; no rerun. Start **2026-10-18T23:02:20Z**, end **2026-10-18T23:05:01Z**. Host load was **2.38 1.84 3.08** at the start and **6.63 3.43 3.45** at the end, with the gate's own workers active during the run.

The gate reports **1,903 IR + 1,903 manifests + 9,830 Lean modules equal**; conformance **125 operations, 0 failed**; determinism **1,241 fixtures** with recorded passes; differential **14,170/14,170 methods**, **2,801,913 rows**, all memoized, **0 mismatches, errors, JVM/model timeouts or crashes**, no unrun model rows; evidence **12,282/12,282 methods pass**, **1,903 stored results equal**; public licenses **104 programs, 0 failing**. Coverage passed with **765/802 requirements met**, the same **37 current-milestone requirements pending** as at the switch.

Full stdout/stderr and timing table: [lane-t-gate.txt](kotlin-intrinsics/continuation/lane-t-gate.txt). The complete table and probe readings follow unchanged:

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.7        -        -
install the achates command                  ok                  0.1   1794.7      0.1
achates fixtures lint                        ok                  0.2   1793.6      0.3
achates fixtures build                       ok                  1.7   1793.4      1.9
achates fixtures list                        ok                  0.3   1791.6      0.5
no forbidden keyword in AchatesExec          ok                  0.0   1791.2      0.0
mutation runner self-test                    ok                 21.1   1791.2     45.4
deep verdict judge self-test                 ok                  0.3   1770.0      1.0
make check-promise                           ok                  0.0   1769.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.2   1795.2      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                  2.0   1680.5      2.0
JDK model closure (35 roots)                 ok                  1.8   1676.0      0.9
make check-roles                             ok                  0.3   1691.2      0.1
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 19.4   1711.8     19.0     1.07     17.6         6/3ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.4   1712.2      0.2
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                  1.1   1692.3      0.8
review fixtures: M2-T1a                      ok                  0.2   1712.5      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.3   1712.3      0.2
review fixtures: M2-T1e                      ok                  0.1   1712.5      0.0
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok (memoized)       0.0        -        -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok (memoized)       0.0        -        -
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok (memoized)       0.0        -        -
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok                  0.1   1667.3      0.0
review fixtures: M3-T1c                      ok                 11.9   1691.0     14.0     1.09     12.8         9/4ms
review fixtures: M3-T3a                      ok                  0.5   1668.0      0.2
review fixtures: M3-T3b                      ok                 27.9   1695.1     19.3     1.09     17.6       45/30ms
review fixtures: M3-T3c                      ok                  2.3   1673.9      1.3
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok                  0.2   1668.4      0.1
review fixtures: M4-F4                       ok                  0.6   1668.9      0.2
review fixtures: M4                          ok                  0.3   1668.9      0.1
review fixtures: M4-T15a                     ok                  0.2   1669.4      0.0
review fixtures: M4-T15b                     ok                  0.2   1669.4      0.1
review fixtures: M4-T16b                     ok                  0.2   1669.9      0.0
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.4   1670.1      0.1
review fixtures: M4-T1c                      ok                  0.6   1670.6      0.2
review fixtures: M4-T1d                      ok                  0.5   1670.8      0.2
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  1.7   1674.9      0.8
review fixtures: M4-T2b                      ok                  0.3   1671.1      0.1
review fixtures: M4-T3a                      ok                 14.1   1709.3     12.6     none     12.6         5/2ms
review fixtures: M4-T3b                      ok (memoized)       0.0        -        -
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok                  0.1   1671.3      0.0
review fixtures: M4-T8e                      ok                  0.4   1671.3      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  3.2   1678.2      2.1
review fixtures: M5-t0warm                   ok                  9.9   1690.7      1.4     1.09      1.3         6/2ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.4   1672.0      0.2
review fixtures: M5-T2a                      ok                  0.3   1672.4      0.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.5   1673.0      0.2
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok (memoized)       0.0        -        -
review fixtures: M5-T8-f1                    ok                  2.6   1678.9      2.0     none      2.0         8/6ms
build of generated code                      ok                 31.8   1712.5     38.0
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  3.0   1712.5      3.7
determinism check (extract, lean twice, cmp) ok                 20.3   1711.8     16.2
near-miss quick (11 programs, all compilers) ok                  1.0   1668.2      0.5
diff --profile quick, fixtures + generated   ok                 22.0   1680.5     57.6
evidence --all                               ok                 12.8   1658.4     45.8
coverage rule (achates coverage)             ok                  2.2   1791.2      0.7
licenses of the public fixtures (achates licenses check) ok                  2.2   1791.2      2.1
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -      6.7
the gate's own shell                         accounting            -        -     79.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.8  cpu   0.8  factor 1.00
  at     87.4  took   1.1  cpu   0.9  factor 1.07
  at    108.5  took   1.1  cpu   0.9  factor 1.09
  at    129.7  took   1.6  cpu   0.9  factor 1.13
  at    151.4  took   1.0  cpu   0.9  factor 1.07
total ok wall=160.0 budget=600 limit=1800.0 C=382.0 f=1.00 judged=382.0 Q=4/1 S=2400.0
```

The task moves to “Done this milestone”, beginning `M6-T5`, and [its review request](../reviews/M6-T5.md) stays `status: requested`, range `main...M6-T5`. The catalog's classifications are read with the nullable text. The branch changes notes and status only, so no affected deep is required (PLAN §10.4). The promise-example correction stays with the architect/person under “Needs a human”.

The builder-trusted allowlist excludes `docs/runs/**`; [m6-t5-runs.patch](m6-t5-runs.patch) now supplies both this completion record and the historical run for triage's `docs/runs/M6.md`. No run-record path is edited by this role.

## Completion T0 (2026-10-18)

Foreground `make t0` **PASS, exit 0**, before the completion commit: W **5.5 s**, budget **60 s**, limit **180 s**, raw and judged C/f **6.5/240.0 CPU s**, f **1.00**, Q **4/1**; every row ok. Gradle's fast tests were a memo hit, 1,241 fixture headers valid, no affected result. Full output and table: [lane-t-t0.txt](kotlin-intrinsics/continuation/lane-t-t0.txt). The normal pre-commit hook enforces T0 again; no hook is bypassed.

## Review round 2 (2026-10-18)

Round 1 rejected the catalog (F1, F2). The repair, the acceptance output after it (`text-adopted=1`, `rejected=41`) and the round-2 gate are in [m6-t5-round2.md](m6-t5-round2.md). The acceptance lines quoted above are the dated record of `9a9a4078`.
