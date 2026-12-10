# M5-T1-f2 — scoped acceptance completion

Builder-trusted, 2026-10-09. Continuation from `1ac52ad3`; trusted implementation `6e86250b`, round 1 approval `8476224f`, base `e48f4c31`.

## Authorization and scope

The operator, under the person's standing OK, authorized running once, alone in the foreground, only the deep steps that did not run, then one `make gate`. This resolves the acceptance-continuation entry in `STATUS.md`. The passing heavy checks are retained from [the previous foreground run](m5-t1-f2-foreground-acceptance.md): 80 affected module deep tests, zero failures/errors/skips; affected deep conformance selecting 0 of 91 operations; 2,571 affected differential methods and 11,540,283 rows, zero mismatches/timeouts/errors. The lift module's acceptance (474 tests), unchanged goldens and reader inventory are recorded in [the implementation note](m5-t1-f2-reader.md).

Inspection of `scripts/gate.sh`'s affected-mode tail and the prior final table leaves exactly one unstarted check. The other rows are explicit scope skips, rather than commands interrupted by the scale stop:

| Deep step after the passing differential | Result retained or action in this continuation |
|---|---|
| Generator at scale (9,999 programs, fresh seed) | Excluded from every task by `plan/M5-tasks.md`, "Every task"; not run or resumed in this continuation |
| Review fixtures, left-out paths and `--deep` | Explicitly skipped (`AFFECTED`) |
| Near-miss suite (50 programs, fresh seed) | Run once alone in the foreground; passed |
| Mutation analysis | Explicitly skipped (`M5`) |
| Real-world corpora | Explicitly skipped (`M7`) |
| Proof regression (`make proofs`) | Explicitly skipped (`M8`) |

The scale exclusion is also recorded in [M4-T2a's fifth activation note](m4-t2a-step5-fifth.md), which uses gen-step's documented `ACHATES_CLI` override. No wrapper is needed for this continuation: it invokes only the missing step and the ordinary gate. The previous raw deep tier remains **FAILED, 6,034.1 s, exit 2**, with the scope-stop scale row **143**; this note does not turn that raw result into a passing whole tier. The required task checks are now complete. No whole deep tier or passing affected heavy check was repeated.

Observed resources: `cpu.max = 400000 100000` (4 CPUs), `cpu.weight = 532` (priority), `memory.max = 10737418240` (10 GiB). The launch load was 4.33 (1 minute). No resource limit, budget, cap, count, chunk, profile or comparison changed. The near-miss and gate commands ran sequentially in their owning foreground command sessions until final exit.

## Missing near-miss step

Command, with the gate's existing fresh epoch-second seed selection:

```sh
bin/achates near-miss --seed 1791548638 --count 50 --out build/near-miss-deep
```

Started 12:23:58 UTC; finished 12:25:19 UTC. Python's foreground subprocess wrapper saved the output and measured **81.281 s wall**, **159.710 s child user CPU**, **3.734 s child system CPU**; exit **0**. One earlier attempt to attach `/usr/bin/time` failed with 127 because that utility is absent, before the suite executed. It started no test; the command above is the sole near-miss invocation.

| Compiler | Valid accepted methods | Valid rejections | Mutated accepted methods | Intended rejections |
|---|---:|---:|---:|---:|
| javac | 913 | 0 | 863 | 50 |
| ECJ | 913 | 0 | 863 | 50 |
| kotlinc | 913 | 0 | 863 | 50 |

Full suite output:

```text
near-miss: seed 1791548638, 50 programs, all compilers; extract/check only
near-miss javac valid: 913 accepted, 0 intended rejections
near-miss javac mutated: 863 accepted, 50 intended rejections
near-miss ecj valid: 913 accepted, 0 intended rejections
near-miss ecj mutated: 863 accepted, 50 intended rejections
near-miss kotlinc valid: 913 accepted, 0 intended rejections
near-miss kotlinc mutated: 863 accepted, 50 intended rejections
near-miss: seed 1791548638, 50 programs, 150 exact-code rejections, 5328 accepted controls/support methods, 0 memoized compiler variants; 0 failures
```

Output and timing metadata: `/tmp/m5-t1-f2-completion-3wapoL/near-miss.log` and `near-miss.json`.

## Standalone gate

One foreground `make gate`, started 12:25:27 UTC, exited **0**, **ok, 423.1/600 s**. Every step passed; no cancellation, unreported step or review-set cap overrun. The gate's standard worker pool is internal to the owning foreground invocation.

All 1,664 IR documents, 1,664 manifests and 8,320 Lean modules are unchanged. Quick differential: 11,414 methods in 1,164 units, all pass, 2,346,688 rows, zero mismatches/timeouts/errors, 11,414 memoized comparisons. Evidence: 1,664 files equal, 10,773 methods judged and passing, zero pending/fail. JDK closure's fresh listing equals its checked-in listing. The milestone's four pending coverage requirements are listed by the unchanged coverage rule and are not failures.

Full output: `/tmp/m5-t1-f2-completion-3wapoL/gate.log`. The complete final table follows below.

## Documentation and handoff

`STATUS.md` moves M5-T1-f2 to "Done this milestone" and removes its resolved blocker. This session changes only that file and this note. `docs/reviews/M5-T1-f2.md` is preserved byte for byte from `1ac52ad3` (also equal to `7e48dd17`): SHA-256 `d25c24747ae0ba35c3b96ea563644eff2ce5ca4a219402c4503ba023853d30db`. Round 1 approval remains recorded at `8476224f`. No implementation, fixture, golden, promise or governance file changes.

Tables are recorded in this note because builder-trusted's allowlist excludes `docs/runs/**`. Triage can transcribe this note and the previous reader/acceptance tables into `docs/runs/M5.md`.

Explicit foreground `make t0` passed **40.1/60 s**, every step ok. The ordinary tests are memoized on the unchanged source tree; no fixture or smoke method is affected by this documentation-only completion. Review preservation and the Done/progress/blocker locations were checked directly. The commit uses the normal pre-commit and commit-msg hooks. Never push.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                 10.6        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  2.2     38.7      0.3
achates fixtures lint                        ok                  2.1     36.4      0.9
achates fixtures build (--affected)          ok                  2.2     33.8      1.0
achates fixtures list                        ok                  4.5     31.6      1.2
golden IR and Lean of the fixtures (--affected) ok                  1.9     27.0      1.1
lake build AchatesExec                       ok                  0.5     49.0      0.0
achates diff --affected --profile smoke      ok                  3.2     23.6      0.6
total                                        ok                 40.1     60.0
```

## Gate table, verbatim

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.0        -        -
install the achates command                  ok                  0.4    597.2      0.3
achates fixtures lint                        ok                  0.8    594.7      0.8
achates fixtures build                       ok                  2.2    593.9      3.4
achates fixtures list                        ok                  0.9    591.6      1.1
no forbidden keyword in AchatesExec          ok                  0.0    590.6      0.0
mutation runner self-test                    ok                  2.3    590.6      4.2
make check-promise                           ok                  0.0    588.2      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    597.9      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                  7.6    360.3      4.0
JDK model closure (35 roots)                 ok                 81.9    352.3     33.5
make check-roles                             ok                  1.6    362.2      0.3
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
review fixtures: M3-T1c                      ok                 38.0    363.6     26.6     1.05     25.1         0/0ms
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok                 62.9    426.9     37.7     1.04     36.0         0/0ms
review fixtures: M3-T3c                      ok (memoized)       0.0        -        -
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok (memoized)       0.0        -        -
review fixtures: M4-F4                       ok (memoized)       0.0        -        -
review fixtures: M4                          ok (memoized)       0.0        -        -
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
review fixtures: M4-T3a                      ok                 54.0    427.1     24.9     1.04     23.8         0/0ms
review fixtures: M4-T3b                      ok (memoized)       0.0        -        -
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-t0warm                   ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok (memoized)       0.0        -        -
build of generated code                      ok                106.4    427.2     68.7
conformance --profile quick                  ok                 10.4    372.7      6.6
determinism check (extract, lean twice, cmp) ok                110.8    427.1     36.9
near-miss quick (11 programs, all compilers) ok                  2.4    325.4      1.1
diff --profile quick, fixtures + generated   ok                 77.1    320.5    126.7
evidence --all                               ok                 56.8    243.3     99.1
coverage rule (achates coverage)             ok                  2.0    590.7      1.5
licenses of the public fixtures (achates licenses check) ok                  4.8    590.6      4.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    172.9  took   4.0  cpu   2.1  factor 1.04
  at    196.9  took   3.9  cpu   2.1  factor 1.06
  at    220.9  took   3.7  cpu   2.2  factor 1.13
  at    244.5  took   5.5  cpu   2.1  factor 1.05
  at    270.0  took   5.2  cpu   2.3  factor 1.14
  at    295.2  took   3.7  cpu   2.1  factor 1.09
  at    318.9  took   4.8  cpu   2.1  factor 1.04
  at    343.7  took   3.4  cpu   2.1  factor 1.05
  at    367.2  took   4.4  cpu   2.0  factor 1.03
  at    391.6  took   3.9  cpu   2.2  factor 1.11
total                                        ok                423.1    600.0
```
