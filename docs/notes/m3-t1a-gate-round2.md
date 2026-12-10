# The gate of M3-T1a, round 2 (2026-10-03, branch `M3-T1a`, commit `5530ffc`)

Two runs, by the builder-trusted role, in the agent image, host load 5 to 11 (`uptime`). **The gate of the branch is red, for a reason outside this change; a copy of the tree without the reviewer's new set judges the rest, and is evidence, not the gate.**

## 1. `make gate` on the branch (124 s): FAILED in `review fixtures: M3-D2spike`

The step runs its fifth part ("the goldens of D2Shapes.java against the second reading ...", `tests/fixtures/review/M3-D2spike/run.sh`, check (a)): every review fixture of a milestone at most the current one must have its IR document and five Lean modules under each compiler it lists. The reviewer's set of round 1, `tests/fixtures/review/M3-T1a/` (commit `7b6817f`, milestone `M3`, 13 fixtures), has none: **132 failures, all of the form `no <golden> for review/M3-T1a/<File> under <compiler>`** (9 `.java` x 2 compilers x 6, 3 `.asm` x 6, 1 `.kt` x 6; `grep` finds no failure that names another file). The goldens need the lifter and the emitter of M3 (M3-T1c, M3-T4b); `STATUS.md` "Waiting fixtures" lists the set as waiting for them, and this part of the judge does not read that section. The check reads fixture headers and the golden tree, which this change does not touch, so the step would fail the same way on `7b6817f` (not run there). The gate then cancelled `review fixtures: M1-T6`, `M2-T1a`, `M2-T3b` and `diff --profile quick`.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.7        -        -
install the achates command                  ok                  0.3    599.0      0.3
achates fixtures lint                        ok                  0.7    598.4      0.7
achates fixtures build                       ok                  1.4    597.6      1.8
achates fixtures list                        ok                  0.6    596.2      0.8
no forbidden keyword in AchatesExec          ok                  0.0    595.5      0.0
mutation runner self-test                    ok                  2.3    595.5      3.4
make check-promise                           ok                  0.0    593.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    599.1      0.0
review fixtures: M3-D2spike                  FAILED (1)        107.5    586.4     52.2
gradle build                                 ok                  1.5    598.4      0.8
review fixtures: M0-T6                       ok                 64.3    586.3     28.6     1.11     25.6
review fixtures: M1-T6                       cancelled             -        -        -
review fixtures: M2-T1a                      cancelled             -        -        -
review fixtures: M2-T2b                      ok                 72.6    586.5     32.4     1.11     29.1
review fixtures: M2-T3b                      cancelled             -        -        -
build of generated code                      ok                 27.9    586.6      9.7
diff --profile quick, fixtures + generated   cancelled             -        -        -
coverage rule (achates coverage)             ok                  1.3    595.5      1.1
evidence --all                               skipped (M3)          -        -        -
```

## 2. `make gate` in a scratch copy without `tests/fixtures/review/M3-T1a` (600.6 s): every step that finished is `ok`, FAILED only over budget

The recipe of the notes of M3-T2 (`git archive HEAD` with the set excluded, `git init`, `installDist`, `make gate` in the background; `build/scratch-gate/copy`, not kept). **`review fixtures: M3-D2spike` is `ok` here** (so the 132 failures are the set's, and nothing else in it), no step is cancelled, and the only red row is `diff --profile quick, fixtures + generated`, cut at its slice (535.8 s, 363.4 CPU s; probe factors 1.03 to 1.18): the over-budget case that CLAUDE.md counts (decision "M2-over-budget"), as in the three runs before (601.0 s, 601.7 s, 610.6 s). Not rerun.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.7        -        -
install the achates command                  ok                  1.0    599.1      0.5
achates fixtures lint                        ok                  1.0    597.4      0.7
achates fixtures build                       ok                  2.5    596.3      1.8
achates fixtures list                        ok                  1.3    593.7      0.9
no forbidden keyword in AchatesExec          ok                  0.0    592.2      0.0
mutation runner self-test                    ok                  7.2    592.2      3.7
make check-promise                           ok                  0.0    584.8      0.0
lake build AchatesExec AchatesProof conformance ok                 26.8    599.2     40.5
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                 20.9     85.7      5.8
make check-roles                             ok                  0.0     72.2      0.0
review fixtures: M0-T3b                      ok                 10.1     82.4      3.8     none      3.8
review fixtures: M0-T4                       ok                 30.2    116.6     10.1     1.13      8.9
review fixtures: M0-T5                       ok                101.4    385.9     23.6     1.03     22.8
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 89.6    284.4     35.5     1.08     32.8
review fixtures: M1-S2                       ok                 28.9    184.3     15.7     1.09     14.3
review fixtures: M1-T1a                      ok                 65.3    249.9     24.7     1.12     21.9
review fixtures: M1-T1d                      ok                 79.4    473.2     23.4     1.11     21.0
review fixtures: M1-T2                       ok                 49.4    166.4     19.5     1.05     18.5
review fixtures: M1-T3                       ok                 44.5    194.6     14.0     1.09     12.8
review fixtures: M1-T6                       ok                 92.3    565.9     38.5     1.07     35.7
review fixtures: M2-S1                       ok                 35.5    149.9     16.7     1.05     15.9
review fixtures: M2-T1a                      ok                 69.2    565.7     34.6     1.07     32.1
review fixtures: M2-T1c                      ok                 21.2     86.0     12.8     1.09     11.7
review fixtures: M2-T1d                      ok                 80.2    330.4     32.4     1.08     29.9
review fixtures: M2-T1e                      ok                 70.8    401.4     26.6     1.03     25.7
review fixtures: M2-T2a                      ok                 61.6    447.7     21.8     1.11     19.5
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 67.4    234.0     18.8     1.09     17.3
review fixtures: M2-T3b                      ok                 94.3    496.0     48.3     1.11     43.3
review fixtures: M2-T6a                      ok                 28.1    114.0     12.2     1.13     10.7
review fixtures: M3-D2spike                  ok                117.9    566.2     52.1     1.07     48.3
review fixtures: M3-S1                       ok                 31.4    114.1     20.4     1.13     18.0
build of generated code                      ok                 30.1    566.3      9.5
conformance --profile quick                  ok                159.0    393.2     93.7
determinism check (extract, lean twice, cmp) ok                 40.8    155.1     25.0
diff --profile quick, fixtures + generated   OVER BUDGET       535.8    535.8    363.4
coverage rule (achates coverage)             ok                  4.1    592.3      1.2
evidence --all                               skipped (M3)          -        -        -
```

## 3. The set under review, alone

`tests/fixtures/review/M3-T1a/run.sh` (the default mode, 25 inputs per method on a C1-only JVM, no Kotlin): **all ok**, 15 s of wall and 23 CPU s: both lifters give the filed bytes for 13 fixtures + 3 programs under javac, ECJ and the assembler (`MergeFrame` included); 26 of 26 expected documents accepted by the product's validator; the five planted errors refused; the inverted null test is not what the lifters write. The set has no row in the gate of section 1 because that gate stopped before it. `--deep` (kotlinc's `Intrinsics.kt`, 200 inputs per method, the JVM's defaults): **all ok** too, 38 s of wall and 66 CPU s.
