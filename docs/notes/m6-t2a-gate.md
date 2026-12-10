# M6-T2a: lane-T gate continuation, 2026-10-13

Builder-trusted continued the specification text at `ee9467fe2e19a02792b85317e62c4d9e658900ce` on branch
`M6-T2a`, inside this worktree. The container's cpuset is `0,2,4,6`;
`cpu.max` is `400000 100000`, so Q is 4/1. No host-load wait, merge,
new probe, count change, budget change or hook bypass. The foreground
command was `make gate`, with stdout/stderr copied to
`docs/notes/m6-t2a-gate-data/gate-1.log.gz` through `tee` with `pipefail`.
One run only; exit 0. The permitted depth-test retry was not needed.

## Acceptance and scope

The text's acceptance audit was rechecked before the gate: the historical
IR validator sections 10 through 10d and all section-11 examples remain
byte for byte against `8b24cf10`; the M5 naming/model/template slice and
ownership 5.2 remain byte for byte; the naming table has fourteen exact
rows, seven J and seven K; CP1 to CP4, P2k, One reading and the person's
part-(b) clause are present. `git diff --check` passed. The old text session's
T0 results are retained in `docs/notes/kotlin-unsigned.md`, section 5.
The normal final T0 is recorded below; the ordinary commit hook enforces
another T0 on the final commit.

This continuation changes status, review and run records only. The three
specifications remain exactly at `ee9467fe`. No product code, fixture,
golden or promise edit; no affected deep is required (PLAN 10.4). The
admitted row list still waits for its reviewed closure listing. The merge
waits for C1's close and the reviewer's verdict on the text.

## Gate result

**PASS, exit 0, first run.** All 110 check rows / 87 review sets ok
(71 fresh rows, 39 memoized); no failed row, set over cap, cancellation,
unstarted step or wall-limit end. Wall 198.1/1800 s; raw and judged CPU
698.4/2400.0 s; f1.00, Q4/1. Both text-sensitive readers `review/M1-T1a`
and `review/M5-T2a` passed fresh; `review/M6-T2a` passed fresh, wall 24.6 s,
judged CPU 15.4 s. No text-reader refusal and no depth-test failure.

Fixture lint: 1,227/1,227 valid; 1,884 built, zero errors. Determinism:
1,227/1,227 recorded passes. Quick differential: 14,157/14,157 methods,
2,797,659 rows, zero mismatches/errors, all 14,157 memoized. Evidence:
12,239/12,239 pass, zero pending/fail, 9,936 differential results read.
The full golden, JDK closure, conformance, coverage, license, role-path and
promise checks are all ok, as printed in the table. The milestone token
remains M5; this is an M6 text-task gate before the switch.

The complete stdout/stderr is stored losslessly as
`m6-t2a-gate-data/gate-1.log.gz` (read with `gzip -cd`),
raw SHA-256 `3f98f7cef72431449742dc5b605d3cf183e5c8031d3da20818e3b610a17ffce6`; the exact unchanged
table is `m6-t2a-gate-data/gate-1.table.txt`, reproduced below. Because
`docs/runs/**` belongs to triage and is outside builder-trusted's allowlist,
`m6-t2a-gate-runs.patch` supplies the M6 run entry for triage without a
direct edit of its file. No second gate is requested.

Review range: `main...M6-T2a`; main at the gate `4927fbcd1ea8c77e1fcd9a5d201abb47f2f2014a`,
merge base `9ad4c4a13b14d2314a9250e916c03bbcf290c759`, text `ee9467fe2e19a02792b85317e62c4d9e658900ce`. Step 0 was closed
by decision "M6-T2a-r3"; the three reviewer rounds remain verbatim in
`docs/reviews/M6-T2a.md` beneath the new request.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.6        -        -
install the achates command                  ok                  0.3   1797.7      0.1
achates fixtures lint                        ok                  1.0   1794.5      0.4
achates fixtures build                       ok                  1.7   1793.5      1.6
achates fixtures list                        ok                  0.5   1791.7      0.5
no forbidden keyword in AchatesExec          ok                  0.0   1791.2      0.0
mutation runner self-test                    ok                  6.8   1791.1     13.8
deep verdict judge self-test                 ok                  0.5   1784.3      1.1
make check-promise                           ok                  0.0   1783.8      0.0
lake build AchatesExec AchatesProof conformance ok                  7.4   1798.7     23.3
gradle build                                 ok                 45.4   1794.5      2.2
golden IR and Lean of the fixtures           ok                  2.2   1619.8      2.0
JDK model closure (35 roots)                 ok                  0.9   1613.8      0.9
make check-roles                             ok                  0.2   1634.0      0.2
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 15.3   1705.6      9.5     none      9.5       47/33ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 16.3   1704.0     10.8     none     10.8       44/30ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok                 15.9   1720.1     12.6     1.00     12.6       28/16ms
review fixtures: M1-T1d                      ok                  0.1   1731.3      0.0
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 14.9   1648.5     16.5
review fixtures: M2-T1a                      ok                 17.5   1749.0     16.5
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 14.3   1748.2     17.8
review fixtures: M2-T1e                      ok                  0.1   1751.5      0.0
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 11.3   1633.4     10.9     1.00     10.9        19/9ms
review fixtures: M3-D2spike                  ok                 17.8   1667.4     19.2     1.00     19.2        13/7ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                  6.9   1621.7      9.4     none      9.4         6/3ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 40.2   1733.7     11.0     1.00     11.0       63/42ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1610.5      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.0   1610.2      0.0
review fixtures: M3-T1c                      ok                  9.7   1631.5     13.9     1.00     13.9        15/8ms
review fixtures: M3-T3a                      ok                  0.0   1610.4      0.0
review fixtures: M3-T3b                      ok                 16.9   1647.1     19.0     1.00     19.0       22/13ms
review fixtures: M3-T3c                      ok                 19.4   1666.6     18.2
review fixtures: M3-T4a                      ok                 31.1   1751.3     22.7     1.00     22.7       20/13ms
review fixtures: M3-T6                       ok                 14.9   1646.6     13.8     1.00     13.8       22/13ms
review fixtures: M4-F2                       ok                  0.1   1610.5      0.1
review fixtures: M4-F4                       ok                 10.0   1630.0      7.9
review fixtures: M4                          ok                  0.0   1610.8      0.0
review fixtures: M4-T15a                     ok                  0.0   1610.8      0.0
review fixtures: M4-T15b                     ok                  0.0   1610.8      0.0
review fixtures: M4-T16b                     ok                  3.3   1614.3      3.4
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.1   1610.8      0.1
review fixtures: M4-T1c                      ok                  0.0   1611.1      0.0
review fixtures: M4-T1d                      ok                  0.0   1611.1      0.0
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  0.3   1611.3      0.4
review fixtures: M4-T2b                      ok                  0.0   1611.3      0.0
review fixtures: M4-T3a                      ok                 23.7   1690.5     13.0     1.00     13.0       76/50ms
review fixtures: M4-T3b                      ok                  2.7   1614.3      2.6     none      2.6         1/1ms
review fixtures: M4-T4a                      ok                 23.1   1687.4     17.3     1.00     17.3       71/49ms
review fixtures: M4-T4b                      ok                 19.7   1668.5     18.8     1.00     18.8        13/7ms
review fixtures: M4-T6                       ok                  0.1   1611.5      0.0
review fixtures: M4-T8e                      ok                  0.0   1611.5      0.0
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 15.4   1649.5     11.8     1.00     11.8       18/13ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  2.1   1614.7      2.1
review fixtures: M5-t0warm                   ok                  3.4   1617.3      1.3     none      1.3         1/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 11.7   1633.6      8.3     1.00      8.3        19/9ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                  7.3   1621.7      6.6     none      6.6         6/3ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.2   1612.0      0.2
review fixtures: M5-T2a                      ok                 17.3   1664.1     15.8
review fixtures: M5-T2b                      ok                  7.5   1621.9      5.7     1.00      5.7         6/3ms
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.0   1612.2      0.0
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1612.4      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.6   1612.8      2.0     none      2.0         0/0ms
review fixtures: M6-T2a                      ok                 24.6   1693.4     15.4     1.00     15.4       82/53ms
build of generated code                      ok                 30.4   1751.5     37.2
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  3.1   1751.5      3.7
determinism check (extract, lean twice, cmp) ok                 25.3   1731.1     16.4
near-miss quick (11 programs, all compilers) ok                  0.4   1610.5      0.6
diff --profile quick, fixtures + generated   ok                 30.2   1720.9     60.8
evidence --all                               ok                 22.6   1690.1     47.6
coverage rule (achates coverage)             ok                  0.7   1791.2      0.7
licenses of the public fixtures (achates licenses check) ok                  2.5   1791.2      2.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -     70.1
the gate's own shell                         accounting            -        -     54.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at     48.4  took   0.9  cpu   0.9  factor 1.00
  at     69.4  took   1.4  cpu   0.9  factor 1.00
  at     90.8  took   1.9  cpu   0.9  factor 1.00
  at    112.7  took   1.9  cpu   0.9  factor 1.00
  at    134.6  took   0.9  cpu   0.8  factor 1.00
  at    155.6  took   1.4  cpu   0.9  factor 1.00
  at    177.0  took   1.0  cpu   0.9  factor 1.00
total ok wall=198.1 budget=600 limit=1800.0 C=698.4 f=1.00 judged=698.4 Q=4/1 S=2400.0
```

## Final T0 and commit

Foreground `make t0`: **PASS, exit 0**, wall 4.2/180 s, judged CPU
4.8/240.0 s, f1.00, Q4/1. Every row ok; Gradle tests memoized on the
unchanged implementation; lint 1,227/1,227 valid, no affected fixture,
golden or differential, Lean build successful. No retry or bypass.
`git diff --cached --check`, the staged builder-trusted path check and
`git apply --check docs/notes/m6-t2a-gate-runs.patch` pass. The ordinary
commit hook must pass its own T0; it is not bypassed.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.6        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.1    177.5      0.1
achates fixtures lint                        ok                  0.2    177.3      0.3
achates fixtures build (--affected)          ok                  0.3    177.1      0.4
achates fixtures list                        ok                  0.3    176.8      0.5
golden IR and Lean of the fixtures (--affected) ok                  0.2    176.4      0.4
lake build AchatesExec                       ok                  0.1    178.7      0.0
achates diff --affected --profile smoke      ok                  0.1    176.1      0.2
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      2.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
total ok wall=4.2 budget=60 limit=180.0 C=4.8 f=1.00 judged=4.8 Q=4/1 S=240.0
```
