# M4-T2a: round-2 repairs of F8–F10

2026-10-07, builder-trusted, based on reviewer verdict `5f546a1c` (rejected round 1). Implements PLAN sections 3, 4, 6, 7 and 8; `docs/ir-spec.md` 2.6 / rule 4; `docs/scan.md` section 2; `docs/ownership.md` sections 1, 3, 5 and 5.1. No fixture, promise rule, comparison, input count, analysis budget, waiting line or activation changes.

## Jar identification and module descriptors (F8 / F9)

Read the [Java 21 JAR specification](https://docs.oracle.com/en/java/javase/21/docs/specs/jar/jar.html), sections “Multi-release JAR files”, “Modular multi-release JAR files” and “Main Attributes”; the [JarFile API](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/jar/JarFile.html); and [JVMS 4.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.1).

A multi-release jar is identified by `Multi-Release: true` in the manifest's main attributes. The value is case insensitive. A per-entry attribute does not identify the archive. `JarFile.getManifest()` returns null when no manifest exists. `JarFile.isMultiRelease()` is affected by `jdk.util.jar.enableMultiRelease`, so the index reads the main attribute itself. Enumeration still reads physical entries; lookup still uses `ZipFile` and never selects a version by the host's Java version.

`ClassPath.classes()` now excludes `META-INF/versions/` only for an archive identified this way. A plain jar's literal class at that path stays analysed and appears in rule 4, preventing a false leaf. The documented root-only view of actual multi-release jars stays as the reviewer's S28 pin says; N1/N5 remain questions for the text.

JVMS 4.1 says an `ACC_MODULE` file describes a module, with `this_class` naming `module-info`. The JAR specification allows module descriptors directly in versioned directories. The index skips the basename `module-info.class` at every directory or archive depth, as `docs/scan.md` 2 and `docs/ir-spec.md` 2.6 require. It does not skip ordinary `META-INF` packages. N6's misplaced ordinary class is still a failed run.

Module regressions exercise absent, false, true and mixed-case main attributes and a true per-entry attribute, exact class lookup, rule-4 records, and root/versioned/ordinary-package module descriptors in directories and plain or multi-release archives. Existing META-INF/backslash, first-hit, platform and unwritable-class checks remain.

## Finite diagnostics for open methods (F10)

Read `docs/ownership.md` sections 1, 3, 4, 5 and 5.1 against `Binding`, `State`, `MethodAnalysis` and `OwnChecker`. The full ownership domain assumes finite trees. A recursive field-type cycle is OPEN and already rejects its methods, so repeatedly constructing `.next` paths for those methods has no ownership interpretation and prevents the diagnostic pass from settling.

`MethodAnalysis.classFlowReasons` now runs only for methods already rejected by `unsupportedTypes`. It uses the same control-flow engine (bottom, null checks and null conditions, branches, switches, blocks, loop iteration, break/continue sends and in-place outlines), with a finite reference state: unassigned, null, a single non-null marker, or their join. Field/row loads and reference allocations/results produce that marker; local copies preserve nullness. Stores do not perform ownership moves; calls do not consume or produce ownership effects. Class descriptors are still compared at copies, field reads/stores, allocations, arguments, call results and returns. Constant null itself gives no class-flow comparison, as before.

Only `UNSUPPORTED_TYPE` reasons leave this pass. It returns no judgement, summary or resolution. Methods that might be accepted still use the full ownership analysis without projecting their paths. The original statement/depth limits and shared method counter apply to both modes; no new limit or fallback is introduced. The diagnostic nullness transfers are monotone over a finite domain, so a recursive field walk settles. Ownership staleness is irrelevant to these type comparisons and is never used to accept a method.

Five module tests check a recursive walk within 100 statement judgements, an unaffected accepted neighbour/no rejected resolution, every class-flow data transfer inside the walk, null pruning and outlined/return flows, switch joins/break states/continue/no loop exit, and the existing statement/depth limit failures. Existing dispatch flow/reachability tests and all golden-document checks must still pass exactly.

## Validation

Module acceptance: `./gradlew :frontend:lift:test :frontend:own:test :frontend:structure:test :frontend:cli:installDist --console=plain` succeeds (final invocation 6 seconds, verified up-to-date steps). XML totals: **455 lift / 305 structure / 400 own = 1,160 tests, zero failures, errors or skips**, 86 suites. The new tests are two index regressions and five open-flow regressions. Existing suite timings: lift 35.414 seconds, structure 43.156 seconds, own 4.994 seconds.

Unchanged `tests/fixtures/review/M4-T2a/run.sh`: **59 ok, 0 FAIL, 0 FAIL FINDING**, including F8 and F9. F10 produces its three-method manifest in **0.0 process CPU seconds**: `count` and `build` rejected only for the Node descriptor, `plain` accepted. The reviewer's N1/N5/N6 notes remain notes.

`bin/achates fixtures golden`: **992 IR documents / 992 manifests / 4,960 Lean modules equal**, zero missing or failure. `bin/achates evidence --all`: **992 evidence files equal, 7,665 methods judged, 7,651 pass / 14 pending / zero fail**, 6,898 differential results read. The known pending checks are two `diff+monitor` instance entries and twelve `shared-vs-copied` checks waiting for M4-T6 on this branch. `fixtures lint`: 965 valid files, zero errors, 1,425 waiting parts. No fixture/golden/result changes.

**Single foreground `make gate`: exit 2, FAILED only over budget, 602.7/600 seconds. Every completed step ok; no assertion failure or OVER CAP. Not rerun.** The Gradle build passed (354.4 seconds); generated-code acceptance passed (134 packages with recorded passes, planted failures recorded pass). The quick differential was interrupted before printing a result, so this gate establishes no completed quick differential count. The probe CPU factor was 3.34–3.86 during the pool. The merge gate must be green. Run tables are recorded in this allowed notes path for triage to transfer to `docs/runs/M4.md`, as in the step-4 note. Logs are ignored files under `build/`: `m4-t2a-r2-{acceptance,review,goldens,evidence,lint,gate}.log`. The activation and affected deep tier remain step 5 after approval, including the separately run generator step; this repair does not activate anything.


## Foreground gate table

Interrupted at their remaining slices: determinism, `review/M3-T4a`, `review/M3-D2spike` and the quick differential. `review/M2-T2b` received zero seconds. No review set completed in this gate. The 50 other review sets were unstarted:

`M0-T3b`, `M0-T4`, `M0-T5`, `M0-T6`, `M1-S1`, `M1-S2`, `M1-T1a`, `M1-T1d`, `M1-T2`, `M1-T3`, `M1-T4b`, `M1-T6`, `M2-S1`, `M2-T1a`, `M2-T1c`, `M2-T1d`, `M2-T1e`, `M2-T2a`, `M2-T3a`, `M2-T3b`, `M2-T6a`, `M3-R2`, `M3-S1`, `M3-T11`, `M3-T12`, `M3-T13a`, `M3-T16b`, `M3-T18`, `M3-T1a`, `M3-T1c`, `M3-T2`, `M3-T3a`, `M3-T3b`, `M3-T3c`, `M3-T6`, `M4-T15a`, `M4-T15b`, `M4-T16b`, `M4-T16c`, `M4-T16d`, `M4-T1a`, `M4-T1c`, `M4-T1d`, `M4-T1e`, `M4-T2a`, `M4-T2b`, `M4-T3a`, `M4-T4a`, `M4-T4b`, `M4-T8e`

Unstarted non-review checks: full golden comparison, `make check-roles`, quick conformance and `evidence --all`. The full goldens and evidence passed separately before the gate. M4-T2a passed separately (59 checks).

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
install the achates command                  ok                  0.9    598.4      1.0
achates fixtures lint                        ok                  0.8    597.0      0.9
achates fixtures build                       ok                 11.3    596.1      9.7
achates fixtures list                        ok                  7.2    584.7      5.0
no forbidden keyword in AchatesExec          ok                  0.1    577.2      0.0
mutation runner self-test                    ok                 19.9    576.9     15.1
make check-promise                           ok                  0.2    556.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.8      0.0
determinism check (extract, lean twice, cmp) OVER BUDGET       237.7    237.5     74.7
review fixtures: M3-T4a                      OVER BUDGET       237.9    237.8     61.6
review fixtures: M3-D2spike                  OVER BUDGET       236.8    236.6     79.0
gradle build                                 ok                354.4    597.0      1.3
review fixtures: M2-T2b                      OVER BUDGET         0.0      0.0      0.0
build of generated code                      ok                188.1    237.8     92.8
diff --profile quick, fixtures + generated   OVER BUDGET        49.6     49.2     25.7
coverage rule (achates coverage)             ok                 13.7    577.3      6.0
licenses of the public fixtures (achates licenses check) ok                  3.9    577.2      1.6
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    362.2  took  16.0  cpu   6.6  factor 3.34
  at    398.2  took  15.4  cpu   7.3  factor 3.71
  at    433.6  took  17.3  cpu   7.6  factor 3.86
  at    470.9  took  18.1  cpu   7.1  factor 3.59
  at    509.0  took  15.3  cpu   7.0  factor 3.54
  at    544.4  took  19.2  cpu   7.4  factor 3.74
  at    583.7  took  17.2  cpu   7.0  factor 3.56
total                                        FAILED, over budget    602.7    600.0
```

## T0 and commit readiness

Foreground `make t0`: **exit 0, 20.1/60 seconds**. Affected smoke differential: **1,305 methods / 76,992 rows, zero failures, mismatches, not-modeled results or errors; all 1,305 memoized**. The first T0 attempt was budget-only at 60.6/60 seconds, during Gradle; the completed Lake step was ok and no test failed. Completed that exact interrupted Gradle step once in the foreground (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0), waited until the one-minute load was 1.87, then retried T0. The normal commit hook runs T0 too.

First attempt:

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
gradle test (excluding deep, gate)           OVER BUDGET        58.2     58.2      0.0
lake build AchatesExec                       ok                  0.1     58.7      0.0
total                                        FAILED, over budget     60.6     60.0
```

Successful retry:

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
gradle test (excluding deep, gate)           ok                  1.1     57.8      0.7
install the achates command                  ok                  0.3     56.2      0.3
achates fixtures lint                        ok                  0.8     55.9      0.9
achates fixtures build (--affected)          ok                  1.9     55.0      2.5
achates fixtures list                        ok                  0.9     53.1      1.0
golden IR and Lean of the fixtures (--affected) ok                  2.4     52.2      3.1
lake build AchatesExec                       ok                  0.2     58.4      0.0
achates diff --affected --profile smoke      ok                  9.6     49.7     12.4
total                                        ok                 20.1     60.0
```
