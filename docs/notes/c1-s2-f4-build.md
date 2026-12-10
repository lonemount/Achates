# C1-S2-f4 — builder-trusted step 1 (2026-10-12)

Implementation `315733dd`; review range `main...C1-S2-f4`; starting head `939563b1`, base `main` `667c6c69`. The preceding architect commits provide decision "C1-S2-f4", the evidence and the plan. This step changes only L21's first bullet in `docs/ir-spec.md`, plus the task's status and handoff records.

## Text and code inspection

Read decision "C1-S2-f4", items 2 and 3; `docs/notes/c1-s2-f4.md`, sections 3 to 5; L21, 13.1, 13.2 and 3.3; the reviewer's F1 and `MinCycle.java` on C1-S2-f3. Checked the decided text against these unchanged sources:

- `Flow.leaders` and `Flow.endsBlock` cut the instruction list with nops present. `Translator.runBlocks` keeps those ranges; `translateBlock` gives a fall-through range `Goto(next)`, and the NOP case writes no statement.
- `Graph.trivial` tests for no statements and a Goto. `Graph.thread` maps every block on the cycle suffix to itself (`cycleAt`); an incoming chain stops at the first block reached twice. This keeps MinCycle's arms into the nop block and the adjacent goto block distinct, as 13.1 requires.
- The test reading in `LiteralStructurer.resolve` independently follows each Goto until a nontrivial or repeated block. `ExpectedDocumentsTest.theReviewersListingsAreWrittenByteForByte` covers `Threaded.asm`, including the existing trivial-cycle example referred to by 3.3. These sources and tests were not edited.

No difference between the prescribed text and the inspected code was found. The known constructor-adjacency observation N1 remains the reviewer's probe in step 2; this step does not decide it or run that probe.

## Scope acceptance

Copied the four-line fenced replacement directly from C1-S2-f4 step 1 item 1 in `plan/C1-tasks.md`, removing only the fence's three-space indentation. Exact string comparison passed. Comparing the prefix and suffix around L21's first bullet against `main:docs/ir-spec.md` passed: every byte outside that bullet is unchanged.

`git diff -U0 main...HEAD -- docs/ir-spec.md` at `315733dd` has exactly one hunk, `@@ -656 +656,4 @@`, inside that bullet. `git diff --stat main -- frontend lean` is empty; the branch diff also contains no fixture, golden or promise file. The amendment's awk check against every path/tree in `verified/trusted.toml` prints nothing. Comparing those paths to `c1-trusted-b` also prints nothing. The trusted freeze stands.

## Normal implementation commit hook

The first hook's T0 finished all steps successfully, including the fresh Gradle tests, but failed only the total CPU budget: W120.9/180 s, C/f282.5/240.0 CPU s, Q4/1, f1.00. No step failed, exceeded a set cap or ended at the wall limit. The IR module's reports have 164 tests in 16 suites, and the emitter's have 121 tests in 20 suites: zero failures, errors or skipped tests. No test, comparison or expected result changed.

The permitted normal-hook retry used the now-warm build; `/proc/loadavg` before it was `3.78 3.67 3.73`. T0 **PASS**, exit 0: W9.1/180 s, C/f10.4/240.0 CPU s, Q4/1, f1.00. Commit `315733dd` has the hook-added `Role: builder-trusted` trailer. No hook was bypassed.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.9        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2    174.4      0.2
achates fixtures lint                        ok                  0.4    174.2      0.6
achates fixtures build (--affected)          ok                  0.6    173.7      0.9
achates fixtures list                        ok                  0.6    173.0      0.8
golden IR and Lean of the fixtures (--affected) ok                  0.7    172.4      0.9
lake build AchatesExec                       ok (memoized)       0.0        -        -
achates diff --affected --profile smoke      ok                  0.4    171.6      0.6
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      6.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.1  cpu   1.6  factor 1.00
total ok wall=9.1 budget=60 limit=180.0 C=10.4 f=1.00 judged=10.4 Q=4/1 S=240.0
```

## Single foreground gate

2026-10-12, builder-trusted, implementation `315733dd`, base `main` `667c6c69`. One foreground `make gate`, **PASS, exit 0**: W479.2/1800 s, C/f1329.4/2400.0 CPU s, Q4/1, f1.00. All **109 check rows / 86 review sets** ok (64 fresh, 45 memoized); no cap failure, cancellation or wall-limit end. The seven sets declaring `docs/ir-spec.md` ran afresh and passed unchanged: M1-S1, M1-T1a, M2-T1a, M2-T1d, M2-T6a, M3-D2spike, M3-T12. M2-T2b's unchanged gate portion is a verified memo hit; its deep portion belongs to the reviewer's next step.

Goldens equal: 1,884 IR, 1,884 manifests and 9,732 Lean modules. Conformance 125/125; differential 14,157/14,157 methods and 2,797,659 rows, zero mismatches/errors; determinism 1,227 fixtures; evidence 12,239/12,239 and all 1,884 stored results equal. No gate rerun. L21's first bullet is the only spec edit; every byte outside it, including 13.1, matches main. No frontend, Lean, fixture, golden, promise or trusted-record change. Review requested in `docs/reviews/C1-S2-f4.md` (`main...C1-S2-f4`).

Started at 2026-10-12 12:55:54 UTC, with the operator's reserved timed slot; no sweep, merge gate or step 2 was started by this session. The gate ran as one foreground command with its exit preserved. The full table and every probe reading are retained below as an append patch for triage. Builder-trusted did not write `docs/runs/M5.md`; triage can extract and apply this diff when it next merges main into C1-S2.

````diff
--- a/docs/runs/M5.md
+++ b/docs/runs/M5.md
@@ -39503 +39503,141 @@
 ```
+
+## C1-S2-f4 — L21 text only, builder-trusted step 1
+
+2026-10-12, builder-trusted, implementation `315733dd`, base `main` `667c6c69`. One foreground `make gate`, **PASS, exit 0**: W479.2/1800 s, C/f1329.4/2400.0 CPU s, Q4/1, f1.00. All **109 check rows / 86 review sets** ok (64 fresh, 45 memoized); no cap failure, cancellation or wall-limit end. The seven sets declaring `docs/ir-spec.md` ran afresh and passed unchanged: M1-S1, M1-T1a, M2-T1a, M2-T1d, M2-T6a, M3-D2spike, M3-T12. M2-T2b's unchanged gate portion is a verified memo hit; its deep portion belongs to the reviewer's next step.
+
+Goldens equal: 1,884 IR, 1,884 manifests and 9,732 Lean modules. Conformance 125/125; differential 14,157/14,157 methods and 2,797,659 rows, zero mismatches/errors; determinism 1,227 fixtures; evidence 12,239/12,239 and all 1,884 stored results equal. No gate rerun. L21's first bullet is the only spec edit; every byte outside it, including 13.1, matches main. No frontend, Lean, fixture, golden, promise or trusted-record change. Review requested in `docs/reviews/C1-S2-f4.md` (`main...C1-S2-f4`).
+
+```text
+tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
+content hash of the checkout                 ok                  2.1        -        -
+install the achates command                  ok                  0.6   1794.8      0.3
+achates fixtures lint                        ok                  1.3   1790.4      0.8
+achates fixtures build                       ok                  5.6   1789.1      3.7
+achates fixtures list                        ok                  2.5   1783.4      1.2
+no forbidden keyword in AchatesExec          ok                  0.0   1780.8      0.0
+mutation runner self-test                    ok                 24.7   1780.7     29.3
+deep verdict judge self-test                 ok                  1.4   1755.9      2.3
+make check-promise                           ok                  0.0   1754.4      0.0
+lake build AchatesExec AchatesProof conformance ok                 29.2   1796.4     52.2
+gradle build                                 ok                116.0   1790.4      5.5
+golden IR and Lean of the fixtures           ok                  4.8   1363.8      4.5
+JDK model closure (35 roots)                 ok                  3.3   1361.4      1.8
+make check-roles                             ok                  0.3   1382.9      0.1
+review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
+review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
+review fixtures: M0-T4                       ok (memoized)       0.0        -        -
+review fixtures: M0-T5                       ok                 36.7   1396.8     22.6     1.00     22.6         0/0ms
+review fixtures: M0-T6                       ok (memoized)       0.0        -        -
+review fixtures: M1-S1                       ok                 49.4   1479.4     21.9     1.00     21.9         0/0ms
+review fixtures: M1-S2                       ok (memoized)       0.0        -        -
+review fixtures: M1-T1a                      ok                 42.1   1439.0     25.0     1.01     24.5         0/0ms
+review fixtures: M1-T1d                      ok                  0.4   1439.8      0.1
+review fixtures: M1-T2                       ok (memoized)       0.0        -        -
+review fixtures: M1-T3                       ok (memoized)       0.0        -        -
+review fixtures: M1-T6                       ok (memoized)       0.0        -        -
+review fixtures: M2-S1                       ok                  6.2   1594.0      2.5
+review fixtures: M2-T1a                      ok                 38.8   1670.8     33.7
+review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
+review fixtures: M2-T1d                      ok                 51.6   1531.1     37.4
+review fixtures: M2-T1e                      ok                  0.5   1594.1      0.2
+review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
+review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
+review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
+review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
+review fixtures: M2-T6a                      ok                 37.8   1429.5     23.7     1.01     23.3         0/0ms
+review fixtures: M3-D2spike                  ok                 58.3   1631.7     41.2     1.00     41.2         0/0ms
+review fixtures: M3-R2                       ok (memoized)       0.0        -        -
+review fixtures: M3-S1                       ok (memoized)       0.0        -        -
+review fixtures: M3-T11                      ok (memoized)       0.0        -        -
+review fixtures: M3-T12                      ok                 67.7   1670.9     22.8     1.00     22.8         0/0ms
+review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
+review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
+review fixtures: M3-T18                      ok (memoized)       0.0        -        -
+review fixtures: M3-T1a                      ok                  0.3   1354.0      0.2
+review fixtures: M3-T1c                      ok                 23.5   1396.5     26.8     1.00     26.8         0/0ms
+review fixtures: M3-T3a                      ok                  0.3   1354.5      0.2
+review fixtures: M3-T3b                      ok                 52.5   1583.9     39.4     1.00     39.4         0/0ms
+review fixtures: M3-T3c                      ok                  8.5   1602.9      3.9
+review fixtures: M3-T4a                      ok                115.0   1587.6     48.2     1.00     48.2         0/0ms
+review fixtures: M3-T6                       ok (memoized)       0.0        -        -
+review fixtures: M4-F2                       ok                  0.7   1358.5      0.3
+review fixtures: M4-F4                       ok                  1.5   1472.3      0.6
+review fixtures: M4                          ok                  0.3   1354.5      0.2
+review fixtures: M4-T15a                     ok                  0.2   1354.8      0.1
+review fixtures: M4-T15b                     ok                  0.3   1355.1      0.2
+review fixtures: M4-T16b                     ok                  7.4   1355.2      7.4
+review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
+review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
+review fixtures: M4-T1a                      ok                  0.2   1355.2      0.2
+review fixtures: M4-T1c                      ok                  0.3   1355.5      0.2
+review fixtures: M4-T1d                      ok                  0.3   1355.6      0.2
+review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
+review fixtures: M4-T2a                      ok                  1.8   1359.8      1.2
+review fixtures: M4-T2b                      ok                  0.3   1355.6      0.2
+review fixtures: M4-T3a                      ok                 62.2   1573.2     26.3     1.00     26.3         0/0ms
+review fixtures: M4-T3b                      ok                  9.7   1371.4      7.0     1.00      7.0         0/0ms
+review fixtures: M4-T4a                      ok                 70.6   1510.6     37.4     1.00     37.4         0/0ms
+review fixtures: M4-T4b                      ok                 87.4   1470.5     41.3     1.00     41.3         0/0ms
+review fixtures: M4-T6                       ok                  0.2   1355.9      0.2
+review fixtures: M4-T8e                      ok                  0.2   1356.0      0.1
+review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
+review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
+review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
+review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
+review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
+review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
+review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
+review fixtures: M5-F4                       ok                 10.6   1382.4      6.8
+review fixtures: M5-t0warm                   ok                 10.8   1372.8      2.8     1.00      2.7         0/0ms
+review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
+review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
+review fixtures: M5-T1a                      ok                 27.6   1391.5     16.9     1.00     16.9         0/0ms
+review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
+review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
+review fixtures: M5-T1d-d3                   ok (memoized)       0.0        -        -
+review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
+review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
+review fixtures: M5-T1-f2                    ok                  1.0   1357.1      0.5
+review fixtures: M5-T2a                      ok                 30.3   1357.4     32.1
+review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
+review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
+review fixtures: M5-T2d                      ok                  0.3   1357.7      0.1
+review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
+review fixtures: M5-T7b                      ok                  0.1   1357.8      0.0     none      0.0         0/0ms
+review fixtures: M5-T8-f1                    ok                  5.9   1361.8      4.2     1.00      4.2         0/0ms
+build of generated code                      ok                 90.4   1670.9     88.6
+keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
+conformance --profile quick                  ok                  9.3   1593.3      7.1
+determinism check (extract, lean twice, cmp) ok                 76.4   1670.8     42.8
+near-miss quick (11 programs, all compilers) ok                  1.7   1357.9      1.4
+diff --profile quick, fixtures + generated   ok                102.0   1580.2    144.7
+evidence --all                               ok                 81.3   1478.0    116.5
+coverage rule (achates coverage)             ok                  3.8   1780.8      1.6
+licenses of the public fixtures (achates licenses check) ok                 12.1   1780.8      4.3
+review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
+review fixtures: M3-T2                       ok (memoized)       0.0        -        -
+review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
+review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
+gradle daemons                               accounting            -        -    155.4
+the gate's own shell                         accounting            -        -    125.9
+Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
+probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
+  at      0.0  took   1.3  cpu   1.7  factor 1.00
+  at    129.1  took   2.0  cpu   1.8  factor 1.00
+  at    151.1  took   2.3  cpu   1.9  factor 1.00
+  at    173.5  took   2.0  cpu   1.8  factor 1.00
+  at    195.6  took   3.8  cpu   1.8  factor 1.00
+  at    219.4  took   2.8  cpu   1.7  factor 1.00
+  at    242.3  took   4.8  cpu   1.8  factor 1.00
+  at    267.1  took   3.9  cpu   1.9  factor 1.03
+  at    291.1  took   4.6  cpu   1.8  factor 1.00
+  at    315.8  took   3.5  cpu   1.9  factor 1.00
+  at    339.4  took   5.1  cpu   1.8  factor 1.00
+  at    364.5  took   5.1  cpu   1.9  factor 1.01
+  at    389.7  took   4.5  cpu   1.9  factor 1.01
+  at    414.3  took   2.8  cpu   1.8  factor 1.00
+  at    437.1  took   3.2  cpu   1.9  factor 1.00
+  at    460.4  took   1.3  cpu   1.8  factor 1.00
+total ok wall=479.2 budget=600 limit=1800.0 C=1329.4 f=1.00 judged=1329.4 Q=4/1 S=2400.0
+```
````

## Round 2 — builder-trusted step 1 (2026-10-12)

Starting head `d3be898a`, base `main` `667c6c69`; review range `main...C1-S2-f4`. Implements decision "C1-S2-f4, round 1" and `docs/notes/c1-s2-f4.md`, sections 9 and 10, with the exact fenced text and clause of `plan/C1-tasks.md`, step 1 round 2 items 1 and 2. The round-1 record and table above stay.

### Inspection and scope acceptance

Read the round-1 review F1 to F3 and the amended derivation (note sections 8 to 13), PLAN §§3, 4, 6, 7 and 8, and L14, L15, L19, L21, L22, L29, L35, section 7, 2.5 and 13.1. Checked the unchanged `Flow.leaders`/`endsBlock`, `Translator.runBlocks`/`translateBlock`/`flush` and NOP handling, `TypeRows.reasons`/`slotReferences`, `Exceptions.rows`, `Translator.parameterBase`/`localBase`, `Refusal.textEntry` and unreachable scan, `Lifter.candidates`, and `Graph.trivial`/`thread`. These give the null flush, boundary type rows, every-instruction null-store typing, exact naming adjacency, step ordering and cycle retention stated by the derivation. No new discrepancy was found; the already decided N1 remains the separate L30/L33 finding for after step 7, per the decision's item 5. No probe or code change is part of this step.

Inspected the primary [JVMS §6.5 `nop`](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.nop): the operand stack is unchanged and the instruction performs no operation. [JVMS §4.7.3](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.7.3) requires an exception range's start to be less than its end, so a range containing only nops cannot be stripped into an empty range. This supports the transformation's stated exclusion; no new API assumption was needed.

The replacement was extracted directly from the plan's fence, removing only its three-space indentation. Exact comparison passed: the first bullet equals item 1, the second differs from main only by item 2's clause, and all bytes outside those bullets, including 13.1, equal main. The branch's existing reviewer fixtures are retained; this builder step edits no fixture, golden, frontend, Lean, key or promise file. Trusted-tree comparison and committed `git diff -U0 main...HEAD` follow before the single gate.

### Normal implementation hook, round 2

First ordinary commit attempt: all nine check rows finished ok, no cap failure or limit end, but the total exceeded only its CPU share: **W124.7/180 s, C/f258.4/240.0 CPU s, Q4/1, f1.00**, hook exit 1; no commit was made. Fresh IR reports: **164/164**, 16 suites; emitter: **121/121**, 20 suites; zero failures, errors or skips, with no test or expected result edited. This is CLAUDE.md's permitted budget-only retry, using the warm build. Load before retry: `8.43 5.58 3.64`; the operator explicitly assigned the timed slot and directed this session not to wait for the host's load reading. No hook bypass, budget change or input increase.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.3        -        -
gradle test (excluding deep, gate)           ok                112.5    173.9      1.0
install the achates command                  ok                  0.3     60.4      0.3
achates fixtures lint                        ok                  0.6     60.1      0.7
achates fixtures build (--affected)          ok                  0.8     59.4      1.0
achates fixtures list                        ok                  1.0     58.5      1.1
golden IR and Lean of the fixtures (--affected) ok                  0.8     57.5      1.0
lake build AchatesExec                       ok                  0.1    175.9      0.0
achates diff --affected --profile smoke      ok                  0.5     56.5      0.6
gradle daemons                               accounting            -        -    243.3
the gate's own shell                         accounting            -        -      8.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.5  cpu   1.8  factor 1.00
  at    124.7  took   1.4  cpu   1.8  factor 1.00
total FAILED, over budget wall=124.7 budget=60 limit=180.0 C=258.4 f=1.00 judged=258.4 Q=4/1 S=240.0 (wall over the budget)
```

The warm ordinary hook retry **PASS**, exit 0: **W9.8/180 s, C/f10.8/240.0 CPU s, Q4/1, f1.00**. Implementation commit `6172f1a6` has `Role: builder-trusted`; no hook was bypassed.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.2        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2    173.6      0.3
achates fixtures lint                        ok                  0.4    173.4      0.7
achates fixtures build (--affected)          ok                  0.6    172.9      0.9
achates fixtures list                        ok                  0.7    172.3      1.0
golden IR and Lean of the fixtures (--affected) ok                  0.6    171.5      0.9
lake build AchatesExec                       ok                  0.1    176.1      0.0
achates diff --affected --profile smoke      ok                  0.3    170.8      0.5
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      6.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.5  cpu   1.8  factor 1.00
total ok wall=9.8 budget=60 limit=180.0 C=10.8 f=1.00 judged=10.8 Q=4/1 S=240.0
```

### Committed acceptance, round 2

`git diff -U0 main...HEAD -- docs/ir-spec.md` at `6172f1a6` has one hunk, `@@ -656,2 +656,14 @@`, wholly inside L21's first two bullets (main lines 656–657, branch lines 656–669). Exact replacement and sole-clause comparison pass; every other byte, including 13.1, matches main. The branch diff has no frontend, Lean, product fixture, golden or promise path. All eight recorded paths equal both `verified/trusted.toml` and `c1-trusted-b`, with no working-tree change. IR and emitter tests remain unchanged and passed afresh in the first hook.

### Single foreground gate, round 2

Implementation `6172f1a6`, base `main` `667c6c69`. One foreground `make gate` **PASS, exit 0**: **W474.0/1800 s, C/f1467.6/2400.0 CPU s, Q4/1, f1.00**. All **109 check rows / 86 review sets** ok (**70 fresh, 39 memoized**); no cap failure, cancellation or wall-limit end. No rerun. The seven sets declaring `docs/ir-spec.md` ran afresh and passed unchanged: M1-S1, M1-T1a, M2-T1a, M2-T1d, M2-T6a, M3-D2spike and M3-T12. The round-1 M2-T2b set also ran afresh and passed, **39.0 judged CPU s**, within its 60 CPU-s cap; bringing the set to round-2 membership and the new probes remains the reviewer's step.

Full goldens equal: **1,884 IR + 1,884 manifests + 9,732 Lean**. Conformance **125/125**; quick differential **14,157/14,157 methods**, **2,797,659 rows**, zero mismatches/errors; determinism **1,227 fixtures**; evidence **12,239/12,239** and all **1,884 stored results equal**. No code, fixture, golden, key, promise or trusted-record edit in this builder round.

Started **2026-10-12 14:26:09 UTC**, ended **14:34:04 UTC**, in the operator's reserved timed slot, as one blocking foreground command with its exit preserved. Load at start: `3.88 4.99 3.60`; at end: `8.91 9.79 6.48`. This session started no sweep, merge gate, deep run or second gate. The operator's explicit allowance for other sessions' short commands and the two low-priority deep review sets governed the slot; no host-load wait was added.

The complete table and all probe readings are below, under this round-2 heading as step 1 item 6 requires. Builder-trusted did not edit `docs/runs/M5.md`; the plan assigns copying this table to C1-S2's triage continuation.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.0        -        -
install the achates command                  ok                  0.2   1796.1      0.3
achates fixtures lint                        ok                  0.5   1794.2      0.7
achates fixtures build                       ok                  2.4   1793.6      3.7
achates fixtures list                        ok                  1.0   1791.2      1.1
no forbidden keyword in AchatesExec          ok                  0.0   1790.1      0.0
mutation runner self-test                    ok                 15.3   1790.1     29.3
deep verdict judge self-test                 ok                  1.1   1774.8      2.6
make check-promise                           ok                  0.0   1773.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1796.8      0.0
gradle build                                 ok                 95.6   1794.2      5.3
golden IR and Lean of the fixtures           ok                  3.9   1371.3      4.2
JDK model closure (35 roots)                 ok                  3.1   1364.9      1.8
make check-roles                             ok                  0.6   1384.6      0.3
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 32.1   1436.7     22.4     1.00     22.4         0/0ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 35.6   1476.2     21.0     1.00     21.0         0/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok                 25.2   1451.6     23.7     1.00     23.7         0/0ms
review fixtures: M1-T1d                      ok                  0.3   1452.1      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 41.0   1395.4     40.1
review fixtures: M2-T1a                      ok                 38.8   1642.1     33.6
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 51.6   1530.4     36.4
review fixtures: M2-T1e                      ok                  0.4   1565.0      0.2
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok                 41.9   1691.6     39.0     1.00     39.0         0/0ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 23.7   1440.4     22.5     1.00     22.5         0/0ms
review fixtures: M3-D2spike                  ok                 78.4   1554.9     41.7     1.00     41.7         1/0ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 20.8   1416.4     20.4     1.00     20.4         0/0ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 96.1   1603.1     23.1     1.00     23.1         0/0ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.4   1353.1      0.3     none      0.3         0/0ms
review fixtures: M3-T1a                      ok                  0.2   1352.3      0.2
review fixtures: M3-T1c                      ok                 19.7   1404.4     26.1     1.00     26.1         0/0ms
review fixtures: M3-T3a                      ok                  0.2   1352.8      0.2
review fixtures: M3-T3b                      ok                 54.4   1506.7     39.1     1.00     39.1         1/0ms
review fixtures: M3-T3c                      ok                 41.8   1375.4     42.2
review fixtures: M3-T4a                      ok                 65.0   1691.5     45.9     1.00     45.9         0/0ms
review fixtures: M3-T6                       ok                 33.3   1454.3     27.9     1.00     27.9         0/0ms
review fixtures: M4-F2                       ok                  0.4   1353.3      0.3
review fixtures: M4-F4                       ok                 19.4   1360.4     18.9
review fixtures: M4                          ok                  0.2   1353.4      0.1
review fixtures: M4-T15a                     ok                  0.2   1353.9      0.1
review fixtures: M4-T15b                     ok                  0.2   1353.9      0.1
review fixtures: M4-T16b                     ok                  8.4   1373.7      6.9
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.2   1354.2      0.1
review fixtures: M4-T1c                      ok                  0.3   1354.5      0.1
review fixtures: M4-T1d                      ok                  0.2   1354.9      0.1
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  2.4   1361.2      1.2
review fixtures: M4-T2b                      ok                  0.2   1355.4      0.1
review fixtures: M4-T3a                      ok                 46.1   1576.8     25.8     1.00     25.8         0/0ms
review fixtures: M4-T3b                      ok                  7.5   1379.0      6.5     none      6.5         0/0ms
review fixtures: M4-T4a                      ok                 49.2   1626.2     36.6     1.00     36.6         0/0ms
review fixtures: M4-T4b                      ok                 49.1   1691.5     39.1     1.00     39.1         0/0ms
review fixtures: M4-T6                       ok                  0.3   1355.9      0.1
review fixtures: M4-T8e                      ok                  0.2   1356.2      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 41.4   1478.4     24.3     1.00     24.3         0/0ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  8.2   1383.7      6.7
review fixtures: M5-t0warm                   ok                  7.7   1381.6      2.6     none      2.6         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 23.0   1420.8     16.7     1.00     16.7         0/0ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                 18.3   1397.6     13.6     1.00     13.6         0/0ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.9   1361.7      0.4
review fixtures: M5-T2a                      ok                 44.4   1426.1     31.6
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.1   1356.4      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1356.7      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  5.6   1367.1      4.1     1.00      4.1         0/0ms
build of generated code                      ok                 79.7   1691.6     87.0
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  9.0   1564.1      7.1
determinism check (extract, lean twice, cmp) ok                 84.2   1649.6     43.9
near-miss quick (11 programs, all compilers) ok                  1.6   1358.5      1.0
diff --profile quick, fixtures + generated   ok                 80.2   1611.8    141.4
evidence --all                               ok                 76.7   1531.3    111.7
coverage rule (achates coverage)             ok                  3.4   1790.2      1.6
licenses of the public fixtures (achates licenses check) ok                  7.3   1790.2      4.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -    147.8
the gate's own shell                         accounting            -        -    126.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.0  cpu   1.6  factor 1.00
  at    108.4  took   2.3  cpu   1.8  factor 1.00
  at    130.7  took   2.1  cpu   1.8  factor 1.00
  at    152.9  took   2.1  cpu   1.8  factor 1.00
  at    175.1  took   2.8  cpu   1.8  factor 1.00
  at    197.9  took   4.1  cpu   1.9  factor 1.00
  at    222.0  took   4.3  cpu   1.9  factor 1.00
  at    246.4  took   3.0  cpu   1.8  factor 1.00
  at    269.4  took   2.4  cpu   1.8  factor 1.00
  at    291.9  took   8.1  cpu   1.8  factor 1.00
  at    320.0  took   3.6  cpu   1.7  factor 1.00
  at    343.7  took   2.6  cpu   1.8  factor 1.00
  at    366.3  took   3.0  cpu   1.8  factor 1.00
  at    389.4  took   3.4  cpu   1.8  factor 1.00
  at    412.9  took   1.9  cpu   1.6  factor 1.00
  at    434.9  took   2.6  cpu   1.8  factor 1.00
  at    457.6  took   1.5  cpu   1.8  factor 1.00
total ok wall=474.0 budget=600 limit=1800.0 C=1467.6 f=1.00 judged=1467.6 Q=4/1 S=2400.0
```

### Handoff, round 2

Task moved to "Done this milestone", **review requested (round 2)**. `docs/reviews/C1-S2-f4.md` starts `status: requested`, gives `main...C1-S2-f4`, decision "C1-S2-f4, round 1" and the note's sections 9 and 10. The round-1 review and original request remain below it. Reviewer step 2 and the operator's merge gate remain required; no reviewer verdict or merge is claimed. The final handoff commit goes through the ordinary T0 hook.

## Round 3 — builder-trusted step 1 (2026-10-12)

Starting head `aa1f727b`, claim `09839be7`, base `main` `667c6c69`; review range `main...C1-S2-f4`. Implements decision "C1-S2-f4, round 2" and `docs/notes/c1-s2-f4.md`, sections 15 to 18. The earlier rounds and their tables remain above.

### Inspection and scope acceptance

Read the round-2 F4 to F6 review, the architect's note sections 14 to 20, the round-3 plan, PLAN §§3, 4, 6, 7 and 8, and the cited IR rules. Inspected the unchanged `Flow.leaders`/`endsBlock`, `Translator.runBlocks`/`translateBlock`/`flush`, NOP handling, call/pop adjacency and temporary numbering, `parameterBase`/`localBase`, `TypeRows.reasons`, `Refusal.textEntry` and unreachable scan, `Code`'s stable line-table sorting, `Graph.trivial`/`thread`, `World.trivialBody` and `ConstantGrammar`.

The round-3 conditions exclude F4's float/double entry row; flush temporaries and assignments both use `currentLine`, left at the block's final instruction (F5); the transform's domain excludes stripped classes that do not load and link (F6). The table's ordering keeps the instruction lines that `Code` reads, and condition (ii) keeps the two debug-name adjacency reads. Calls consume only a directly following pop/pop2 in the same block and otherwise allocate the next numbered temporary. Text entries require the directly following call, even in dead code before the reachability check. Trivial-cycle members remain distinct under threading. No new discrepancy with the prescribed changes was found. N1 remains the separately decided L30/L33 finding for the person after step 7; no probe or code was changed or run here.

Inspected primary [JVMS §6.5 nop](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.nop): the stack is unchanged. [JVMS §§4.7.3, 4.7.12 and 4.7.13](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.7.12) require an exception range to be nonempty and a line/local entry's start to lie within code; a local range's end may equal code length. [JVMS §5.4](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4) places verification within linking. These support the domain's examples; the duplicate-entry observation remains the architect's pinned-JVM measurement in note section 15.

Copied item 1 directly from the plan's fence, removing only its three-space indentation, and copied item 2's sentence verbatim. Exact comparisons passed before writing: item 1 identical; the second bullet differs from main only by round 2's clause and item 2's sentence; every byte outside the first two bullets, including 13.1, equals main. The zero-context comparison with main has one hunk inside those bullets. All eight paths/trees in `verified/trusted.toml` equal `c1-trusted-b`. This builder round changes only `docs/ir-spec.md` and the authorized status, build-note and review-request records; earlier reviewer fixtures on the branch remain untouched.

### Normal implementation hook, round 3

The first ordinary commit attempt finished every check ok but exceeded only the total CPU share: **W87.8/180 s, C/f243.7/240.0 CPU s, Q4/1, f1.00**; hook exit 1, no commit. Fresh unchanged IR reports: **164/164** in 16 suites; emitter: **121/121** in 20 suites; zero failures, errors or skips. Report timestamps are 2026-10-12 15:59:48–16:01:01 UTC. No tests, comparisons or expected results were edited. The allowed warm ordinary-hook retry **PASS**, exit 0: **W9.0/180 s, C/f10.7/240.0 CPU s**, Q4/1, f1.00. Load before retry: `2.61 1.39 1.38`; the operator reserved this timed slot and directed this session not to wait for host load. Implementation `1fbbb940` has `Role: builder-trusted`. No hook bypass or budget change.

First hook:

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.9        -        -
gradle test (excluding deep, gate)           ok                 78.3    175.2      0.9
install the achates command                  ok                  0.2     96.0      0.2
achates fixtures lint                        ok                  0.4     95.8      0.7
achates fixtures build (--affected)          ok                  0.6     95.3      0.9
achates fixtures list                        ok                  0.8     94.7      1.0
golden IR and Lean of the fixtures (--affected) ok                  0.6     93.9      0.9
lake build AchatesExec                       ok                  0.1    176.9      0.0
achates diff --affected --profile smoke      ok                  0.3     93.2      0.5
gradle daemons                               accounting            -        -    230.0
the gate's own shell                         accounting            -        -      8.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.0  cpu   1.5  factor 1.00
  at     87.8  took   1.0  cpu   1.5  factor 1.00
total FAILED, over budget wall=87.8 budget=60 limit=180.0 C=243.7 f=1.00 judged=243.7 Q=4/1 S=240.0 (wall over the budget)
```

Permitted retry:

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.9        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2    174.4      0.3
achates fixtures lint                        ok                  0.4    174.2      0.7
achates fixtures build (--affected)          ok                  0.6    173.7      0.9
achates fixtures list                        ok                  0.8    173.1      1.0
golden IR and Lean of the fixtures (--affected) ok                  0.6    172.3      0.9
lake build AchatesExec                       ok (memoized)       0.0        -        -
achates diff --affected --profile smoke      ok                  0.3    171.6      0.5
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      6.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.0  cpu   1.6  factor 1.00
total ok wall=9.0 budget=60 limit=180.0 C=10.7 f=1.00 judged=10.7 Q=4/1 S=240.0
```

### Committed scope acceptance, round 3

On `1fbbb940`, the first bullet equals step 1 item 1 verbatim and item 2's sentence is verbatim. The second bullet differs from main only by round 2's clause and item 2's sentence. The prefix/suffix outside those bullets equal main byte for byte, including 13.1. `git diff -U0 main...HEAD -- docs/ir-spec.md` has one hunk, `@@ -656,2 +656,14 @@`, wholly within L21's first two bullets. `git diff --name-only main...HEAD -- frontend lean` is empty. No fixture, golden, promise or trusted-record path changed in this builder round (`aa1f727b..HEAD`), and all eight trusted trees remain their recorded `c1-trusted-b` trees. The branch's merge base is `667c6c69`; main observed at handoff is `8f5b82ea`.

### Single foreground gate, round 3

2026-10-12, implementation `1fbbb940`, the operator's reserved timed slot. Exactly one foreground `make gate`, with its exit preserved through tee: **PASS, exit 0**, **W470.0/1800 s, C/f1467.1/2400.0 CPU s, Q4/1, f1.00**. All **109 check rows / 86 review sets** ok (**70 fresh, 39 memoized**); no cap failure, cancellation, wall-limit end or rerun. The seven sets declaring the IR spec ran afresh and passed unchanged: M1-S1, M1-T1a, M2-T1a, M2-T1d, M2-T6a, M3-D2spike, M3-T12. M2-T2b also ran afresh: **42.2 judged CPU s**, below its 60 CPU-s cap. No merge gate, operator sweep or deep run was started by this session.

Full goldens equal: **1,884 IR + 1,884 manifests + 9,732 Lean**. Conformance **125/125**; quick differential **14,157/14,157 methods**, **2,797,659 rows**, zero mismatches/errors; determinism **1,227 fixtures**; evidence **12,239/12,239**, all **1,884 stored results equal**. The complete table and every probe reading follow. Triage copies this table into `docs/runs/M5.md`, as the plan directs; no docs/runs edit by builder-trusted.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.2        -        -
install the achates command                  ok                  0.3   1795.5      0.3
achates fixtures lint                        ok                  0.6   1793.2      0.7
achates fixtures build                       ok                  3.0   1792.5      3.8
achates fixtures list                        ok                  1.1   1789.4      1.1
no forbidden keyword in AchatesExec          ok                  0.0   1788.2      0.0
mutation runner self-test                    ok                 15.0   1788.2     28.5
deep verdict judge self-test                 ok                  1.1   1773.1      2.6
make check-promise                           ok                  0.0   1771.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1796.3      0.0
gradle build                                 ok                 97.6   1793.2      5.5
golden IR and Lean of the fixtures           ok                  3.5   1351.0      4.2
JDK model closure (35 roots)                 ok                  2.3   1347.3      1.8
make check-roles                             ok                  0.7   1357.7      0.5
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 33.3   1414.5     22.4     1.00     22.4         0/0ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 29.8   1402.3     20.3     1.00     20.3         0/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok                 22.9   1425.4     23.1     1.00     23.1         0/0ms
review fixtures: M1-T1d                      ok                  0.2   1428.1      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 52.2   1480.7     41.0
review fixtures: M2-T1a                      ok                 43.4   1619.5     33.9
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 38.8   1550.6     36.5
review fixtures: M2-T1e                      ok                  0.4   1559.7      0.2
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok                 51.2   1688.2     42.2     1.00     42.2         0/0ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 26.3   1398.0     21.9     1.00     21.9         0/0ms
review fixtures: M3-D2spike                  ok                 49.9   1465.2     39.3     1.00     39.3         0/0ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 21.0   1378.9     20.6     1.00     20.6         0/0ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 68.3   1688.1     22.1     1.00     22.1         0/0ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.4   1343.4      0.3     none      0.3         0/0ms
review fixtures: M3-T1a                      ok                  0.2   1343.1      0.2
review fixtures: M3-T1c                      ok                 20.3   1372.1     26.5     1.00     26.5         0/0ms
review fixtures: M3-T3a                      ok                  0.2   1343.4      0.1
review fixtures: M3-T3b                      ok                 36.2   1461.9     37.2     1.00     37.2         0/0ms
review fixtures: M3-T3c                      ok                 63.2   1636.9     44.5
review fixtures: M3-T4a                      ok                 92.4   1573.4     47.1     1.00     47.1         0/0ms
review fixtures: M3-T6                       ok                 35.5   1415.0     27.5     1.00     27.5         0/0ms
review fixtures: M4-F2                       ok                  0.4   1343.6      0.3
review fixtures: M4-F4                       ok                 28.4   1427.6     19.3
review fixtures: M4                          ok                  0.2   1343.7      0.1
review fixtures: M4-T15a                     ok                  0.1   1343.7      0.1
review fixtures: M4-T15b                     ok                  0.1   1344.0      0.1
review fixtures: M4-T16b                     ok                  5.5   1344.0      6.7
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.2   1344.0      0.1
review fixtures: M4-T1c                      ok                  0.1   1344.1      0.1
review fixtures: M4-T1d                      ok                  0.5   1399.0      0.1
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  1.9   1380.9      1.2
review fixtures: M4-T2b                      ok                  0.4   1559.0      0.2
review fixtures: M4-T3a                      ok                 39.6   1454.3     24.6     1.00     24.6         0/0ms
review fixtures: M4-T3b                      ok                  7.5   1351.6      6.7     none      6.7         0/0ms
review fixtures: M4-T4a                      ok                 52.1   1506.7     35.9     1.00     35.9         0/0ms
review fixtures: M4-T4b                      ok                 68.8   1575.8     40.4     1.00     40.4         0/0ms
review fixtures: M4-T6                       ok                  0.1   1344.3      0.1
review fixtures: M4-T8e                      ok                  0.2   1344.8      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 46.0   1511.4     24.7     1.00     24.7         0/0ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  8.7   1356.8      6.8
review fixtures: M5-t0warm                   ok                  7.4   1354.0      2.6     none      2.6         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 25.2   1379.4     16.9     1.00     16.9         0/0ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                 20.2   1371.5     14.3     1.00     14.3         0/0ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.5   1344.8      0.4
review fixtures: M5-T2a                      ok                 51.0   1688.1     33.0
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.2   1345.1      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.1   1345.3      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  3.7   1348.0      4.0     none      4.0         0/0ms
build of generated code                      ok                 86.4   1688.2     86.8
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  7.6   1558.5      7.2
determinism check (extract, lean twice, cmp) ok                 76.9   1636.8     44.0
near-miss quick (11 programs, all compilers) ok                  0.9   1346.4      1.0
diff --profile quick, fixtures + generated   ok                 79.7   1601.5    140.5
evidence --all                               ok                 59.5   1521.6    110.4
coverage rule (achates coverage)             ok                  2.6   1788.3      1.6
licenses of the public fixtures (achates licenses check) ok                  7.6   1788.3      4.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -    144.8
the gate's own shell                         accounting            -        -    128.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.3  cpu   1.7  factor 1.00
  at    111.7  took   1.8  cpu   1.8  factor 1.00
  at    133.6  took   3.6  cpu   1.8  factor 1.00
  at    157.2  took   2.1  cpu   1.8  factor 1.00
  at    179.4  took   2.5  cpu   1.8  factor 1.00
  at    202.0  took   2.3  cpu   1.8  factor 1.00
  at    224.3  took   3.6  cpu   1.8  factor 1.00
  at    248.0  took   3.2  cpu   1.8  factor 1.00
  at    271.3  took   4.0  cpu   1.8  factor 1.00
  at    295.4  took   3.5  cpu   1.9  factor 1.01
  at    319.0  took   3.2  cpu   1.8  factor 1.00
  at    342.3  took   2.6  cpu   1.8  factor 1.00
  at    365.0  took   4.3  cpu   1.7  factor 1.00
  at    389.4  took   2.9  cpu   1.8  factor 1.00
  at    412.3  took   2.9  cpu   1.8  factor 1.00
  at    435.3  took   3.0  cpu   1.8  factor 1.00
  at    458.3  took   1.2  cpu   1.7  factor 1.00
total ok wall=470.0 budget=600 limit=1800.0 C=1467.1 f=1.00 judged=1467.1 Q=4/1 S=2400.0
```

### Handoff, round 3

Task moved from "Tasks in progress" to "Done this milestone", **review requested (round 3)**. `docs/reviews/C1-S2-f4.md` starts `status: requested`, names `main...C1-S2-f4`, decision "C1-S2-f4, round 2" and note sections 15 to 18. The complete earlier round-2 and round-1 reviews/requests remain below the new request. Reviewer step 2 round 3, the last, then the operator's merge gate remain required. The final handoff commit goes through ordinary T0. Never pushed.


## Round 4 — builder-trusted step 1 (2026-10-12)

Starting head `70f8d882`; review range `main...C1-S2-f4`, merge base `667c6c69`. Implements decision "C1-S2-f4, round 3, the person's fourth round" and `docs/notes/c1-s2-f4.md`, sections 21 to 26. The earlier rounds and their tables remain above.

### Inspection and scope acceptance, round 4

Read the round-3 review (F7 to F9), the fourth-pass decision, note sections 21 to 26 and round-4 plan, the current C1 plan, PLAN §§3, 4, 6, 7 and 8, and the cited IR rules. Inspected the unchanged `Names.fresh`/`sanitize`, `Translator.parameterBase`/`localBase`/`call`, `ConstantGrammar.permits`/`instruction`, `ExtractedConstants.reasons`, `ConstantExtraction.read`/`OnlyD`, `JvmVerifier.Scratch`, `Lifter.candidates`, `CallRanges.linked`, `Closure.resolve`, `Flow.leaders`/`endsBlock`, `Refusal.textEntry`, `Code`'s stable line-table sort, and `Graph.trivial`/`thread`.

The narrowed conditions match the inspected implementation: temporaries count from one and use the shared name set; excluding table names `t<k>` prevents F7's collision. The grammar inspects every method named `<clinit>` without filtering descriptor or flags and excludes `nop`; (i) leaves only other initializers for that reading (F8). Closure propagates callee refusals to callers; excluding chains back to this method leaves those verdicts fixed (F9). `CallRanges.linked` returns true immediately for a call with no narrow parameter (W1). Constant extraction defines only D in a fresh platform-parent loader, while the Link loader counts each class it defines; the domain explicitly requires unchanged link outcomes (W2). Threading retains distinct trivial-cycle members; call/pop and text-entry adjacency still read the next instruction. No new discrepancy with the prescribed round-4 changes was found. N1 and N7 remain the separately recorded findings outside the narrowed class; their after-step-7 disposition is unchanged. No probe, implementation, test or comparison was changed or run for this inspection.

Primary specification inspected: [JVMS §6.5 nop](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.nop) leaves the operand stack unchanged; [JVMS §§5.4 and 5.4.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.1) place verification within linking and allow verification to load additional classes. [JVMS §4.7.13](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.7.13) requires a local entry's start within code and permits its end at code length. The specific pinned-JVM outcomes and counts remain the architect's measurements in sections 21 to 26, not new measurements in this builder round.

Copied step 1 item 1 directly from its plan fence, removing only the fence's three-space indentation. Acceptance command `python3 /tmp/c1-s2-f4-round4-accept.py` compares bytes against that fence, round 3 (`1fbbb940`) and main: **PASS**. The first bullet is verbatim; the second bullet, six cases and *Other methods* remain round 3's byte for byte; every byte outside the first two bullets, including 13.1, equals main. Both the working comparison against main and `git diff -U0 main...HEAD -- docs/ir-spec.md` have one hunk `@@ -656,2 +656,14 @@`, inside L21's first two bullets. No frontend or Lean branch diff; this round changes only the four authorized records; every one of the eight paths in `verified/trusted.toml` retains its `c1-trusted-b` tree/blob. `git diff --check` passes. The acceptance is repeated on the committed text before the gate.


### Ordinary implementation hook and committed acceptance, round 4

Implementation `81fdf06b` has the hook-added `Role: builder-trusted` trailer. The first ordinary hook finished every check ok but exceeded only the total CPU share: **W98.4/180 s, C/f247.3/240.0 CPU s, Q4/1, f1.00**; hook exit 1, no commit. Fresh unchanged IR **164/164** in 16 suites and emitter **121/121** in 20 suites pass with zero failures, errors or skips (report timestamps 2026-10-12 17:30:53 and 17:31:56 UTC). The permitted warm ordinary-hook retry **PASS**, exit 0: **W9.0/180 s, C/f10.6/240.0 CPU s**, Q4/1, f1.00. Load before retry `4.81 2.63 1.42`; the operator reserved this timed slot and explicitly directed no host-load wait. No file changed between attempts; no hook bypass or resource change.

First hook:

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.9        -        -
gradle test (excluding deep, gate)           ok                 87.9    175.1      0.9
install the achates command                  ok                  0.2     86.3      0.3
achates fixtures lint                        ok                  0.5     86.1      0.7
achates fixtures build (--affected)          ok                  0.7     85.5      0.9
achates fixtures list                        ok                  0.9     84.7      1.1
golden IR and Lean of the fixtures (--affected) ok                  0.8     83.7      1.0
lake build AchatesExec                       ok                  0.1    176.8      0.0
achates diff --affected --profile smoke      ok                  0.5     82.8      0.6
gradle daemons                               accounting            -        -    233.2
the gate's own shell                         accounting            -        -      8.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.0  cpu   1.6  factor 1.00
  at     98.4  took   1.3  cpu   1.7  factor 1.00
total FAILED, over budget wall=98.4 budget=60 limit=180.0 C=247.3 f=1.00 judged=247.3 Q=4/1 S=240.0 (wall over the budget)
```

Permitted retry:

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.9        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2    174.4      0.3
achates fixtures lint                        ok                  0.4    174.2      0.7
achates fixtures build (--affected)          ok                  0.6    173.7      0.9
achates fixtures list                        ok                  0.7    173.1      1.0
golden IR and Lean of the fixtures (--affected) ok                  0.6    172.3      0.9
lake build AchatesExec                       ok (memoized)       0.0        -        -
achates diff --affected --profile smoke      ok                  0.3    171.6      0.5
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      6.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.0  cpu   1.6  factor 1.00
total ok wall=9.0 budget=60 limit=180.0 C=10.6 f=1.00 judged=10.6 Q=4/1 S=240.0
```


On committed text `81fdf06b`, the exact acceptance command passes again: item 1 verbatim; second bullet, six cases and *Other methods* byte-identical to round 3; every other byte, including 13.1, equals main; the sole `git diff -U0 main...HEAD -- docs/ir-spec.md` hunk `@@ -656,2 +656,14 @@` lies inside L21's first two bullets. No frontend/Lean branch diff and no forbidden path changed in round 4; all eight trusted paths retain `c1-trusted-b`.

### Single foreground gate, round 4

2026-10-12, implementation `81fdf06b`, the operator's reserved timed slot, started 17:32:35 UTC. Exactly one foreground `make gate`, exit preserved through tee: **PASS, exit 0**, **W458.3/1800 s, C/f1459.5/2400.0 CPU s, Q4/1, f1.00**. All **109 check rows / 86 review sets** ok (**70 fresh, 39 memoized**); no cap failure, cancellation, wall-limit end or rerun. The seven sets declaring the IR spec ran afresh and passed unchanged: M1-S1, M1-T1a, M2-T1a, M2-T1d, M2-T6a, M3-D2spike and M3-T12. M2-T2b ran afresh too: **42.5 judged CPU s**, below its 60 CPU-s cap. No merge gate, operator sweep or deep run was started by this session. Host load before the gate was `3.57 2.49 1.40`, a reading during it `8.72 4.84 2.47`, and the first post-gate reading `6.62 8.13 4.74`; no load wait.

Full goldens equal: **1,884 IR + 1,884 manifests + 9,732 Lean**. Conformance **125/125**; quick differential **14,157/14,157 methods**, **2,797,659 rows**, zero mismatches/errors; determinism **1,227 fixtures**; evidence **12,239/12,239**, all **1,884 stored results equal**. The complete table and every probe reading follow. Triage copies this table into `docs/runs/M5.md`, as the plan directs; no docs/runs edit by builder-trusted.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.9        -        -
install the achates command                  ok                  0.2   1796.1      0.3
achates fixtures lint                        ok                  0.6   1794.2      0.7
achates fixtures build                       ok                  2.0   1793.5      3.6
achates fixtures list                        ok                  0.8   1791.5      1.1
no forbidden keyword in AchatesExec          ok                  0.0   1790.6      0.0
mutation runner self-test                    ok                 17.2   1790.5     28.1
deep verdict judge self-test                 ok                  1.2   1773.2      2.3
make check-promise                           ok                  0.0   1771.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1796.8      0.0
gradle build                                 ok                 90.4   1794.2      5.2
golden IR and Lean of the fixtures           ok                  3.8   1363.0      4.2
JDK model closure (35 roots)                 ok                  2.6   1355.3      1.8
make check-roles                             ok                  1.7   1366.6      0.7
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 30.0   1442.3     22.3     1.00     22.3         0/0ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 27.1   1439.2     20.0     1.00     20.0         0/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok                 24.7   1467.2     23.3     1.00     23.3         0/0ms
review fixtures: M1-T1d                      ok                  0.2   1467.7      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 65.2   1538.4     42.1
review fixtures: M2-T1a                      ok                 38.4   1655.6     33.8
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 45.3   1559.7     36.2
review fixtures: M2-T1e                      ok                  0.5   1569.4      0.2
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok                 40.6   1696.4     42.5     1.00     42.5         0/0ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 23.9   1411.9     22.1     1.00     22.1         0/0ms
review fixtures: M3-D2spike                  ok                 46.5   1473.3     39.5     1.00     39.5         0/0ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 20.9   1387.8     20.5     1.00     20.5         0/0ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 89.0   1628.2     23.2     1.00     23.2         0/0ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.4   1350.5      0.3     none      0.3         0/0ms
review fixtures: M3-T1a                      ok                  0.2   1349.9      0.1
review fixtures: M3-T1c                      ok                 22.3   1385.5     26.3     1.00     26.3         0/0ms
review fixtures: M3-T3a                      ok                  0.2   1350.2      0.1
review fixtures: M3-T3b                      ok                 34.9   1426.6     37.3     1.00     37.3         0/0ms
review fixtures: M3-T3c                      ok                 78.4   1616.9     45.7
review fixtures: M3-T4a                      ok                 63.7   1696.4     45.8     1.00     45.8         0/0ms
review fixtures: M3-T6                       ok                 31.1   1416.9     27.2     1.00     27.2         0/0ms
review fixtures: M4-F2                       ok                  0.4   1350.5      0.3
review fixtures: M4-F4                       ok                 26.2   1412.0     19.3
review fixtures: M4                          ok                  0.2   1350.6      0.1
review fixtures: M4-T15a                     ok                  0.1   1350.8      0.1
review fixtures: M4-T15b                     ok                  0.2   1351.0      0.2
review fixtures: M4-T16b                     ok                  8.7   1359.0      7.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.2   1351.0      0.1
review fixtures: M4-T1c                      ok                  0.2   1351.3      0.1
review fixtures: M4-T1d                      ok                  0.2   1351.3      0.1
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  1.6   1354.2      1.2
review fixtures: M4-T2b                      ok                  0.2   1351.4      0.1
review fixtures: M4-T3a                      ok                 34.4   1451.5     24.1     1.00     24.1         0/0ms
review fixtures: M4-T3b                      ok                  9.3   1364.8      6.8     none      6.8         0/0ms
review fixtures: M4-T4a                      ok                 65.6   1539.1     36.3     1.00     36.3         0/0ms
review fixtures: M4-T4b                      ok                 62.8   1632.4     40.4     1.00     40.4         0/0ms
review fixtures: M4-T6                       ok                  0.2   1351.8      0.2
review fixtures: M4-T8e                      ok                  0.2   1351.9      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 33.5   1473.0     23.5     1.00     23.5         0/0ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  8.4   1365.5      6.7
review fixtures: M5-t0warm                   ok                  8.9   1363.3      2.6     none      2.6         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 25.7   1391.4     16.9     1.00     16.9         0/0ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                 21.9   1385.5     14.3     1.00     14.3         0/0ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.5   1352.1      0.4
review fixtures: M5-T2a                      ok                 62.4   1514.2     33.2
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.2   1352.4      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.1   1352.5      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  4.8   1356.8      4.0     none      4.0         0/0ms
build of generated code                      ok                 76.9   1696.4     87.1
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  8.8   1568.7      7.1
determinism check (extract, lean twice, cmp) ok                 67.8   1696.3     42.4
near-miss quick (11 programs, all compilers) ok                  0.9   1350.2      1.0
diff --profile quick, fixtures + generated   ok                 81.1   1619.2    141.1
evidence --all                               ok                 70.0   1537.9    109.7
coverage rule (achates coverage)             ok                  1.8   1790.6      1.5
licenses of the public fixtures (achates licenses check) ok                  6.0   1790.6      4.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -    143.5
the gate's own shell                         accounting            -        -    123.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.0  cpu   1.5  factor 1.00
  at    103.5  took   2.4  cpu   1.7  factor 1.00
  at    126.0  took   2.4  cpu   1.7  factor 1.00
  at    148.4  took   2.4  cpu   1.8  factor 1.00
  at    170.9  took   3.1  cpu   1.8  factor 1.00
  at    194.0  took   3.5  cpu   1.9  factor 1.02
  at    217.6  took   3.1  cpu   1.8  factor 1.00
  at    240.7  took   3.7  cpu   1.9  factor 1.00
  at    264.6  took   4.4  cpu   1.8  factor 1.00
  at    289.0  took   3.8  cpu   1.8  factor 1.00
  at    312.9  took   4.3  cpu   1.9  factor 1.00
  at    337.2  took   2.4  cpu   1.7  factor 1.00
  at    359.7  took   2.9  cpu   1.8  factor 1.00
  at    382.7  took   2.6  cpu   1.7  factor 1.00
  at    405.4  took   2.4  cpu   1.8  factor 1.00
  at    427.9  took   2.4  cpu   1.7  factor 1.00
  at    450.4  took   1.3  cpu   1.7  factor 1.00
total ok wall=458.3 budget=600 limit=1800.0 C=1459.5 f=1.00 judged=1459.5 Q=4/1 S=2400.0
```


### Handoff, round 4

C1-S2-f4 moves to Done with **review requested (round 4)**. `docs/reviews/C1-S2-f4.md` starts `status: requested`, range `main...C1-S2-f4`, and names decision "C1-S2-f4, round 3, the person's fourth round" and note sections 21 to 26. Every earlier review remains verbatim below the new request, and all earlier build-note bytes remain above this round. Round 4 changes only the first bullet; relative to main, only L21's first two bullets differ. No frontend, Lean, fixture, golden, key, promise or trusted-record path changed in this builder round. The reviewer's round 4 and operator merge gate remain required. No push, merge or gate rerun.


## Round 5 — builder-trusted step 1 (2026-10-12)

Starting head `490efdbf`; review range `main...C1-S2-f4`, merge base `667c6c69`. Implements decision "C1-S2-f4, round 4, the person's fifth round" and `docs/notes/c1-s2-f4.md`, sections 27 to 31. The person's fifth round addresses F10 alone. The operator explicitly directed the architect's condition on the method's class-file code, rather than another list of links. All earlier build notes and gate tables remain verbatim above.

### Inspection and scope acceptance, round 5

Read the current C1 plan and task, PLAN §§3, 4, 6, 7, 8, 10.3 and 11.8, the round-4 review's F10 and the fifth-pass decision/derivation (sections 27 to 31). Inspected unchanged `JvmVerifier.verifierChoice`, `paths`, `link`, `execute` and `Scratch.loadClass`: version 50 is decided before measurement or definition; every link uses a fresh loader; the loader defines supertypes by postorder and counts P before every definition; verifier loads enter that same loader. `ConstantExtraction.read` and `OnlyD` define only D with the platform parent. `Lifter.candidates` uses these links, with refusal scanning before analysis and translation, and closure after it. `Flow.endsBlock`/`leaders`, `Translator`'s call-result handling, and `Graph.trivial`/`thread` retain the nop, adjacency and cycle behavior of the unchanged six cases. No new discrepancy with the prescribed round-5 changes was found. N1, N7 and N8 remain the separately recorded findings and are not repaired here.

Primary specification read: [JVMS §4.10.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.10.1) distinguishes type checking from version-50 failover; [§4.10.1.9, nop](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.10.1.9.nop) preserves the type state and supplies the exception state; [§4.10.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.10.2) verifies older code by data flow; [§5.4.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.1) permits verification to load additional classes without verifying them; [§6.5 nop](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.nop) preserves the operand stack. The precise pinned-JVM channels, probe placements, 827 methods / 757 classes, and W measurements are the architect's evidence in sections 27 to 31, not new measurements in this builder round.

Copied the item-1 fence directly from step 1 round 5 in `plan/C1-tasks.md`, removing only its three-space Markdown indentation and preserving blank lines. Acceptance command `python3 /tmp/c1-s2-f4-round5-accept.py`: **PASS**. It compares the first bullet to that fence, the second to `1fbbb940`, the class/cases and *Elsewhere*/*Other methods* to round 4, and every byte outside the first two bullets to main. Both the working comparison against main and `git diff -U0 main...HEAD -- docs/ir-spec.md` have one hunk `@@ -656,2 +656,14 @@`, entirely within L21's first two bullets. All other bytes, including 13.1, equal main. No frontend/Lean branch diff; this round changes only the four authorized record/text paths; all eight paths in `verified/trusted.toml` retain their recorded `c1-trusted-b` trees/blobs. `git diff --check` passes. Committed acceptance follows the implementation hook, before the single foreground gate.

### Ordinary implementation hook, round 5

The first ordinary commit hook finished every check ok, but exceeded only the total CPU share: **W97.3/180 s, C/f251.2/240.0 CPU s, Q4/1, f1.00**. Hook exit 1; no commit. Fresh unchanged IR **164/164** in 16 suites and emitter **121/121** in 20 suites pass with zero failures, errors or skips (latest report timestamps 2026-10-12 19:25:03 and 19:26:04 UTC). No test reads L21 unsuccessfully, and no step is ended at a limit. The warm ordinary-hook retry is permitted by CLAUDE.md; the operator explicitly reserves the timed slot and directs no wait for a host-load reading. Load immediately before that retry: **4.66 2.95 1.69**. No file is hidden or moved; no hook or comparison is changed.

First hook table:

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.0        -        -
gradle test (excluding deep, gate)           ok                 86.6    174.9      0.9
install the achates command                  ok                  0.2     87.4      0.3
achates fixtures lint                        ok                  0.6     87.1      0.7
achates fixtures build (--affected)          ok                  0.7     86.5      1.0
achates fixtures list                        ok                  0.9     85.7      1.1
golden IR and Lean of the fixtures (--affected) ok                  0.7     84.8      0.9
lake build AchatesExec                       ok                  0.1    176.7      0.0
achates diff --affected --profile smoke      ok                  0.5     84.0      0.6
gradle daemons                               accounting            -        -    236.6
the gate's own shell                         accounting            -        -      8.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.0  cpu   1.5  factor 1.00
  at     97.3  took   1.4  cpu   1.8  factor 1.00
total FAILED, over budget wall=97.3 budget=60 limit=180.0 C=251.2 f=1.00 judged=251.2 Q=4/1 S=240.0 (wall over the budget)
```


The allowed warm ordinary-hook retry **PASS**, exit 0: **W9.7/180 s, C/f10.9/240.0 CPU s**, Q4/1, f1.00. Implementation `4e259a6f` has the hook-added `Role: builder-trusted` trailer. No hook bypass.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.0        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2    174.1      0.3
achates fixtures lint                        ok                  0.5    173.9      0.7
achates fixtures build (--affected)          ok                  0.6    173.4      0.9
achates fixtures list                        ok                  0.8    172.7      1.0
golden IR and Lean of the fixtures (--affected) ok                  0.7    171.8      0.9
lake build AchatesExec                       ok                  0.1    176.6      0.0
achates diff --affected --profile smoke      ok                  0.5    171.1      0.6
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      6.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.2  cpu   1.7  factor 1.00
total ok wall=9.7 budget=60 limit=180.0 C=10.9 f=1.00 judged=10.9 Q=4/1 S=240.0
```

### Committed scope acceptance, round 5

`python3 /tmp/c1-s2-f4-round5-accept.py --committed`: **PASS** on `4e259a6f`, before the gate and again after it. The plan's item 1 is verbatim; the second bullet remains round 3's; the class (i) to (iv), six cases, *Elsewhere* and *Other methods* remain round 4's; every other byte, including 13.1, equals main. Both main comparisons have just `@@ -656,2 +656,14 @@` within L21's first two bullets. All eight trusted trees/blobs retain `c1-trusted-b`. No new discrepancy with the prescribed changes was found.

### Single foreground gate, round 5

One blocking foreground command, `make gate`, on committed implementation `4e259a6f`, with stdout/stderr captured at `/tmp/c1-s2-f4-round5-gate.log`: **PASS, make exit 0**. **W476.0/1800 s, C/f1465.4/2400.0 CPU s, Q4/1, f1.00.** All **109 check rows / 86 review sets** ok (70 fresh, 39 memoized; reviews: 48 fresh, 38 memoized). No set over cap, cancellation, unstarted step or wall-limit end. No gate rerun. The operator reserved this timed slot; no merge gate, operator sweep or deep run was started beside it. The architect's authorized short probes may run beside it. Host load observed before the gate: **3.11 2.77 1.68**; just after: **3.14 7.40 5.11**. These are observations, not a claim of a sampled peak or a discount: the judged factor is 1.00.

Goldens equal: **1,884 IR + 1,884 manifests + 9,732 Lean modules**. Quick conformance **125/125**; quick differential **14,157/14,157 methods**, **2,797,659 rows**, zero mismatch, error, timeout or crash (all 14,157 kept results). Evidence **12,239/12,239**, all **1,884 stored files equal**; determinism **1,227 fixtures**. M2-T2b runs fresh, all ok, **43.2 judged CPU s**, below its 60-second cap. IR **164/164** and emitter **121/121** passed fresh unchanged in the implementation hook. No product output, golden, fixture, key, promise or trusted-record file changed in this builder round.

Full gate table and probe readings (for triage's docs/runs record; builder-trusted does not edit that path):

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.0        -        -
install the achates command                  ok                  0.2   1795.8      0.3
achates fixtures lint                        ok                  0.6   1793.6      0.7
achates fixtures build                       ok                  2.4   1792.9      3.7
achates fixtures list                        ok                  1.0   1790.5      1.1
no forbidden keyword in AchatesExec          ok                  0.0   1789.4      0.0
mutation runner self-test                    ok                 16.5   1789.4     28.1
deep verdict judge self-test                 ok                  1.3   1772.8      2.4
make check-promise                           ok                  0.0   1771.5      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1796.6      0.0
gradle build                                 ok                 95.5   1793.7      5.3
golden IR and Lean of the fixtures           ok                  3.9   1340.4      4.3
JDK model closure (35 roots)                 ok                  2.1   1336.3      1.8
make check-roles                             ok                  1.5   1352.9      0.9
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 36.1   1458.0     22.3     1.00     22.3         0/0ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 27.9   1434.9     20.1     1.00     20.1         0/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok                 27.3   1458.1     23.4     1.00     23.4         0/0ms
review fixtures: M1-T1d                      ok                  0.3   1458.6      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 64.8   1596.2     42.3
review fixtures: M2-T1a                      ok                 51.5   1648.1     34.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 33.4   1468.7     35.5
review fixtures: M2-T1e                      ok                  0.4   1479.2      0.2
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok                 43.6   1691.8     43.2     1.00     43.2         0/0ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 26.9   1378.2     22.1     1.00     22.1         0/0ms
review fixtures: M3-D2spike                  ok                 49.5   1462.8     39.2     1.00     39.2         0/0ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 19.5   1359.8     20.3     1.00     20.3         0/0ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 73.1   1691.8     22.5     1.00     22.5         0/0ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.4   1332.8      0.3     none      0.3         0/0ms
review fixtures: M3-T1a                      ok                  0.2   1332.2      0.2
review fixtures: M3-T1c                      ok                 21.7   1374.8     26.5     1.00     26.5         0/0ms
review fixtures: M3-T3a                      ok                  0.2   1332.3      0.1
review fixtures: M3-T3b                      ok                 35.3   1421.7     37.5     1.00     37.5         0/0ms
review fixtures: M3-T3c                      ok                 62.3   1691.8     44.6
review fixtures: M3-T4a                      ok                 97.9   1556.7     46.8     1.00     46.8         0/0ms
review fixtures: M3-T6                       ok                 31.8   1406.9     27.4     1.00     27.4         0/0ms
review fixtures: M4-F2                       ok                  0.4   1332.9      0.3
review fixtures: M4-F4                       ok                 28.4   1394.1     19.3
review fixtures: M4                          ok                  0.2   1332.9      0.1
review fixtures: M4-T15a                     ok                  0.2   1333.2      0.1
review fixtures: M4-T15b                     ok                  0.2   1333.2      0.1
review fixtures: M4-T16b                     ok                  9.1   1345.2      7.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.2   1333.3      0.1
review fixtures: M4-T1c                      ok                  0.2   1333.5      0.1
review fixtures: M4-T1d                      ok                  0.2   1333.6      0.1
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  1.4   1336.0      1.2
review fixtures: M4-T2b                      ok                  0.2   1333.6      0.1
review fixtures: M4-T3a                      ok                 36.0   1430.4     24.3     1.00     24.3         0/0ms
review fixtures: M4-T3b                      ok                 10.3   1351.2      6.8     1.00      6.8         0/0ms
review fixtures: M4-T4a                      ok                 61.4   1618.4     36.5     1.00     36.4         0/0ms
review fixtures: M4-T4b                      ok                 73.1   1531.3     39.9     1.00     39.9         0/0ms
review fixtures: M4-T6                       ok                  0.2   1333.9      0.2
review fixtures: M4-T8e                      ok                  0.2   1333.9      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 34.6   1413.0     23.3     1.00     23.3         0/0ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                 10.4   1351.2      6.8
review fixtures: M5-t0warm                   ok                  8.4   1340.7      2.7     none      2.7         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 26.2   1386.2     16.7     1.00     16.7         0/0ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                 20.1   1365.6     13.9     1.00     13.9         0/0ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.6   1334.4      0.4
review fixtures: M5-T2a                      ok                 64.3   1543.7     33.3
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.3   1334.4      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.1   1334.7      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  5.1   1340.1      4.1     none      4.1         0/0ms
build of generated code                      ok                 77.8   1691.9     87.9
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  9.6   1478.5      7.1
determinism check (extract, lean twice, cmp) ok                 85.4   1629.3     44.9
near-miss quick (11 programs, all compilers) ok                  0.8   1332.5      1.0
diff --profile quick, fixtures + generated   ok                 89.4   1613.9    141.4
evidence --all                               ok                 61.5   1524.5    108.3
coverage rule (achates coverage)             ok                  2.6   1789.5      1.5
licenses of the public fixtures (achates licenses check) ok                  7.3   1789.4      4.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -    145.0
the gate's own shell                         accounting            -        -    125.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.2  cpu   1.6  factor 1.00
  at    108.1  took   1.7  cpu   1.7  factor 1.00
  at    129.9  took   2.7  cpu   1.8  factor 1.00
  at    152.7  took   2.6  cpu   1.8  factor 1.00
  at    175.4  took   3.6  cpu   1.8  factor 1.00
  at    199.1  took   3.9  cpu   1.9  factor 1.00
  at    223.1  took   4.8  cpu   1.9  factor 1.02
  at    248.0  took   3.5  cpu   1.8  factor 1.00
  at    271.5  took   3.0  cpu   1.8  factor 1.00
  at    294.6  took   3.4  cpu   1.7  factor 1.00
  at    318.1  took   3.7  cpu   1.9  factor 1.00
  at    341.8  took   3.0  cpu   1.8  factor 1.00
  at    364.9  took   2.7  cpu   1.7  factor 1.00
  at    387.6  took   2.9  cpu   1.7  factor 1.00
  at    410.5  took   3.0  cpu   1.8  factor 1.00
  at    433.6  took   2.8  cpu   1.7  factor 1.00
  at    456.4  took   2.3  cpu   1.7  factor 1.00
total ok wall=476.0 budget=600 limit=1800.0 C=1465.4 f=1.00 judged=1465.4 Q=4/1 S=2400.0
```

### Handoff, round 5

C1-S2-f4 moves from "Tasks in progress" to "Done this milestone" with **review requested (round 5)**. `docs/reviews/C1-S2-f4.md` begins `status: requested`, names `main...C1-S2-f4`, decision "C1-S2-f4, round 4, the person's fifth round" and note sections 27 to 31. Every earlier review stays verbatim below the new request. This round changes only L21's first bullet; relative to main, only its first two bullets differ, and the second remains round 3's. The final handoff commit goes through ordinary T0. The reviewer's round 5, the person's fifth, and then the operator's merge gate remain required; no reviewer verdict or merge is claimed. Never pushed.
