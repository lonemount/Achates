# The gate of M3-T1b (2026-10-03, branch `M3-T1a`)

`make gate` once, on the commit `09b4bd3` (`main` merged: M3-D2spike, `afefb50`), by the builder, in the agent image; host load not read. **Every step that finished is ok and none failed; the run was cut at its budget, 601.7 s** (decision "M2-over-budget"): `diff --profile quick` (441.9 s, 188 CPU s) and `conformance --profile quick` were cut at their budgets, `review fixtures: M2-T2a` and `review fixtures: M2-T1a` were cut as they started, and **the steps the pool had not started were cancelled**: `golden IR and Lean of the fixtures`, `make check-roles`, `determinism check`, and the review sets M0-T3b, M0-T4, M1-S2, M1-T2, M1-T3, M1-T4b, M2-S1, M2-T1c, M2-T3a, M2-T6a, M3-S1. The probe factors were 1.01 to 1.25. Not rerun.

What the cancelled steps would have judged was run one by one on the same commit, so that the record has them (all ok): `bin/achates fixtures golden` (532 IR documents and 2,660 Lean modules, all equal), `make check-roles`, `scripts/determinism.sh` (532 IR documents and 385 package files identical in two runs, 48 s), and the sets `M2-T1a` (46 s), `M2-T2a` (28 s), `M0-T3b`, `M0-T4`, `M1-S2`, `M1-T2`, `M1-T3`, `M1-T4b`, `M2-S1`, `M2-T1c`, `M2-T3a`, `M2-T6a`, `M3-S1` (9 to 82 s each). `diff --profile quick` and `conformance --profile quick` are not run again: this commit changes `frontend/ir`'s validator and schema and no lifter, emitter or runtime, and the 532 IR documents of the goldens, which the lifter writes through the validator, are equal.

Why the gate is slower than the branch's first one (332 s on the spec alone, 601.0 s on its last commit): a change of `frontend/ir` changes the key of every Gradle test and of every differential result (`achates affected` names everything), so the first gate after it has nothing memoized; the t0 hook needed four runs (each memoizes what it finished) and the gate's `diff --profile quick` ran cold. M3-T13a (results keyed on what they read) is the planned remedy.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  2.3        -        -
install the achates command                  ok                  6.8    597.2      1.4
achates fixtures lint                        ok                  3.2    589.3      0.7
achates fixtures build                       ok                  6.1    586.0      1.9
achates fixtures list                        ok                  3.8    579.8      0.9
no forbidden keyword in AchatesExec          ok                  0.0    575.8      0.0
mutation runner self-test                    ok                 16.3    575.5      4.0
make check-promise                           ok                  0.1    559.1      0.0
lake build AchatesExec AchatesProof conformance ok                 55.1    597.3     36.8
diff --profile quick, fixtures + generated   OVER BUDGET       441.9    441.8    188.3
review fixtures: M2-T2a                      OVER BUDGET         2.9      2.8      0.0
review fixtures: M2-T1a                      OVER BUDGET        55.1     55.0     19.2
gradle build                                 ok                270.6    589.3      1.1
review fixtures: M0-T5                       ok                114.5    388.5     23.4     1.12     20.8
review fixtures: M0-T6                       ok                117.5    506.5     29.9     1.14     26.2
review fixtures: M1-S1                       ok                 90.8    506.9     38.3     1.14     33.6
review fixtures: M1-T1a                      ok                 88.9    144.8     26.0     1.22     21.2
review fixtures: M1-T1d                      ok                 85.5    415.8     23.6     1.19     19.7
review fixtures: M1-T6                       ok                128.9    273.8     39.9     1.07     37.2
review fixtures: M2-T1d                      ok                 85.7     88.9     33.8     1.01     33.5
review fixtures: M2-T1e                      ok                 92.9    318.0     28.0     1.12     24.8
review fixtures: M2-T2b                      ok                134.1    223.4     34.8     1.07     32.4
review fixtures: M2-T3b                      ok                 99.3    153.9     50.0     1.22     40.7
review fixtures: M3-D2spike                  ok                175.8    330.0     53.7     1.07     50.1
build of generated code                      ok                 64.6    507.3     10.1
conformance --profile quick                  OVER BUDGET        54.3     54.1     22.8
coverage rule (achates coverage)             ok                  7.0    575.8      1.2
evidence --all                               skipped (M3)          -        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     93.1  took   9.9  cpu   2.2  factor 1.14
  at    123.0  took  10.4  cpu   2.4  factor 1.23
  at    153.4  took  15.0  cpu   2.3  factor 1.18
  at    188.5  took  10.6  cpu   2.4  factor 1.23
  at    219.2  took   7.9  cpu   2.4  factor 1.19
  at    247.1  took  10.5  cpu   2.4  factor 1.22
  at    277.7  took  10.2  cpu   2.2  factor 1.12
  at    308.0  took  14.6  cpu   2.3  factor 1.18
  at    342.6  took  14.7  cpu   2.4  factor 1.23
  at    377.4  took  10.0  cpu   2.5  factor 1.25
  at    407.4  took  10.2  cpu   2.3  factor 1.15
  at    437.6  took   6.8  cpu   2.1  factor 1.07
  at    464.5  took   9.7  cpu   2.5  factor 1.25
  at    494.1  took  12.4  cpu   2.4  factor 1.23
  at    526.6  took  11.6  cpu   2.4  factor 1.22
  at    558.2  took  11.0  cpu   2.2  factor 1.10
  at    589.2  took   5.9  cpu   2.0  factor 1.01
total                                        FAILED, over budget    601.7    600.0
make: *** [Makefile:21: gate] Error 1
```

## Step 3 of 3: the records landed (builder, 2026-10-03)

`make gate` once on the tree with `ir-m3-records.patch` applied (on `26f833c`), at a host load of 11 to 13: **every step that finished is ok and none failed; the run was cut at its budget, 610.6 s** (decision "M2-over-budget"). No step was cancelled. Four steps were cut at their own caps: `diff --profile quick` (539.2 s, 157.6 CPU s), `review fixtures: M2-T1c` (71.0 s), `golden IR and Lean of the fixtures` (4.7 s against 3.5) and the determinism check (15.4 s against 14.9). The other 23 review sets, `gradle build` (8.0 s), `conformance --profile quick` (33.7 s), `build of generated code` (39.7 s) and the rest are ok; probe factors 1.05 to 1.28.

What the cut steps would have judged was run one by one on the same tree (all ok): `bin/achates fixtures golden` (532 IR documents and 2,660 Lean modules, all equal: the writer's bytes did not change; 32 s), `scripts/determinism.sh` (532 IR documents and 385 package files identical in two runs, 81 s), the set `M2-T1c` (23 s), `make check-roles`. `diff --profile quick` is not run again: the 532 equal goldens are what the lifter writes through the new writer and validator, and the commit adds no lifter, emitter or runtime behavior (the steps 1 and 2 `default`s are unreachable for M1 and M2 input).

Before the gate: `./gradlew :frontend:ir:test` ok (6 s, build cache); `make t0` was cut at its 60 s five times (the records change every module's inputs and the load was 11), then `./gradlew -q test :frontend:cli:installDist` run alone (100 s) and `make t0` ok in 31.6 s.
