# M5-T2c runs — pipeline steps 1 and 2

Builder-trusted, 2026-10-09, branch M5-T2c; starting point b9d9eabb, claim d394c816.
No waiting line removed, no evidence rewritten, no activation or deep run. The
acceptance block in plan/M5-tasks.md is for step 5. Copy this run record to
docs/runs/M5.md in the triage step (that path is outside this role's allowlist).

## Implementation checks

The foreground repository fast-test preparation passed. The changed modules'
fast suites report IR 156, lift 478, ownership 404 and emitter 110 tests, zero
failures or errors. Earlier task-caused failures were repaired: the missing
callee diagnostic, the arraycopy test helper's Object-argument reading, and the
emitter example test's fixed five-file reading. No fixture source changed.

| Command | Result | Seconds |
| --- | --- | ---: |
| `:frontend:emit:gateTest --tests achates.emit.JdkRunTest` | First run built every wrapper; overlap values and post-state correct, test used the wrong protocol key `ret` | 14.63 |
| Same, after reading value-format section 1 and fixing the assertion to `ok` | Passed; 35 wrappers, all 29 rows and six arraycopy types compile; overlap returns and writes `[1,1,2,3]` | 6.62 |
| `bin/achates fixtures build --out build/fixtures` | Passed: 1690 builds, 291 waiting parts, zero errors; 1628 compile memo hits | 10.91 |
| `bin/achates fixtures golden` before the update | Expected differences: four IR/manifest pairs, ten existing Lean module texts and 280 new templates (includes time waiting for the CLI install) | 59.98 |
| `bin/achates fixtures golden --update` | 1690 documents, 1690 manifests, 8730 emitted files; 298 intentionally changed goldens | 9.13 |
| `bin/achates fixtures golden` after the update | All 1690 IR documents, 1690 manifests and 8730 files equal; zero failures | 14.21 |
| `bin/achates fixtures lint` | 1154 valid files, zero errors; 291 waiting parts retained | — |
| `./gradlew :frontend:ir:test :frontend:lift:test :frontend:own:test :frontend:emit:test --console=plain` | Passed, including component gate tasks | 183.09 |

First implementation T0: budget-only cut at the affected smoke step, 60.5/60 s;
all completed checks passed. The same affected smoke run completed in the
foreground in 109.79 s: 2763 methods in 54 units, 140233 rows, all pass,
zero mismatches/errors, 2586 memoized. No budget or input count changed.

```text
tier t0: step                                result          seconds   budget      cpu
content hash of the checkout                 ok                  3.5        -        -
gradle test (excluding deep, gate)           ok                  1.9     54.0      0.7
install the achates command                  ok                  0.5     50.6      0.4
achates fixtures lint                        ok                  0.9     50.1      0.9
achates fixtures build (--affected)          ok                  4.6     49.0      3.8
achates fixtures list                        ok                  1.2     44.4      1.2
golden IR and Lean of the fixtures (--affected) ok                  4.0     43.1      4.5
lake build AchatesExec                       ok                  0.3     56.3      0.0
achates diff --affected --profile smoke      OVER BUDGET        39.5     39.0     36.8
total                                        FAILED, over budget     60.5     60.0
```

Implementation T0 retry passed 35.5/60 s. Every check passed; all 2763 smoke
methods were memoized, still with zero mismatches/errors.

```text
tier t0: step                                result          seconds   budget      cpu
content hash of the checkout                 ok                  2.3        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.4     54.9      0.4
achates fixtures lint                        ok                  1.1     54.4      0.9
achates fixtures build (--affected)          ok                  3.2     53.3      3.7
achates fixtures list                        ok                  1.1     50.0      1.1
golden IR and Lean of the fixtures (--affected) ok                  4.0     48.8      4.4
lake build AchatesExec                       ok                  0.1     57.6      0.0
achates diff --affected --profile smoke      ok                 19.8     44.8     26.0
total                                        ok                 35.5     60.0
```

## Golden scope

The four changed documents and manifests are:

- kotlinc/kotlin/spec/KtIntrinsicsCheckNotNull: copyOfCall is admitted.
- javac/review/M2-T1a/Calls2: viaJdk, viaVia and the cyc1/cyc2 SCC are admitted.
- assembler/review/M2-T1e/IrreducibleCaller: only the Math.abs unknown reason
  disappears; IRREDUCIBLE_CFG remains.
- kotlinc/review/M2-T2b/Nops: usesMaxOf is admitted.

The first, second and fourth packages change Funs, Bridge and Main; the third
changes only Funs' refusal comment. All 8440 other existing module texts are
unchanged, including every Types/Consts text. The 280 additional files are
JdkExternal_Template.lean, comments only, selected by naming.md's exact rule.
UnsupMethodRef's existing five texts and IR/manifest are unchanged (its helper is
still outside the supported invocation shapes); it receives a template.

Verdict headers stay owned by the test writer/reviewer. In particular the
copyOfCall header still says REJECT UNKNOWN_EXTERNAL, so the later evidence
step must report that difference until its owner resolves it. No stored
evidence or generated-cache result was edited to hide a difference.


## Gate (one foreground invocation)

`make gate` on implementation 8617a7ff: **FAILED, 549.1/600 s, exit 2**,
at review/M2-T2b, not over budget or CPU cap. Its old Nops/Spec2 pins reject
Math.max; the primary now admits usesMaxOf exactly as the planned step-2
reviewer update requires. Spec2 rejects V-CALL-2 and its interpreter has no
external model. The other four Nop fixture readings passed. This role did not
edit the second reader, promoted headers or pin files.

Completed Lean runtime/proof/conformance build, Gradle build, install, lint,
fixture build/list, forbidden-keyword check, mutation self-test, promise check,
coverage and licenses all passed. Cancelled: M3-R2, M3-T4a, generated-code build.
Goldens, conformance, determinism, role-path check, differential, near-miss,
evidence and the other review sets have no completed row; they remain pending.
The gate is not rerun; the later activation/merge gate must run every check.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.0        -        -
install the achates command                  ok                  2.2    593.3      0.4
achates fixtures lint                        ok                  5.9    578.9      0.9
achates fixtures build                       ok                 24.2    572.9      4.0
achates fixtures list                        ok                 11.3    548.7      1.3
no forbidden keyword in AchatesExec          ok                  0.1    535.8      0.0
mutation runner self-test                    ok                 15.8    535.5      3.6
make check-promise                           ok                  0.9    519.5      0.0
lake build AchatesExec AchatesProof conformance ok                 82.8    596.8     53.4
review fixtures: M2-T2b                      FAILED (1)         85.7    145.9     26.6
gradle build                                 ok                215.6    578.9      0.9
review fixtures: M3-R2                       cancelled             -        -        -
review fixtures: M3-T4a                      cancelled             -        -        -
build of generated code                      cancelled             -        -        -
coverage rule (achates coverage)             ok                 12.4    536.3      1.6
licenses of the public fixtures (achates licenses check) ok                 27.8    536.0      4.4
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    454.3  took   7.6  cpu   2.0  factor 1.02
  at    482.0  took   4.6  cpu   1.9  factor 1.00
  at    506.6  took   4.9  cpu   2.0  factor 1.00
  at    531.5  took   6.3  cpu   1.9  factor 1.00
total                                        FAILED            549.1    600.0
make: *** [Makefile:21: gate] Error 1
```

The final import-collection simplification follows this gate: collect a module at
the actual translated JDK call, rather than walking all IR statements. The
regression uses a legal call after a guaranteed null failure: copyOf keeps its
Math.min/System.arraycopy body closure in the manifest and imports only Arrays.
The initially proposed after-return test was invalid under V-BODY-1; the
repository preparation failed that test alone (170.39 s), and the test premise
was corrected after reading the validator flow rules. No flow check changed. Runtime call bodies, effect summaries and template selection
are unchanged. Final tests, goldens and T0 verify that simplification separately.

Focused final imports/template test (JdkCallsTest, five tests): passed in 4.43 s. Role-path check through implementation commit 8617a7ff passed.

Final repository fast tests plus the emitter gate test and CLI install passed:
145.20 s, 160 tasks (two executed, 158 up-to-date). Emitter fast suite: 111 tests,
zero failures/errors. The 35 model wrappers and overlap execution pass again.
Final golden verification after the import simplification passed, 63.41 s:
1690/1690 documents, 1690/1690 manifests and 8730/8730 files equal, no update.

Handoff T0 first attempt: budget-only cut at affected smoke, 60.1/60 s,
all completed steps passed. Foreground smoke warming uses the same inputs.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.3        -        -
gradle test (excluding deep, gate)           ok                  2.4     54.8      0.8
install the achates command                  ok                  0.9     51.1      0.4
achates fixtures lint                        ok                  1.5     50.2      0.9
achates fixtures build (--affected)          ok                  5.6     48.6      3.9
achates fixtures list                        ok                  2.0     43.0      1.3
golden IR and Lean of the fixtures (--affected) ok                  5.3     41.0      4.6
lake build AchatesExec                       ok                  0.4     57.6      0.0
achates diff --affected --profile smoke      OVER BUDGET        35.7     35.6     23.1
total                                        FAILED, over budget     60.1     60.0
make: *** [Makefile:19: t0] Error 1
```

The unchanged foreground handoff smoke run passed in 39.57 s: 2571 methods
in 15 generated units, 131700 rows, zero mismatches/errors; all 2571 memoized.
The difference from the implementation smoke scope is the committed fixture
goldens: only emitter changes remain uncommitted, and achates affected selects
the generated units. No scope flag, input count or budget was changed.

Final handoff T0 retry passed, 59.3/60 s; every step green.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.4        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.5     51.7      0.4
achates fixtures lint                        ok                  1.4     51.1      0.9
achates fixtures build (--affected)          ok                  9.5     49.6      4.0
achates fixtures list                        ok                  1.7     40.0      1.3
golden IR and Lean of the fixtures (--affected) ok                 10.3     38.2      4.9
lake build AchatesExec                       ok                  0.5     56.5      0.0
achates diff --affected --profile smoke      ok                 26.1     27.7     26.7
total                                        ok                 59.3     60.0
```
