# M4-T1d: the gate

Builder-trusted, 2026-10-06, branch `M4-T1d`. `docs/runs/**` is triage's, so the tables are here. Logs: `build/gate-logs/m4-t1d.txt` and `m4-t1d-2.txt` (git-ignored).

## Run 1, on `708000e0`: FAILED at `review fixtures: M3-T3b`, a real red, fixed

`make gate` stopped at `review fixtures: M3-T3b` (`FAILED (1)`, 18.8 s): "the kits and the tools do not compile": `tests/fixtures/review/M3-T3b/tools/Judge.java:460: incompatible types: PathStep cannot be converted to Expr` (`for (Ir.Expr e : p.steps())`). The change had made `Path.steps()` a list of `PathStep`; that tool reads it as the index expressions of an array path, and this role may not edit a reviewer's set. The gate is fail-fast, so M2-T1e, M2-T2a, M3-T3a and M3-T6 were `cancelled`; every other step of the table was ok.

Fix (commit `79d44856`): the record's component is `parts()` and `steps()` stays M3's accessor (the index expressions, refused for a path through a field). The five sets run alone and pass (`tests/fixtures/review/<set>/run.sh .`, the gate's JVM options): M3-T3b 18 s, M2-T1e 15 s, M2-T2a 15 s, M3-T3a 20 s, M3-T6 16 s.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.0        -        -
install the achates command                  ok                  5.3    597.1      1.7
achates fixtures lint                        ok                  2.8    587.4      0.8
achates fixtures build                       ok                 16.1    584.6      5.0
achates fixtures list                        ok                  4.5    568.3      1.5
no forbidden keyword in AchatesExec          ok                  0.2    563.2      0.0
mutation runner self-test                    ok                  9.7    562.7      4.1
make check-promise                           ok                  0.2    552.9      0.0
lake build AchatesExec AchatesProof conformance ok                 48.5    598.9     65.3
review fixtures: M3-T3b                      FAILED (1)         18.8    149.1      4.5
gradle build                                 ok                 29.9    587.5      0.8
review fixtures: M0-T5                       ok                 57.5    215.7     22.5     1.00     22.5   353/22987ms
review fixtures: M1-T6                       ok                 81.6    416.9     35.9     1.00     35.9   503/40125ms
review fixtures: M2-T1a                      ok                 60.6    216.5     30.4     1.00     30.4   365/23249ms
review fixtures: M2-T1e                      cancelled             -        -        -
review fixtures: M2-T2a                      cancelled             -        -        -
review fixtures: M2-T2b                      ok                 87.8    504.9     34.6     1.00     34.6  879/105365ms
review fixtures: M2-T3b                      ok                 58.7    272.3     42.4     1.00     42.4   397/20273ms
review fixtures: M3-D2spike                  ok                 82.0    298.1     35.2     1.00     35.2   503/23698ms
review fixtures: M3-R2                       ok                120.1    336.8     39.2     1.00     39.2   671/32393ms
review fixtures: M3-T12                      ok                 81.9    504.5     18.4     1.00     18.4   820/97752ms
review fixtures: M3-T13a                     ok                 57.7    213.4     19.7     1.00     19.7   340/21896ms
review fixtures: M3-T3a                      cancelled             -        -        -
review fixtures: M3-T3c                      ok                 64.9    214.2     27.5     1.00     27.5   364/22904ms
review fixtures: M3-T4a                      ok                122.7    421.4     38.4     1.00     38.4   699/52875ms
review fixtures: M3-T6                       cancelled             -        -        -
review fixtures: M4-T3a                      ok                 62.3    335.0     25.3     1.03     24.6   278/11966ms
build of generated code                      ok                 86.3    505.2     27.7
conformance --profile quick                  ok                 19.6    155.2      6.2
determinism check (extract, lean twice, cmp) ok                168.0    505.1     99.9
diff --profile quick, fixtures + generated   ok                108.7    418.7     33.7
evidence --all                               ok                 94.8    309.3     26.9
coverage rule (achates coverage)             ok                  7.0    563.6      2.2
licenses of the public fixtures (achates licenses check) ok                  4.2    563.4      0.9
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     95.1  took   3.6  cpu   1.9  factor 1.00
  at    118.7  took   3.6  cpu   1.9  factor 1.00
  at    142.4  took  12.0  cpu   3.5  factor 1.77
  at    174.5  took   9.0  cpu   2.7  factor 1.36
  at    203.5  took   6.2  cpu   1.9  factor 1.00
  at    229.7  took   4.7  cpu   1.9  factor 1.00
  at    254.4  took   5.3  cpu   1.9  factor 1.00
  at    279.7  took   5.3  cpu   2.1  factor 1.04
  at    305.0  took   3.9  cpu   2.0  factor 1.03
  at    328.9  took   4.6  cpu   2.0  factor 1.00
  at    353.5  took   6.0  cpu   1.9  factor 1.00
  at    379.7  took   5.1  cpu   1.9  factor 1.00
  at    404.8  took   4.6  cpu   1.9  factor 1.00
  at    429.4  took   3.8  cpu   1.8  factor 1.00
  at    453.3  took  10.5  cpu   2.0  factor 1.02
total                                        FAILED            473.6    600.0
```

## Run 2, on `79d44856`: FAILED over budget, every step that finished ok

Total **604.2 s of 600** at a host load of 12 to 16 (the probe readings stayed at factor 1.00 to 1.04, so the sets' CPU readings are the sets' own). Nothing failed. Four review sets were still running when the budget ended and are `OVER BUDGET` (their CPU is a partial reading): **M3-S1, M2-T1c, M2-T6a, M2-S1**. Run alone, each passes: M3-S1 17 s, M2-T1c 9 s, M2-T6a 14 s, M2-S1 11 s (`all ok`). By the rule of `CLAUDE.md` ("a run that fails only over its budget, with every step that finished ok, counts") the run is not repeated. `review fixtures: M4-T3a` (the set of the text) ran ok: 79.8 s, 24.7 CPU s, factor 1.00. `review/M4-T1d/` is not written yet and waits under its line.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
install the achates command                  ok                  0.3    598.2      0.3
achates fixtures lint                        ok                  0.9    597.3      0.8
achates fixtures build                       ok                  2.4    596.4      2.3
achates fixtures list                        ok                  1.1    593.9      1.0
no forbidden keyword in AchatesExec          ok                  0.0    592.7      0.0
mutation runner self-test                    ok                  2.9    592.7      3.5
make check-promise                           ok                  0.0    589.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.7      0.0
review fixtures: M3-S1                       OVER BUDGET        33.9     33.8     15.0
review fixtures: M2-T1c                      OVER BUDGET         3.5      3.4      0.7
review fixtures: M2-T6a                      OVER BUDGET         1.6      1.5      0.4
review fixtures: M2-S1                       OVER BUDGET         1.9      1.8      0.0
gradle build                                 ok                  4.3    597.3      0.7
golden IR and Lean of the fixtures           ok                 50.1     84.2     12.1
review fixtures: M1-T1d                      ok                 49.4     51.5     20.3     1.00     20.3   386/31918ms
review fixtures: M1-T2                       ok                 36.2     39.9     16.9     1.00     16.9   306/27669ms
review fixtures: M1-T6                       ok                113.9    386.6     35.3     1.00     35.3   311/21599ms
review fixtures: M2-T1a                      ok                104.6    339.1     30.3     1.00     30.3   205/13272ms
review fixtures: M2-T1d                      ok                 60.1    145.1     29.9     1.00     29.9   332/21851ms
review fixtures: M2-T1e                      ok                 50.0    234.2     24.5     1.00     24.5   224/20434ms
review fixtures: M2-T2a                      ok                 50.1    164.8     21.2     1.00     21.2   302/20346ms
review fixtures: M2-T3b                      ok                 87.0    332.8     42.5     1.00     42.5   184/12480ms
review fixtures: M3-D2spike                  ok                 97.2    430.3     35.1     1.00     35.1   431/34145ms
review fixtures: M3-R2                       ok                110.5    534.0     39.0     1.00     39.0   637/64434ms
review fixtures: M3-T11                      ok                 59.6     99.7     18.0     1.00     18.0   290/16442ms
review fixtures: M3-T12                      ok                 83.4    423.3     16.2     1.00     16.2   368/27949ms
review fixtures: M3-T13a                     ok                 71.1    114.1     19.7     1.00     19.7   309/17876ms
review fixtures: M3-T1a                      ok                 48.2     99.9     33.7     1.00     33.7   220/12541ms
review fixtures: M3-T1c                      ok                 40.9     42.7     24.7     1.00     24.7   330/28112ms
review fixtures: M3-T3a                      ok                 68.2    168.6     23.1     1.00     23.1   353/23480ms
review fixtures: M3-T3b                      ok                 71.9    171.9     32.4     1.00     32.4   361/23650ms
review fixtures: M3-T3c                      ok                100.1    272.3     27.4     1.00     27.4   311/24634ms
review fixtures: M3-T4a                      ok                103.6    534.2     37.0     1.00     37.0   582/58820ms
review fixtures: M3-T6                       ok                 61.9    207.3     21.8     1.00     21.8   257/15142ms
review fixtures: M4-T3a                      ok                 79.8    244.9     24.7     1.00     24.7   318/25652ms
build of generated code                      ok                 65.2    534.5     21.5
conformance --profile quick                  ok                 15.2    184.0      6.3
determinism check (extract, lean twice, cmp) ok                147.3    534.4     83.1
diff --profile quick, fixtures + generated   ok                110.4    469.0     32.6
evidence --all                               ok                150.6    358.3     26.7
coverage rule (achates coverage)             ok                  2.1    592.8      1.3
licenses of the public fixtures (achates licenses check) ok                  0.6    592.7      0.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     65.8  took   5.0  cpu   1.9  factor 1.00
  at     90.7  took   3.5  cpu   1.9  factor 1.00
  at    114.3  took   4.1  cpu   1.9  factor 1.00
  at    138.4  took   5.5  cpu   1.9  factor 1.00
  at    163.8  took   5.4  cpu   2.0  factor 1.01
  at    189.3  took   5.0  cpu   1.9  factor 1.00
  at    214.3  took   4.3  cpu   1.9  factor 1.00
  at    238.6  took   4.8  cpu   1.9  factor 1.00
  at    263.4  took   6.8  cpu   1.9  factor 1.00
  at    290.4  took   6.8  cpu   1.9  factor 1.00
  at    317.2  took   5.6  cpu   2.0  factor 1.02
  at    342.8  took   7.4  cpu   1.9  factor 1.00
  at    370.2  took   6.5  cpu   2.0  factor 1.00
  at    396.8  took   5.0  cpu   1.9  factor 1.00
  at    421.8  took   4.5  cpu   1.9  factor 1.00
  at    446.3  took   8.2  cpu   2.0  factor 1.01
  at    474.5  took   4.8  cpu   1.9  factor 1.00
  at    499.4  took   4.4  cpu   1.9  factor 1.00
  at    523.7  took   6.2  cpu   1.9  factor 1.00
  at    549.9  took   4.2  cpu   1.9  factor 1.00
  at    574.1  took   5.4  cpu   1.8  factor 1.00
  at    599.6  took   2.5  cpu   1.9  factor 1.00
total                                        FAILED, over budget    604.2    600.0
```
