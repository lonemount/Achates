# M6-T4a — lane T gate and text-review handoff

Builder-trusted, 2026-10-13 UTC, branch `M6-T4a`, tested HEAD `84856746` after text `13e5cef3`; main `4927fbcd`. Approved input: the fourth redesign and step-0 round 5. The five step-0 rounds remain intact in `docs/reviews/M6-T4a.md`.

## Gate

One foreground `make gate`, **PASS, exit 0**: W194.7/1800 s, raw/judged CPU686.4/2400 s, Q4/1, f1.00. All **110 check rows / 87 review sets** ok (71 fresh rows, 39 memoized; 49 fresh review sets, 38 memoized). No cap failure, cancellation, limit end, unstarted check, reader refusal or rerun. The named depth test did not fail. No budget, share, limit, probe or input-count change; no host-load wait.

The container reports affinity/cpuset `0,2,4,6`, `cpu.max=400000 100000`. The person's brief places the other builder on these cores only between its timed steps. This continuation launches no other timed work beside the gate. Raw output: `build/m6-t4a-gate/gate-1.log`; the complete final table and probe readings are copied unchanged below.

## Acceptance and results

Before the gate, foreground acceptance:

```sh
python3 docs/notes/m6-t4a-text-check.py
python3 docs/notes/m6-t4a-inventory.py > build/m6-t4a-text/fixtures.md
cmp docs/notes/m6-t4a-fixtures.md build/m6-t4a-text/fixtures.md
git diff --check
```

All exit 0: **65 text checks, 17 executable M6 patches, seven Lean equalities**. Text-check W0.216 s, U0.173/S0.054 s; inventory W0.223 s, U0.204/S0.060 s, byte-identical. The inventory remains 830 paths / 3,097 explicit selectors from 1,692 sources and 1,884 IR goldens. Lane-S module acceptance and hook tables remain in `m6-t4a-text.md`.

Gate goldens: **1,884 IR, 1,884 manifests, 9,732 Lean modules**, all equal. Evidence: **12,239/12,239** pass; all 1,884 stored results equal. Differential: **14,157/14,157** methods and 2,797,659 rows, zero mismatches, errors, timeouts or crashes. Conformance: **125/125** operations pass. Determinism: **1,227/1,227** fixtures with recorded passes. `review/M6-T4a` runs fresh and passes, W24.1 s / judged CPU14.9 s. No reader refuses a section of the new text.

This continuation changes only status, review request and notes. The text, product code, fixtures, expected results, promise, governance and branch ancestry remain as at the gate. No main merge, affected deep, push or hook bypass. Done on this branch; **merge waits for C1's close and text-review approval**.

`docs/runs/**` belongs to triage (`agents/paths.toml`; `docs/runs/README.md`). The exact new-file patch for the milestone record is `docs/notes/m6-t4a-gate-runs.patch`; this role writes the table and patch under its allowed notes paths.

## Gate metadata

```json
{
  "start_utc": "2026-10-13T23:40:34.910832+00:00",
  "head": "848567461adb0fcaa19b61f40a78b45217b1f596",
  "main": "4927fbcd1ea8c77e1fcd9a5d201abb47f2f2014a",
  "affinity": [
    0,
    2,
    4,
    6
  ],
  "cpuset": "0,2,4,6",
  "cpu_max": "400000 100000",
  "load_start": "0.64 1.53 1.91 1/1220 335",
  "end_utc": "2026-10-13T23:44:05.539771+00:00",
  "exit_code": 0,
  "load_end": "6.13 4.80 3.18 1/1222 184257"
}
```

## Complete gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.6        -        -
install the achates command                  ok                  0.2   1797.8      0.1
achates fixtures lint                        ok                  1.0   1794.8      0.3
achates fixtures build                       ok                  1.8   1793.8      1.6
achates fixtures list                        ok                  0.5   1792.0      0.5
no forbidden keyword in AchatesExec          ok                  0.0   1791.4      0.0
mutation runner self-test                    ok                  6.7   1791.4     13.5
deep verdict judge self-test                 ok                  0.5   1784.7      1.2
make check-promise                           ok                  0.0   1784.1      0.0
lake build AchatesExec AchatesProof conformance ok                  7.6   1798.7     22.9
gradle build                                 ok                 44.9   1794.8      2.1
golden IR and Lean of the fixtures           ok                  1.8   1623.7      2.0
JDK model closure (35 roots)                 ok                  0.9   1614.9      0.9
make check-roles                             ok                  0.9   1637.1      0.3
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 11.7   1735.1      9.1     1.00      9.1         4/2ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 14.9   1731.4     10.5     1.00     10.5         8/3ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok                 13.2   1748.6     12.3     none     12.3         9/2ms
review fixtures: M1-T1d                      ok                  0.2   1749.0      0.0
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 14.6   1648.5     16.3
review fixtures: M2-T1a                      ok                 18.1   1749.6     16.4
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 15.5   1751.9     17.7
review fixtures: M2-T1e                      ok                  0.1   1752.2      0.0
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 10.8   1635.4     10.7     none     10.7        26/5ms
review fixtures: M3-D2spike                  ok                 17.4   1666.2     18.8     1.00     18.8        17/6ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                  7.5   1624.4      9.3     1.00      9.3         6/1ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 34.9   1736.3     10.6     1.00     10.6       65/28ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1613.2      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.1   1613.1      0.0
review fixtures: M3-T1c                      ok                  9.2   1633.8     13.8     none     13.8        23/4ms
review fixtures: M3-T3a                      ok                  0.1   1613.2      0.0
review fixtures: M3-T3b                      ok                 15.8   1653.0     18.8     1.00     18.8        13/6ms
review fixtures: M3-T3c                      ok                 20.6   1669.3     17.9
review fixtures: M3-T4a                      ok                 34.7   1723.3     22.4     1.00     22.4       89/38ms
review fixtures: M3-T6                       ok                 14.6   1648.8     13.6     1.00     13.6        16/6ms
review fixtures: M4-F2                       ok                  0.1   1613.5      0.1
review fixtures: M4-F4                       ok                 10.1   1634.0      7.9
review fixtures: M4                          ok                  0.0   1613.5      0.0
review fixtures: M4-T15a                     ok                  0.0   1613.5      0.0
review fixtures: M4-T15b                     ok                  0.1   1613.5      0.1
review fixtures: M4-T16b                     ok                  4.4   1621.7      3.5
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.0   1613.8      0.0
review fixtures: M4-T1c                      ok                  0.0   1613.8      0.0
review fixtures: M4-T1d                      ok                  0.0   1613.8      0.0
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  0.3   1614.0      0.4
review fixtures: M4-T2b                      ok                  0.0   1614.0      0.0
review fixtures: M4-T3a                      ok                 22.5   1692.0     12.8     1.00     12.8       48/16ms
review fixtures: M4-T3b                      ok                  2.7   1616.8      2.6     none      2.6         2/0ms
review fixtures: M4-T4a                      ok                 23.5   1692.2     17.1     1.00     17.1       51/16ms
review fixtures: M4-T4b                      ok                 24.4   1677.7     18.6     1.00     18.6       53/19ms
review fixtures: M4-T6                       ok                  0.0   1614.0      0.0
review fixtures: M4-T8e                      ok                  0.0   1614.2      0.0
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 15.1   1650.8     11.7     1.00     11.7        13/6ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  2.1   1617.2      2.1
review fixtures: M5-t0warm                   ok                  3.0   1617.4      1.3     none      1.3         2/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 11.2   1636.1      8.1     none      8.1        28/5ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                  7.5   1624.4      6.7     1.00      6.7         6/1ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.1   1614.3      0.2
review fixtures: M5-T2a                      ok                 17.6   1668.5     15.7
review fixtures: M5-T2b                      ok                  7.2   1624.8      5.7     1.00      5.7         6/1ms
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.0   1614.5      0.0
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1614.7      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.9   1616.7      2.0     none      2.0         2/0ms
review fixtures: M6-T4a                      ok                 24.1   1716.4     14.9     1.00     14.9       85/36ms
build of generated code                      ok                 31.7   1752.2     36.6
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  2.9   1752.1      3.6
determinism check (extract, lean twice, cmp) ok                 23.4   1701.3     15.9
near-miss quick (11 programs, all compilers) ok                  0.4   1613.2      0.6
diff --profile quick, fixtures + generated   ok                 27.9   1720.2     58.9
evidence --all                               ok                 22.0   1688.5     47.3
coverage rule (achates coverage)             ok                  0.8   1791.4      0.7
licenses of the public fixtures (achates licenses check) ok                  2.4   1791.4      2.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -     68.1
the gate's own shell                         accounting            -        -     53.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at     47.8  took   1.2  cpu   0.8  factor 1.00
  at     69.0  took   1.9  cpu   0.9  factor 1.00
  at     90.9  took   1.5  cpu   0.9  factor 1.00
  at    112.5  took   1.3  cpu   0.9  factor 1.00
  at    133.9  took   1.0  cpu   0.9  factor 1.00
  at    155.0  took   1.2  cpu   0.9  factor 1.00
  at    176.3  took   1.1  cpu   0.8  factor 1.00
total ok wall=194.7 budget=600 limit=1800.0 C=686.4 f=1.00 judged=686.4 Q=4/1 S=2400.0
```

## Final foreground T0

After the Done line, review request and gate record were written, ordinary `make t0` **PASS, exit 0**, W4.1/180 s, C/f4.7/240 CPU s, Q4/1, f1.00. Every row ok. A preceding post-gate T0 checkpoint also passed with the same totals before the handoff edits; neither run repeated the gate. The normal commit hook must independently run and pass T0; no bypass is used.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.6        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.1    177.5      0.1
achates fixtures lint                        ok                  0.2    177.4      0.3
achates fixtures build (--affected)          ok                  0.3    177.2      0.4
achates fixtures list                        ok                  0.3    176.9      0.5
golden IR and Lean of the fixtures (--affected) ok                  0.3    176.5      0.4
lake build AchatesExec                       ok                  0.1    178.7      0.0
achates diff --affected --profile smoke      ok                  0.1    176.2      0.2
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      2.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
total ok wall=4.1 budget=60 limit=180.0 C=4.7 f=1.00 judged=4.7 Q=4/1 S=240.0
```
