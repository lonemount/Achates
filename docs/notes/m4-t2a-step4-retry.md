# M4-T2a step-4 retry after the F7 headers

Builder-trusted, 2026-10-07, based on `f850cc13`. **Stopped after the single gate and the affected review checks: the active M3-T6 set is red on six result files (eleven method checks). No step-4 product, spec, unit-test, golden or evidence-result change is committed.** No formal round-1 readiness request, Done line, activation, waiting-line change or deep run.

The source/spec/test repair is still `docs/notes/m4-t2a-step4-candidate.patch` (against `989d538d`, also applies to `f850cc13`). The new `docs/notes/m4-t2a-step4-results-candidate.patch` preserves all 55 tested result/golden diffs against `f850cc13`: seven goldens and 48 existing evidence files. Both `git apply --check` commands pass after restoration. The results patch is for inspection in a scratch copy; the retry must regenerate the outputs.

## What the retry established

Applied the saved candidate unchanged. The reviewer of `f850cc13` had already derived the six Refusals headers again. F1–F7's implementation and the sources inspected are in `m4-t2a-step4.md`; this retry changes no promise word or same-behavior rule and relaxes no acceptance rule.

The combined module acceptance was `./gradlew :frontend:lift:test :frontend:structure:test :frontend:own:test :frontend:cli:installDist --console=plain`: exit 0, Gradle 4 s, using its verified cache. XML results: 453 lift tests / 39 suites, 305 structure / 17 suites, 395 own / 29 suites; no failures, errors or skipped tests. This includes the task's lift/structure acceptance.

Regenerated only `review/M2-T1e/RefArgument.java` and `review/M3-T1c/Refusals.asm` with `fixtures golden --update`. Read all seven diffs: RefArgument's manifest and Funs add the receiving Base descriptor at line 43 beside Sub (F1). Refusals' IR, manifest, Funs, Bridge and Main implement F7: the six judged methods have the independently derived refusal codes, and closure adds exactly the three refused ordinary Intrinsics callees. No new golden. On the common judged methods, the untouched M3-T1c pin differs from the regenerated IR in exactly those six methods (the driver is not a judged entry). Its independent readings already scope them out.

Ran `bin/achates evidence --update` over exactly the 38 files listed below, never `--all --update`: **418 methods, 404 pass, 14 pending, zero failures; 237 differential results read**, exit 0, 3.241 s. Parsed and inspected each of the 48 changed result files against its committed file: 413 records, 124 changed records, unchanged schema/fixture/compiler metadata and method sets, 399 passing checks and 14 pending checks. The five KtStep records are unchanged, accounting for 418 selected versus 413 in changed files. Each verdict agrees with its manifest; no check is failing. The 47-file changed-method list of the previous note still applies. The additional file is `assembler/review/M3-T1c/Refusals.evidence.json`: `ldcBeforeCheckNotNull`, `ldcBeforeNop`, `ldcAtTarget`, `textEntry`, `checkNotNullBare`, `expressionValue` (F7), and `acmp`, `deadAfterReturn` (step 3).

From the current main merge `20da4245`, the candidate had 251 changed existing expected files in the same 49 active pairs: 49 IR, 49 manifests, 105 Lean modules, 48 evidence files. Step 1's pair/construct list is `lift-m4-calls.md`; seven goldens changed again in this retry. No newly active pair or new result file.

Every command ran in the foreground. After the one gate, completed the unreached read-only fixture acceptance and affected review checks:

| Check | Exit | Wall seconds | Result |
| --- | ---: | ---: | --- |
| Two named golden pairs, update | 0 | 1.713 | Seven existing files changed as above |
| 38 named fixtures, evidence update | 0 | 3.241 | 404 pass, 14 pending, zero fail |
| Full fixture golden comparison | 0 | 4.311 | 992 IR, 992 manifests, 4,960 Lean modules equal |
| `evidence --all`, read only | 0 | 10.523 | 992 results equal; 7,665 methods: 7,651 pass, 14 pending, zero fail |
| Fixture lint | 0 | 1.188 | 965 files valid, zero errors, 1,425 parts waiting |
| Unedited review/M4-T2a | 0 | 10.429 | 53 ok, zero FAIL or FAIL FINDING |
| Unedited review/M3-T1c | 1 | 20.160 | One Refusals pin discrepancy, the six F7 methods only |
| Unedited review/M4-T1c | 1 | 5.922 | 116 ok, eight F6 constructor-pin discrepancies, zero OPEN |
| Unedited review/M3-T6 | 1 | 21.821 | Six file failures / eleven method checks, detailed below |

M3-T3c passes in the gate (72.0 wall s, 27.1 judged CPU s): F1 and the F7 header-to-golden disagreements are gone. M4-T1c's eight pins are the same F6 removals listed in the previous note; that waiting M4 set is allowed red at step 4. Refusals' one existing pin and its README row were explicitly left for round 1 by the person's scoped prerequisite. M3-T6 is a new active-set red and invokes the stop rule.

## New prerequisite, owner reviewer: M3-T6's result reader

`tests/fixtures/review/M3-T6/tools/results.py` reports these six files after the named results are regenerated:

```
FAIL ecj/java/spec/UnsupClassLiteral.evidence.json: spec.UnsupClassLiteral#classHash(I)I: the part's kinds ['shared-vs-copied'] are not what 6.1 derives from its codes ['none', 'shared-vs-copied']
     spec.UnsupClassLiteral#classHashLong(J)J: the part's kinds ['shared-vs-copied'] are not what 6.1 derives from its codes ['none', 'shared-vs-copied']
FAIL javac/java/spec/UnsupClassLiteral.evidence.json: spec.UnsupClassLiteral#classHash(I)I: the part's kinds ['shared-vs-copied'] are not what 6.1 derives from its codes ['none', 'shared-vs-copied']
     spec.UnsupClassLiteral#classHashLong(J)J: the part's kinds ['shared-vs-copied'] are not what 6.1 derives from its codes ['none', 'shared-vs-copied']
FAIL javac/review/M1-S1/Mixed.evidence.json: review.Mixed#inst(I)I: diff+monitor carries a detail ('an instance method: the differential compares static methods (M4)'): nothing of the run may be in the file
FAIL javac/review/M1-T1a/Refuse.evidence.json: review.Refuse#inst(Lreview/Refuse;)I: diff+monitor carries a detail ('an instance method: the differential compares static methods (M4)'): nothing of the run may be in the file
FAIL kotlinc/kotlin/spec/UnsupClassLiteral.evidence.json: spec.UnsupClassLiteralKt#classHash(I)I: the part's kinds ['shared-vs-copied'] are not what 6.1 derives from its codes ['none', 'shared-vs-copied']
     spec.UnsupClassLiteralKt#classHashLong(J)J: the part's kinds ['shared-vs-copied'] are not what 6.1 derives from its codes ['none', 'shared-vs-copied']
FAIL kotlinc/kotlin/spec/UnsupTryCatch.evidence.json: spec.UnsupTryCatchKt#safeDiv(II)I: the part's kinds ['shared-vs-copied'] are not what 6.1 derives from its codes ['none', 'shared-vs-copied']
     spec.UnsupTryCatchKt#safeRem(II)I: the part's kinds ['shared-vs-copied'] are not what 6.1 derives from its codes ['none', 'shared-vs-copied']
     spec.UnsupTryCatchKt#safeLongDiv(JJ)J: the part's kinds ['shared-vs-copied'] are not what 6.1 derives from its codes ['none', 'shared-vs-copied']
results: 992 files, 7665 methods, kinds {"diff+monitor": 6898, "monitor": 58, "none": 697, "shared-vs-copied": 12}, statuses {"pass": 7651, "pending": 14}, 0 (fixture, compiler) pairs without a result, 7 plants reported, 6 failures
```

The kind failures cover nine methods: both class-hash methods under javac and ECJ, both Kotlin class-hash methods, and the three Kotlin try/catch methods. `derived_kinds` takes the union of the rows including `none`. But `docs/fixture-format.md` section 2 says that `none` and `diff+monitor` are never combined with another kind, and 6.2 says `none` if every code is `none`. The test writer's step-2 headers retain the required `shared-vs-copied` witness for IDENTITY alongside UNSUPPORTED_INSN or EXCEPTION_HANDLER. Derive the reader's mixed-kind treatment again from those contracts; do not add an illegal `none` kind to the header/result or weaken evidence for IDENTITY.

The other two methods are the accepted instance entries `Mixed#inst` and `Refuse#inst`, pending before activation. The reader allows their pending status but forbids every `detail` on diff+monitor. Section 12.1 forbids result data depending on profile, seed, row count or machine; the detail here is the fixed capability explanation already specified by section 10 / 12.1, `an instance method: the differential compares static methods (M4)`. `docs/notes/evidence.md` likewise forbids row counts and requires only fixture facts in results. A reviewer must derive this check again from that text, preserving the prohibition on run-dependent data and the row-count plant. If the reviewer concludes the product detail violates the contract, its repair belongs to a builder step in `frontend/cli` or `frontend/evidence`, outside builder-trusted's allowlist. No header, comparison, reader or harness was edited here.

All seven existing plants are reported; the rest of M3-T6 passes (probes, header contradictions, stale-result/update checks and no write for a failing fixture). The reader has no stale result, missing pair, verdict/manifest or reason disagreement on this candidate: the new six are only the kinds/details above.

Following M4-T2a's "A stop", restored the 12 tracked source/spec/test changes, its one new unit test, all seven goldens and all 48 attempted result changes. The tested outputs remain in the saved patches. The active reader cannot be repaired within this role; the formal round-1 request follows that prerequisite and the retry. No gate rerun or budget/input-count change.

## One foreground gate

`make gate` on `f850cc13` plus the applied candidate: **exit 2, FAILED only over budget, 603.5/600 s; every completed step ok, no OVER CAP or assertion failure.** Initial sampled host load 0.69; later samples 2.55 and 6.62. Cut at their remaining slices: M4-T16d, M2-T3b, M4-T4a and M3-T3b. Generated-code build and the complete quick differential pass: **8,203 methods / 1,784,377 rows, zero mismatches, failures, not-modeled results or errors, all method results memoized.**

Unstarted non-review checks: full goldens, check-roles, quick conformance, determinism and `evidence --all`. The goldens and evidence then pass alone above. The 38 unstarted review sets are:

`M0-T3b`, `M0-T4`, `M0-T5`, `M0-T6`, `M1-S1`, `M1-S2`, `M1-T1a`, `M1-T1d`, `M1-T2`, `M1-T3`, `M1-T4b`, `M2-S1`, `M2-T1c`, `M2-T1d`, `M2-T1e`, `M2-T2a`, `M2-T3a`, `M2-T6a`, `M3-S1`, `M3-T11`, `M3-T13a`, `M3-T16b`, `M3-T18`, `M3-T1a`, `M3-T1c`, `M3-T2`, `M3-T3a`, `M3-T6`, `M4-T15a`, `M4-T15b`, `M4-T16b`, `M4-T16c`, `M4-T1a`, `M4-T1c`, `M4-T1d`, `M4-T1e`, `M4-T2a`, `M4-T3a`.

The M3-T6 failure was found by its separate affected run, not by the gate, which never reached it. The gate counts under the budget-only rule and was not repeated; the merge gate must still be green. Run tables remain in this allowed notes path for triage to transfer to `docs/runs/M4.md`.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
install the achates command                  ok                  0.2    598.3      0.4
achates fixtures lint                        ok                  0.9    597.5      0.9
achates fixtures build                       ok                  3.2    596.6      2.4
achates fixtures list                        ok                  1.5    593.4      1.1
no forbidden keyword in AchatesExec          ok                  0.0    591.7      0.0
mutation runner self-test                    ok                  5.0    591.6      3.8
make check-promise                           ok                  0.1    586.5      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.7      0.0
review fixtures: M4-T16d                     OVER BUDGET        76.6     76.5     20.2
review fixtures: M2-T3b                      OVER BUDGET        85.5     85.3     42.1
review fixtures: M4-T4a                      OVER BUDGET        20.0     19.9      5.9
review fixtures: M3-T3b                      OVER BUDGET        74.8     74.6     24.6
gradle build                                 ok                211.3    597.5      1.0
review fixtures: M1-T6                       ok                 72.0    157.7     34.0     1.00     34.0   592/30170ms
review fixtures: M2-T1a                      ok                 87.4    107.6     29.1     1.00     29.1   552/31624ms
review fixtures: M2-T2b                      ok                 86.1    280.7     29.0     1.00     29.0   787/82174ms
review fixtures: M3-D2spike                  ok                 96.7    244.0     38.9     1.00     38.9   890/97669ms
review fixtures: M3-R2                       ok                130.8    298.9     38.2     1.00     38.2 1209/124592ms
review fixtures: M3-T12                      ok                104.5    385.7     16.5     1.00     16.5   939/90178ms
review fixtures: M3-T3c                      ok                 72.0    147.0     27.1     1.00     27.1   665/34583ms
review fixtures: M3-T4a                      ok                147.6    392.0     44.3     1.00     44.3 1295/121216ms
review fixtures: M4-T2b                      ok                 86.7    194.4     32.4     1.00     32.4   746/57034ms
review fixtures: M4-T4b                      ok                 91.1    167.7     37.0     1.00     37.0   777/45410ms
review fixtures: M4-T8e                      ok                 92.5    391.6     28.9     1.00     28.9   844/81738ms
build of generated code                      ok                191.5    392.2    149.6
diff --profile quick, fixtures + generated   ok                 42.1    200.5     21.7
coverage rule (achates coverage)             ok                  4.1    591.7      1.5
licenses of the public fixtures (achates licenses check) ok                  0.9    591.7      0.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    207.9  took   4.3  cpu   1.8  factor 1.00
  at    232.2  took   4.1  cpu   1.9  factor 1.00
  at    256.4  took   5.5  cpu   1.8  factor 1.00
  at    281.8  took   7.0  cpu   1.9  factor 1.00
  at    308.8  took   6.3  cpu   1.9  factor 1.00
  at    335.2  took   7.1  cpu   1.8  factor 1.00
  at    362.2  took   7.3  cpu   1.9  factor 1.00
  at    389.5  took   5.7  cpu   1.9  factor 1.00
  at    415.3  took   4.3  cpu   1.8  factor 1.00
  at    439.6  took   4.8  cpu   1.9  factor 1.00
  at    464.4  took   4.3  cpu   1.8  factor 1.00
  at    488.7  took   4.9  cpu   1.9  factor 1.00
  at    513.7  took   4.5  cpu   1.8  factor 1.00
  at    538.2  took   8.3  cpu   1.9  factor 1.00
  at    566.5  took   7.3  cpu   1.9  factor 1.00
  at    593.9  took   5.9  cpu   1.9  factor 1.00
total                                        FAILED, over budget    603.5    600.0
```

## Exact named fixtures

- `tests/fixtures/java/pitfall/PitNullFirst.java`
- `tests/fixtures/java/spec/CallStatic.java`
- `tests/fixtures/java/spec/UnsupClassLiteral.java`
- `tests/fixtures/java/spec/UnsupLambda.java`
- `tests/fixtures/java/spec/UnsupMethodRef.java`
- `tests/fixtures/java/spec/UnsupStringConcat.java`
- `tests/fixtures/java/spec/UnsupTryCatch.java`
- `tests/fixtures/java/spec/UnsupTryFinally.java`
- `tests/fixtures/java/spec/UnsupTryResources.java`
- `tests/fixtures/kotlin/spec/ArrLength.kt`
- `tests/fixtures/kotlin/spec/ArrNested.kt`
- `tests/fixtures/kotlin/spec/CallStatic.kt`
- `tests/fixtures/kotlin/spec/UnsupClassLiteral.kt`
- `tests/fixtures/kotlin/spec/UnsupLambda.kt`
- `tests/fixtures/kotlin/spec/UnsupMethodRef.kt`
- `tests/fixtures/kotlin/spec/UnsupStringConcat.kt`
- `tests/fixtures/kotlin/spec/UnsupTryCatch.kt`
- `tests/fixtures/kotlin/spec/UnsupTryFinally.kt`
- `tests/fixtures/kotlin/tricky/ArrEnhancedFor.kt`
- `tests/fixtures/kotlin/tricky/ArrPrefixSum.kt`
- `tests/fixtures/kotlin/tricky/KtStep.kt`
- `tests/fixtures/review/M1-S1/Mixed.java`
- `tests/fixtures/review/M1-T1a/Refuse.java`
- `tests/fixtures/review/M2-T1a/Calls2.java`
- `tests/fixtures/review/M2-T1a/Refusals.asm`
- `tests/fixtures/review/M2-T1e/Closure.asm`
- `tests/fixtures/review/M2-T1e/IrreducibleCaller.asm`
- `tests/fixtures/review/M2-T1e/RefArgument.java`
- `tests/fixtures/review/M2-T1e/RefJoin.java`
- `tests/fixtures/review/M2-T1e/Shape.asm`
- `tests/fixtures/review/M2-T2b/NopCallee.asm`
- `tests/fixtures/review/M3-T1a/Calls.java`
- `tests/fixtures/review/M3-T1a/Intrinsics.kt`
- `tests/fixtures/review/M3-T1a/Refusals.java`
- `tests/fixtures/review/M3-T1c/Deferred.java`
- `tests/fixtures/review/M3-T1c/Refusals.asm`
- `tests/fixtures/review/M3-T1c/Shapes.asm`
- `tests/fixtures/review/M2-T1e/AbsentRef.asm`

## Continuation

Reviewer prerequisite on this branch: derive M3-T6's mixed `none` handling and pending-instance detail treatment again from fixture-format sections 2, 6.2, 10 and 12.1. Keep all seven plants and their power. The known F7 Refusals pin/README and F6 M4-T1c pins remain reviewer-owned. Then builder-trusted reapplies the source candidate, regenerates the seven allowed goldens and the 38-file named evidence (read each result), runs acceptance and one gate, and requests formal round 1. Step 5 alone writes Done lines and removes waiting lines after approval.

## Restored-tree commit check

Foreground `make t0`: exit 0, 7.1/60 s. Only STATUS, review/notes and the preserved output patch change; no fixture or method is affected. The normal commit hook also runs T0.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  1.4     57.8      1.0
achates fixtures lint                        ok                  0.6     56.3      0.8
achates fixtures build (--affected)          ok                  0.7     55.6      0.9
achates fixtures list                        ok                  0.8     54.9      1.0
golden IR and Lean of the fixtures (--affected) ok                  0.6     54.1      0.9
lake build AchatesExec                       ok                  0.1     58.7      0.0
achates diff --affected --profile smoke      ok                  0.3     53.4      0.5
total                                        ok                  7.1     60.0
```
