# M4-T3b: reading active fixture parts and their saved evidence

2026-10-08, builder-trusted, branch `M4-T3b`; base `2c2584b0`.

The task adds the fixture index in `docs/ownership.md` 6.1. The specification read for it is `docs/ownership.md` section 6 (all 17 rule tokens), `docs/fixture-format.md` 3.1, 3.3, 4, 6.1, 6.2 and 12.1, `plan/coverage.toml`'s M3/M4 and Kotlin tables, and M4-F1b's Java-only list in `plan/M4-tasks.md`. The fixture headers and saved evidence are the authority for the names and kinds. No JVM, ASM or Lean behavior is newly specified by this task.

## What the listing and results say

`bin/achates fixtures list --json` emits `achates-fixtures/0.1`. A fixture has its source `path`, its relative `key`, its compilers and its parts. Each part already has the inherited header values resolved: selector, active/waiting state, verdict, reasons, evidence and covers. After `fixtures build`, its `entries` maps each compiler to the exact resolved method ids. That matters for implicit entries, constructors, helper-class selectors and Kotlin file facades; a source filename alone does not name the methods that a mixed header judges.

The saved `achates-evidence/0.1` file is `tests/fixtures/expected/evidence/<compiler>/<key-without-extension>.evidence.json`. It records the fixture key and compiler, then the judged methods' ids, verdicts, manifest statuses/reasons and evidence entries. Witness evidence also has a `detail` describing the witness, attributed activations and result. These details accompany the `kind` and `status`; a witness result is more than the two fields of the simpler `none` and `diff+monitor` entries. `none: pass` is the verdict/reason check, as fixture-format 6.2 specifies.

The index cites 140 distinct active Java/Kotlin paths, 347 distinct active parts and 585 distinct (fixture, compiler, method) results. Its 32 rows cover all 17 section-6 rules. There are 589 rule/verdict/method checks because some parts are cited for more than one rule. Every cited part carries exactly the displayed evidence kind and verdict and includes the displayed `rule:` token; every resolved method has that verdict/status and passing evidence in its saved result. Reasons were compared by fixture-format 3.2, including exact details where a header declares them. Every link resolves inside this worktree.

For a reference with no selector suffix, all active parts of that file meet the row. Mixed references explicitly name their parts: `OwnCalleeRejected` uses `g` and `h`, `OwnArgsSelf` uses `twice` and `doubleIt` (Kotlin's latter selector is `OwnArgsSelfKt#doubleIt`), and the summary fixtures distinguish accepted cycle members from rejected callers. The listing, not an assumed Kotlin twin selector, supplied these names.

The exceptions are already in the plan: monitors/statics have no M4 accept; records have Java fixtures only. All other rules have an accept and reject in each language. Java `OwnMultiFull` and Kotlin `OwnFreshReturn` deliberately give different non-null array examples; the former has no Kotlin twin (its source and the catalog say so). Leaf value/mutable classes, leaf constructors/fields, leaf exact and CHA dispatch, and the analysed-subclass refusal are included. Their passing runs do not exercise promise v2's outside-subclass exclusion (`docs/promise/assumptions.md` section 5). No rule-level fixture gap was found within the planned scope.

## Acceptance before the documentation commit

Commands ran from the worktree root, in the agent image, in the foreground. The first `coverage` invocation exited 2 because a fresh worktree had no `build/fixtures` output. It ran no coverage judgment; the required fixture build then supplied those outputs. The unrelated `/usr/bin/time` executable is absent in this image; timing below uses Bash's `time` keyword.

| Command | Result | Wall s | User s | Sys s |
|---|---|---:|---:|---:|
| `bin/achates fixtures build --out build/fixtures` | 1,651 built, zero deferred/waiting/skipped/errors; 1,597 compiled units read from the store, zero compiled | 3.079 | 4.596 | 0.773 |
| `bin/achates coverage` | 725/725 requirements met, including 90 conformance operations; `coverage M4: ok` | 5.572 | 3.697 | 0.288 |
| `bin/achates evidence --all` | 10,563 judged / 10,563 pass / zero pending or fail; 8,762 differential results read; 1,651 saved results equal / zero differing, stale or missing | 51.296 | 83.666 | 9.982 |
| `make t0`, claim | pass, all completed checks green | 51.6 | — | — |
| normal pre-commit T0, claim `a92bd174` | pass, all completed checks green | 7.9 | — | — |

Scratch logs/listing and the one-off index audit are under ignored `build/m4-t3b/`. No fixture, golden, evidence result, comparison, profile, budget or input count was changed. Run tables live in this note because `docs/notes/**` is in the builder-trusted allowlist and `docs/runs/**` is not. The gate is run once after the documentation commit; its outcome and table are appended below. Affected deep is inapplicable to this doc-only task (`plan/M4-tasks.md`, "Every task"); the person's generator scale run is not run here.

## Documentation commit and single foreground gate

Documentation commit `fcb1fe02`: `make t0` passed in 16.7/60 s, and its normal pre-commit T0 passed in 9.5/60 s. A separate static check confirmed that the rendered table equals the audited rows and that the preceding section-6 rule text equals the original bytes. Acceptance/Done commit `eefb80b8`: foreground T0 passed in 7.7/60 s, normal hook in 6.7/60 s. The final commit requests independent review in `docs/reviews/M4-T3b.md` over `main...M4-T3b`.

One foreground `make gate` on that commit passed: 492.6/600 s in its table (Bash time: 492.717 wall, 569.995 user, 144.980 sys). Every completed row is green; no check is cancelled, unstarted or over cap. The fresh review rows are M3-T1c (25.8 judged CPU s), M3-T3b (27.3) and M4-T3a (27.1); the other review rows use their recorded passes under their declared read keys. The quick differential passes 11,333 methods in 1,161 units over 2,335,145 rows, all memoized, with zero mismatches, not-modeled methods or errors. Gate evidence repeats the acceptance outcome: 10,563 methods pass, zero pending/fail, 1,651 saved results equal.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.2        -        -
install the achates command                  ok                  1.1    595.6      0.3
achates fixtures lint                        ok                  2.0    591.1      0.7
achates fixtures build                       ok                 10.7    589.0      3.6
achates fixtures list                        ok                  4.0    578.3      1.1
no forbidden keyword in AchatesExec          ok                  0.0    574.1      0.0
mutation runner self-test                    ok                 10.0    573.9      3.8
make check-promise                           ok                  0.2    563.8      0.0
lake build AchatesExec AchatesProof conformance ok                 43.2    597.7     52.9
gradle build                                 ok                 36.2    591.1      0.8
golden IR and Lean of the fixtures           ok                  9.4    304.5      3.8
make check-roles                             ok                  0.3    305.1      0.0
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok (memoized)       0.0        -        -
review fixtures: M2-T1e                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok (memoized)       0.0        -        -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok (memoized)       0.0        -        -
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok (memoized)       0.0        -        -
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T1c                      ok                 37.7    312.5     25.8     1.00     25.8   378/46286ms
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok                 66.8    372.0     42.6     1.56     27.3   612/76555ms
review fixtures: M3-T3c                      ok (memoized)       0.0        -        -
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok (memoized)       0.0        -        -
review fixtures: M4-F4                       ok (memoized)       0.0        -        -
review fixtures: M4-T15a                     ok (memoized)       0.0        -        -
review fixtures: M4-T15b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok (memoized)       0.0        -        -
review fixtures: M4-T1c                      ok (memoized)       0.0        -        -
review fixtures: M4-T1d                      ok (memoized)       0.0        -        -
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      ok (memoized)       0.0        -        -
review fixtures: M4-T3a                      ok                 71.0    383.8     27.4     1.01     27.1   545/67796ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok (memoized)       0.0        -        -
build of generated code                      ok                141.7    384.0    106.3
conformance --profile quick                  ok                 11.5    383.8      6.2
determinism check (extract, lean twice, cmp) ok                118.4    383.9     38.6
diff --profile quick, fixtures + generated   ok                 68.9    242.1    114.5
evidence --all                               ok                 61.9    173.0     89.4
coverage rule (achates coverage)             ok                  8.5    574.2      1.5
licenses of the public fixtures (achates licenses check) ok                 17.4    574.1      4.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    216.2  took   5.1  cpu   2.0  factor 1.01
  at    241.3  took   8.2  cpu   3.1  factor 1.56
  at    269.6  took   9.7  cpu   4.2  factor 2.13
  at    299.3  took   5.1  cpu   1.9  factor 1.00
  at    324.5  took   3.6  cpu   1.9  factor 1.00
  at    348.1  took   3.2  cpu   1.9  factor 1.00
  at    371.3  took   2.5  cpu   1.9  factor 1.00
  at    393.8  took   2.9  cpu   2.0  factor 1.00
  at    416.7  took   3.0  cpu   1.9  factor 1.00
  at    439.7  took   2.9  cpu   1.9  factor 1.00
  at    462.6  took   4.1  cpu   2.0  factor 1.00
total                                        ok                492.6    600.0
```
