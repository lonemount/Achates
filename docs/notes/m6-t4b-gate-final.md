# M6-T4b — final lane-T gate and round-1 handoff

2026-10-19, builder-trusted, on `0699761a`, main `53511791`.
This continues the four blocked gate records after the reviewer's all-set
compatibility step. No source, fixture, golden, patch, assumption word,
comparison rule, count, budget, CPU share, limit or hook changes here.

## Resources and acceptance

The first command verified `nproc` 4 and `cpuset.cpus.effective` `0,2,4,6`.
`cpu.max` was `400000 100000`; `memory.max` was 7 GiB. Nothing else timed
beside the one foreground `make gate` in this session. Resource and load
samples: `m6-t4b-lane-t/gate-final-resources.txt`.

The gate **PASS, exit 0**: `total ok`, W350.3/600 s (limit1800),
C952.1, f1.00, judged952.1/2400 CPU s, Q4/1. All 122 check rows,
including all 99 review sets, passed; 40 check rows (39 review sets and
Gradle build) were memoized. No set exceeded its cap, no step was
cancelled or ended by the wall limit, and the tier was within its CPU share.
The full output is `m6-t4b-lane-t/gate-final.log.gz`; the complete table
below retains the memoization and per-set accounting. There was no rerun.

The acceptance records already passed on this implementation remain in
`m6-t4b-lane-t.md`: five-module tests, 1,618 regular tests with zero
failures/errors/skips, and R6 `bin/achates mutate --check-planting
--one-per-path --tier quick`, all eight paths. Neither was repeated.
The lane-S record also retains its 24 gateTest cases. The final gate's
Gradle row is explicitly memoized, not a fresh module-test execution.

The final gate establishes:

- All four earlier blocked review rows are green: `M2-T1e`, `M5-F3b`,
  `M5-F3a`, `M4-T16d` (the last W24.4 s, C13.1, f1.08, judged12.1).
- Goldens: 1,910 IR documents and manifests and 9,870 Lean modules equal;
  1,910 evidence files equal, none stale or missing.
- Quick conformance: 125 operations, zero failed, timeouts or crashes.
- Quick differential: 14,189 methods in 1,338 units, all pass; 2,805,442
  rows, zero mismatches, timeouts, crashes or errors (all methods memoized).
- Evidence: 12,312 methods, all pass, zero pending/fail; 9,968 stored
  differential results read.
- Near-miss quick: 33 exact-code rejections, 1,143 accepted controls/support
  methods, zero failures. Generated-code and runtime/proof/conformance
  builds, determinism, model closure, coverage, roles and licenses all pass.

## Done and review scope

M6-T4b moves to Done this milestone. Its affected deep has not run here:
**its affected deep is a stack's (M6-W<n>)**, by the person's continuation,
decision M6-runs item 1(a), and the plan's stack rule. The lifter still
produces none of the new forms, so no activation or golden moves here.
Missing independent activation fixtures remain recorded in
`m6-t4b-consumers.md`: a node root from a final-variant callee result,
mutation/read through two narrowed aliases, and an unreachable sibling-field
write.

`docs/reviews/M6-T4b.md` requests round 1 over `main...M6-T4b`, implementing
PLAN 3, 6–8; ir-spec 2.6.1, 3.2.4, 3.3, 4.1, 6.1 and 10f; ownership 3.1
and section 8 item 7; naming's “Closed class trees”. All reviewer-step
records are retained verbatim, with F1 and F2 and their pins left for round 1.
The four earlier red gates remain historical records in the lane-T notes.

`docs/runs/` belongs to triage under `agents/paths.toml`; the companion
`m6-t4b-gate-final-runs.patch` supplies the T1 record for `docs/runs/M6.md`
without writing outside builder-trusted's allowlist.

## Commit validation

After the final STATUS edit, the required once-only foreground command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed,
exit 0, W2.367 s (shell user0.711/sys0.060 s, excluding daemon CPU).
Output: `m6-t4b-lane-t/root-final.log`. No MutationNativeTraceTest failure
was observed.

Foreground `make t0` passed before committing, exit 0: W5.8/60 s,
limit180 s, C7.2/f1.00, judged7.2/240 CPU s, Q4/1, every row ok
(the Gradle row memoized; these records affect no fixture or result).
Output: `m6-t4b-lane-t/t0-final.log.gz`. The unchanged commit hook also
runs `make t0`. No bypass is permitted.

## Complete gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  1.6   1797.3      1.7
achates fixtures lint                        ok                  0.3   1794.7      0.4
achates fixtures build                       ok                  0.8   1794.3      1.7
achates fixtures list                        ok                  0.4   1793.5      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1793.0      0.0
mutation runner self-test                    ok                 19.0   1793.0     49.1
deep verdict judge self-test                 ok                  0.3   1774.0      1.0
make check-promise                           ok                  0.0   1773.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.8      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                  1.7   1573.3      2.1
JDK model closure (35 roots)                 ok                  1.1   1566.7      1.0
make check-roles                             ok                  0.8   1600.3      0.4
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok                  7.7   1575.0      7.3     none      7.3         6/4ms
review fixtures: C1-S5-f1                    ok                 32.8   1664.6     19.6     1.11     17.5     122/104ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 15.3   1708.2     11.1     none     11.1         1/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.1   1711.1      0.0
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 25.9   1633.9     20.5
review fixtures: M2-T1a                      ok                  0.1   1711.6      0.0
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.1   1711.3      0.0
review fixtures: M2-T1e                      ok                  0.1   1711.6      0.0
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 16.6   1656.0     12.1     1.11     10.8       60/54ms
review fixtures: M3-D2spike                  ok                 30.2   1686.4     20.9     1.11     18.8       77/55ms
review fixtures: M3-R2                       ok                 12.9   1607.1     11.1     1.05     10.5       19/12ms
review fixtures: M3-S1                       ok                  7.4   1607.9      9.5     1.05      9.0        10/7ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 46.0   1710.9     12.3     1.06     11.6       49/28ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.1   1521.1      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 10.9   1519.8     19.6
review fixtures: M3-T1c                      ok                  9.4   1594.0     14.1     none     14.1         8/4ms
review fixtures: M3-T3a                      ok                 11.7   1520.7     12.3
review fixtures: M3-T3b                      ok                 25.0   1659.1     20.5     1.11     18.3       91/76ms
review fixtures: M3-T3c                      ok                 28.2   1564.8     26.9
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 33.6   1692.8     21.6     1.11     19.5       70/48ms
review fixtures: M4-F2                       ok                  0.2   1521.6      0.2
review fixtures: M4-F4                       ok                 10.1   1522.0      9.1
review fixtures: M4                          ok                  4.1   1524.0      4.4
review fixtures: M4-T15a                     ok                  3.3   1525.1      3.3
review fixtures: M4-T15b                     ok                  4.8   1526.9      4.7
review fixtures: M4-T16b                     ok                  3.8   1528.0      3.8
review fixtures: M4-T16c                     ok                  8.1   1577.6      7.6     none      7.6         5/4ms
review fixtures: M4-T16d                     ok                 24.4   1639.2     13.1     1.08     12.1       75/51ms
review fixtures: M4-T1a                      ok                  2.9   1531.0      2.9
review fixtures: M4-T1c                      ok                  4.3   1535.5      4.2
review fixtures: M4-T1d                      ok                 11.3   1536.6     11.4
review fixtures: M4-T1e                      ok                  4.5   1571.5      4.3     none      4.3         5/3ms
review fixtures: M4-T2a                      ok                 12.7   1539.8     12.1
review fixtures: M4-T2b                      ok                 21.6   1542.5     20.5
review fixtures: M4-T3a                      ok                 15.6   1611.4     12.5     1.05     11.8       23/15ms
review fixtures: M4-T3b                      ok                  2.9   1567.2      2.9     none      2.9         4/2ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok                  9.4   1545.2      9.7
review fixtures: M4-T8e                      ok                  0.1   1545.4      0.0
review fixtures: M5-deeprow-f1               ok                  9.1   1582.5      9.0     1.09      8.2         7/3ms
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 14.3   1595.7     12.1     none     12.1        10/5ms
review fixtures: M5-F3b-f1                   ok                  2.6   1567.6      2.8     none      2.8         3/1ms
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                 18.2   1565.5     17.1
review fixtures: M5-t0warm                   ok                  3.3   1581.1      1.3     1.09      1.2         5/2ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                  9.3   1584.4      8.4     1.09      7.7         7/3ms
review fixtures: M5-T1b                      ok                  3.1   1569.4      3.1     none      3.1         5/2ms
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                 11.3   1614.7      7.6     none      7.6       25/17ms
review fixtures: M5-T1d                      ok                 12.6   1590.9     10.9     1.09      9.9        11/5ms
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  7.0   1547.0      7.0
review fixtures: M5-T2a                      ok                 19.6   1562.3     18.2
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.2   1562.7      0.1
review fixtures: M5-T2-f1                    ok                  8.4   1578.2      9.0     none      9.0         5/4ms
review fixtures: M5-T7b                      ok                  0.0   1563.0      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.0   1569.6      2.0     none      2.0         3/1ms
review fixtures: M6-F1                       ok                 20.0   1631.5     12.4     1.08     11.5       61/41ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.6   1563.6      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                 18.6   1564.0     20.6
review fixtures: M6-T3a                      ok                  8.3   1599.3      7.9     none      7.9        10/5ms
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b                      ok                 10.6   1593.2      9.2     none      9.2         7/4ms
review fixtures: M6-T5                       ok                  2.3   1566.1      2.3     none      2.3         2/0ms
build of generated code                      ok                 29.9   1711.6     38.8
keys: the proof's reading of the reports     ok                  9.8   1603.2     10.4
conformance --profile quick                  ok                  3.3   1711.6      3.8
determinism check (extract, lean twice, cmp) ok                 24.8   1711.4     25.3
near-miss quick (11 programs, all compilers) ok                  2.1   1520.9      1.9
diff --profile quick, fixtures + generated   ok                 40.7   1681.7     78.9
evidence --all                               ok                 33.6   1640.9     65.1
coverage rule (achates coverage)             ok                  1.0   1793.0      0.8
licenses of the public fixtures (achates licenses check) ok                  2.5   1793.0      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 51.7   1502.4     22.3     none     22.3         0/0ms
gradle daemons                               accounting            -        -     18.3
the gate's own shell                         accounting            -        -     94.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at     88.3  took   1.0  cpu   0.8  factor 1.06
  at    109.4  took   2.8  cpu   0.9  factor 1.16
  at    132.2  took   2.0  cpu   0.9  factor 1.11
  at    154.3  took   1.8  cpu   0.9  factor 1.11
  at    176.2  took   1.5  cpu   0.9  factor 1.08
  at    197.8  took   1.0  cpu   0.8  factor 1.05
  at    218.8  took   0.9  cpu   0.9  factor 1.09
  at    239.8  took   1.2  cpu   0.8  factor 1.05
  at    261.1  took   1.0  cpu   0.8  factor 1.05
  at    282.1  took   0.9  cpu   0.8  factor 1.02
total ok wall=350.3 budget=600 limit=1800.0 C=952.1 f=1.00 judged=952.1 Q=4/1 S=2400.0
```
