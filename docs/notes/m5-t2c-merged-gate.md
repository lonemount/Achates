# M5-T2c: the merged-tree gate

Builder-trusted, 2026-10-10, launch HEAD `423c870d`, main snapshot `7880c1b4`. This is the person's scoped continuation after merge `e7e8bd61`, ownership-patch rebase `431200ab` and the reviewer's merged-tree check `423c870d`. The four merged-tree acceptance commands remain green as recorded in `docs/notes/m5-t2c-merge-main.md`; the reviewer subsequently ran all 64 relevant sets alone and found nothing for round 4 (`docs/reviews/M5-T2c.md`, "The merged tree before its gate"). This session runs only the authorized merged-tree gate, once. It repeats no acceptance command, catalog or standalone review set.

## One foreground gate: counts, failed only over CPU share

One shell launch, with `make gate` held in its foreground pipeline until exit. The same executor call polled that running shell; no detached gate or separate wait shell. UTC **12:41:48 to 13:04:00**, command wall **1332.060 s**, user **2073.014 s**, system **564.607 s**. The tier reports **W 1325.9 / 1800 s limit**, **C/f 2555.8 / 2400 CPU s share**, **f 1.00**, **Q 4**, raw **exit 2**. The raw result remains `FAILED, over budget`; it is not relabeled green.

**Every step finished and is `ok`, no review set is over its 60 CPU-s cap, and nothing ended at the wall limit.** Therefore the gate counts under `CLAUDE.md`'s Always rule and `plan/M5-tasks.md`, "Every task". No gate retry. All **75 review rows pass (64 fresh, 11 memoized)**; M5-T2c is **231 checks, 37.5 CPU s**, M3-T18 **0.1 CPU s**, M4-F4 **13.3 CPU s / 13.2 judged**. The largest set is M3-R2, **58.0 judged CPU s**; M3-T4a is **55.0**. Every fresh review row reports **0/0ms throttling**. The table includes Gradle daemons (143.8 CPU s) and the gate's shell (439.0 CPU s); the total is the tier's cgroup/probe accounting, not the shell's user + system.

The host's one-minute load was **13.64 at launch**, sampled up to **62.37**, and **41.43 at exit**. Actual container resources read at launch: `cpu.max` **400000 100000**, `cpu.weight` **174**, `memory.max` **10737418240**. No resource, budget, share, wall limit, probe, comparison or input count was changed. Raw output and foreground progress/load samples: ignored `build/m5-t2c-merged-gate-20261010/{gate,progress}.log`.

- Quick differential: **12,319/12,319 methods**, 1,265 units, **2,511,830 rows**, zero mismatch/failure/error, all 12,319 methods memoized.
- Evidence: **11,891/11,891 methods pass**, 9,748 differential results read; all **1,785 stored results equal**.
- Goldens: **1,785 IR documents, 1,785 manifests and 9,237 Lean modules equal**, no missing or failed comparison.
- Determinism: **1,785 IR documents, 1,785 manifests and 9,992 package files identical** across two runs, 1,160/1,160 fixtures.
- Conformance: **125 operations run, zero failed**.
- Near-miss quick: seed 1, 11 programs, all three compilers, **33 exact-code rejections**, 1,143 accepted controls/support methods, zero failures.
- Generated-code build, Gradle build, JDK closure (35 roots), mutation runner self-test, promise, coverage, licenses and role-path checks all pass.

```bash
set -o pipefail
TIMEFORMAT='command_wall_seconds=%3R command_user_seconds=%3U command_system_seconds=%3S'
{ date -u '+started_utc=%Y-%m-%dT%H:%M:%SZ'
  cat /proc/loadavg /sys/fs/cgroup/cpu.max /sys/fs/cgroup/cpu.weight /sys/fs/cgroup/memory.max
  time make gate
  gate_rc=$?
  date -u '+finished_utc=%Y-%m-%dT%H:%M:%SZ'
  cat /proc/loadavg
  printf 'gate_exit=%s\n' "$gate_rc"
  exit "$gate_rc"
} 2>&1 | tee build/m5-t2c-merged-gate-20261010/gate.log
```

## Full gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.5        -        -
install the achates command                  ok                  0.7   1792.5      0.4
achates fixtures lint                        ok                  1.3   1789.1      0.9
achates fixtures build                       ok                  7.3   1787.7      4.0
achates fixtures list                        ok                  2.5   1780.3      1.2
no forbidden keyword in AchatesExec          ok                  0.0   1777.5      0.0
mutation runner self-test                    ok                  7.2   1777.4      5.7
make check-promise                           ok                  0.1   1770.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1793.6      0.0
gradle build                                 ok                179.1   1789.2      1.0
golden IR and Lean of the fixtures           ok                  7.2    530.9      4.5
JDK model closure (35 roots)                 ok                  4.5    509.9      1.9
make check-roles                             ok                 28.2    538.4      8.2
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 69.0   1066.2     22.8     1.00     22.8         0/0ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                111.1   1456.3     32.4     1.02     31.5         0/0ms
review fixtures: M1-S2                       ok                 28.6    899.6     15.7     1.00     15.7         0/0ms
review fixtures: M1-T1a                      ok                 49.6   1142.4     23.5     1.00     23.5         0/0ms
review fixtures: M1-T1d                      ok                 56.4    932.0     22.7     1.00     22.7         0/0ms
review fixtures: M1-T2                       ok                 86.0    788.3     20.9     1.00     20.9         0/0ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                105.8   1371.7     44.6     1.03     43.0         0/0ms
review fixtures: M2-S1                       ok                 18.8    550.0     18.7     1.05     17.6         0/0ms
review fixtures: M2-T1a                      ok                 68.5   1153.9     32.4     1.00     32.4         0/0ms
review fixtures: M2-T1c                      ok                 22.7    638.4     12.8     1.00     12.8         0/0ms
review fixtures: M2-T1d                      ok                 44.1   1186.8     32.4     1.00     32.2         0/0ms
review fixtures: M2-T1e                      ok                 50.0   1116.3     28.8     1.00     28.8         0/0ms
review fixtures: M2-T2a                      ok                 44.9   1067.8     22.8     1.00     22.8         0/0ms
review fixtures: M2-T2b                      ok                 67.3   1263.8     30.5     1.00     30.3         0/0ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 95.6   1344.9     48.4     1.02     47.1         0/0ms
review fixtures: M2-T6a                      ok                 83.0    917.5     28.0     1.00     28.0         0/0ms
review fixtures: M3-D2spike                  ok                110.7    996.9     41.8     1.00     41.8         0/0ms
review fixtures: M3-R2                       ok                152.7   1609.7     58.0     1.00     58.0         0/0ms
review fixtures: M3-S1                       ok                 46.8    673.4     21.5     1.01     21.2         0/0ms
review fixtures: M3-T11                      ok                 57.5   1020.4     19.5     1.00     19.5         0/0ms
review fixtures: M3-T12                      ok                 97.3   1316.8     18.9     1.02     18.5         0/0ms
review fixtures: M3-T13a                     ok                 78.2   1194.9     25.6     1.00     25.6         0/0ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.3    498.2      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                101.9    834.3     35.2     1.00     35.2         0/0ms
review fixtures: M3-T1c                      ok                 44.9    962.6     26.7     1.00     26.7         0/0ms
review fixtures: M3-T3a                      ok                128.9    815.5     23.5     1.00     23.5         0/0ms
review fixtures: M3-T3b                      ok                 53.8   1249.1     38.0     1.00     37.7         0/0ms
review fixtures: M3-T3c                      ok                 90.4   1022.7     35.0     1.00     35.0         0/0ms
review fixtures: M3-T4a                      ok                143.0   1637.7     55.0     1.00     55.0         0/0ms
review fixtures: M3-T6                       ok                100.4    739.4     25.7     1.00     25.7         0/0ms
review fixtures: M4-F2                       ok                 11.6    513.4      6.4     1.03      6.1         0/0ms
review fixtures: M4-F4                       ok                 26.6    575.5     13.3     1.00     13.2         0/0ms
review fixtures: M4                          ok                 12.0    525.6      6.5     1.00      6.5         0/0ms
review fixtures: M4-T15a                     ok                 14.9    870.7      5.7     1.00      5.7         0/0ms
review fixtures: M4-T15b                     ok                 16.2    515.0      7.1     1.03      6.8         0/0ms
review fixtures: M4-T16b                     ok                 10.7    525.9      6.1     1.00      6.1         0/0ms
review fixtures: M4-T16c                     ok                 39.5    615.2     15.8     1.00     15.8         0/0ms
review fixtures: M4-T16d                     ok                 86.4    875.4     25.7     1.00     25.7         0/0ms
review fixtures: M4-T1a                      ok                  7.8    505.0      3.9     1.03      3.8         0/0ms
review fixtures: M4-T1c                      ok                 12.1    510.7      6.0     1.03      5.8         0/0ms
review fixtures: M4-T1d                      ok                 71.7    701.7     21.5     1.00     21.5         0/0ms
review fixtures: M4-T1e                      ok                 22.7    548.6      9.2     1.00      9.2         0/0ms
review fixtures: M4-T2a                      ok                 46.0    626.2     15.9     1.00     15.9         0/0ms
review fixtures: M4-T2b                      ok                 78.4   1265.5     34.7     1.00     34.4         0/0ms
review fixtures: M4-T3a                      ok                 65.0   1219.3     25.1     1.00     25.0         0/0ms
review fixtures: M4-T3b                      ok                 58.0    731.7      7.8     1.00      7.8         0/0ms
review fixtures: M4-T4a                      ok                 95.0    994.8     37.5     1.00     37.5         0/0ms
review fixtures: M4-T4b                      ok                134.6   1494.3     43.9     1.00     43.9         0/0ms
review fixtures: M4-T6                       ok                 29.4    568.1     14.0     1.05     13.2         0/0ms
review fixtures: M4-T8e                      ok                 95.5   1359.6     30.6     1.03     29.5         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-deeprow-f1               ok                 62.2    685.8     17.6     1.00     17.6         0/0ms
review fixtures: M5-diffmemo                 ok                 29.8    580.1     14.9     1.00     14.8         0/0ms
review fixtures: M5-F3a                      ok                115.6    855.7     23.3     1.00     23.3         0/0ms
review fixtures: M5-F4                       ok                 26.1    594.5     13.6     1.00     13.5         0/0ms
review fixtures: M5-t0warm                   ok                 18.5    553.8      2.8     1.05      2.6         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 44.5    629.6     17.3     1.00     17.3         0/0ms
review fixtures: M5-T1b                      ok                  8.9    535.1      5.7     1.00      5.7         0/0ms
review fixtures: M5-T1c                      ok                 69.9    886.0     26.1     1.00     26.1         0/0ms
review fixtures: M5-T1d-d3                   ok                 30.8    584.9     15.0     1.00     14.9         0/0ms
review fixtures: M5-T1-f2                    ok                 28.7    623.3     11.8     1.00     11.8         0/0ms
review fixtures: M5-T2a                      ok                 72.4   1196.1     31.1     1.00     31.1         0/0ms
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                102.7   1123.5     37.5     1.00     37.5         0/0ms
review fixtures: M5-T2d                      ok                 12.3    523.4      6.4     none      6.4         0/0ms
review fixtures: M5-T7b                      ok                  0.1    498.5      0.0     none      0.0         0/0ms
build of generated code                      ok                177.7   1637.8     88.5
conformance --profile quick                  ok                 16.8   1085.1      7.3
determinism check (extract, lean twice, cmp) ok                265.8   1637.7    159.3
near-miss quick (11 programs, all compilers) ok                  8.6    501.6      3.9
diff --profile quick, fixtures + generated   ok                142.8   1459.8    144.2
evidence --all                               ok                 97.3   1092.5    110.2
coverage rule (achates coverage)             ok                  3.7   1777.6      1.7
licenses of the public fixtures (achates licenses check) ok                 11.5   1777.5      4.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -    143.8
the gate's own shell                         accounting            -        -    439.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.2  took   2.2  cpu   1.8  factor 1.00
  at    162.3  took   3.7  cpu   1.8  factor 1.00
  at    186.5  took   3.5  cpu   1.8  factor 1.00
  at    210.0  took   4.0  cpu   1.8  factor 1.00
  at    234.1  took   4.1  cpu   1.8  factor 1.00
  at    258.2  took   2.7  cpu   1.8  factor 1.00
  at    281.0  took   3.9  cpu   1.9  factor 1.00
  at    305.0  took   5.5  cpu   1.8  factor 1.00
  at    330.6  took   6.4  cpu   1.8  factor 1.00
  at    357.1  took   8.6  cpu   1.9  factor 1.02
  at    385.8  took   6.6  cpu   1.9  factor 1.03
  at    412.4  took   6.4  cpu   1.9  factor 1.03
  at    438.9  took   6.1  cpu   2.0  factor 1.06
  at    465.0  took   5.6  cpu   1.9  factor 1.03
  at    490.7  took   5.7  cpu   1.9  factor 1.03
  at    516.5  took   4.6  cpu   2.0  factor 1.09
  at    541.2  took   4.4  cpu   1.9  factor 1.02
  at    565.6  took   4.3  cpu   1.9  factor 1.02
  at    590.0  took   4.9  cpu   1.9  factor 1.00
  at    614.9  took   4.9  cpu   1.9  factor 1.00
  at    639.9  took   5.9  cpu   1.9  factor 1.02
  at    665.9  took   4.1  cpu   1.7  factor 1.00
  at    690.0  took   6.6  cpu   1.8  factor 1.00
  at    716.8  took   7.3  cpu   1.8  factor 1.00
  at    744.1  took   5.7  cpu   2.0  factor 1.07
  at    769.9  took   5.5  cpu   1.8  factor 1.00
  at    795.5  took   4.6  cpu   1.9  factor 1.01
  at    820.2  took   5.6  cpu   1.9  factor 1.00
  at    845.9  took   5.9  cpu   1.8  factor 1.00
  at    872.0  took  11.2  cpu   1.8  factor 1.00
  at    903.2  took   5.7  cpu   1.8  factor 1.00
  at    929.0  took   5.2  cpu   1.7  factor 1.00
  at    954.3  took   6.2  cpu   1.8  factor 1.00
  at    980.6  took   8.7  cpu   1.8  factor 1.00
  at   1009.4  took  17.2  cpu   1.9  factor 1.00
  at   1046.9  took  11.8  cpu   2.0  factor 1.05
  at   1078.8  took  23.0  cpu   1.8  factor 1.00
  at   1122.1  took   5.7  cpu   1.9  factor 1.02
  at   1147.8  took   6.9  cpu   1.9  factor 1.01
  at   1174.7  took   3.4  cpu   1.8  factor 1.00
  at   1198.3  took   3.6  cpu   1.8  factor 1.00
  at   1222.0  took   3.9  cpu   1.9  factor 1.00
  at   1246.1  took   4.6  cpu   2.0  factor 1.05
  at   1270.7  took   4.5  cpu   1.8  factor 1.00
  at   1295.3  took   4.4  cpu   1.9  factor 1.03
  at   1325.9  took   3.7  cpu   1.9  factor 1.04
total FAILED, over budget wall=1325.9 budget=600 limit=1800.0 C=2555.8 f=1.00 judged=2555.8 Q=4/1 S=2400.0 (wall over the budget)
```

## Foreground T0 before the record commit

`make t0` passes, **exit 0**, UTC **13:06:54 to 13:07:18**. Tier W **20.0/180 s**, C/f **11.6/240 CPU s share**, f **1.00**, Q **4**; every step ok. Command wall **23.142 s**, user **12.273 s**, system **3.514 s**. The unchanged Gradle tests are memoized; no source/fixture is affected by the records. Raw output: `build/m5-t2c-merged-gate-20261010/t0.log`. The normal pre-commit hook runs T0 again without bypass.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  4.6        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.8    168.6      0.4
achates fixtures lint                        ok                  1.4    167.8      0.9
achates fixtures build (--affected)          ok                  1.2    166.3      1.1
achates fixtures list                        ok                  1.7    165.0      1.2
golden IR and Lean of the fixtures (--affected) ok                  1.6    163.3      1.1
lake build AchatesExec                       ok                  0.4    172.4      0.0
achates diff --affected --profile smoke      ok                  1.1    161.6      0.6
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      6.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   2.7  cpu   1.8  factor 1.00
total ok wall=20.0 budget=60 limit=180.0 C=11.6 f=1.00 judged=11.6 Q=4/1 S=240.0
```

## Where this session stops

M5-T2c stays under **Tasks in progress**. The merged-tree gate step is complete and counts; full-task acceptance is not complete. Per `plan/M5-tasks.md`, M5-T2c "Round 4", "Up to main before the request", item 2, the next builder step is **after `ops/finish M5-T1d`**: merge main again, then the task's one `AFFECTED=1 make deep` on that tree. The architect's **M5-mutdeep decision remains pending** about the new mutation-analysis step in a task's deep run. **No deep tier in this session**, no Done line and no round-4 review request. `docs/reviews/M5-T2c.md`'s status remains `rejected (three rounds)`; no round is consumed. The later deep acceptance precedes the round-4 request, the last round.

No source, fixture, verdict, golden, stored evidence, mutation patch or review set was edited. Earlier gate/deep results remain historical and unchanged. The operator's eventual merge gate must be green.

Triage handoff: `docs/notes/m5-t2c-merged-gate-runs-record.patch` appends this T1 record, with its complete table, to `docs/runs/M5.md`. Builder-trusted does not edit `docs/runs/**`. The two earlier activation/continuation run-log patches remain untouched.
