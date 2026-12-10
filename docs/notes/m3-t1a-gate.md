# The gate of M3-T1a (2026-10-03, branch `M3-T1a`)

`make gate` once, on the commit `7e6def5` with `main` merged (nothing new since `4667cb8`, M3-T13c), by the builder-trusted role, in the agent image; host load 5 to 15 (`uptime`). **Every step that finished is `ok`; the run FAILED only over budget** (601.0 s of 600): `diff --profile quick, fixtures + generated` was cut at its budget (562.5 s, 402 CPU s), the last long step. No step was cancelled by the total; no review set was `OVER CAP` (the highest, M2-T3b, 47.1 CPU s judged at a factor of 1.08; M2-T1a, 38.3); the probe's factor was 1.01 to 1.32 with one reading at 2.79 (a loaded second). Not rerun (decision "M2-over-budget"): the change is a document, the differential reads none of it, and the merge gate decides.

An earlier run of the same branch (commit `fdfbe40`, 332 s) **failed in `review fixtures: M2-T1a`**, a real failure that this branch had caused: the review judge of that set (`tests/fixtures/review/M2-T1a/tools/Judge.java`, `patches`) reads every line of `docs/ir-spec.md` that begins with `| V-`, counts the patches and expects 82; section 10b's rows began that way and added 44 patches on examples it does not know. The rule ids of 10b's rows are in backticks since `7e6def5`, and the set passes (26 s alone, 115.6 s in the gate). That run cancelled `M0-T5`, `M1-T1a` and the differential; they pass in this one.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.4    598.9      0.3
achates fixtures lint                        ok                  1.3    598.1      0.7
achates fixtures build                       ok                  1.8    596.7      1.8
achates fixtures list                        ok                  0.7    594.8      0.8
no forbidden keyword in AchatesExec          ok                  0.0    594.1      0.0
mutation runner self-test                    ok                  2.2    594.0      3.0
make check-promise                           ok                  0.0    591.8      0.0
lake build AchatesExec AchatesProof conformance ok                  0.2    599.0      0.0
gradle build                                 ok                  1.4    598.1      0.8
golden IR and Lean of the fixtures           ok                 21.2    178.2      5.5
make check-roles                             ok                  3.0    156.7      0.4
review fixtures: M0-T3b                      ok                  7.6    154.5      3.5     none      3.5
review fixtures: M0-T4                       ok                 23.4    178.2      9.9     1.10      8.9
review fixtures: M0-T5                       ok                 68.8    415.1     23.4     1.10     21.1
review fixtures: M0-T6                       ok                 70.9    586.8     28.1     1.12     25.0
review fixtures: M1-S1                       ok                107.0    514.4     40.3     1.08     37.2
review fixtures: M1-S2                       ok                 33.8    214.0     14.9     1.05     14.1
review fixtures: M1-T1a                      ok                 55.7    407.1     24.0     1.10     21.7
review fixtures: M1-T1d                      ok                 56.7    374.6     21.3     1.10     19.3
review fixtures: M1-T2                       ok                 53.9    261.0     20.7     1.12     18.5
review fixtures: M1-T3                       ok                 36.3    297.5     12.7     1.06     12.0
review fixtures: M1-T6                       ok                 72.4    587.2     36.2     1.12     32.3
review fixtures: M2-S1                       ok                 28.5    206.8     16.1     1.05     15.3
review fixtures: M2-T1a                      ok                115.6    490.4     42.0     1.09     38.3
review fixtures: M2-T1c                      ok                 25.9    180.0     12.5     1.10     11.3
review fixtures: M2-T1d                      ok                 57.0    317.5     31.4     1.04     30.2
review fixtures: M2-T1e                      ok                 51.2    351.3     25.6     1.04     24.6
review fixtures: M2-T2a                      ok                 48.2    345.9     19.8     1.04     19.0
review fixtures: M2-T2b                      ok                 84.4    575.2     32.5     1.08     30.1
review fixtures: M2-T3a                      ok                 58.4    299.8     18.4     1.04     17.6
review fixtures: M2-T3b                      ok                100.4    515.7     51.0     1.08     47.1
review fixtures: M2-T6a                      ok                 29.0    207.5     11.7     1.05     11.0
review fixtures: M3-S1                       ok                 33.2    241.0     19.3     1.12     17.2
build of generated code                      ok                 24.7    587.2      9.1
conformance --profile quick                  ok                 11.6    587.0      5.3
determinism check (extract, lean twice, cmp) ok                 45.8    260.1     30.4
diff --profile quick, fixtures + generated   OVER BUDGET       562.5    562.4    402.0
coverage rule (achates coverage)             ok                  1.4    594.1      1.0
evidence --all                               skipped (M3)          -        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     12.8  took   5.3  cpu   2.2  factor 1.12
  at     38.1  took   6.2  cpu   2.3  factor 1.17
  at     64.3  took   6.1  cpu   2.3  factor 1.14
  at     90.5  took   6.7  cpu   2.1  factor 1.08
  at    117.3  took   8.4  cpu   2.2  factor 1.09
  at    145.7  took  21.0  cpu   5.5  factor 2.79
  at    186.7  took   6.5  cpu   2.2  factor 1.10
  at    213.1  took   7.0  cpu   2.3  factor 1.16
  at    240.1  took   5.6  cpu   2.3  factor 1.16
  at    265.7  took   9.8  cpu   2.2  factor 1.10
  at    295.6  took   4.9  cpu   2.0  factor 1.04
  at    320.5  took   6.2  cpu   2.1  factor 1.06
  at    346.8  took   9.4  cpu   2.6  factor 1.32
  at    376.3  took   9.7  cpu   2.2  factor 1.12
  at    406.0  took   9.2  cpu   2.1  factor 1.05
  at    435.1  took   6.3  cpu   2.2  factor 1.10
  at    461.5  took   2.6  cpu   2.0  factor 1.02
  at    484.1  took   4.7  cpu   2.2  factor 1.10
  at    508.8  took   2.7  cpu   2.0  factor 1.03
  at    531.6  took   4.0  cpu   2.2  factor 1.09
  at    555.6  took   3.0  cpu   2.0  factor 1.01
  at    578.6  took   3.3  cpu   2.2  factor 1.10
total                                        FAILED, over budget    601.0    600.0
```
