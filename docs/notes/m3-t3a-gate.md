# The gate of branch `M3-T3a` (builder-trusted, 2026-10-03)

`make gate` once, at commit `ba994ef` (docs and notes only: `docs/ownership.md`, `docs/decisions.md`, `docs/notes/ownership-v1*`, `docs/reviews/M3-T3a.md`, `STATUS.md`), at a host load of 10 to 24 on 4 cores (the load before the run was 9.8; the validation runs of `docs/notes/ownership-v1.md` had finished). **FAILED, over budget, 604.4 s of 600; every step that finished is `ok`** (CLAUDE.md: a run that fails only over its budget counts; not rerun). Log: `build/gate-logs/M3-T3a.txt` (git-ignored).

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  1.7        -        -
install the achates command                  ok                  1.6    597.5      0.4
achates fixtures lint                        ok                  5.9    591.7      0.8
achates fixtures build                       ok                 12.1    585.7      2.1
achates fixtures list                        ok                  3.6    573.5      1.0
no forbidden keyword in AchatesExec          ok                  0.0    569.8      0.0
mutation runner self-test                    ok                 14.5    569.6      3.5
make check-promise                           ok                  0.1    555.0      0.0
lake build AchatesExec AchatesProof conformance ok                 71.7    597.8     50.7
diff --profile quick, fixtures + generated   OVER BUDGET       429.3    428.9    173.1
review fixtures: M1-S1                       OVER BUDGET        52.2     52.0      4.7
review fixtures: M1-T6                       OVER BUDGET        89.0     88.9     13.6
gradle build                                 ok                 25.9    591.7      1.0
review fixtures: M0-T6                       ok                139.3    344.8     29.2     1.08     26.9
review fixtures: M1-T1d                      ok                 88.3    179.8     23.9     1.14     20.9
review fixtures: M2-T1a                      ok                158.1    338.5     35.3     1.08     32.5
review fixtures: M2-T1d                      ok                152.6    204.8     34.9     1.14     30.5
review fixtures: M2-T2b                      ok                148.1    493.1     34.8     1.19     29.1
review fixtures: M3-D2spike                  ok                150.6    489.8     36.7     1.19     30.7
review fixtures: M3-T12                      OVER BUDGET       492.1    491.6      7.6
build of generated code                      ok                 63.5    493.3      9.9
coverage rule (achates coverage)             ok                  9.0    569.8      1.3
evidence --all                               skipped (M3)          -        -        -
total                                        FAILED, over budget    604.4    600.0
```

**Cut at the budget** (`OVER BUDGET`): `diff --profile quick, fixtures + generated` (429.3 s, 173.1 CPU s), `review fixtures: M1-S1`, `M1-T6` and `M3-T12` (the last at 492.1 s, 7.6 CPU s).

**Never started** (no row): the golden step, the determinism check, `conformance --profile quick`, `make check-roles`, and 19 review sets (`M0-T3b`, `M0-T4`, `M0-T5`, `M1-S2`, `M1-T1a`, `M1-T2`, `M1-T3`, `M1-T4b`, `M2-S1`, `M2-T1c`, `M2-T1e`, `M2-T2a`, `M2-T3a`, `M2-T3b`, `M2-T6a`, `M3-S1`, `M3-T11`, `M3-T1a`, `M3-T2`).

**Run alone afterwards** (not the gate): `make check-roles` ok (no output, 0.4 s); `bin/achates fixtures golden`: 532 IR documents equal, 2,660 Lean modules in 532 packages equal, 0 missing, 0 failures, milestone M3 (23 s). The change touches no code, golden, fixture or promise file, and no test or set reads `docs/ownership.md`; the cut steps cannot depend on it. The merge gate decides.

## Round 2 (2026-10-04, after the review's round 1)

`make gate` on the working tree before the round-2 commit (text, prototype and notes changed; no code, fixture or golden), at a host load of 35 to 45: every step that finished ok, **FAILED only over budget, 607.7 s**; not rerun (decision "M2-over-budget"). Cut at the budget: `diff --profile quick` (472.3 s) and the sets `M2-T2a`, `M0-T5`, `M3-D2spike` (`OVER BUDGET`); `M1-T1a` never got a slot; never started: the set `M3-T3a` and the rest, the golden step, `conformance --profile quick`. The set under review alone (not the gate): `tests/fixtures/review/M3-T3a/run.sh` 38 s wall, 21 CPU s, `--deep` 78 s: every file passes against its header and the JVM; the two checks that fail are the pins `expected/{javac,ecj}/DeadCall.own.txt` (they carry the first prototype's reading; `docs/reviews/M3-T3a.md`, round 2 note).

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  1.7        -        -
install the achates command                  ok                  0.7    598.1      0.4
achates fixtures lint                        ok                  2.0    595.2      0.8
achates fixtures build                       ok                  4.1    593.1      1.8
achates fixtures list                        ok                  2.9    589.0      0.9
no forbidden keyword in AchatesExec          ok                  0.1    585.9      0.0
mutation runner self-test                    ok                 12.3    585.7      3.4
make check-promise                           ok                  0.0    573.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.4    598.2      0.0
diff --profile quick, fixtures + generated   OVER BUDGET       472.3    471.7     57.2
review fixtures: M2-T2a                      OVER BUDGET        67.6     67.5      9.8
gradle build                                 ok                 29.5    595.2      1.0
review fixtures: M0-T5                       OVER BUDGET        98.7     98.0      7.2
review fixtures: M1-S1                       ok                206.4    276.2     36.3     1.06     34.1
review fixtures: M1-T1a                      OVER BUDGET         0.0      0.0      0.0
review fixtures: M1-T6                       ok                225.0    534.0     37.5     1.04     36.1
review fixtures: M2-T1a                      ok                280.0    311.2     33.0     1.06     30.9
review fixtures: M2-T2b                      ok                255.3    534.4     32.5     1.04     31.2
review fixtures: M2-T3b                      ok                209.0    308.8     48.2     1.06     45.2
review fixtures: M3-D2spike                  OVER BUDGET        30.2     29.7      3.0
review fixtures: M3-T12                      ok                222.7    535.3     16.4     1.04     15.8
build of generated code                      ok                 63.5    535.5      8.9
coverage rule (achates coverage)             ok                  8.2    585.9      1.3
evidence --all                               skipped (M3)          -        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     64.7  took  13.1  cpu   2.2  factor 1.12
  at     97.9  took   9.2  cpu   2.0  factor 1.04
  at    127.1  took   9.7  cpu   2.2  factor 1.13
  at    156.8  took  13.5  cpu   2.4  factor 1.21
  at    190.5  took  14.2  cpu   2.3  factor 1.17
  at    225.0  took  11.6  cpu   2.3  factor 1.18
  at    256.7  took  17.2  cpu   2.3  factor 1.16
  at    294.2  took  15.4  cpu   2.2  factor 1.13
  at    329.8  took  25.7  cpu   2.3  factor 1.18
  at    375.9  took  19.7  cpu   2.2  factor 1.09
  at    415.6  took  21.6  cpu   2.1  factor 1.06
  at    457.3  took  22.6  cpu   2.3  factor 1.17
  at    500.2  took  15.4  cpu   2.4  factor 1.24
  at    535.9  took  16.0  cpu   2.3  factor 1.18
  at    572.0  took  16.9  cpu   2.2  factor 1.11
total                                        FAILED, over budget    607.7    600.0
```
