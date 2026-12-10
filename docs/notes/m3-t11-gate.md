# The gate of M3-T11 (builder-trusted, 2026-10-03)

One `make gate` in the agent container on branch `M3-T11`, commit `b5ebf71` (after `git merge main`: already up to date, `main` was at `2bb4f9d`). The branch changes two test classes of `frontend/emit`, `docs/notes/{d2-scale,emitter}.md` and `STATUS.md`; no source, golden, fixture or runtime file. Host load average at the end: 18.5 (17.8 over 5 minutes, 14.5 over 15).

**Result: FAILED, over budget, 602.1 s of 600.** Every step that finished is `ok`; none is `OVER CAP`. Not rerun (CLAUDE.md, "Always"); the merge gate decides.

- **Cut at the budget:** `diff --profile quick, fixtures + generated` (520.4 s, 272 CPU s: the longest step, at a load of 15 to 18), and the review sets `M2-T1c`, `M1-S2` and `M2-T3a`.
- **Never started (no row):** `golden IR and Lean of the fixtures`, `make check-roles`, and the review sets `M0-T3b`, `M0-T4`, `M1-T4b`, `M2-S1`, `M2-T6a`, `M3-S1`.
- **Run alone afterwards:** `make check-roles`: ok. `achates fixtures golden`: 532 documents equal, 2660 Lean modules equal, 0 missing, 0 failures, milestone M3 (5.8 s). The cut and unstarted review sets were not run alone: the branch changes no file they read.
- **What this branch could change in the gate:** `gradle build` (ran, `ok`, 36.3 s) and `build of generated code` (ran, `ok`). The gate's log does not say whether `:frontend:emit:test` ran in `gradle build` or came from the build cache (the same inputs had run just before, by hand: `./gradlew :frontend:emit:test`, BUILD SUCCESSFUL in 1 m 42 s, `RandomFlowRunTest`'s gate test 23.8 s in `partial_fixpoint`). The cut `diff` step reads the runtime and the emitter's main code, not its tests.
```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.5        -        -
install the achates command                  ok                  2.7    599.2      1.1
achates fixtures lint                        ok                  4.5    594.5      1.4
achates fixtures build                       ok                  4.8    589.9      1.9
achates fixtures list                        ok                  7.6    585.0      2.3
no forbidden keyword in AchatesExec          ok                  0.0    577.3      0.0
mutation runner self-test                    ok                 18.5    577.1      8.0
make check-promise                           ok                  0.0    558.5      0.0
lake build AchatesExec AchatesProof conformance ok                 42.2    599.4     52.9
diff --profile quick, fixtures + generated   OVER BUDGET       520.4    520.3    272.2
review fixtures: M2-T1c                      OVER BUDGET         7.0      6.9      0.9
review fixtures: M1-S2                       OVER BUDGET        12.5     12.5      4.0
review fixtures: M2-T3a                      OVER BUDGET        25.7     25.7      8.1
gradle build                                 ok                 36.3    594.5      1.7
review fixtures: M0-T5                       ok                 94.2    268.8     24.8     1.11     22.3
review fixtures: M0-T6                       ok                 90.9    184.4     29.8     1.19     24.9
review fixtures: M1-S1                       ok                109.8    363.6     36.0     1.07     33.4
review fixtures: M1-T1a                      ok                 64.3    128.9     26.4     1.19     22.0
review fixtures: M1-T1d                      ok                 78.6    276.0     23.0     1.07     21.4
review fixtures: M1-T2                       ok                 51.5     64.4     19.9     1.14     17.3
review fixtures: M1-T3                       ok                 44.9    174.2     14.6     1.20     12.2
review fixtures: M1-T6                       ok                134.6    551.3     37.3     1.11     33.4
review fixtures: M2-T1a                      ok                 72.2    551.5     33.5     1.11     30.0
review fixtures: M2-T1d                      ok                102.7    467.3     34.5     1.15     29.8
review fixtures: M2-T1e                      ok                 69.0    253.7     27.4     1.11     24.6
review fixtures: M2-T2a                      ok                 44.4    107.9     21.5     1.19     18.0
review fixtures: M2-T2b                      ok                 84.1    551.7     32.5     1.11     29.1
review fixtures: M2-T3b                      ok                139.7    416.0     49.6     1.07     46.0
review fixtures: M3-D2spike                  ok                 84.8     91.9     32.0     1.14     27.9
review fixtures: M3-T12                      ok                 88.8    197.1     17.5     1.19     14.6
build of generated code                      ok                 31.1    551.7      9.4
conformance --profile quick                  ok                209.9    479.2     98.1
determinism check (extract, lean twice, cmp) ok                 37.3     63.3     25.8
coverage rule (achates coverage)             ok                 12.1    577.3      3.2
evidence --all                               skipped (M3)          -        -        -
```

## `AFFECTED=1 make deep` (the task's third acceptance line)

Run on commit `259ad79` (the code is `b5ebf71`), started 11:50 UTC, host load average 2.9 / 7.3 / 9.9 at 12:00. `achates affected --since main --list modules` gives `:frontend:cli`, `:frontend:coverage`, `:frontend:emit`. **FAILED, 1145.9 s, in its first part, the fresh gate (`GATE_FRESH=1`, no memo): four review sets were `OVER CAP`, and the tier stopped there.** Its own steps (`gradle deepTest (affected since main)`, `conformance --profile deep --affected`, `diff --profile deep --affected`) did not run, and the table has no row for them; `diff --profile quick, fixtures + generated` reads `cancelled`. Not rerun.

- **The four sets** (user + sys of their own processes; the cap is 60 CPU s): `M2-T1a` 67.9 (factor 1.04, judged 65.0), `M2-T2b` 83.3 (1.08, 76.7), `M3-D2spike` 74.1 (1.04, 71.0), `M3-T12` 72.4 (1.04, 69.3). In this branch's gate, a quarter of an hour before, with memoized lake caches: 33.5, 32.5, 32.0 and 17.5. All other sets `ok`. The sets are the reviewers' (`tests/fixtures/review/`); this branch changes no file they read (two test classes of `frontend/emit`). It is the class that `STATUS.md` has under "Failures under triage" for `M3-D2spike` and that M3-R1 routes (sets whose CPU is above 48); here it also hit three more sets in the fresh form. Not a cause that this branch can remove.
- **Run by hand, as `tier_deep` would have** (all ok): `./gradlew :frontend:emit:deepTest` (15 m 57 s; the numbers of `d2-scale.md`), `./gradlew :frontend:cli:deepTest :frontend:coverage:deepTest` (4 m 51 s, exit 0), `bin/achates conformance --ops all --affected --since main --profile deep` (0 of 37 operations), `bin/achates diff --method all --affected --since main --profile deep` (nothing affected).

```
tier deep: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.5        -        -
install the achates command                  ok                  0.2     none      0.4
achates fixtures lint                        ok                  0.5     none      0.9
achates fixtures build                       ok                  3.6     none      7.0
achates fixtures list                        ok                  0.7     none      1.4
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                  6.3     none      7.4
make check-promise                           ok                  0.0     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1     none      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                 36.7     none     18.3
make check-roles                             ok                  0.6     none      0.1
review fixtures: M0-T3b                      ok                 15.9     none      4.0     1.17      3.4
review fixtures: M0-T4                       ok                 31.3     none     11.6     1.14     10.2
review fixtures: M0-T5                       ok                152.9     none     51.1     1.08     47.0
review fixtures: M0-T6                       ok                197.0     none     70.4     1.76     40.0
review fixtures: M1-S1                       ok                275.3     none    105.6     2.79     37.7
review fixtures: M1-S2                       ok                 39.0     none     17.9     1.19     15.0
review fixtures: M1-T1a                      ok                143.0     none     60.1     1.61     37.1
review fixtures: M1-T1d                      ok                144.9     none     53.6     1.04     51.4
review fixtures: M1-T2                       ok                 80.4     none     42.0     1.40     30.0
review fixtures: M1-T3                       ok                124.8     none     30.1     1.40     21.5
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 28.5     none     18.0     1.14     15.7
review fixtures: M2-T1a                      OVER CAP          189.3     none     67.9     1.04     65.0
review fixtures: M2-T1c                      ok                 26.4     none     13.4     1.19     11.3
review fixtures: M2-T1d                      ok                126.4     none     54.7     1.08     50.4
review fixtures: M2-T1e                      ok                128.2     none     50.2     2.85     17.6
review fixtures: M2-T2a                      ok                107.0     none     44.7     1.61     27.6
review fixtures: M2-T2b                      OVER CAP          364.5     none     83.3     1.08     76.7
review fixtures: M2-T3a                      ok                 95.7     none     38.2     1.40     27.3
review fixtures: M2-T3b                      ok                250.7     none    141.2     2.79     50.4
review fixtures: M2-T6a                      ok                 27.8     none     13.6     1.17     11.5
review fixtures: M3-D2spike                  OVER CAP          181.3     none     74.1     1.04     71.0
review fixtures: M3-S1                       ok                135.4     none     41.6     1.19     35.0
review fixtures: M3-T12                      OVER CAP          281.3     none     72.4     1.04     69.3
build of generated code                      ok                126.0     none     53.9
conformance --profile quick                  ok                 36.3     none     19.0
determinism check (extract, lean twice, cmp) ok                110.7     none    126.7
diff --profile quick, fixtures + generated   cancelled             -        -        -
coverage rule (achates coverage)             ok                  5.2     none      5.2
evidence --all                               skipped (M3)          -        -        -
generator at scale (nothing generated affected) skipped (AFFECTED)        -        -        -
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
near-miss suite                              skipped (M4)          -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
total                                        FAILED           1145.9     none
```
