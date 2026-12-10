# The gate of M3-T14 (builder, 2026-10-03)

One `make gate` in the agent container on branch `M3-T14`, commit `f72496e`, `main` merged just before (already up to date). The branch changes `frontend/coverage` (the reader of `plan/coverage.toml` and the rule), its tests, `docs/testing.md`, `docs/fixture-format.md`, `docs/decisions.md` and `STATUS.md`. Not rerun (CLAUDE.md: a run that fails only over its budget, with every step that finished ok, counts); the merge gate decides.

**Result: FAILED only over budget, 601.4 s of 600.** Every step that finished was `ok`, among them `coverage rule (achates coverage)` (4.1 s, the step this task changes), `gradle build`, `fixtures lint|build|list`, `make check-promise`, `lake build AchatesExec AchatesProof conformance`, `conformance --profile quick` and 18 review sets. The probe factor stayed at 1.08 to 1.33 except one reading of 3.30 at 547 s.

**Cancelled at the budget** (their row says `OVER BUDGET` with the seconds they had left): the determinism check, `review fixtures: M1-T2`, `review fixtures: M1-S2`, `review fixtures: M3-T12`, and `diff --profile quick, fixtures + generated` (542 s, 336 CPU s). Not in the table (never started): the golden IR and Lean step, `make check-roles`, and the review sets `M0-T3b`, `M0-T4`, `M1-T4b` and `M3-S1`.

Table:

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.6        -        -
install the achates command                  ok                  1.0    599.2      0.4
achates fixtures lint                        ok                  2.1    597.3      0.7
achates fixtures build                       ok                  4.6    595.1      1.8
achates fixtures list                        ok                  2.2    590.5      0.9
no forbidden keyword in AchatesExec          ok                  0.0    588.2      0.0
mutation runner self-test                    ok                  7.6    588.1      3.7
make check-promise                           ok                  0.0    580.4      0.0
lake build AchatesExec AchatesProof conformance ok                 21.0    599.3     25.0
determinism check (extract, lean twice, cmp) OVER BUDGET        10.4     10.2      0.0
review fixtures: M1-T2                       OVER BUDGET        59.9     59.7     24.7
gradle build                                 ok                 14.7    597.3      1.0
review fixtures: M0-T5                       ok                 74.1    394.3     23.9     1.13     21.1
review fixtures: M0-T6                       ok                 67.4    572.5     28.2     1.13     24.8
review fixtures: M1-S1                       ok                 89.8    513.5     37.6     1.15     32.5
review fixtures: M1-S2                       OVER BUDGET         0.0      0.0      0.0
review fixtures: M1-T1a                      ok                 62.1    377.7     25.1     1.13     22.1
review fixtures: M1-T1d                      ok                 75.1    423.1     24.2     1.13     21.3
review fixtures: M1-T3                       ok                 66.7     77.1     24.5     1.19     20.5
review fixtures: M1-T6                       ok                120.5    315.2     38.0     1.14     33.2
review fixtures: M2-T1a                      ok                126.9    504.9     35.5     1.15     30.7
review fixtures: M2-T1d                      ok                101.0    319.5     34.9     1.14     30.5
review fixtures: M2-T1e                      ok                 72.3    194.5     27.5     1.08     25.3
review fixtures: M2-T2a                      ok                 44.8    122.1     21.3     1.16     18.3
review fixtures: M2-T2b                      ok                 79.7    572.9     33.3     1.13     29.4
review fixtures: M2-T3a                      ok                 37.5    217.9     18.4     1.08     16.9
review fixtures: M2-T3b                      ok                 98.1    492.9     48.9     1.15     42.2
review fixtures: M3-D2spike                  ok                 59.0    572.8     31.2     1.13     27.4
review fixtures: M3-T12                      OVER BUDGET       348.2    347.8     17.3
build of generated code                      ok                 30.6    573.0      9.8
conformance --profile quick                  ok                119.9    180.0     96.9
diff --profile quick, fixtures + generated   OVER BUDGET       542.3    542.1    336.2
coverage rule (achates coverage)             ok                  4.1    588.2      1.2
evidence --all                               skipped (M3)          -        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     27.0  took   5.1  cpu   2.3  factor 1.14
  at     52.1  took   5.7  cpu   2.2  factor 1.13
  at     77.9  took   5.2  cpu   2.3  factor 1.15
  at    103.1  took   8.2  cpu   2.3  factor 1.15
  at    131.3  took  10.5  cpu   2.3  factor 1.18
  at    161.8  took  11.8  cpu   2.4  factor 1.20
  at    193.6  took   9.5  cpu   2.5  factor 1.25
  at    223.1  took   7.9  cpu   2.4  factor 1.21
  at    251.0  took   6.8  cpu   2.2  factor 1.13
  at    277.8  took   5.5  cpu   2.3  factor 1.14
  at    303.3  took   4.4  cpu   2.3  factor 1.19
  at    327.9  took   9.7  cpu   2.3  factor 1.19
  at    357.6  took  10.4  cpu   2.2  factor 1.14
  at    388.1  took   6.4  cpu   2.3  factor 1.14
  at    414.5  took   3.9  cpu   2.1  factor 1.08
  at    438.5  took   8.8  cpu   2.2  factor 1.10
  at    467.3  took   6.4  cpu   2.2  factor 1.10
  at    493.7  took   7.1  cpu   2.3  factor 1.16
  at    520.8  took   6.8  cpu   2.4  factor 1.19
  at    547.6  took  17.5  cpu   6.5  factor 3.30
  at    585.1  took   9.6  cpu   2.6  factor 1.33
total                                        FAILED, over budget    601.4    600.0
```
