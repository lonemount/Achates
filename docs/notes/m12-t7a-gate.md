# M12-T7a — lane-T gate session, 2026-11-12

Started clean at `df9c1c0bc`, merged `main` (`9c1c2c790`) without conflicts,
merge commit `4a3ef2aae`. Lane T: CPUs 0,2,4,6; 16 GB. Every long command
ran alone in the foreground; no limit, share, input count or comparison changed.

`make proofs` passed once before the gate: 24.454 s wall, 12 statements,
12 witnesses, four templates, 54 IR entries / 54 Sem.tv theorems, axiom and
statement audits passing. Raw evidence hashes are in
[m12-t7a/gate-acceptance.json](m12-t7a/gate-acceptance.json).

## First gate: real failure, repaired within the trusted builder's paths

`make gate` failed at `:frontend:emit:gateTest`: three TvEmitterTest cases
(the independent products, scalar constant, and marker callers) built Tv
successfully but violated their unchanged no-warning assertions. This is a
real failure, not a budget-only result: wall 333.2 s, C=1269.5, f=1.07,
judged=1182.0/2400 CPU s. No M6-flake3 occurrence.

Lake's replay of proof-library warnings reaches the package build's output;
`frontend/emit/src/test/java/achates/emit/LeanScratch.java` buildModule returns
that complete output, and TvEmitterTest checks it for warnings. The library
contained seven warnings: the now-unused complete-chain premise/simp argument
in Tagged.return_accepts, a subtype binder in TemplatesTest, and four unused
model bindings in Tv.Tests. The repair renames the unused binders and removes
only the unused simp argument. The theorem retains its complete-chain premise,
and every monadic operation and model assertion remains. The null-acceptance
comment now matches State.accepts. The three Java assertions also include the
full captured output as their failure message; their comparisons are unchanged.

Focused validation passed:
`./gradlew -q :frontend:emit:gateTest --tests achates.emit.TvEmitterTest`.
All four cases, including the arithmetic-mutation refusal, pass. The gate
is rerun only because this real failure was repaired.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.3      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.3      1.1
content hash of the checkout                 ok                  1.2        -        -
install the achates command                  ok                  0.1   1796.8      0.2
achates fixtures lint                        ok                  0.4   1796.2      0.5
achates fixtures build                       ok                  1.4   1795.8      2.3
achates fixtures list                        ok                  1.0   1794.3      0.8
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  1.5   1793.2      0.6
semantics sentence citations                 ok                  0.5   1791.6      0.2
deep verdict judge self-test                 ok                  1.5   1791.0      1.3
make check-promise                           ok                  0.0   1789.4      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.3      0.1
mutation runner self-test                    ok                 54.9   1791.0     61.7
gradle build                                 FAILED (1)        323.9   1796.2      0.7
review fixtures: M3-T13a                     cancelled             -        -        -
review fixtures: M3-T4a                      ok                 48.3   1581.0     35.8     1.27     28.1       11/11ms
review fixtures: M8-T5n                      cancelled             -        -        -
review fixtures: M8-T7-r5                    ok                 51.1   1581.0     40.8     1.27     32.0       14/14ms
build of generated code                      cancelled             -        -        -
determinism check (extract, lean twice, cmp) ok                 38.2   1529.6     25.7
coverage rule (achates coverage)             ok                  1.9   1793.2      1.0
licenses of the public fixtures (achates licenses check) ok                  5.3   1793.2      2.5
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -   1093.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.9  factor 1.07
  at    218.9  took   1.4  cpu   1.0  factor 1.27
  at    240.3  took   1.8  cpu   1.2  factor 1.42
  at    262.2  took   1.5  cpu   1.2  factor 1.45
  at    283.8  took   1.4  cpu   1.0  factor 1.25
  at    305.3  took   1.5  cpu   1.1  factor 1.37
  at    326.8  took   1.9  cpu   1.1  factor 1.30
total FAILED wall=333.2 budget=600 limit=1800.0 C=1269.5 f=1.07 judged=1182.0 Q=4/1 S=2400.0
```

## Second gate: census import closure, repaired within trusted code

The warning repair passes the full Gradle build (44 Test tasks: 42 executed, two no-source);
the full Tv.Tests rebuild also completes. The gate then fails only at review
set M8-T5n: six new admitted test modules are outside ScanTest's static import
closure. This is the builder's missing registration, not a fixture mismatch to
repair by weakening the fixture. `lean/AchatesProof/ScanTest.lean` explicitly
requires every admitted library module in its import closure so its unchanged
native-reduction census measures their environments too.

Added static imports of ClassDomainTests, TotalEntryTests, TotalPremiseTests,
TotalReaderTests, TotalTests and WordCompletenessTests. No census constant,
comparison, native allowance or fixture changes. Focused command:
`bash scripts/lake.sh build AchatesProof.ScanTest`. The next gate verifies
coverage through the same unchanged M8-T5n check.

This run is a real failure even though it also exceeds the CPU share:
wall 1001.4 s, C=2523.5, f=1.04, judged=2421.7/2400 CPU s. No limit stop,
M6-flake3 occurrence or OOM (cgroup oom/oom_kill counters remain zero).
The apparent wait after the library build was normal pool scheduling; the
supervisor started the queued review workers, and no orchestration stall is
claimed.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.3      1.1
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  1.6   1796.5      0.8
achates fixtures lint                        ok                  0.6   1794.3      0.6
achates fixtures build                       ok                  2.9   1793.7      2.4
achates fixtures list                        ok                  1.2   1790.7      0.8
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  1.4   1789.4      0.6
semantics sentence citations                 ok                  0.4   1787.9      0.1
deep verdict judge self-test                 ok                  1.7   1787.3      1.2
make check-promise                           ok                  0.1   1785.5      0.0
lake build AchatesExec AchatesProof conformance ok                848.3   1797.6    798.2
mutation runner self-test                    ok                 60.4   1787.4     59.5
review fixtures: M8-T5n                      FAILED (1)         56.1    859.9     41.4
gradle build                                 ok                525.0   1794.3      4.3
review fixtures: M2-T1a                      ok                 27.5    833.5     23.9
review fixtures: M2-T3b                      ok                 26.1    859.9     31.2     1.11     28.1         9/8ms
review fixtures: M3-T13a                     cancelled             -        -        -
review fixtures: M8-T7-r9                    cancelled             -        -        -
build of generated code                      cancelled             -        -        -
coverage rule (achates coverage)             ok                  1.9   1789.4      1.0
licenses of the public fixtures (achates licenses check) ok                  6.0   1789.4      2.4
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -   1553.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.04
  at    940.0  took   1.1  cpu   0.9  factor 1.11
  at    961.1  took   1.6  cpu   1.1  factor 1.37
  at    982.8  took   1.6  cpu   1.0  factor 1.21
  at   1001.4  took   0.9  cpu   1.2  factor 1.45
total FAILED wall=1001.4 budget=600 limit=1800.0 C=2523.5 f=1.04 judged=2421.7 Q=4/1 S=2400.0 (wall over the budget)
```

## Third gate: external reviewer-fixture blocker; stop

`make gate` finishes with a real failure in `review fixtures: M12-T3`, solely
`F3Decide.lean` at lines 44, 45, 54 and 55. Each is a positive `sigOk` check
that passes an empty word list and expects true (two guards and two examples,
for the scalar and constructor signatures). Exact word equality is required
by M12-T7a item 2 and assumptions §4: these methods require at least the three
always-listed run words. The empty lists are now correctly refused.

**Owner: reviewer, `tests/fixtures/review/M12-T3/lean/ReviewM12T3/F3Decide.lean`.**
Update the positive controls to use the complete expected list while retaining
their original reducibility/signature checks. This builder does not edit the
fixture or restore acceptance of incomplete lists. The rest of the set passes:
F1Constants, F2NodeScope, R2Trees, R2Word, the F1Vacuous negative plant, JVM
comparison, checker verdicts and class records. Evidence from the exact run:

```text
FAIL F3Decide:
  F3Decide.lean:44:0: error: Expression
  F3Decide.lean:45:0: error: Expression
  F3Decide.lean:54:76: error: Tactic `decide` proved that the proposition
  F3Decide.lean:55:105: error: Tactic `decide` proved that the proposition
M12-T3 review: 1 failure(s)
```

The repaired M8-T5n set passes all its checks, including Census.lean, collide,
and BuildConfig. The full Gradle build passes (44 Test tasks: 42 executed,
two no-source). The gate's own proofs step passes: 12 statements, 12 witnesses,
four templates, 54 IR entries / 54 Sem.tv theorems, both audits passing. No
M6-flake3 occurrence, limit stop, set over cap, OOM or new implementation
failure was reported. The gate still does not count: its fixture failure is
real, independently of the budget result. Wall 1202.2 s; C=4611.8, f=1.04,
judged=4409.0/2400 CPU s. Host load reached 28.62 during this run.

Stop with the reviewer handoff under M12-T7a in STATUS.md. No fourth gate and
no review request: `docs/reviews/M12-T7a.md` remains absent. The unsubmitted
request draft is under build/ for the next session; builder acceptance remains
in `docs/notes/m12-t7a.md` and its inventory. After the fixture owner repairs
the controls, resume with the brief's gate and request, preserving all rules.
The session's normal t0 and commit hook remain required before leaving.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.2      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.2      1.1
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.1   1796.9      0.2
achates fixtures lint                        ok                  0.4   1796.3      0.5
achates fixtures build                       ok                  2.3   1795.8      2.4
achates fixtures list                        ok                  1.0   1793.4      0.8
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  1.2   1792.3      0.6
semantics sentence citations                 ok                  0.4   1791.1      0.2
deep verdict judge self-test                 ok                  1.7   1790.6      1.3
make check-promise                           ok                  0.0   1788.8      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.4      0.1
mutation runner self-test                    ok                 53.0   1790.6     59.0
review fixtures: M12-T3                      FAILED (1)         13.6    618.2      9.6
gradle build                                 ok                840.7   1796.3      4.7
make check-roles                             ok                  0.7    685.8      0.2
proofs                                       ok                119.9   1170.3    150.0
review fixtures: M0-T3b                      ok                  4.9    616.7      2.9     none      2.9         2/1ms
review fixtures: M0-T4                       ok                  9.9    672.0      6.7     none      6.7       16/16ms
review fixtures: M0-T5                       ok                 18.0   1049.6      9.9     1.21      8.1       23/26ms
review fixtures: M0-T6                       ok                 21.3   1192.0     13.4     1.27     10.5       31/29ms
review fixtures: M12-T4c                     ok                 48.4   1388.6     31.4     1.20     26.1       62/61ms
review fixtures: M12-T4                      ok                 53.4   1274.1     35.9     1.22     29.3       78/74ms
review fixtures: M12-T5a                     ok                 37.8    772.3     24.7     1.29     19.0       40/33ms
review fixtures: M12-T5b                     ok                 28.2    738.3     19.2     1.23     15.6       37/39ms
review fixtures: M12-T5c                     ok                 43.4    680.3     25.7     1.37     18.7       48/47ms
review fixtures: M12-T5d                     ok                 34.1    747.7     23.8     1.23     19.3       40/43ms
review fixtures: M12-T6a                     ok                 44.8   1237.2     28.7     1.22     23.3       51/50ms
review fixtures: M1-S1                       ok                 26.6   1039.4     15.4     1.20     12.8       41/45ms
review fixtures: M1-T1a                      ok                 16.8   1176.9     13.2     1.23     10.7       22/18ms
review fixtures: M1-T1d                      ok                  0.2   1237.7      0.1
review fixtures: M1-T3                       ok                 11.7    854.0      7.6     1.25      6.0       12/11ms
review fixtures: M1-T6                       ok                 27.1    954.8     24.2     1.18     20.5         9/6ms
review fixtures: M2-S1                       ok                  2.1    699.2      1.3
review fixtures: M2-T1a                      ok                  0.3    955.4      0.1
review fixtures: M2-T1d                      ok                 30.4   1419.3     22.2
review fixtures: M2-T1e                      ok                  0.3   1443.5      0.1
review fixtures: M2-T3a                      ok                 12.4    909.1      9.8     none      9.8         3/1ms
review fixtures: M2-T3b                      ok                 62.1   1481.5     28.4     1.06     26.6       73/68ms
review fixtures: M2-T6a                      ok                 25.1    773.0     19.4     1.35     14.3       27/22ms
review fixtures: M3-D2spike                  ok                 42.2    896.4     29.2     1.22     23.8       46/40ms
review fixtures: M3-S1                       cancelled             -        -        -
review fixtures: M3-T11                      ok                 25.3    682.0     14.2     1.43      9.9       30/29ms
review fixtures: M3-T12                      ok                100.1    933.8     16.4     1.22     13.4       78/67ms
review fixtures: M3-T13a                     ok                 99.0   1581.0     43.3     1.14     37.7     172/167ms
review fixtures: M3-T16b                     ok                 25.7    833.4     15.3     1.32     11.5       28/25ms
review fixtures: M3-T1a                      ok                  0.2    713.2      0.1
review fixtures: M3-T3c                      ok                  2.4    985.6      1.9
review fixtures: M4-F4                       ok                  0.5    619.1      0.4
review fixtures: M4                          ok                  0.3    682.5      0.2
review fixtures: M4-T1d                      ok                  0.3    699.7      0.1
review fixtures: M4-T2a                      ok                  1.1    683.8      0.5
review fixtures: M4-T2b                      ok                  0.2   1050.1      0.1
review fixtures: M4-T4a                      ok                 28.8    982.9     25.8     1.23     20.9       13/13ms
review fixtures: M4-T4b                      ok                 37.1    971.4     26.0     1.18     22.0       15/13ms
review fixtures: M4-T6                       ok                  0.3    684.4      0.1
review fixtures: M4-T8e                      ok                  0.2    716.4      0.1
review fixtures: M5-F4                       ok                  2.8    622.2      1.8
review fixtures: M5-T1a                      ok                 17.6    636.7     10.1     1.31      7.7       28/28ms
review fixtures: M5-T1c                      ok                 24.6    763.2     17.3     1.29     13.3       18/16ms
review fixtures: M5-T1-f2                    ok                  0.2    684.8      0.1
review fixtures: M5-T2a                      ok                 37.1    830.8     21.5
review fixtures: M5-T2b                      ok                 11.5    692.0      7.2     none      7.2        11/8ms
review fixtures: M5-T2c                      ok                 41.0   1012.6     29.4     1.25     23.5       32/29ms
review fixtures: M6-S1-f4                    ok                122.3    953.8     36.2     1.18     30.7       87/73ms
review fixtures: M6-T1a                      ok                  0.4    831.3      0.2
review fixtures: M6-T1d                      ok                 47.0   1340.0     26.6     1.20     22.1       80/68ms
review fixtures: M6-T1e                      ok                 16.4    638.9     10.4     1.31      7.9       30/29ms
review fixtures: M6-T2a                      ok                 43.3   1220.4     28.8     1.27     22.6       52/54ms
review fixtures: M6-T2b                      ok                 24.6    696.9     14.6     1.33     11.0       27/23ms
review fixtures: M6-T2c                      ok                 30.0    793.5     19.4     1.35     14.3       39/32ms
review fixtures: M6-T2d-f1                   ok                 54.8   1292.7     43.9     1.22     35.9       83/82ms
review fixtures: M6-T2d                      ok                 45.2   1031.4     26.4     1.20     21.9       53/53ms
review fixtures: M6-T2f                      ok                 18.0    927.4     19.5     1.26     15.4         3/1ms
review fixtures: M6-T3a                      ok                 24.4    796.9     16.8     1.35     12.4       27/22ms
review fixtures: M6-T4a                      ok                 23.6    715.8     16.2     1.33     12.2       33/29ms
review fixtures: M6-T4b-f1                   ok                 34.1    807.4     25.1     1.26     19.9       45/43ms
review fixtures: M6-T4b                      ok                 77.1   1159.9     40.8     1.22     33.3     156/156ms
review fixtures: M6-T4c                      ok                 44.9    842.1     30.7     1.26     24.3       58/55ms
review fixtures: M6-T4e                      ok                 57.4   1331.7     42.0     1.24     33.9       97/89ms
review fixtures: M8-T1b                      ok                 17.5    734.1     12.0     1.23      9.7       20/25ms
review fixtures: M8-T3a                      ok                 25.9    650.0     15.6     1.31     11.9       34/32ms
review fixtures: M8-T3b                      ok                 17.2    656.5     10.8     1.37      7.9       15/15ms
review fixtures: M8-T3c                      ok                 23.9    709.9     16.0     1.33     12.0       27/23ms
review fixtures: M8-T5e                      cancelled             -        -        -
review fixtures: M8-T5i                      ok                  6.6    623.8      3.9     none      3.9         7/8ms
review fixtures: M8-T5j                      ok                 11.3    661.7      6.1     1.37      4.4       10/10ms
review fixtures: M8-T5n                      ok                 88.8   1581.0     41.7     1.14     36.3     154/154ms
review fixtures: M8-T5u                      ok                 12.7    712.7      7.4     none      7.4       15/12ms
review fixtures: M8-T7-r5                    ok                 85.0   1417.0     47.1     1.20     39.2     119/108ms
review fixtures: M8-T7-r9                    ok                 48.1   1492.0     37.0     1.06     34.6       40/32ms
build of generated code                      cancelled             -        -        -
conformance --profile quick                  ok                 25.7   1443.0     25.2
determinism check (extract, lean twice, cmp) ok                 43.0   1082.5     23.9
coverage rule (achates coverage)             ok                  1.6   1792.3      1.0
licenses of the public fixtures (achates licenses check) ok                  5.1   1792.3      2.4
gradle daemons                               accounting            -        -     15.9
the gate's own shell                         accounting            -        -   3087.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.04
  at    218.9  took   1.5  cpu   1.0  factor 1.23
  at    240.5  took   1.3  cpu   0.9  factor 1.14
  at    261.8  took   1.9  cpu   1.0  factor 1.21
  at    283.8  took   1.8  cpu   0.9  factor 1.16
  at    305.7  took   2.4  cpu   1.0  factor 1.23
  at    328.2  took   2.9  cpu   0.9  factor 1.06
  at    351.2  took   2.4  cpu   1.1  factor 1.32
  at    373.6  took   2.9  cpu   1.0  factor 1.22
  at    396.6  took   3.2  cpu   1.0  factor 1.21
  at    419.9  took   1.4  cpu   1.0  factor 1.21
  at    441.3  took   1.7  cpu   1.0  factor 1.20
  at    463.0  took   2.0  cpu   1.0  factor 1.20
  at    485.1  took   1.8  cpu   1.0  factor 1.27
  at    506.9  took   2.1  cpu   1.0  factor 1.24
  at    529.1  took   1.8  cpu   1.0  factor 1.22
  at    550.9  took   1.9  cpu   1.0  factor 1.25
  at    572.9  took   1.6  cpu   1.0  factor 1.22
  at    594.5  took   1.7  cpu   1.1  factor 1.30
  at    616.3  took   1.7  cpu   1.0  factor 1.27
  at    638.1  took   1.8  cpu   1.0  factor 1.23
  at    659.9  took   6.1  cpu   1.0  factor 1.28
  at    686.2  took   4.1  cpu   1.1  factor 1.32
  at    710.3  took   2.3  cpu   1.0  factor 1.22
  at    732.7  took   2.2  cpu   1.0  factor 1.22
  at    754.9  took   1.6  cpu   1.0  factor 1.21
  at    776.6  took   1.9  cpu   1.0  factor 1.20
  at    798.6  took   1.9  cpu   1.0  factor 1.27
  at    820.5  took   1.6  cpu   1.0  factor 1.25
  at    842.2  took   1.7  cpu   1.0  factor 1.23
  at    863.9  took   1.7  cpu   1.0  factor 1.18
  at    885.7  took   1.4  cpu   1.0  factor 1.26
  at    907.2  took   1.7  cpu   1.0  factor 1.22
  at    929.0  took   2.2  cpu   1.1  factor 1.32
  at    951.3  took   1.9  cpu   1.0  factor 1.25
  at    973.3  took   1.8  cpu   1.1  factor 1.32
  at    995.1  took   1.7  cpu   1.0  factor 1.26
  at   1016.9  took   1.9  cpu   1.1  factor 1.35
  at   1038.9  took   1.8  cpu   1.1  factor 1.35
  at   1060.7  took   1.7  cpu   1.0  factor 1.29
  at   1082.4  took   1.4  cpu   1.0  factor 1.23
  at   1103.9  took   1.8  cpu   1.1  factor 1.33
  at   1125.8  took   2.0  cpu   1.2  factor 1.43
  at   1147.8  took   2.2  cpu   1.1  factor 1.37
  at   1170.1  took   2.2  cpu   1.1  factor 1.31
  at   1192.4  took   1.8  cpu   1.1  factor 1.30
  at   1202.2  took   0.6  cpu   0.9  factor 1.10
total FAILED wall=1202.2 budget=600 limit=1800.0 C=4611.8 f=1.04 judged=4409.0 Q=4/1 S=2400.0 (wall over the budget)
```

## Final t0 before the blocker commit

`make t0` passes every step: wall 65.8 s, C=111.4, f=1.16,
judged=95.7/240 CPU s. Wall is over the nominal 60 s budget, judged CPU is
within share, so this is a pass. No cold-Gradle cure, limit change, flake
exception or hook bypass was needed. Commit through the normal hook.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0    179.1      0.0
lake callers (scripts/lake.sh --census)      ok                  1.0    179.1      1.1
content hash of the checkout                 ok                  1.0        -        -
gradle test (excluding deep, gate)           ok                 56.7    175.1      0.4
install the achates command                  ok                  0.1    117.8      0.2
achates fixtures lint                        ok                  0.3    117.6      0.5
achates fixtures build (--affected)          ok                  0.5    117.2      0.7
achates fixtures list                        ok                  0.5    116.7      0.7
golden IR and Lean of the fixtures (--affected) ok                  0.4    116.1      0.7
lake build AchatesExec                       ok                  0.2    176.9      0.2
achates diff --affected --profile smoke      ok                  0.4    115.6      0.7
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    105.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.9  factor 1.16
total ok wall=65.8 budget=60 limit=180.0 C=111.4 f=1.16 judged=95.7 Q=4/1 S=240.0 (wall over the budget)
```

## Resumed gate after the reviewer repair (2026-11-12)

The tree starts clean at `65d73049b`. `main` is `9c1c2c790`, already
contained in the branch (8/0 ahead/behind); no merge is needed. The
reviewer's commit repairs the stale positive M12-T3 word controls.
Both requested commands run once, alone in the foreground on lane T
(cores 0,2,4,6, 16 GB): `make proofs`, then `make gate`.

`make proofs` passes: 54 IR entries / 54 Sem.tv theorems, with the
statement and axiom audits passing (12 statements, 12 witnesses,
four templates). The gate has 203 ok check rows, 122 memoized, and
two accounting rows. Every step finishes; no set exceeds its cap,
nothing reaches the limit. It fails only over budget and therefore
**counts under CLAUDE.md; it is not rerun**.

```text
total FAILED, over budget wall=1109.8 budget=600 limit=1800.0 C=3766.2 f=1.00 judged=3766.2 Q=4/1 S=2400.0 (wall over the budget)
```

The Gradle build passes, 42 executed / 2 no-source Test tasks. M12-T3
passes (14.4 s); M8-T5n passes (memoized). Generated-code compilation
passes (725.5 s). The quick differential run passes 20,606 methods
in 1,562 units, 4,180,852 rows, zero mismatches/timeouts/crashes,
none memoized; evidence --all passes. No M6-flake3 occurrence.

IR section 1, assumptions section 4, accepts and its named callers
were re-read; the current type-by-type reading and entry-premise
adequacy references are in [the request](../reviews/M12-T7a.md),
which also holds this gate's complete table. All 19 earlier raw logs
match acceptance.json's sizes/hashes. The current log inventory is
[review-gate-acceptance.json](m12-t7a/review-gate-acceptance.json);
the 3527483-byte gate log stays untracked under build/.

Pre-commit `make t0` passes every step, with no M6-flake3 occurrence:

```text
total ok wall=10.5 budget=60 limit=180.0 C=9.6 f=1.00 judged=9.6 Q=4/1 S=240.0
```

The commit is `git commit -m "M12: sem: request the review"
-m "Role: builder-trusted"`, through the normal hook (which runs t0
again). No hook, budget, limit or comparison is bypassed.
