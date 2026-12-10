# M6-T2f: lane-T gate before round 1

Builder-trusted, 2026-10-22. Gate commit: `13c5cb38c1ea827848419b1308991029c24b7b2a`.
Review range: `main...M6-T2f`. The review request keeps `status: requested`.

## Preconditions and main merge

Checked first: `nproc` is 4 and `cpuset.cpus.effective` is `0,2,4,6`;
`cpu.max` is `400000 100000`. Nothing else was timed in this container.
The reviewer's line “M6-T2f reviewer, step before round 1 done; the gate on
lane T next” is committed in `0d41ff4e8`; follow-ups `e421b2750` and
`cdd79e9d6` are committed too. The starting tree was clean.

`git merge-tree --write-tree HEAD main` exited 0, without any conflict.
Main `f25a127562625e3c622c5710f6f3dfcbd6ea46e9` was merged at `7d3be27d4`.
Rule 5's separate reading commit is `13c5cb38c`: `git diff main -- STATUS.md`
showed only this branch's two existing task lines, no deletion. The union
merge restored no line that main had removed, so nothing needed removal.

Decision M4-S3 item 11's command, `./gradlew -q -Pachates.t0=true test
:frontend:cli:installDist`, ran once in the foreground before each of those
commits: both exit 0, quiet, no MutationNativeTraceTest stop. Their normal
pre-commit T0 runs passed: merge W28.0 s, judged 77.2/240 CPU s; reading
W6.7 s, judged 8.4/240 CPU s. No hook was bypassed.

## One gate, and its budget reading

`make gate` ran once in the foreground, from 21:28:13Z to 21:41:07Z.
It was neither detached nor rerun. The command's exit is **2**; its raw
last verdict is **`total FAILED, over budget`**. **This counts as green under
CLAUDE.md's budget-only rule:** every step finished and was ok, no set was
over its cap, nothing was cancelled or ended by the wall limit. Judged CPU
exceeds the share by 29.7 s (1.24%); that budget-only failure is recorded,
not repaired or rerun.

| Result | Wall s (budget / limit) | CPU s | Factor | Judged CPU s (share) | Check rows | Review sets |
|---|---:|---:|---:|---:|---:|---:|
| Counts as green; budget-only exit 2 | 772.9 (600 / 1800) | 2429.7 | 1.00 | 2429.7 (2400) | 157 ok | 134 ok |

There are 24 memoized review sets and 110 freshly run review sets; all 23
other check rows are ok. The probe has 29 readings, factors 1.00 to 1.22.
The host's 1-minute load was 1.09 at the start, 9.67 at one observed point
and 2.74 at the end (8.62 at 21:34:37Z). These are sampled observations,
not a claim about the maximum load over the run.

The four K-dependent sets brought by the reviewer all ran and passed:

| Set | Wall s | CPU s | Factor | Judged CPU s |
|---|---:|---:|---:|---:|
| review/M6-T2a | 22.7 | 25.5 | 1.08 | 23.6 |
| review/M6-T2c | 18.6 | 16.9 | 1.11 | 15.1 |
| review/M6-T5 | 2.7 | 2.6 | none | 2.6 |
| review/M6-T6 | 28.3 | 27.2 | 1.08 | 25.1 |

M6-T2c reported 84 ok, 0 failed; M6-T5 all ok; M6-T6 40 ok, 0 failed.
Gradle build passed (W308.2 s). All 2,031 IR documents/manifests and
10,451 Lean modules equal their goldens. Determinism: 2,031 IR documents,
2,031 manifests and 11,563 package files identical. Differential:
14,517/14,517 methods pass, 2,859,663 rows, zero mismatches, timeouts,
crashes or errors. Evidence: 12,792/12,792 pass, all 2,023 stored results
equal, 87 stops as recorded by the harness. Conformance: 139 operations,
zero failures. Near-miss: 33 exact-code rejections, 1,143 accepted controls
and support methods, zero failures. Closure, coverage, licenses, generated
code and every reviewer set passed. No native-trace stop occurred.

The full foreground output is archived byte-for-byte in
[m6-t2f-lane-t-gate.log.gz](m6-t2f-lane-t-gate.log.gz). The exact final table
follows. This builder's run record is in its allowed `docs/notes/` path;
triage can carry it into `docs/runs/M6.md` with its later task records.

## Exact gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.1   1797.2      0.2
achates fixtures lint                        ok                  0.3   1795.6      0.5
achates fixtures build                       ok                  1.1   1795.3      2.1
achates fixtures list                        ok                  0.5   1794.1      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1793.5      0.0
mutation runner self-test                    ok                 39.2   1793.5     50.8
deep verdict judge self-test                 ok                  0.6   1754.2      1.1
make check-promise                           ok                  0.0   1753.5      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 ok                308.2   1795.6      3.8
golden IR and Lean of the fixtures           ok                  1.8   1134.3      2.3
JDK/Kotlin model closure (49 roots)          ok                  1.1   1121.1      1.2
make check-roles                             ok                  0.2   1204.0      0.1
review fixtures: C1-codecache-f1             ok                 38.9   1411.8     25.3     1.11     22.6      130/84ms
review fixtures: C1-N1                       ok                 26.4   1508.6     26.0     1.07     24.2        12/6ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  9.3   1142.9      8.4     1.13      7.4         8/3ms
review fixtures: C1-S4                       ok                  9.1   1141.2      7.6     1.13      6.6         7/2ms
review fixtures: C1-S5-f1                    ok                 20.2   1309.9     19.6     1.10     17.8        21/9ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 11.8   1542.7     13.0     1.08     12.0         1/1ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 11.0   1566.3     15.0
review fixtures: M1-T2                       ok                 11.1   1454.9     10.2     none     10.2         2/2ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 21.0   1476.3     18.9     1.06     17.8        16/6ms
review fixtures: M2-S1                       ok                 15.8   1248.6     18.7
review fixtures: M2-T1a                      ok                 23.8   1482.1     20.5
review fixtures: M2-T1c                      ok                  6.2   1381.7      6.9     none      6.9         4/2ms
review fixtures: M2-T1d                      ok                 17.0   1630.5     20.3
review fixtures: M2-T1e                      ok                 15.0   1649.5     18.9
review fixtures: M2-T2a                      ok                 12.2   1467.3     11.8     1.06     11.0        12/5ms
review fixtures: M2-T2b                      ok                 20.7   1487.2     23.2     1.11     20.8        17/9ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 18.8   1649.5     20.9     1.03     20.3        13/5ms
review fixtures: M2-T6a                      ok                 16.0   1205.3     15.3     1.09     13.9        17/8ms
review fixtures: M3-D2spike                  ok                 22.9   1287.3     23.6     1.08     21.7       20/12ms
review fixtures: M3-R2                       ok                 13.6   1166.6     11.2     1.08     10.4        15/7ms
review fixtures: M3-S1                       ok                  9.1   1143.5     10.7     1.13      9.4         9/4ms
review fixtures: M3-T11                      ok                 13.9   1207.8     10.4     1.09      9.5        11/5ms
review fixtures: M3-T12                      ok                 46.1   1466.4     12.4     1.06     11.6       26/18ms
review fixtures: M3-T13a                     ok                 60.4   1613.3     32.0     1.07     29.9       97/60ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.3   1114.9      0.2     none      0.2         0/0ms
review fixtures: M3-T1a                      ok                 14.0   1172.1     20.2
review fixtures: M3-T1c                      ok                  9.2   1152.8     13.9     none     13.9       22/13ms
review fixtures: M3-T3a                      ok                 15.6   1203.6     12.9
review fixtures: M3-T3b                      ok                 34.1   1458.2     34.7     1.06     32.5       15/11ms
review fixtures: M3-T3c                      ok                 25.7   1313.2     23.6
review fixtures: M3-T4a                      ok                 43.0   1420.0     25.3     1.11     22.7      139/89ms
review fixtures: M3-T6                       ok                 18.5   1552.6     22.8     1.08     21.1         3/1ms
review fixtures: M4-F2                       ok                  6.1   1119.3      5.9
review fixtures: M4-F4                       ok                 12.4   1175.8     10.2
review fixtures: M4                          ok                 11.9   1229.5     10.5
review fixtures: M4-T15a                     ok                  3.6   1127.0      3.6
review fixtures: M4-T15b                     ok                  5.2   1133.4      5.1
review fixtures: M4-T16b                     ok                  4.6   1119.7      4.2
review fixtures: M4-T16c                     ok                  9.8   1152.8      7.8     none      7.8       23/14ms
review fixtures: M4-T16d                     ok                 15.0   1268.4     14.1     1.08     13.0        13/9ms
review fixtures: M4-T1a                      ok                  3.2   1127.3      3.3
review fixtures: M4-T1c                      ok                  4.4   1131.9      4.3
review fixtures: M4-T1d                      ok                 10.1   1119.9     12.1
review fixtures: M4-T1e                      ok                  4.7   1132.4      4.4     none      4.4         1/0ms
review fixtures: M4-T2a                      ok                 15.1   1177.3     11.9
review fixtures: M4-T2b                      ok                 30.6   1120.0     32.7
review fixtures: M4-T3a                      ok                 15.5   1232.6     13.6     1.11     12.2        11/8ms
review fixtures: M4-T3b                      ok                  3.4   1127.5      3.3     none      3.3         3/1ms
review fixtures: M4-T4a                      ok                 19.1   1248.7     18.2     1.07     17.0       19/13ms
review fixtures: M4-T4b                      ok                 24.9   1376.9     23.3     1.08     21.5       20/11ms
review fixtures: M4-T6                       ok                 11.5   1178.3     10.6
review fixtures: M4-T8e                      ok                  0.1   1120.2      0.1
review fixtures: M5-deeprow-f1               ok                  9.9   1182.1      9.4     1.08      8.6         2/0ms
review fixtures: M5-diffmemo                 ok                 13.2   1216.9     12.5     none     12.5         4/2ms
review fixtures: M5-F3a                      ok                 15.0   1251.1     13.3     1.07     12.4        11/9ms
review fixtures: M5-F3b-f1                   ok                  3.7   1127.9      3.5     none      3.5         3/1ms
review fixtures: M5-F3b-f2                   ok                 13.8   1203.6     18.2     1.09     16.6        16/8ms
review fixtures: M5-F3b-f3                   ok                 19.7   1324.9     23.9     1.10     21.7        13/4ms
review fixtures: M5-F3b                      ok                 30.4   1507.0     26.0     1.07     24.2       21/12ms
review fixtures: M5-F4                       ok                 24.9   1379.8     23.4
review fixtures: M5-t0warm                   ok                  3.3   1124.1      1.3     none      1.3         1/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 15.5   1264.3     14.9     1.08     13.7        12/9ms
review fixtures: M5-T1a                      ok                  9.6   1157.8      8.5     none      8.5        16/8ms
review fixtures: M5-T1b                      ok                  3.2   1130.4      3.2     none      3.2         1/0ms
review fixtures: M5-T1c                      ok                 14.1   1219.6     13.3     none     13.3         4/2ms
review fixtures: M5-T1d-d3                   ok                  9.1   1162.0      9.3     1.08      8.6         3/1ms
review fixtures: M5-T1d                      ok                 11.9   1187.9     10.8     1.08     10.0         5/2ms
review fixtures: M5-T1-f1                    ok                 22.2   1565.0     24.5     1.07     22.9         4/1ms
review fixtures: M5-T1-f2                    ok                 11.3   1163.3      9.1
review fixtures: M5-T2a                      ok                 21.9   1346.8     19.3
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 23.4   1532.3     26.5     1.11     23.8         6/5ms
review fixtures: M5-T2d                      ok                  0.1   1120.4      0.1
review fixtures: M5-T2-f1                    ok                 17.8   1266.8     17.9     1.08     16.5        12/9ms
review fixtures: M5-T7b                      ok                  0.0   1120.6      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.7   1121.1      2.0     none      2.0         0/0ms
review fixtures: M6-F1                       ok                 11.7   1219.6     12.6     none     12.6         4/2ms
review fixtures: M6-F2                       ok                 20.3   1289.6     18.0     1.11     16.2       19/12ms
review fixtures: M6-F4                       ok                 21.0   1348.7     18.8     1.06     17.6       23/12ms
review fixtures: M6-F5                       ok                 23.8   1372.6     21.9     1.08     20.1        17/9ms
review fixtures: M6-F6                       ok                 20.4   1352.0     21.2     1.10     19.2        17/8ms
review fixtures: M6-F7                       ok                 11.6   1189.1     10.9     1.08     10.0         3/1ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 20.8   1327.5     19.3     1.10     17.6        15/5ms
review fixtures: M6-flake8                   ok                 20.9   1306.6     19.1     1.11     17.1        17/9ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 34.9   1502.3     29.7     1.07     27.6       25/14ms
review fixtures: M6-G4-r                     ok                 26.8   1533.9     26.6     1.11     23.9         7/5ms
review fixtures: M6-G4                       ok                 18.0   1269.2     16.7     1.08     15.4        13/9ms
review fixtures: M6-G5                       ok                  6.2   1136.8      5.6     none      5.6         2/0ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.5   1120.7      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 21.4   1331.5     17.1     1.06     16.0        16/7ms
review fixtures: M6-P1-f1                    ok                 21.2   1334.6     20.3     1.06     19.0        19/8ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 43.1   1455.1     15.0     1.06     14.1       29/20ms
review fixtures: M6-T1a                      ok                 42.1   1423.9     31.1
review fixtures: M6-T1b                      ok                 17.5   1253.2     15.7     1.07     14.7        12/9ms
review fixtures: M6-T1c                      ok                 20.0   1354.8     19.1     1.10     17.3        15/8ms
review fixtures: M6-T1d                      ok                 27.7   1443.7     24.7     1.09     22.6       21/14ms
review fixtures: M6-T1e                      ok                 11.0   1148.0      8.8     1.13      7.7        14/8ms
review fixtures: M6-T2a                      ok                 22.7   1555.1     25.5     1.08     23.6         3/1ms
review fixtures: M6-T2b                      ok                 13.2   1217.5     11.8     none     11.8         5/3ms
review fixtures: M6-T2c                      ok                 18.6   1285.6     16.9     1.11     15.1       19/11ms
review fixtures: M6-T2d                      ok                 18.1   1304.9     18.3     none     18.3        15/8ms
review fixtures: M6-T2g                      ok                 11.1   1189.6     10.5     1.08      9.6         3/1ms
review fixtures: M6-T2h                      ok                  2.6   1123.9      2.5     none      2.5         1/0ms
review fixtures: M6-T3a                      ok                 15.7   1235.4     14.6     1.11     13.1       16/11ms
review fixtures: M6-T3b                      ok                 10.4   1151.8      8.3     none      8.3       20/13ms
review fixtures: M6-T4a                      ok                 16.1   1235.8     15.2     1.11     13.6       16/11ms
review fixtures: M6-T4b-f1                   ok                 18.1   1286.7     17.1     1.11     15.3       18/11ms
review fixtures: M6-T4b                      ok                 28.2   1530.6     33.7     1.11     30.3         7/5ms
review fixtures: M6-T5                       ok                  2.7   1123.9      2.6     none      2.6         1/0ms
review fixtures: M6-T6                       ok                 28.3   1375.3     27.2     1.08     25.1       22/11ms
build of generated code                      ok                 31.4   1649.5     43.6
keys: the proof's reading of the reports     ok                 11.6   1193.8     11.0
conformance --profile quick                  ok                  2.6   1634.4      3.9
determinism check (extract, lean twice, cmp) ok                 66.3   1631.5     93.3
near-miss quick (11 programs, all compilers) ok                  2.3   1123.2      2.2
diff --profile quick, fixtures + generated   ok                 51.7   1618.0     89.5
evidence --all                               ok                 35.7   1415.7     72.1
coverage rule (achates coverage)             ok                  2.0   1793.5      0.9
licenses of the public fixtures (achates licenses check) ok                  4.5   1793.5      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 52.0   1080.7     22.6     none     22.6         0/0ms
gradle daemons                               accounting            -        -     16.8
the gate's own shell                         accounting            -        -    380.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    150.4  took   0.8  cpu   0.8  factor 1.03
  at    171.3  took   1.6  cpu   0.9  factor 1.14
  at    193.0  took   1.5  cpu   0.9  factor 1.14
  at    214.6  took   3.2  cpu   1.0  factor 1.22
  at    237.9  took   0.9  cpu   0.9  factor 1.07
  at    258.8  took   0.9  cpu   0.9  factor 1.08
  at    279.7  took   1.1  cpu   0.9  factor 1.11
  at    300.9  took   0.9  cpu   0.9  factor 1.07
  at    321.9  took   1.9  cpu   0.9  factor 1.11
  at    343.9  took   0.9  cpu   0.9  factor 1.06
  at    364.8  took   1.0  cpu   0.9  factor 1.09
  at    385.8  took   1.1  cpu   0.9  factor 1.13
  at    407.0  took   1.7  cpu   0.9  factor 1.11
  at    428.8  took   1.0  cpu   0.9  factor 1.08
  at    449.8  took   1.1  cpu   0.9  factor 1.10
  at    471.0  took   1.1  cpu   0.9  factor 1.06
  at    492.1  took   1.2  cpu   0.9  factor 1.10
  at    513.3  took   1.1  cpu   0.9  factor 1.11
  at    534.5  took   1.1  cpu   0.9  factor 1.08
  at    555.7  took   1.1  cpu   0.9  factor 1.07
  at    576.9  took   1.2  cpu   0.9  factor 1.11
  at    598.2  took   1.3  cpu   0.9  factor 1.09
  at    619.6  took   1.0  cpu   0.9  factor 1.08
  at    640.6  took   1.0  cpu   0.9  factor 1.08
  at    661.6  took   1.3  cpu   0.9  factor 1.13
  at    683.0  took   1.2  cpu   0.9  factor 1.10
  at    704.2  took   0.5  cpu   0.8  factor 1.00
  at    772.9  took   0.5  cpu   0.8  factor 1.01
total FAILED, over budget wall=772.9 budget=600 limit=1800.0 C=2429.7 f=1.00 judged=2429.7 Q=4/1 S=2400.0 (wall over the budget)
make: *** [Makefile:22: gate] Error 1
```

## Handoff

The session's line stays under Tasks in progress, as the lane-T brief
requires: “M6-T2f · gate green on lane T; round 1 next”. This is the
pre-round-1 gate, not the later activation's Done line. Round 1 is next;
the affected deep, triage dry run and activation remain for their planned
sessions. No source, fixture, golden, comparison, budget, cap, wall limit
or input count was changed in this session. Reviewer O1 and O2 remain as
recorded; no repair was attempted.

After the final STATUS edit, item 11's foreground command and the normal
commit hook's T0 must pass before this record and request are committed.
