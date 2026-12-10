# M6-T5 — lane-T completion gate

2026-10-13, builder-trusted, catalog head `7132b752`, base `main` `9ad4c4a1`, review range `main...M6-T5`. The documented acceptance command passes: **46 declared class-file methods = 46 complete catalog rows**, exact descriptors once; three modeled, zero additional no-ops, 43 rejected. The prior uncached build and byte-identical census reproduction remain the evidence; neither was repeated in the lane-T continuation.

One foreground `make gate`, **PASS, exit 0**, on lane T: cpuset **0,2,4,6**, quota four cores (`cpu.max=400000 100000`), 7 GiB. W **114.1/1800 s**, raw and judged C/f **324.6/2400.0 CPU s**, f **1.00**, Q **4/1**. All **109 check rows / 86 review sets** ok (50 nonmemoized, 59 memoized); no cap failure, cancellation or wall-limit end. Operator-confirmed gap between C1's runs, with no other timed work beside it; no host-load wait and no gate rerun.

Full goldens equal: **1,884 IR + 1,884 manifests + 9,732 Lean modules**. Conformance **125/125**, no timeout/crash/unrun row; determinism **1,227/1,227 fixtures**; differential **14,157/14,157 methods**, **2,797,659 rows**, all memoized, zero mismatch/error/timeout/crash; evidence **12,239/12,239 methods**, all **1,884 stored results equal**; coverage **765/765 requirements**; public licenses **104/104**. The milestone token stays M5 until the planned switch.

The catalog is Done on this branch, with `docs/reviews/M6-T5.md` **status: requested**. Its classifications are read with the nullable text as the plan requires; merge waits for C1's close (phase C). The historical availability-example correction stays under “Needs a human” with the architect/person. This is a note-only branch; no trusted component changed, so no affected deep is required (PLAN §10.4).

Command started **2026-10-13T19:23:29Z**, ended **2026-10-13T19:25:24Z**, exact catalog head `7132b7521a8fc1820399ea4af0b39ef1ad11ed25`. Full stdout/stderr: [gate.txt](kotlin-intrinsics/gate.txt).

The builder-trusted allowlist excludes `docs/runs/**`. [m6-t5-runs.patch](m6-t5-runs.patch) supplies the complete run-record text and table for triage's `docs/runs/M6.md`, which does not yet exist in this tree. The patch is checked for applicability without applying it. No runs path was edited by this role.

```sh
python3 docs/notes/kotlin-intrinsics/check.py frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar
make gate
```

Acceptance stdout (also retained in `kotlin-intrinsics/acceptance.txt`):

```text
class_method_count=46 catalog_rows=46 exact_descriptors=PASS filled_columns=PASS
classifications: modeled=3 no-op-under-assumptions-only=0 rejected=43; census and oldest-release columns=PASS
```

Complete gate table and probe readings:

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.6        -        -
install the achates command                  ok                  0.3   1797.6      0.1
achates fixtures lint                        ok                  0.6   1794.2      0.3
achates fixtures build                       ok                  2.3   1793.5      1.8
achates fixtures list                        ok                  0.5   1791.2      0.5
no forbidden keyword in AchatesExec          ok                  0.0   1790.7      0.0
mutation runner self-test                    ok                  4.2   1790.7     12.0
deep verdict judge self-test                 ok                  0.3   1786.4      1.0
make check-promise                           ok                  0.0   1786.0      0.0
lake build AchatesExec AchatesProof conformance ok                  8.0   1798.7     27.1
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                  2.2   1728.6      2.0
JDK model closure (35 roots)                 ok                  0.9   1719.1      0.9
make check-roles                             ok                  0.1   1734.8      0.0
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.1   1751.1      0.0
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                  1.1   1736.0      0.8
review fixtures: M2-T1a                      ok                  0.1   1751.3      0.0
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.1   1751.1      0.0
review fixtures: M2-T1e                      ok                  0.1   1751.3      0.0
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
review fixtures: M3-T1a                      ok                  0.0   1716.8      0.0
review fixtures: M3-T1c                      ok                 12.8   1734.5     14.4     1.00     14.4         4/2ms
review fixtures: M3-T3a                      ok                  0.0   1717.0      0.0
review fixtures: M3-T3b                      ok                 29.1   1748.4     19.6     1.00     19.6         6/3ms
review fixtures: M3-T3c                      ok                  2.4   1721.6      1.3
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok                  0.1   1717.2      0.1
review fixtures: M4-F4                       ok                  0.2   1717.3      0.2
review fixtures: M4                          ok                  0.1   1717.5      0.0
review fixtures: M4-T15a                     ok                  0.0   1717.5      0.0
review fixtures: M4-T15b                     ok                  0.1   1717.5      0.0
review fixtures: M4-T16b                     ok                  0.0   1717.7      0.0
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.1   1717.7      0.1
review fixtures: M4-T1c                      ok                  0.1   1718.0      0.0
review fixtures: M4-T1d                      ok                  0.1   1718.0      0.1
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  0.4   1718.0      0.4
review fixtures: M4-T2b                      ok                  0.1   1718.2      0.0
review fixtures: M4-T3a                      ok                 14.7   1750.8     12.7     1.00     12.7         2/1ms
review fixtures: M4-T3b                      ok (memoized)       0.0        -        -
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok                  0.1   1718.2      0.0
review fixtures: M4-T8e                      ok                  0.1   1718.5      0.0
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  3.4   1722.2      2.2
review fixtures: M5-t0warm                   ok (memoized)       0.0        -        -
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.2   1718.7      0.2
review fixtures: M5-T2a                      ok                  0.0   1718.7      0.0
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.0   1718.9      0.0
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok (memoized)       0.0        -        -
review fixtures: M5-T8-f1                    ok                  3.8   1726.1      2.3     none      2.3         0/0ms
build of generated code                      ok                 32.2   1751.4     37.8
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  2.8   1751.3      3.7
determinism check (extract, lean twice, cmp) ok                 22.1   1750.9     16.0
near-miss quick (11 programs, all compilers) ok                  0.4   1717.2      0.5
diff --profile quick, fixtures + generated   ok                 17.7   1718.9     58.3
evidence --all                               ok                 12.7   1701.0     45.4
coverage rule (achates coverage)             ok                  0.7   1790.7      0.7
licenses of the public fixtures (achates licenses check) ok                  2.2   1790.7      2.1
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -      7.5
the gate's own shell                         accounting            -        -     49.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at     48.6  took   1.0  cpu   0.8  factor 1.00
  at     69.6  took   1.6  cpu   0.9  factor 1.00
  at     91.2  took   0.9  cpu   0.9  factor 1.00
total ok wall=114.1 budget=600 limit=1800.0 C=324.6 f=1.00 judged=324.6 Q=4/1 S=2400.0
```

## Completion T0

Foreground `make t0` **PASS, exit 0** before the completion commit: W4.1/180 s, C/f4.8/240.0 CPU s, Q4/1, f1.00; every row ok. The normal pre-commit hook enforces T0 again; no hook is bypassed.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.6        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.1    177.5      0.1
achates fixtures lint                        ok                  0.2    177.4      0.3
achates fixtures build (--affected)          ok                  0.3    177.1      0.4
achates fixtures list                        ok                  0.3    176.8      0.5
golden IR and Lean of the fixtures (--affected) ok                  0.2    176.4      0.4
lake build AchatesExec                       ok                  0.1    178.7      0.0
achates diff --affected --profile smoke      ok                  0.1    176.1      0.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      2.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
total ok wall=4.1 budget=60 limit=180.0 C=4.8 f=1.00 judged=4.8 Q=4/1 S=240.0
```
