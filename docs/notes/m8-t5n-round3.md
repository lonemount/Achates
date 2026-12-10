# M8-T5n round 3: compare native-reduction constants by full name

Review round 2 F2 (`docs/reviews/M8-T5n.md`) found that a new library
referrer can share one of the four measured last components. The census
then stays green while a wrapper with another name reaches native
reduction. `ScanTest.lean` now additionally requires the measured full
names to be exactly `Lean.reduceBool`, `Lean.reduceNat`,
`Lean.ofReduceBool` and `Lean.ofReduceNat`, with membership checked in
both directions. The existing comparison with `nativeReductionNames`
remains. A failure prints both the measured and expected full names.
No fixture, admission rule, import, or configuration pin changes.

Pinned Lean v4.34.1 sources inspected under
`/cache/elan/toolchains/leanprover--lean4---v4.34.1/src/lean/`:

- `Lean/Data/Name.lean:43` (`componentsRev`) turns each name component
  into a separate anonymous-rooted name. `components` at line 48 reverses
  that list; projecting its last entry discards namespaces and private
  prefixes. It cannot identify the measured constants uniquely.
- `Lean/Data/NameMap/Basic.lean:50` defines `NameSet` as a tree set of
  full `Name`s using `Name.quickCmp`; `contains` at line 57 and `ofList`
  at line 85 let the additional comparison retain those prefixes.
- `Lean/Expr.lean:877` (`isConstOf`) compares the full constant name.
  `Lean/Declaration.lean:483` (`ConstantInfo.value?`) returns theorem
  and opaque bodies with `allowOpaque := true`. The census still
  measures both types and all those values over its existing import
  environment; only the comparison is strengthened.

Validation (2026-10-27, all exit 0):

| Command | Wall seconds | Result |
| --- | ---: | --- |
| `env -C lean lake build AchatesProof` | 13.945 | 66 jobs; `ScanTest` rebuilt |
| `bash tests/fixtures/review/M8-T5n/run.sh` | 30.063 | Leaf, Census, collide, BuildConfig pass |
| `bash tests/fixtures/review/M8-T5n/tools/plants.sh "$PWD" build/m8-t5n-r3-plants` | 101.618 | All nine rows behave as expected |
| `make t0` | 11.160 | Tier total ok, 10.4 s wall; 11.7 CPU s |

The null edit passes, and all five scan weakenings fail. The three library
plants (plain referrers in `CommonSpecs` and `Array`, and the colliding
referrer plus wrapper in `Array`) all fail a freshly compiled `ScanTest`
and name the referrer. The independent review census also names it. In
particular, the collision failure names `ReviewM8T5n.Hide.reduceBool`;
its wrapper remains admitted by the unchanged syntax scan, demonstrating
why the library guard matters.

## Gate (one run, over budget only; all steps finished)

`make gate > build/m8-t5n-r3-gate.log 2>&1`, foreground, 2026-10-27.
The provided container has CPUs 8,10 and quota `200000 100000` (Q=2).
No budget, CPU share, probe baseline, input count or limit changed.
Exit 2 is solely the budget result: all 174 step rows passed (109 ran,
65 memoized), including all 150 review sets. No set exceeded its cap;
nothing was cancelled, unstarted or stopped by the wall limit. This counts
under CLAUDE.md's over-budget-only rule and is not rerun.

Tier wall 1,726.9 s of the fixed 1,800 s wall limit; judged/raw CPU 3,372.0 s
of the 1,200 CPU s share (600 s times two cores); minimum factor 1.00.
Gradle passed with 44 Test tasks: 42 executed, two no-source. The generated
code step passed over 1,638 packages (119 recorded passes, 1,519 built
without warnings). Proofs, conformance, differential, determinism, evidence,
coverage and the promise/role checks all passed. M8-T5n's gate row passed
in 34.1 s wall, 30.3 CPU s, 29.3 judged CPU s.

The full table, probe readings and total below are copied unchanged from
the log. Raw logs and plant copies remain under `build/`.

Raw gate log: 1,648,332 bytes; SHA-256
`36ae746c4177f9ed39eb81676f40c45eb9539fb8539b60c8e0a88be8000f258d`.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.2   1798.0      0.2
achates fixtures lint                        ok                  0.5   1797.8      0.5
achates fixtures build                       ok                  2.0   1797.2      2.1
achates fixtures list                        ok                  0.7   1795.2      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1794.4      0.0
mutation runner self-test                    ok                 54.2   1794.2     44.0
deep verdict judge self-test                 ok                  1.2   1740.0      0.9
make check-promise                           ok                  0.0   1738.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.5      0.0
gradle build                                 ok               1128.5   1797.8      3.2
golden IR and Lean of the fixtures           ok                  2.4    130.0      2.4
JDK/Kotlin model closure (49 roots)          ok                  2.3    123.4      2.2
make check-roles                             ok                  0.3    156.5      0.1
proofs                                       ok                  5.4    502.8      4.8
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 24.4    409.3     18.8     1.06     17.6       42/21ms
review fixtures: M0-T3b                      ok                  2.6    139.1      1.7     none      1.7         5/2ms
review fixtures: M0-T4                       ok                  4.2    147.6      4.2     none      4.2         1/0ms
review fixtures: M0-T5                       ok                 14.8    424.2      9.3     1.04      8.9       45/27ms
review fixtures: M0-T6                       ok                 11.0    514.0     10.4     none     10.4        11/9ms
review fixtures: M1-S1                       ok                 14.6    384.7     14.0     none     14.0        14/6ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.1    534.4      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                  6.4    304.0      5.9     1.02      5.8         4/2ms
review fixtures: M1-T6                       ok                 24.4    599.7     17.6     1.07     16.4       44/27ms
review fixtures: M2-S1                       ok                 20.3    173.2     21.3
review fixtures: M2-T1a                      ok                  0.2    628.5      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.2    539.3      0.1
review fixtures: M2-T1e                      ok                  0.2    572.1      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                  8.4    312.7      8.0     1.02      7.8        13/6ms
review fixtures: M2-T3b                      ok                 28.1    628.1     20.2     1.05     19.1       57/32ms
review fixtures: M2-T6a                      ok                 16.4    199.1     16.4     1.06     15.4       25/13ms
review fixtures: M3-D2spike                  ok                 32.5    456.9     23.0     1.04     21.9       69/41ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 11.6    168.3     10.3     none     10.3       14/10ms
review fixtures: M3-T11                      ok                 10.3    209.5      9.9     none      9.9       18/11ms
review fixtures: M3-T12                      ok                 23.8    370.0     10.4     1.03     10.1       16/14ms
review fixtures: M3-T13a                     ok                 37.2    571.7     29.5     1.04     28.3       28/15ms
review fixtures: M3-T16b                     ok                 13.6    264.6     12.2     1.06     11.4       13/10ms
review fixtures: M3-T18                      ok                  0.1     97.0      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.2     96.5      0.1
review fixtures: M3-T1c                      ok                 10.7    143.3     13.7     1.03     13.3        17/8ms
review fixtures: M3-T3a                      ok                  0.1     96.8      0.1
review fixtures: M3-T3b                      ok                 33.2    345.9     34.0     1.03     32.9       57/43ms
review fixtures: M3-T3c                      ok                 22.1    114.4     22.7
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 23.3    269.1     22.4     1.06     21.0       22/17ms
review fixtures: M4-F2                       ok                  0.3     97.4      0.3
review fixtures: M4-F4                       ok                 10.4    108.1      9.9
review fixtures: M4                          ok                  0.2    108.5      0.1
review fixtures: M4-T15a                     ok                  0.1    108.7      0.1
review fixtures: M4-T15b                     ok                  0.1    108.9      0.1
review fixtures: M4-T16b                     ok                  0.1    109.2      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.1    109.4      0.1
review fixtures: M4-T1c                      ok                  0.1    109.6      0.1
review fixtures: M4-T1d                      ok                  0.1    109.8      0.1
review fixtures: M4-T1e                      ok                  4.5    124.6      4.2     none      4.2         5/3ms
review fixtures: M4-T2a                      ok                  0.6    113.0      0.6
review fixtures: M4-T2b                      ok                  0.1    110.0      0.1
review fixtures: M4-T3a                      ok                 15.3    279.9     13.2     none     13.2        12/8ms
review fixtures: M4-T3b                      ok                  3.3    119.0      3.2     none      3.2         4/3ms
review fixtures: M4-T4a                      ok                 17.4    286.7     17.1     1.06     16.2        12/7ms
review fixtures: M4-T4b                      ok                 24.4    480.1     22.6     1.05     21.5       20/10ms
review fixtures: M4-T6                       ok                  0.1    110.3      0.1
review fixtures: M4-T8e                      ok                  0.1    110.5      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 13.7    191.5     13.2     none     13.2        13/5ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  1.4    115.5      1.3
review fixtures: M5-t0warm                   ok                  3.2    117.8      1.3     none      1.3         1/1ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                  9.1    177.5      8.2     1.06      7.7       15/12ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 13.5    230.2     12.8     1.04     12.3        15/8ms
review fixtures: M5-T1d-d3                   ok                  9.0    132.5      9.0     1.03      8.7         7/4ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.1    110.7      0.1
review fixtures: M5-T2a                      ok                  0.1    110.9      0.1
review fixtures: M5-T2b                      ok                  5.9    152.7      5.6     none      5.6         5/3ms
review fixtures: M5-T2c                      ok                 27.0    484.2     26.2     1.05     24.9       23/12ms
review fixtures: M5-T2d                      ok                  0.1    111.2      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0    111.4      0.0     1.16      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.1    120.1      2.0     none      2.0         3/2ms
review fixtures: M6-F1b                      ok (memoized)       0.0        -        -
review fixtures: M6-F1                       ok (memoized)       0.0        -        -
review fixtures: M6-F2                       ok (memoized)       0.0        -        -
review fixtures: M6-F4                       ok (memoized)       0.0        -        -
review fixtures: M6-F5                       ok (memoized)       0.0        -        -
review fixtures: M6-F6b                      ok (memoized)       0.0        -        -
review fixtures: M6-F6                       ok (memoized)       0.0        -        -
review fixtures: M6-F7                       ok (memoized)       0.0        -        -
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok (memoized)       0.0        -        -
review fixtures: M6-flake8                   ok                 20.2    229.7     18.8     1.04     18.0       21/12ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok (memoized)       0.0        -        -
review fixtures: M6-G4-r                     ok (memoized)       0.0        -        -
review fixtures: M6-G4                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok (memoized)       0.0        -        -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 20.9    250.8     11.9     1.05     11.3       23/16ms
review fixtures: M6-T1a                      ok                  0.3    111.8      0.2
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 25.6    510.1     24.2     1.05     23.0       30/19ms
review fixtures: M6-T1e                      ok                  9.0    182.5      8.4     1.06      7.9        11/4ms
review fixtures: M6-T2a                      ok                 40.4    669.1     25.7     1.04     24.7       78/46ms
review fixtures: M6-T2b                      ok                 12.4    216.4     11.5     none     11.5        14/7ms
review fixtures: M6-T2c                      ok                 17.1    304.1     16.2     1.02     15.8        16/8ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 19.8    377.4     18.8     1.06     17.6       15/10ms
review fixtures: M6-T2g                      ok                 12.4    204.0     10.3     1.06      9.6       28/18ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 15.1    245.5     14.3     1.05     13.6       16/10ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 17.3    297.5     16.5     1.06     15.5        14/6ms
review fixtures: M6-T4b                      ok                 32.1    575.2     33.2     1.06     31.2       27/16ms
review fixtures: M6-T4c                      ok                 15.6    393.1     13.3     1.06     12.5        14/6ms
review fixtures: M6-T4e                      ok                 17.0    497.3     15.4     1.05     14.6       23/13ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 18.8    323.1     16.8     1.02     16.4       31/15ms
review fixtures: M6-T6                       ok                 28.5    538.9     27.4     1.04     26.3       19/11ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0    112.1      0.0     1.16      0.0         0/0ms
review fixtures: M8-T1b                      ok                  8.2    156.0      6.3     1.07      5.8        10/5ms
review fixtures: M8-T5e                      ok                  7.3    146.5      5.5     none      5.5         5/2ms
review fixtures: M8-T5i                      ok                  2.7    127.5      2.4     none      2.4         0/0ms
review fixtures: M8-T5j                      ok                  6.1    136.2      3.6     1.03      3.5        11/7ms
review fixtures: M8-T5l                      ok                  1.8    120.9      1.6     none      1.6         1/0ms
review fixtures: M8-T5n                      ok                 34.1    357.4     30.3     1.03     29.3       49/43ms
build of generated code                      ok                981.2   1634.0   1051.1
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  3.5    543.0      3.6
determinism check (extract, lean twice, cmp) ok                 20.0    534.2     18.3
near-miss quick (11 programs, all compilers) ok                  0.9    114.0      0.9
diff --profile quick, fixtures + generated   ok                 80.1    652.5     94.8
evidence --all                               ok                 62.2    455.5     76.1
coverage rule (achates coverage)             ok                  2.2   1794.4      0.9
licenses of the public fixtures (achates licenses check) ok                  7.0   1794.4      2.3
review fixtures: M1-T4b                      ok                 13.9     88.3     14.5     none     14.5         6/4ms
review fixtures: M3-T2                       ok                  4.6     88.8      4.1     none      4.1         8/4ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -   1023.3
the gate's own shell                         accounting            -        -    194.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.8  factor 1.00
  at   1130.8  took   2.0  cpu   0.9  factor 1.10
  at   1152.9  took   1.0  cpu   0.8  factor 1.04
  at   1173.9  took   1.9  cpu   0.9  factor 1.06
  at   1195.9  took   1.8  cpu   0.8  factor 1.05
  at   1217.7  took   1.5  cpu   0.9  factor 1.07
  at   1239.2  took   0.9  cpu   0.9  factor 1.06
  at   1260.2  took   1.1  cpu   0.8  factor 1.04
  at   1281.3  took   1.4  cpu   0.9  factor 1.06
  at   1302.8  took   1.3  cpu   0.8  factor 1.05
  at   1324.2  took   1.2  cpu   0.8  factor 1.05
  at   1345.4  took   1.3  cpu   0.8  factor 1.04
  at   1366.8  took   1.6  cpu   0.9  factor 1.07
  at   1388.5  took   1.6  cpu   0.8  factor 1.04
  at   1410.1  took   1.4  cpu   0.9  factor 1.06
  at   1431.6  took   1.4  cpu   0.9  factor 1.06
  at   1453.0  took   1.0  cpu   0.8  factor 1.03
  at   1474.1  took   1.3  cpu   0.8  factor 1.04
  at   1495.4  took   1.0  cpu   0.8  factor 1.02
  at   1516.5  took   1.4  cpu   0.8  factor 1.06
  at   1537.9  took   1.5  cpu   0.9  factor 1.06
  at   1559.5  took   1.2  cpu   0.8  factor 1.05
  at   1580.7  took   1.2  cpu   0.8  factor 1.04
  at   1602.0  took   1.6  cpu   0.9  factor 1.06
  at   1623.6  took   1.1  cpu   0.9  factor 1.06
  at   1644.8  took   1.6  cpu   0.9  factor 1.07
  at   1666.4  took   1.0  cpu   0.8  factor 1.03
  at   1687.5  took   1.1  cpu   0.9  factor 1.16
  at   1708.7  took   0.7  cpu   0.8  factor 1.01
  at   1727.0  took   0.6  cpu   0.8  factor 1.00
total FAILED, over budget wall=1726.9 budget=600 limit=1800.0 C=3372.0 f=1.00 judged=3372.0 Q=2/1 S=1200.0 (wall over the budget)
make: *** [Makefile:22: gate] Error 1
```
