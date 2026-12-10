# M12-T7b frontend stages: gate census prerequisite

One foreground `make gate` on clean `dfa26554d816e534ee1bd7e132b380b59250e679`, lane L, cores 8–11, 16 GB;
finished 2026-11-12. Exit 2. **Substantive failure, not a qualifying budget-only
gate.** The M8-T5n review census refuses the eight current TvCheck modules
outside AchatesProof.ScanTest's measured import closure. Gradle, M6-T2d-f1 and
the generated-code build were cancelled after the failure. No wall-limit stop
or confirmed M6-flake3 occurrence.

Initial `/proc/loadavg`: `19.50 19.70 19.53 21/1729 35802`. Sampled one-minute load range:
14.59–28.00.
The table's probe factors and judged CPU values are authoritative; host load
does not excuse the census failure.

## Decisive failure and owner

```text
M8-T5n review: Leaf.lean ok
M8-T5n review: FAIL Census.lean:
/home/wenye/projects/codetrans/achates/wt/M12-T7b/tests/fixtures/review/M8-T5n/lean/ReviewM8T5n/Census.lean:37:0: error: 8 of 917 modules a suite file may import are outside the import closure of AchatesProof.ScanTest, so the library's census does not measure them: [AchatesProof.TvCheck.InputTests,
 AchatesProof.TvCheck.Input,
 AchatesProof.TvCheck.Check,
 AchatesProof.TvCheck.Source,
 AchatesProof.TvCheck.SelfTest,
 AchatesProof.TvCheck.Json,
 AchatesProof.TvCheck.Main,
 AchatesProof.TvCheck.Stages]
/home/wenye/projects/codetrans/achates/wt/M12-T7b/tests/fixtures/review/M8-T5n/lean/ReviewM8T5n/Census.lean:36:0: error: ❌️ Docstring on `#guard_msgs` does not match generated message:

-
+ error: 8 of 917 modules a suite file may import are outside the import closure of AchatesProof.ScanTest, so the library's census does not measure them: [AchatesProof.TvCheck.InputTests,
+  AchatesProof.TvCheck.Input,
+  AchatesProof.TvCheck.Check,
+  AchatesProof.TvCheck.Source,
+  AchatesProof.TvCheck.SelfTest,
+  AchatesProof.TvCheck.Json,
+  AchatesProof.TvCheck.Main,
+  AchatesProof.TvCheck.Stages]
M8-T5n review: collide ok
M8-T5n review: BuildConfig ok
M8-T5n review: FAILED
```

`tests/fixtures/review/M8-T5n/lean/ReviewM8T5n/Census.lean:37–54` enumerates
all importable AchatesProof/AchatesExec/Init modules, imports constants only,
and compares the candidates with the transitive header closure of
AchatesProof.ScanTest. ScanTest's literal import list does not include the
new program. All eight named modules have current tracked source files;
these are required program products, not abandoned products to prune.
The gate's unchanged exec-keywords check and proofs row pass.

Per `M12-T7:plan/M12-tasks.md`, M12-T7b's audit-blocker clause (immediately
before its acceptance; line 246 in build/m12-tasks-t7.md), this goes to
M12-T7c's audit/wiring owner. Architect decision M12-T7b item 6.1 also limits
this resumed implementation to TvCheck/. No ScanTest, fixture, script, census
comparison, module product or allowance was changed for this run. The owner
must cover the program in the measurement with its comparisons intact, then
return the branch for one gate and the review request. C normally follows B's
merge, so the operator/architect must supply this prerequisite before that
merge. Direct acceptance remains 16/16 honest/negative forms, 54/54 suite
methods, and make proofs green. Review remains **not requested**.

## Gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.2      0.0
lake callers (scripts/lake.sh --census)      ok                  0.8   1799.2      1.2
content hash of the checkout                 ok                  1.0        -        -
install the achates command                  ok                  0.2   1796.7      0.3
achates fixtures lint                        ok                  0.5   1796.4      0.8
achates fixtures build                       ok                  2.0   1795.8      3.5
achates fixtures list                        ok                  0.7   1793.7      1.0
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.8   1792.9      0.8
semantics sentence citations                 ok                  0.3   1792.1      0.2
mutation runner self-test                    ok                 96.1   1791.7     88.4
deep verdict judge self-test                 ok                  1.2   1689.2      1.6
make check-promise                           ok                  0.0   1687.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.3      0.1
review fixtures: M8-T5n                      FAILED (1)        140.6    822.9     65.7
gradle build                                 cancelled             -        -        -
proofs                                       ok                 84.0   1400.9     35.9
review fixtures: M2-T1d                      ok                 37.5    721.7     30.2
review fixtures: M2-T1e                      ok                 43.9    867.1     29.0
review fixtures: M2-T3b                      ok                 89.1    979.8     38.9     1.66     23.4       73/55ms
review fixtures: M3-D2spike                  ok                 69.1   1236.9     38.8     1.64     23.6      123/96ms
review fixtures: M3-T13a                     ok                142.0   1288.8     59.0     1.60     36.9     254/208ms
review fixtures: M3-T4a                      ok                117.7   1167.6     57.1     1.52     37.5     183/137ms
review fixtures: M3-T6                       ok                 79.4   1316.5     36.5     1.60     22.8     169/146ms
review fixtures: M6-T2d-f1                   cancelled             -        -        -
review fixtures: M6-T4c                      ok                 63.0   1043.0     39.0     1.58     24.6       81/55ms
review fixtures: M6-T4e                      ok                111.7   1400.9     59.7     1.60     37.2     163/124ms
review fixtures: M6-T6                       ok                 78.3    800.1     42.4     1.58     26.7     125/106ms
review fixtures: M8-T7-r5                    ok                103.1   1146.5     48.7     1.52     31.9     167/128ms
review fixtures: M8-T7-r9                    ok                 82.7    890.3     49.3     1.53     32.0     125/119ms
build of generated code                      cancelled             -        -        -
conformance --profile quick                  ok                  7.1    807.4      6.0
determinism check (extract, lean twice, cmp) ok                182.2   1049.6    190.3
coverage rule (achates coverage)             ok                  1.4   1793.0      1.5
licenses of the public fixtures (achates licenses check) ok                  4.4   1792.9      3.5
gradle daemons                               accounting            -        -   1706.4
the gate's own shell                         accounting            -        -   1539.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.7  cpu   1.1  factor 1.00
  at    399.1  took   2.4  cpu   1.4  factor 1.70
  at    421.5  took   3.2  cpu   1.5  factor 1.88
  at    444.8  took   2.9  cpu   1.3  factor 1.60
  at    467.7  took   2.6  cpu   1.4  factor 1.66
  at    490.4  took   4.0  cpu   1.4  factor 1.68
  at    514.4  took   3.0  cpu   1.3  factor 1.60
  at    537.5  took   3.0  cpu   1.3  factor 1.61
  at    560.5  took   2.8  cpu   1.4  factor 1.68
  at    583.4  took   2.9  cpu   1.3  factor 1.64
  at    606.3  took   3.0  cpu   1.4  factor 1.69
  at    629.4  took   2.1  cpu   1.3  factor 1.65
  at    651.6  took   2.2  cpu   1.3  factor 1.62
  at    673.8  took   2.9  cpu   1.3  factor 1.64
  at    696.7  took   2.0  cpu   1.2  factor 1.52
  at    718.8  took   2.4  cpu   1.3  factor 1.57
  at    741.3  took   2.6  cpu   1.3  factor 1.61
  at    764.0  took   2.4  cpu   1.3  factor 1.58
  at    786.4  took   2.7  cpu   1.3  factor 1.59
  at    809.2  took   2.8  cpu   1.4  factor 1.68
  at    832.1  took   5.2  cpu   1.4  factor 1.68
  at    857.3  took   3.9  cpu   1.4  factor 1.69
  at    881.4  took   6.0  cpu   1.4  factor 1.70
  at    907.5  took   3.5  cpu   1.4  factor 1.66
  at    931.1  took   2.4  cpu   1.3  factor 1.53
  at    953.5  took   2.7  cpu   1.3  factor 1.61
  at    976.3  took   3.3  cpu   1.3  factor 1.61
  at    999.7  took   2.4  cpu   1.3  factor 1.60
  at   1022.1  took   2.8  cpu   1.4  factor 1.68
  at   1044.9  took   2.8  cpu   1.3  factor 1.58
  at   1067.8  took   3.6  cpu   1.3  factor 1.63
  at   1091.5  took   2.5  cpu   1.4  factor 1.65
  at   1114.0  took   2.2  cpu   1.3  factor 1.61
  at   1127.3  took   0.6  cpu   1.0  factor 1.20
total FAILED wall=1127.3 budget=600 limit=1800.0 C=4176.0 f=1.00 judged=4176.0 Q=4/1 S=2400.0 (wall over the budget)
```

Raw evidence stays out of git: `build/m12-t7b-stages-gate.log` is 510617 bytes,
SHA-256 `0318d6903837dfc5fd4b4b0a1de1b4b5f8c8eeb7888436ce4d6628bb954c062d`. Reproduce from the checkpoint:
`make gate > build/m12-t7b-stages-gate.log 2>&1`.
