# The gate of M3-D2 (architect, 2026-10-03)

One `make gate` on branch `M3-D2`, commit `0e5da64`. The branch has only plan, decision, notes and `STATUS.md` changes on top of
`main` at `afefb50`; no code, fixture or golden differs from `main`.

**Result: FAILED only over budget, 603.3 s of 600.** Every step that finished is `ok`. Not rerun (decision "M2-over-budget"); the
merge gate decides. The host was heavily loaded: load average 28.8, 31.8 and 21.6 (1, 5 and 15 minutes) at the end of the run.
Other containers were running gates and sessions at the same time.

- **Cut at the budget** (rows `OVER BUDGET`): `build of generated code` (559.6 s of wall, but only 7.1 CPU s: it was mostly
  waiting), and three review sets that were still running: `M3-D2spike`, `M2-T3a` and `M1-T3`. Before the cut, `M3-D2spike` had
  passed its checks 1 and 2.
- **Never started** (no row): `gradle build`, `golden IR and Lean of the fixtures`, `make check-roles`,
  `diff --profile quick, fixtures + generated`, and 14 review sets: `M0-T3b`, `M0-T4`, `M1-S2`, `M1-T1d`, `M1-T2`, `M1-T4b`,
  `M1-T6`, `M2-S1`, `M2-T1c`, `M2-T1d`, `M2-T2a`, `M2-T2b`, `M2-T6a`, `M3-S1`.
- **Passed:** the lint (372 files, 0 errors, milestone M3), the fixture build (532 built), the keyword check, the mutation runner's
  self-test, `check-promise` (lock absent, warns), the Lean build, seven review sets (`M0-T5`, `M0-T6`, `M1-S1`, `M1-T1a`,
  `M2-T1a`, `M2-T1e`, `M2-T3b`; judged CPU 22.3 to 44.7 under the factor 1.07 to 1.13), `conformance --profile quick` (37
  operations, 0 failed), the determinism check, and the coverage rule (89 of M3's requirements listed as pending, not failed).

What `make t0` showed at the commit (8.3 s, all `ok`): the lint, the affected fixtures (none) and the Lean build. The diff touches
no input of the steps that did not run, except `STATUS.md`. The tools read three things there: the milestone line (unchanged),
the "Waiting fixtures" section (unchanged) and the Done lines of the tasks that waiting lines name (none added: the new Done line
is `M3-D2`, which no waiting line names).

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.9    598.9      0.4
achates fixtures lint                        ok                  4.1    597.2      0.7
achates fixtures build                       ok                  3.1    593.1      1.7
achates fixtures list                        ok                  3.1    589.9      0.8
no forbidden keyword in AchatesExec          ok                  0.0    586.7      0.0
mutation runner self-test                    ok                 11.9    586.6      3.8
make check-promise                           ok                  0.2    574.6      0.0
lake build AchatesExec AchatesProof conformance ok                 30.4    599.0     33.4
build of generated code                      OVER BUDGET       559.6    559.5      7.1
review fixtures: M3-D2spike                  OVER BUDGET       111.8    111.7      6.2
review fixtures: M2-T3a                      OVER BUDGET        15.8     15.8      2.9
review fixtures: M1-T3                       OVER BUDGET        49.7     49.5      9.1
review fixtures: M0-T5                       ok                180.4    321.2     23.9     1.07     22.3
review fixtures: M0-T6                       ok                238.8    288.9     29.0     1.07     27.0
review fixtures: M1-S1                       ok                151.2    263.5     36.2     1.11     32.5
review fixtures: M1-T1a                      ok                136.7    400.5     25.6     1.07     23.9
review fixtures: M2-T1a                      ok                 93.8    559.5     32.8     1.13     28.9
review fixtures: M2-T1e                      ok                237.6    559.3     27.4     1.10     24.7
review fixtures: M2-T3b                      ok                268.4    559.4     49.4     1.10     44.7
conformance --profile quick                  ok                123.4    140.0     32.5
determinism check (extract, lean twice, cmp) ok                 64.6    465.4     25.4
coverage rule (achates coverage)             ok                  3.3    586.8      1.1
evidence --all                               skipped (M3)          -        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     40.5  took   5.5  cpu   2.2  factor 1.13
  at     66.0  took   6.4  cpu   2.3  factor 1.17
  at     92.4  took   9.7  cpu   2.3  factor 1.18
  at    122.1  took   7.1  cpu   2.3  factor 1.14
  at    149.2  took   9.5  cpu   2.3  factor 1.16
  at    178.8  took  14.6  cpu   2.2  factor 1.10
  at    214.2  took  21.8  cpu   2.3  factor 1.18
  at    256.2  took  14.8  cpu   2.3  factor 1.16
  at    291.1  took  10.5  cpu   2.3  factor 1.15
  at    321.6  took  12.6  cpu   2.1  factor 1.07
  at    354.3  took  14.4  cpu   2.3  factor 1.18
  at    388.7  took  17.8  cpu   2.3  factor 1.18
  at    426.5  took  13.9  cpu   2.2  factor 1.11
  at    460.4  took  16.0  cpu   2.2  factor 1.12
  at    496.4  took  17.4  cpu   2.4  factor 1.23
  at    534.1  took  14.2  cpu   2.3  factor 1.16
  at    568.4  took  11.5  cpu   2.2  factor 1.10
total                                        FAILED, over budget    603.3    600.0
```
