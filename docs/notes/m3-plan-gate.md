# The gate of M3-plan (2026-10-03, architect)

One `make gate` on branch `M3-plan`, commit `dd028f6` (the plan files, `STATUS.md`, `docs/decisions.md`, `plan/coverage.toml`), in the agent container (two cores of quota), in the foreground of a background shell. Load 3.2 before, 9.4 (one-minute 7.2) after. Not rerun (decision "M2-over-budget"); the merge gate decides.

**Result: FAILED, over budget only**, 600.7 s (`real 10m0.8s`, user 15m50.8s, sys 2m42.0s). Every step that finished is `ok`. The one cut is `diff --profile quick, fixtures + generated`, at 524.0 s and 308.0 CPU-seconds. No review set was over the cap (the highest, `M2-T3b`, 55.0 CPU-seconds).

```
tier gate: step                              result          seconds   budget      cpu
content hash of the checkout                 ok                  0.5        -        -
install the achates command                  ok                  1.5    599.2      0.9
achates fixtures lint                        ok                  2.3    595.8      1.3
achates fixtures build                       ok                  6.0    593.4      2.3
achates fixtures list                        ok                  2.4    587.3      0.9
no forbidden keyword in AchatesExec          ok                  0.0    584.8      0.0
mutation runner self-test                    ok                  3.0    584.8      3.4
make check-promise                           ok                  0.0    581.7      0.0
lake build AchatesExec AchatesProof conformance ok                 29.7    599.4     30.6
gradle build                                 ok                 12.0    595.8      1.4
golden IR and Lean of the fixtures           ok                 25.8     30.1      9.6
make check-roles                             ok                  0.3     46.0      0.0
review fixtures: M0-T3b                      ok                 15.1     45.5      4.3
review fixtures: M0-T4                       ok                 40.8     50.2     15.5
review fixtures: M0-T5                       ok                 81.6    219.0     24.0
review fixtures: M0-T6                       ok                106.6    255.3     28.4
review fixtures: M1-S1                       ok                 72.5    156.2     38.5
review fixtures: M1-S2                       ok                 37.2     83.5     19.6
review fixtures: M1-T1a                      ok                 59.1    562.5     27.5
review fixtures: M1-T1d                      ok                 55.8    562.3     24.9
review fixtures: M1-T2                       ok                 53.7    406.6     22.1
review fixtures: M1-T3                       ok                 44.6     95.1     16.7
review fixtures: M1-T6                       ok                125.5    381.0     39.9
review fixtures: M2-S1                       ok                 37.5     49.2     27.0
review fixtures: M2-T1a                      ok                112.2    429.3     39.1
review fixtures: M2-T1c                      ok                 35.9     85.3     16.1
review fixtures: M2-T1d                      ok                 97.4    316.7     37.5
review fixtures: M2-T1e                      ok                 76.7    506.3     31.6
review fixtures: M2-T2a                      ok                 75.8    457.2     25.3
review fixtures: M2-T2b                      ok                105.2    562.7     37.3
review fixtures: M2-T3a                      ok                 62.9    148.5     19.9
review fixtures: M2-T3b                      ok                 96.1    503.0     55.0
review fixtures: M2-T6a                      ok                 29.9    352.8     13.8
build of generated code                      ok                 38.6    562.8     10.8
conformance --profile quick                  ok                165.9    322.5    101.3
determinism check (extract, lean twice, cmp) ok                 41.7    137.1     27.9
diff --profile quick, fixtures + generated   OVER BUDGET       524.0    523.9    308.0
coverage rule (achates coverage)             ok                  1.9    584.8      1.1
evidence --all                               skipped (M3)          -        -        -
total                                        FAILED, over budget    600.7    600.0
```

**What reran, and why** (the case of decision "M3-plan", item 4):
- All 22 review sets: a set's key holds the entries of "Waiting fixtures" (`status_part` in `scripts/gate.sh`), and this commit adds 152, none of which matches a fixture yet. Under M3-T13b a set's key holds that part of `STATUS.md` only if it declares it.
- `conformance`, the determinism check and the differential: whole-tree memo steps, and the tree changed (`plan/coverage.toml`, `STATUS.md`). None of them reads either file for its result.
- `gradle build` (12.0 s): `plan/coverage.toml` is an input of the coverage tests.

Before the commit, the hook's `make t0` went over its 60 s once on `gradle test (tag fast)` alone (59.1 s, a fresh worktree whose `emit`, `lift` and `structure` tests cannot come from the shared cache until M3-T12). `./gradlew test` was run once by hand (81.8 s, all passed), and the commit's t0 then passed in 6.2 s.
