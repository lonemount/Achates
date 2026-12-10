# M6-T1a repaired text gate and review handoff — 2026-10-13

**Verdict: PASS, make exit 0.** One foreground `make gate` on text repair
`69acdf35`, branch/worktree M6-T1a, local main `9ad4c4a1`. All **111 check
rows / 87 review sets** are ok: 71 fresh and 40 memoized. W **232.7/1800 s**,
raw and judged C/f **695.5/2400 CPU s**, Q **4/1**, f **1.00** throughout.
No failed check, set over cap, cancellation or wall-limit end; no second gate.
The frozen sole-depth-failure retry exception was not needed.

## Scope and command

The container reads `cpuset.cpus.effective` **0,2,4,6** and `cpu.max`
**400000 100000**, the person's four fast cores on lane T. The person supplied
this gap between the other builder's timed steps; no host-load wait was made.
Readings sampled during this run were 2.43, 7.00, 9.79 and 11.69 (1-minute
host load); these are samples, not a measured maximum. The tier's unchanged
probe judged f1.00 at every reading.

```sh
set -o pipefail
make gate 2>&1 | tee docs/notes/m6-t1a-repaired-gate.log
```

The shell did not background the gate. Its own unchanged worker pool explains
background-step labels in its output. Complete stdout/stderr:
[m6-t1a-repaired-gate.log](m6-t1a-repaired-gate.log); unchanged final table and
probe readings: [m6-t1a-repaired-gate-table.txt](m6-t1a-repaired-gate-table.txt).
The text task has no separate acceptance executable: "Every text task" item 2
requires the ordinary T0/hook and this gate, now completed.

## Validation and preserved scope

Full goldens equal: **1,884 IR + 1,884 manifests + 9,732 Lean**.
Determinism: **1,227/1,227 fixtures**. Quick differential: **14,157 methods**,
**2,797,659 rows**, zero failures/mismatches/errors, all 14,157 results memoized.
Evidence: **12,239/12,239**, zero pending/fail, 9,936 differential results read.
Conformance: **125/125 operations**, zero failures. Runtime/proofs/conformance
build, generated code, coverage, license, promise, roles and all self-check rows
pass. The existing IR JUnit XML totals 164 tests with zero failures/errors/skips;
DepthTest totals 22, also zero failures/errors/skips. Those XML timestamps
predate this gate; they are not claimed as newly executed tests.

The formatting repair's independent readers all pass fresh in this gate:
M1-T1a 12.4 CPU s, M2-T1a 17.0 CPU s and M4-T3b 2.7 CPU s. The new step-0
set M6-T1a passes at 37.1 CPU s. The old red gate on `fdb3881c` remains red and
retained in [m6-t1a-gate.md](m6-t1a-gate.md); this is the specifically requested
post-repair gate, not a replay to discard that record.

Read-only checks confirm all **36 IR JSON blocks and three ownership JSON
blocks** equal their pre-text (`3e9043ca`) bytes. The branch diff changes no
trusted implementation/runtime, golden, ProofRegression, Aeneas or promise path.
No source/test, stack/JVM flag, cap, budget, input count, governance file or
comparison changes here; no main merge, store cleanup or push.

## Handoff and run-log ownership

`STATUS.md` moves the task to **Done this milestone**, with a line starting
`M6-T1a` and naming no other task. `docs/reviews/M6-T1a.md` starts
**`status: requested`**, requests `main...M6-T1a`, names the text's sections and
decision **"M6-T1a-r2"**. The three step-0 rounds remain byte for byte below
that request (SHA256 from the round-3 heading through EOF:
`b42f1d238c8f032703d1c4b9ad9ae16e9e5b0213d05bd790967c32094d8cc183`). **R3-N1 stays open for the architect**; no hidden-marker
mapping or arity exception is added. Merge waits for C1's close and text approval.

The builder-trusted allowlist excludes `docs/runs/**`. As `docs/runs/README.md`
directs, the tier result is in STATUS. The combined transport patch
[m6-t1a-repaired-gate-runs.patch](m6-t1a-repaired-gate-runs.patch) supplies triage
both the earlier failed gate entry and this entry, with both complete unchanged
tables, for `docs/runs/M6.md`. It includes the earlier pending patch's entry
verbatim; apply this combined patch rather than applying both creation patches.
No runs file is edited by this session.

Final foreground `make t0`: **PASS, exit 0**, W4.4/180 s,
C/f4.9/240 CPU s, Q4/1, f1.00; all check rows ok, Gradle tests memoized,
no affected fixtures/methods. Complete output/table:
[m6-t1a-repaired-gate-t0.log](m6-t1a-repaired-gate-t0.log).
The ordinary commit hook enforces T0 again; it is not bypassed.

## Gate table (unchanged)

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.6        -        -
install the achates command                  ok                  0.1   1798.4      0.1
achates fixtures lint                        ok                  0.2   1797.4      0.3
achates fixtures build                       ok                  0.8   1797.1      1.7
achates fixtures list                        ok                  0.3   1796.3      0.5
no forbidden keyword in AchatesExec          ok                  0.0   1795.9      0.0
mutation runner self-test                    ok                  6.6   1795.8     13.5
deep verdict judge self-test                 ok                  0.4   1789.2      1.1
make check-promise                           ok                  0.0   1788.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.7      0.0
gradle build                                 ok                 43.2   1797.4      2.1
golden IR and Lean of the fixtures           ok                  1.7   1582.1      2.0
JDK model closure (35 roots)                 ok                  1.0   1577.3      0.9
make check-roles                             ok                  1.0   1601.5      0.3
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 11.8   1735.0      9.4     1.00      9.4         2/1ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 13.4   1732.8     10.6     1.00     10.6         4/2ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok                 17.4   1750.5     12.4     1.00     12.4         1/0ms
review fixtures: M1-T1d                      ok                  0.4   1751.1      0.0
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 17.8   1629.5     16.5
review fixtures: M2-T1a                      ok                 25.7   1754.1     17.0
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 19.8   1754.9     18.5
review fixtures: M2-T1e                      ok                  0.1   1755.3      0.0
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 10.0   1592.3     10.8     none     10.8        11/9ms
review fixtures: M3-D2spike                  ok                 25.0   1637.2     19.5     1.00     19.5         9/5ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                  7.7   1591.1      9.5     none      9.5         9/7ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 48.5   1668.7     10.9     1.00     10.9         0/0ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.1   1575.1      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.0   1574.8      0.0
review fixtures: M3-T1c                      ok                  9.9   1611.5     14.1     1.00     14.1       22/15ms
review fixtures: M3-T3a                      ok                  0.0   1575.0      0.0
review fixtures: M3-T3b                      ok                 17.5   1609.9     19.1     1.00     19.1       37/26ms
review fixtures: M3-T3c                      ok                 24.4   1620.0     18.3
review fixtures: M3-T4a                      ok                 56.0   1723.0     23.6     1.00     23.6         3/1ms
review fixtures: M3-T6                       ok                 14.6   1600.3     13.8     none     13.8       22/14ms
review fixtures: M4-F2                       ok                  0.1   1575.3      0.1
review fixtures: M4-F4                       ok                  8.2   1585.6      8.0
review fixtures: M4                          ok                  0.0   1575.3      0.0
review fixtures: M4-T15a                     ok                  0.0   1575.3      0.0
review fixtures: M4-T15b                     ok                  0.1   1575.5      0.0
review fixtures: M4-T16b                     ok                  2.9   1577.3      3.4
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.0   1575.5      0.0
review fixtures: M4-T1c                      ok                  0.0   1575.7      0.0
review fixtures: M4-T1d                      ok                  0.0   1575.8      0.0
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  0.3   1575.8      0.4
review fixtures: M4-T2b                      ok                  0.0   1576.0      0.0
review fixtures: M4-T3a                      ok                 30.8   1658.8     13.3     1.00     13.3         0/0ms
review fixtures: M4-T3b                      ok                  2.8   1580.2      2.7     1.00      2.7         3/3ms
review fixtures: M4-T4a                      ok                 29.4   1666.8     17.8     1.00     17.8         0/0ms
review fixtures: M4-T4b                      ok                 27.1   1728.2     19.5     1.00     19.5         4/2ms
review fixtures: M4-T6                       ok                  0.0   1576.0      0.0
review fixtures: M4-T8e                      ok                  0.0   1576.2      0.0
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 17.7   1627.8     11.9     1.00     11.9        10/6ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  2.1   1579.2      2.1
review fixtures: M5-t0warm                   ok                  4.0   1583.3      1.3     1.00      1.3         5/2ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 10.8   1595.4      8.3     none      8.3        14/9ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                  6.4   1584.3      6.7     1.00      6.7         8/7ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.2   1576.4      0.2
review fixtures: M5-T2a                      ok                 20.6   1612.0     15.9
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.0   1576.6      0.0
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1576.9      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.7   1577.7      2.0     none      2.0         1/0ms
review fixtures: M6-T1a                      ok                 58.2   1719.1     37.1
build of generated code                      ok                 46.7   1755.3     38.3
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  3.9   1755.3      3.7
determinism check (extract, lean twice, cmp) ok                 42.1   1701.1     16.9
near-miss quick (11 programs, all compilers) ok                  0.5   1575.0      0.6
diff --profile quick, fixtures + generated   ok                 39.4   1708.4     61.4
evidence --all                               ok                 30.9   1660.7     49.1
coverage rule (achates coverage)             ok                  0.8   1795.9      0.7
licenses of the public fixtures (achates licenses check) ok                  3.3   1795.9      2.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -     67.9
the gate's own shell                         accounting            -        -     53.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at     44.6  took   1.1  cpu   0.9  factor 1.00
  at     65.8  took   1.6  cpu   0.9  factor 1.00
  at     87.5  took   2.0  cpu   0.9  factor 1.00
  at    109.6  took   2.6  cpu   0.9  factor 1.00
  at    132.2  took   1.8  cpu   0.9  factor 1.00
  at    154.1  took   2.3  cpu   0.9  factor 1.00
  at    176.4  took   1.3  cpu   0.9  factor 1.00
  at    197.7  took   1.2  cpu   0.9  factor 1.00
  at    218.9  took   0.9  cpu   0.8  factor 1.00
total ok wall=232.7 budget=600 limit=1800.0 C=695.5 f=1.00 judged=695.5 Q=4/1 S=2400.0
```
