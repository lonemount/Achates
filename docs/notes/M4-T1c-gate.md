# The gate of M4-T1c (builder-trusted, 2026-10-06)

Written to `docs/notes/` and not `docs/runs/M4.md`: `docs/runs/**` is triage's path (`agents/paths.toml`), as for the other trusted tasks (`docs/notes/M4-T1a-gate.md`, `m3-t1c-gate.md`).

## `make gate` once, on branch `M4-T1c` at `01e4d237` (host load 9 to 13 during the run)

**FAILED, over budget: 602.8 s of 600.** Every step that finished is `ok`. No step failed for a reason of the change: the default dialect of the lifter is M3's, and the golden step, `build of generated code`, `conformance`, `determinism`, `diff --profile quick`, `evidence --all`, the coverage rule and the licenses check are `ok`. Under the host's load the gate ran out of its 600 s (the probe readings say the CPU was the quiet machine's, factor 1.00: the wall time was the contention, not the work). **Cancelled or cut:**

- Four review sets were cut at the slice that the gate gave them at the start, while the Lake build and Gradle ran: `M3-S1` (25.8 s of 25.7), `M2-T1c` (13.6 of 13.5), `M2-T6a` (2.5 of 2.5), `M2-S1` (6.3 of 6.3), each `OVER BUDGET`.
- Fourteen review sets have no row (not started when the 600 s ended): `M0-T3b`, `M0-T4`, `M0-T6`, `M1-S1`, `M1-S2`, `M1-T1a`, `M1-T3`, `M1-T4b`, `M2-T3a`, `M3-T11`, `M3-T16b`, `M3-T18`, `M3-T2` and `M4-T1a` (this one waits under its line in `STATUS.md`, see below).

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.8        -        -
install the achates command                  ok                  1.5    597.0      0.4
achates fixtures lint                        ok                  2.3    593.9      0.8
achates fixtures build                       ok                  5.7    591.5      2.5
achates fixtures list                        ok                  4.6    585.8      1.0
no forbidden keyword in AchatesExec          ok                  0.0    581.1      0.0
mutation runner self-test                    ok                  8.3    581.0      3.8
make check-promise                           ok                  0.1    572.5      0.0
lake build AchatesExec AchatesProof conformance ok                 30.0    598.1     38.0
review fixtures: M3-S1                       OVER BUDGET        25.8     25.7     10.5
review fixtures: M2-T1c                      OVER BUDGET        13.6     13.5      3.2
review fixtures: M2-T6a                      OVER BUDGET         2.5      2.5      0.4
review fixtures: M2-S1                       OVER BUDGET         6.3      6.3      0.0
gradle build                                 ok                 18.6    593.9      0.8
golden IR and Lean of the fixtures           ok                 52.2     65.9     12.3
review fixtures: M0-T5                       ok                 72.3    279.4     22.4     1.00     22.4    213/8761ms
review fixtures: M1-T1d                      ok                 49.1     88.8     20.5     1.00     20.5   329/21080ms
review fixtures: M1-T2                       ok                 32.6     39.3     16.9     1.00     16.9   283/25863ms
review fixtures: M1-T6                       ok                110.7    277.6     34.9     1.00     34.9   403/25591ms
review fixtures: M2-T1a                      ok                 59.2    348.9     30.5     1.00     30.5   339/18859ms
review fixtures: M2-T1d                      ok                 59.4    125.5     30.4     1.00     30.4   485/43683ms
review fixtures: M2-T1e                      ok                 52.4    200.0     25.5     1.00     25.5   320/27112ms
review fixtures: M2-T2a                      ok                 41.1    166.8     21.3     1.00     21.3   333/28309ms
review fixtures: M2-T2b                      ok                 54.3    515.9     29.9     1.00     29.9   378/32228ms
review fixtures: M2-T3b                      ok                 76.2    246.8     42.8     1.00     42.8   267/17687ms
review fixtures: M3-D2spike                  ok                 77.4    356.9     35.0     1.00     35.0   428/23229ms
review fixtures: M3-R2                       ok                 97.9    515.6     39.0     1.00     39.0   630/48208ms
review fixtures: M3-T12                      ok                117.8    206.9     16.9     1.00     16.9   859/77187ms
review fixtures: M3-T13a                     ok                 67.8    417.2     20.4     1.00     20.4   236/10553ms
review fixtures: M3-T1a                      ok                 54.6     97.2     33.6     1.00     33.6   390/29744ms
review fixtures: M3-T1c                      ok                 39.4     42.2     24.9     1.00     24.9   341/32391ms
review fixtures: M3-T3a                      ok                 60.8    147.5     23.5     1.00     23.5   539/50503ms
review fixtures: M3-T3b                      ok                 60.7    158.2     32.9     1.00     32.9   519/47149ms
review fixtures: M3-T3c                      ok                 71.8    349.7     27.6     1.00     27.6   392/20893ms
review fixtures: M3-T4a                      ok                111.2    461.2     37.8     1.00     37.8   486/26737ms
review fixtures: M3-T6                       ok                 60.4     86.3     21.9     1.00     21.9   405/26603ms
review fixtures: M4-T3a                      ok                 89.0    289.2     25.0     1.00     25.0   271/11942ms
build of generated code                      ok                 69.0    516.1     21.8
conformance --profile quick                  ok                 11.6    170.3      6.4
determinism check (extract, lean twice, cmp) ok                158.8    516.1     84.4
diff --profile quick, fixtures + generated   ok                105.8    446.8     32.7
evidence --all                               ok                 93.1    340.4     26.5
coverage rule (achates coverage)             ok                  5.9    581.1      1.4
licenses of the public fixtures (achates licenses check) ok                  1.8    581.1      0.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
total                                        FAILED, over budget    602.8    600.0
make: *** [Makefile:21: gate] Error 1
```

## The eighteen sets, each alone (`bash tests/fixtures/review/<set>/run.sh .`; **not the gate**)

```
M3-S1 rc=0 wall=14s load=9.35 :: M3-S1 review fixtures: all ok
M2-T1c rc=0 wall=9s load=10.03 :: M2-T1c review fixtures: all ok
M2-T6a rc=0 wall=14s load=10.16 :: M2-T6a review fixtures: all ok
M2-S1 rc=0 wall=11s load=10.10 :: M2-S1 review fixtures: all ok
M0-T3b rc=0 wall=4s load=10.10 :: M0-T3b review fixtures: all ok
M0-T4 rc=0 wall=7s load=9.54 :: M0-T4 review fixtures: all ok
M0-T6 rc=0 wall=19s load=7.88 :: ok   attr/Review.lean (d3attr package, the module and its import closure)
M1-S1 rc=0 wall=18s load=6.85 :: M1-S1 review fixtures: all ok
M1-S2 rc=0 wall=9s load=5.88 :: M1-S2 review fixtures: all ok
M1-T1a rc=0 wall=13s load=5.20 :: M1-T1a review fixtures: all ok
M1-T3 rc=0 wall=10s load=5.10 :: M1-T3 review fixtures: all ok
M2-T3a rc=0 wall=13s load=4.85 :: M2-T3a review fixtures: all ok
M3-T11 rc=0 wall=16s load=4.55 :: M3-T11 review: 0 failed
M3-T16b rc=0 wall=20s load=3.55 :: M3-T16b review fixtures: all ok
M3-T18 rc=0 wall=0s load=3.55 :: M3-T18 review set: all ok
M4-T1a rc=1 wall=2s load=3.42 :: M4-T1a review fixtures: FAILED (18 FAIL line(s), 12 ok of at least 30, exit 1)
M1-T4b rc=0 wall=30s load=4.65 :: M1-T4b review fixtures: all ok
M3-T2 rc=0 wall=10s load=5.87 :: M3-T2 review fixtures: all ok
done
```

All pass but `M4-T1a`, which is the reviewer's set for M4-T1a/M4-T1b and **waits under its line** in `STATUS.md` ("Waiting fixtures": it names M4-T1b, M4-T1c, M4-T1d, M4-T1e, M4-T2a, M4-T2b, M4-T4b, M4-T6, M4-T15a and M4-T15b), so the gate does not judge it yet. Its section 4, "the structurer's guard on block forms", has 18 `FAIL` lines: each probe expects the structurer to stop on a `throw`, a class type, a field place or a `new` with `NodeNotHandled` naming M4-T1c. **That is this task's change, on purpose:** the structurer handles those nodes now (`docs/notes/lift-m4-objects.md`, section 1; `ObjectsStructureTest`). Section 1 (314 probes), 2 (the examples and the four replaced patches) and 3 (the consumers stop: the checker and the emitter, 12 of 12 documents) are `ok`. The set is the reviewer's file; it is not edited here. Its probes of section 4 are for the reviewer of M4-T1c (or M4-T2a's reviewer step, which brings the sets that are red for the change to the M4 text) to bring to the structurer that handles objects.

## `./gradlew :frontend:lift:test :frontend:structure:test :frontend:lift:deepTest`

ok (5 min 28 s): `RandomBranchTest` (2 tests, 50 s) and `RandomProgramTest` (2 tests, 275 s) are the deep tests of the lifter; they run the lifter's default dialect, M3's.


## Round 2 (2026-10-06): `make gate` once on `1e3876c0`, and what was run by hand

`make gate` in the foreground (`build/r1c-gate.txt`, git-ignored; host load 9 to 13): **FAILED at 551.5 s of 600**, exit 2. The one red step is `review fixtures: M4-T1a` (3.7 CPU s): its section 4, "the structurer's guard on block forms", has the 18 `FAIL` lines of round 1's request, each a probe that expects the structurer to stop with `NodeNotHandled` on a `throw`, a class type, a field place or a `new` (this task removes the guard on purpose). The pool stopped starting steps: `golden IR and Lean of the fixtures` and `evidence --all` are `cancelled`, and the eleven sets with no row were never started. The other 12 checks of the set are ok (314 probes, the examples, the consumers, the records).

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
install the achates command                  ok                  0.3    598.2      0.4
achates fixtures lint                        ok                  0.8    597.3      0.8
achates fixtures build                       ok                  2.5    596.4      2.3
achates fixtures list                        ok                  0.9    593.9      1.0
no forbidden keyword in AchatesExec          ok                  0.0    592.9      0.0
mutation runner self-test                    ok                  2.8    592.8      3.7
make check-promise                           ok                  0.0    590.0      0.0
lake build AchatesExec AchatesProof conformance ok                  0.2    598.7      0.0
gradle build                                 ok                  4.0    597.3      0.7
review fixtures: M4-T1a                      FAILED (1)          6.6     59.1      3.7
golden IR and Lean of the fixtures           cancelled             -        -        -
make check-roles                             ok                  2.3     60.2      0.6
review fixtures: M0-T5                       ok                 57.4    202.4     21.9     1.00     21.9   530/52627ms
review fixtures: M1-T1a                      ok                 46.2    208.6     21.9     1.00     21.9   420/37834ms
review fixtures: M1-T1d                      ok                 41.8    182.4     19.7     1.00     19.7   398/43812ms
review fixtures: M1-T2                       ok                 38.9    140.4     16.3     1.00     16.3   386/47227ms
review fixtures: M1-T6                       ok                 80.0    333.8     34.6     1.00     34.6  800/118039ms
review fixtures: M2-S1                       ok                 29.4     88.6     16.9     1.00     16.9   293/28168ms
review fixtures: M2-T1a                      ok                 70.7    468.4     30.7     1.00     30.7  708/102688ms
review fixtures: M2-T1c                      ok                 30.3     91.8     10.9     1.00     10.9   304/28511ms
review fixtures: M2-T1d                      ok                 50.7    253.5     29.7     1.00     29.7   489/65908ms
review fixtures: M2-T1e                      ok                 39.7    325.2     24.6     1.00     24.6   397/57737ms
review fixtures: M2-T2a                      ok                 37.3    289.1     20.8     1.00     20.8   373/54487ms
review fixtures: M2-T2b                      ok                 65.5    536.9     29.3     1.00     29.3   654/83817ms
review fixtures: M2-T3b                      ok                 56.0    390.1     41.5     1.00     41.5   560/90526ms
review fixtures: M2-T6a                      ok                 37.4     91.8     16.3     1.00     16.3   374/34095ms
review fixtures: M3-D2spike                  ok                 77.8    262.0     34.5     1.00     34.5   741/92776ms
review fixtures: M3-R2                       ok                112.6    401.8     37.5     1.00     37.5 1124/169992ms
review fixtures: M3-S1                       ok                 40.7    101.2     18.8     1.00     18.8   408/37648ms
review fixtures: M3-T12                      ok                 81.0    471.2     16.6     1.00     16.6  810/114832ms
review fixtures: M3-T13a                     ok                 68.5    251.5     19.6     1.00     19.6   645/78021ms
review fixtures: M3-T18                      ok                  0.2     54.3      0.0     1.00      0.0       3/146ms
review fixtures: M3-T1a                      ok                 55.7    144.6     33.9     1.00     33.9   554/63198ms
review fixtures: M3-T1c                      ok                 45.6    137.7     24.2     1.00     24.2   453/51671ms
review fixtures: M3-T3a                      ok                 45.8    183.8     22.0     1.00     22.0   432/47792ms
review fixtures: M3-T3b                      ok                 59.6    268.3     32.3     1.00     32.3   581/81365ms
review fixtures: M3-T3c                      ok                 72.0    397.4     27.4     1.00     27.4  719/111730ms
review fixtures: M3-T4a                      ok                115.1    536.5     37.6     1.00     37.6 1149/160866ms
review fixtures: M3-T6                       ok                 53.3    162.2     20.8     1.00     20.8   524/65687ms
review fixtures: M4-T1c                      ok                 16.7    108.6      5.2     1.00      5.2   167/15042ms
review fixtures: M4-T3a                      ok                 68.2    330.4     24.9     1.00     24.9   681/99763ms
build of generated code                      ok                 68.6    537.0     21.7
conformance --profile quick                  ok                 16.7    285.3      6.1
determinism check (extract, lean twice, cmp) ok                134.8    536.8     84.4
diff --profile quick, fixtures + generated   ok                 90.7    421.3     32.9
evidence --all                               cancelled             -        -        -
coverage rule (achates coverage)             ok                  2.0    592.9      1.4
licenses of the public fixtures (achates licenses check) ok                  0.6    592.9      0.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     63.0  took   4.9  cpu   1.9  factor 1.00
  at     88.0  took   3.9  cpu   1.8  factor 1.00
  at    111.8  took   7.0  cpu   1.9  factor 1.00
  at    138.8  took   5.3  cpu   1.9  factor 1.00
  at    164.1  took   5.6  cpu   1.9  factor 1.00
  at    189.8  took   4.5  cpu   1.9  factor 1.00
  at    214.2  took   4.4  cpu   1.9  factor 1.00
  at    238.7  took   8.2  cpu   1.9  factor 1.00
  at    266.8  took   5.7  cpu   1.9  factor 1.00
  at    292.6  took   4.5  cpu   1.9  factor 1.00
  at    317.1  took   6.3  cpu   1.9  factor 1.00
  at    343.4  took   4.3  cpu   1.9  factor 1.00
  at    367.7  took   4.2  cpu   1.9  factor 1.00
  at    392.0  took   5.0  cpu   1.9  factor 1.00
  at    416.9  took   4.4  cpu   1.8  factor 1.00
  at    441.3  took   4.1  cpu   1.9  factor 1.00
  at    465.4  took   6.2  cpu   1.9  factor 1.00
  at    491.6  took   6.0  cpu   1.8  factor 1.00
  at    517.6  took   5.5  cpu   1.9  factor 1.00
  at    543.0  took   4.4  cpu   1.9  factor 1.00
total                                        FAILED            551.5    600.0
```

By hand (not the gate): `bin/achates fixtures golden` 992 IR documents' manifests, 4,960 Lean modules, all equal (14.0 s, 22.5 CPU s); `bin/achates evidence --all` 7,665 methods judged, 7,665 pass, 992 results equal (22.6 s); each of the eleven sets that had no row, alone, `bash tests/fixtures/review/<set>/run.sh .` three at a time: `M0-T3b` 7 s, `M0-T4` 14 s, `M1-S2` 18 s, `M1-T3` 18 s, `M2-T3a` 24 s, `M3-T11` 31 s, `M3-T16b` 33 s, `M3-T2` 13 s, `M0-T6` 45 s, `M1-S1` 45 s, `M1-T4b` 50 s, all exit 0. Before the gate: `./gradlew test :frontend:cli:installDist` 2 min 18 s (warm run for `make t0`), `:frontend:lift:deepTest` 5 min 35 s, all ok; `make t0` 59.2 s of 60 on the second run.

## Round 3 (builder-trusted, 2026-10-06, branch `M4-T1c` at `0d547953`)

`make gate` once, in the foreground (the tool moved it to the background at its 600 s cap; waited for on the log, `build/r3-gate.txt`, git-ignored), host load 12 to 14 (other worktrees were running; the probe factor was 1.00 but for one reading of 2.30): **FAILED, over budget, 602.7 s of 600**, exit 2. Every step that finished is `ok`: the content hash, install, lint, build, list, the keyword check, the mutation self-test, `check-promise`, the Lean build, `gradle build`, twenty-three review sets at factor 1.00, the build of generated code, `conformance --profile quick`, the determinism check, `diff --profile quick`, the coverage rule and the licenses check. Four sets were cut at their slices (`OVER BUDGET`: `M2-T1c`, `M2-S1`, `M1-T2`, `M3-S1`) and fifteen were never started (no row: `M0-T3b`, `M0-T4`, `M0-T6`, `M1-S2`, `M1-T3`, `M1-T4b`, `M2-T3a`, `M3-T11`, `M3-T16b`, `M3-T18`, `M3-T1c`, `M3-T2`, `M3-T4b`, `M4-T1a`, `M4-T1c`), and the golden step and `evidence --all` did not run. CLAUDE.md: a run that fails only over its budget counts and is not rerun.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
install the achates command                  ok                  0.2    598.4      0.3
achates fixtures lint                        ok                  0.8    597.6      0.8
achates fixtures build                       ok                  2.3    596.8      2.3
achates fixtures list                        ok                  0.9    594.4      1.0
no forbidden keyword in AchatesExec          ok                  0.0    593.4      0.0
mutation runner self-test                    ok                  2.8    593.4      3.8
make check-promise                           ok                  0.0    590.5      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.8      0.0
review fixtures: M2-T1c                      OVER BUDGET         8.1      8.1      3.3
review fixtures: M2-S1                       OVER BUDGET         6.1      6.1      2.1
review fixtures: M1-T2                       OVER BUDGET        30.3     30.2      9.8
gradle build                                 ok                  4.1    597.6      0.7
review fixtures: M0-T5                       ok                 70.4    290.3     22.2     1.00     22.2   425/38611ms
review fixtures: M1-S1                       ok                 69.6    117.4     38.5     1.00     38.5   556/47490ms
review fixtures: M1-T1a                      ok                 50.3    127.8     22.4     1.00     22.4   394/37239ms
review fixtures: M1-T1d                      ok                 63.9     97.4     21.6     1.00     21.6   555/55004ms
review fixtures: M1-T6                       ok                 84.7    438.1     35.3     1.00     35.3   306/22517ms
review fixtures: M2-T1a                      ok                 84.9    363.0     30.5     1.00     30.5   322/21810ms
review fixtures: M2-T1d                      ok                 72.8    190.6     31.9     1.00     31.9   673/76539ms
review fixtures: M2-T1e                      ok                 66.6    257.5     29.2     1.00     29.2   517/59298ms
review fixtures: M2-T2a                      ok                 46.5    196.2     31.3     1.00     31.3   458/52717ms
review fixtures: M2-T2b                      ok                 53.9    542.4     29.2     1.00     29.2   350/26209ms
review fixtures: M2-T3b                      ok                 66.2    353.3     43.3     1.00     43.3   222/13471ms
review fixtures: M2-T6a                      ok                 38.9     47.4     19.2     1.00     19.2   373/38405ms
review fixtures: M3-D2spike                  ok                 99.8    357.8     35.4     1.00     35.4   406/29136ms
review fixtures: M3-R2                       ok                124.7    488.1     37.7     1.00     37.7   519/37480ms
review fixtures: M3-S1                       OVER BUDGET        33.3     33.2     15.2
review fixtures: M3-T12                      ok                112.4    278.0     19.9     1.00     19.9  878/104246ms
review fixtures: M3-T13a                     ok                 67.7    165.5     20.6     1.00     20.6   559/50775ms
review fixtures: M3-T1a                      ok                 59.2     89.7     35.6     1.00     35.6   509/49034ms
review fixtures: M3-T3a                      ok                 70.9     77.3     24.1     1.00     24.1   620/52802ms
review fixtures: M3-T3b                      ok                 65.9    286.6     32.5     1.00     32.5   401/37370ms
review fixtures: M3-T3c                      ok                 92.4    220.5     32.9     1.00     32.9  898/110736ms
review fixtures: M3-T4a                      ok                102.9    541.5     37.6     1.00     37.6   585/42151ms
review fixtures: M3-T6                       ok                 59.6    149.5     21.9     1.00     21.9   481/47212ms
review fixtures: M4-T3a                      ok                 85.1    375.7     25.1     1.00     25.1   262/15836ms
build of generated code                      ok                 76.8    542.5     22.0
conformance --profile quick                  ok                 23.2    219.6     12.1
determinism check (extract, lean twice, cmp) ok                166.1    542.1     84.8
diff --profile quick, fixtures + generated   ok                107.3    465.6     33.1
coverage rule (achates coverage)             ok                  2.1    593.5      1.4
licenses of the public fixtures (achates licenses check) ok                  0.6    593.4      0.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     57.5  took   4.2  cpu   1.9  factor 1.00
  at     81.7  took   4.4  cpu   1.9  factor 1.00
  at    106.1  took   3.7  cpu   1.8  factor 1.00
  at    129.8  took   7.9  cpu   2.0  factor 1.01
  at    157.7  took   4.4  cpu   2.0  factor 1.00
  at    182.2  took   5.6  cpu   1.9  factor 1.00
  at    207.7  took   4.7  cpu   2.0  factor 1.00
  at    232.4  took   5.8  cpu   1.9  factor 1.00
  at    258.3  took   8.5  cpu   2.0  factor 1.00
  at    286.8  took   7.0  cpu   1.9  factor 1.00
  at    313.9  took   5.2  cpu   1.9  factor 1.00
  at    339.2  took   5.1  cpu   1.9  factor 1.00
  at    364.3  took   7.0  cpu   1.9  factor 1.00
  at    391.3  took  11.5  cpu   4.5  factor 2.30
  at    422.9  took   6.8  cpu   2.3  factor 1.19
  at    449.7  took   4.3  cpu   1.9  factor 1.00
  at    474.1  took   5.4  cpu   1.9  factor 1.00
  at    499.5  took   5.9  cpu   2.0  factor 1.00
  at    525.4  took   7.3  cpu   1.9  factor 1.00
  at    552.8  took   4.3  cpu   2.0  factor 1.01
  at    577.1  took   7.1  cpu   1.9  factor 1.00
total                                        FAILED, over budget    602.7    600.0
```

**By hand, not the gate** (each alone, in the worktree, at load 9 to 11): `review fixtures: M4-T1c` exit 0, 82 `ok`, 0 `FAIL`, 5 s (the two findings of round 2 are gone); `M4-T1a` ok (30 checks); the four cut sets `M2-T1c`, `M2-S1`, `M1-T2`, `M3-S1` ok (8 to 14 s each); the other thirteen: twelve with a `run.sh` ok (`M0-T3b`, `M0-T4`, `M0-T6`, `M1-S2`, `M1-T3`, `M1-T4b`, `M2-T3a`, `M3-T11`, `M3-T16b`, `M3-T18`, `M3-T1c`, `M3-T2`: 0 to 33 s), and `M3-T4b`, a set of source fixtures with no `run.sh`, judged by the golden step; `bin/achates fixtures golden`: 992 IR documents, 992 manifests and 4,960 Lean modules equal (18.8 s); `bin/achates evidence --all`: 7,665 methods judged, all pass, 992 results equal (39.7 s); `make check-roles` ok. So no check is red for this branch.
