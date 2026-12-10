# The gate of M3-T9a (architect, 2026-10-03)

One `make gate` in the agent container on branch `M3-T9a`, commit `321d7ec`. The branch changes only `docs/promise/*.md`, `docs/decisions.md`, `plan/*.md` and `STATUS.md`. Host load was 2.7 at the start and 15.2 at the end. It was not rerun (decision "M2-over-budget"); the merge gate decides.

**Result: FAILED, over budget, 601.4 s of 600.** Every step that finished was `ok`, except one:
- **`review fixtures: M3-D2spike` was `OVER CAP`.** It used 71.1 CPU s; the factor read while it ran was 1.04, so it was judged at 67.8 against a cap of 60.
  - In M3-T13c's gate, the same set used 51.3 CPU s (judged 47.3; `docs/runs/M3.md`).
  - This branch does not touch the set or anything it reads.
  - The factor stayed near 1.1 for most of the run but reached 3.13 twice (the probe readings below), so the one reading charged to the set may understate the load it ran under.
  - This is the case decision "M2-plan2" item 5 routes to the set's reviewer, who moves checks behind `run.sh --deep`. M3-R1 does the same for any set whose quiet CPU is above 48. It is filed under "Failures under triage" in `STATUS.md`.

**Cut at the budget:** `review fixtures: M3-S1`, `golden IR and Lean of the fixtures`, `review fixtures: M1-S2`, and `conformance --profile quick`.

**Never started:** `gradle build`, `make check-roles`, and the review sets `M0-T3b`, `M0-T4` and `M1-T4b`.

**Run alone afterwards:**
- `make check-roles`: ok (exit 0, 0.1 s).
- `make check-promise`: warns (lock absent), exit 0. It is also the gate's row.
- `gradle build` was not run alone. The branch changes no file it reads, so its result could not change.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.6        -        -
install the achates command                  ok                  0.9    599.1      0.4
achates fixtures lint                        ok                  4.9    597.2      2.0
achates fixtures build                       ok                  9.9    592.2      4.0
achates fixtures list                        ok                  5.0    582.2      2.1
no forbidden keyword in AchatesExec          ok                  0.0    577.0      0.0
mutation runner self-test                    ok                  7.3    576.9      3.8
make check-promise                           ok                  0.0    569.6      0.0
lake build AchatesExec AchatesProof conformance ok                 32.5    599.3     48.1
review fixtures: M3-S1                       OVER BUDGET        33.8     33.7     18.2
golden IR and Lean of the fixtures           OVER BUDGET        26.0     25.9      4.4
review fixtures: M1-S2                       OVER BUDGET        26.0     25.9      4.5
review fixtures: M0-T5                       ok                 83.7    335.6     23.7     1.13     20.9
review fixtures: M0-T6                       ok                108.8    561.1     49.4     1.12     43.8
review fixtures: M1-S1                       ok                 69.9    331.6     35.4     1.13     31.2
review fixtures: M1-T1a                      ok                 81.8    261.4     29.4     1.17     25.0
review fixtures: M1-T1d                      ok                 57.7    435.5     23.8     1.10     21.5
review fixtures: M1-T2                       ok                 96.7    179.2     38.1     1.38     27.6
review fixtures: M1-T3                       ok                 95.4    178.5     27.7     1.38     20.0
review fixtures: M1-T6                       ok                229.5    561.3     37.8     1.04     36.1
review fixtures: M2-S1                       ok                 56.4     82.6     28.3     2.01     14.0
review fixtures: M2-T1a                      ok                104.7    326.2     34.9     1.17     29.7
review fixtures: M2-T1c                      ok                 82.8    116.9     26.2     2.01     13.0
review fixtures: M2-T1d                      ok                 84.0    419.8     34.0     1.10     30.7
review fixtures: M2-T1e                      ok                 72.5    251.4     32.1     1.17     27.3
review fixtures: M2-T2a                      ok                 66.2    248.7     25.2     1.17     21.4
review fixtures: M2-T2b                      ok                128.5    451.8     34.3     1.04     32.7
review fixtures: M2-T3a                      ok                 50.9    377.5     18.4     1.13     16.2
review fixtures: M2-T3b                      ok                 74.3    323.2     48.4     1.19     40.4
review fixtures: M2-T6a                      ok                 56.0     82.3     19.3     2.01      9.5
review fixtures: M3-D2spike                  OVER CAP          141.4    561.5     71.1     1.04     67.8
build of generated code                      ok                 43.6    561.5     15.5
conformance --profile quick                  OVER BUDGET       221.5    221.3    147.9
determinism check (extract, lean twice, cmp) ok                 65.1    182.4     40.7
diff --profile quick, fixtures + generated   ok                 82.0    517.8     26.2
coverage rule (achates coverage)             ok                  3.9    577.1      1.3
evidence --all                               skipped (M3)          -        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     38.5  took   4.7  cpu   2.2  factor 1.12
  at     63.3  took   9.5  cpu   4.4  factor 2.24
  at     92.8  took  14.1  cpu   6.2  factor 3.13
  at    126.9  took  11.0  cpu   5.0  factor 2.56
  at    158.0  took   5.8  cpu   2.1  factor 1.04
  at    183.8  took   4.4  cpu   2.2  factor 1.10
  at    208.2  took   6.8  cpu   2.6  factor 1.32
  at    235.0  took  11.5  cpu   2.3  factor 1.15
  at    266.5  took   5.3  cpu   2.2  factor 1.13
  at    291.9  took  11.1  cpu   2.4  factor 1.19
  at    323.0  took   9.8  cpu   2.8  factor 1.41
  at    352.8  took   5.0  cpu   2.3  factor 1.17
  at    377.8  took   7.0  cpu   2.4  factor 1.20
  at    404.8  took   8.4  cpu   3.0  factor 1.54
  at    433.3  took  18.1  cpu   4.8  factor 2.43
  at    471.4  took  10.2  cpu   2.7  factor 1.38
  at    501.6  took  20.9  cpu   6.2  factor 3.13
  at    542.5  took  21.4  cpu   4.0  factor 2.01
  at    584.0  took  10.5  cpu   2.4  factor 1.22
total                                        FAILED, over budget    601.4    600.0
```
