# M4-T2a step 4 after the M3-T6 reader repair

Builder-trusted, 2026-10-07, based on `867cd9f0`. The source candidate and output candidate were applied unchanged from `docs/notes/m4-t2a-step4-candidate.patch` and `docs/notes/m4-t2a-step4-results-candidate.patch`. Both passed `git apply --check`. The source repair is the F1–F7 implementation described in [m4-t2a-step4.md](m4-t2a-step4.md); the reviewer prerequisites are `f850cc13` (six F7 headers) and `867cd9f0` (M3-T6's reader).

## Spec and API inspection

Read again for this retry:

- [JVMS 21 5.4.5 and 5.4.6](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.5): the intermediate declaration for transitive overriding of a package-private method lies below its declaring class. Superclass lookup can select an inherited public implementation for an interface method. These support F2's negative chain check and its positive inherited-interface regression.
- [JVMS 21 4.2.1 and 4.2.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.2.1): unqualified components exclude period, semicolon, left bracket and forward slash; a hyphen or backslash does not violate this rule. Therefore META-INF packages and literal backslashes must remain visible to class enumeration. IR writability is a separate refusal check, supporting F4/F5.
- [Java 21 Path.resolve(String)](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/Path.html#resolve(java.lang.String)): conversion uses the path's filesystem, whose separator is used when normalizing a directory's relative class names. Archive entries retain their literal backslashes.
- Local contracts remain `docs/ir-spec.md` 2.6 / rule 4, L19, L29, L34 and 7.1, `docs/scan.md` section 2, and `docs/ownership.md` sections 3, 5.1 rule 2 and 7. No assumption vocabulary or same-behavior rule changes; no comparison, fixture, budget or input-count change.

## Acceptance and exact outputs

Every command ran in the foreground. Module acceptance: `./gradlew :frontend:lift:test :frontend:structure:test :frontend:own:test :frontend:cli:installDist --console=plain`, exit 0, **7.724 seconds** (Gradle 7 seconds, verified cache). XML: **453 lift tests / 39 suites, 305 structure / 17 suites, 395 own / 29 suites; 1,153 tests, zero failures, errors or skips**. This includes the task's lift/structure acceptance and the changed checker.

| Check | Exit | Wall seconds | Result |
| --- | ---: | ---: | --- |
| golden-update | 0 | 2.222 | Two named pairs, seven patched existing goldens confirmed; zero further changes |
| evidence-update | 0 | 2.288 | 38 named fixtures, 418 methods: 404 pass, 14 pending, zero fail; 237 differential results read |
| goldens | 0 | 3.926 | 992 IR, 992 manifests, 4,960 Lean modules equal |
| evidence-all | 0 | 9.788 | 992 results equal; 7,665 methods: 7,651 pass, 14 pending, zero fail |
| lint | 0 | 1.069 | 965 valid files, zero errors; 1,425 waiting parts |
| M3-T6 | 0 | 19.158 | 992 files / 7,665 methods, zero failures; seven original plants plus nine derivations and eight new plants |
| M4-T2a | 0 | 8.571 | 53 ok, zero FAIL or FAIL FINDING |
| M3-T3c | 0 | 24.638 | All six golden/check/lean readings and planted contradictions pass |

Regenerated only `review/M2-T1e/RefArgument.java` and `review/M3-T1c/Refusals.asm` with `fixtures golden --update`, then only the 38 fixtures below with `bin/achates evidence --update`, never `--all --update`. All **55 output files match the saved patch byte for byte** after regeneration: seven goldens, 48 evidence results, no new file. Read each result and each golden diff.

The RefArgument manifest and Funs add the receiving Base descriptor beside Sub at line 43 (F1). Refusals' IR, manifest, Funs, Bridge and Main follow the six independently re-derived F7 headers, add exactly three refused ordinary Intrinsics callees, and remove the three wrongly modeled shadow-Intrinsics callers. No other golden changes in this step.

Parsed all 48 changed result files against HEAD: unchanged schema/fixture/compiler metadata and method sets, **413 records, 124 changed records; 399 passing checks and 14 pending checks**. Each record's verdict agrees with its manifest; none fails. The five unchanged KtStep records explain 418 selected versus 413 in changed files. Pending checks: two accepted instance entries (`Mixed#inst`, `Refuse#inst`) and 12 shared-vs-copied witnesses, waiting for the branch to receive M4-T6. The reader checks their exact fixed details and rejects mixed `none` kinds. M3-T6's full unedited run passes, including its stale-result, no-failing-write and plant checks.

From merge `20da4245`, **251 existing expected files change in the same 49 active pairs**: 49 IR, 49 manifests, 105 Lean modules and 48 evidence files. Step 1's pair/construct list is [lift-m4-calls.md](lift-m4-calls.md). Scope: `git diff 20da4245 -- tests/fixtures/expected/`.

## Step-2 and step-3 lists

The 21 test-writer files are `git diff --name-only 09e5032e..4018ac05 -- tests/fixtures/java tests/fixtures/kotlin`; the 16 reviewer header files are `git diff --name-only 4018ac05..23124022 -- tests/fixtures/review`, followed by the six F7 headers of `f850cc13` in the same Refusals file. The exact union below adds unchanged-header `review/M2-T1e/AbsentRef.asm` (38 files).

Step 3 brought twelve red sets to M4: M1-S1, M1-S2, M1-T1a, M2-T1d, M2-T1e, M2-T2a, M2-T2b, M2-T6a, M3-T1c, M3-T3c, M3-T6 and M4-T1c. Its shared M4Scope lives in M2-T1a; M3-T1a's platform reading also changed. Full per-set/header derivations and findings F1–F7: [M4-T2a review](../reviews/M4-T2a.md), "Reviewer step 3". The M3-T6 prerequisite supplies the last reader repair.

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

## Result inspection by file

Each row names the changed methods; unchanged methods were also parsed, checked against their manifests and inspected. Reason/verdict/evidence deltas are those of the independently re-derived step-2/3 headers and F1/F7. The complete raw inspection is `build/m4-t2a-step4-final/result-inspection.txt` (ignored).

| Existing evidence file (under tests/fixtures/expected/evidence) | Changed methods |
| --- | --- |
| `assembler/review/M2-T1a/Refusals.evidence.json` | `deadNotReported(I)I` |
| `assembler/review/M2-T1e/AbsentRef.evidence.json` | `arrayThrough(I)I`, `arrayJoin(I)I`, `arrayToCloneable(I)I`, `arrayOfArrays(I)I` |
| `assembler/review/M2-T1e/Closure.evidence.json` | `callsVoid(I)I` |
| `assembler/review/M2-T1e/IrreducibleCaller.evidence.json` | `voidCallee(I)I`, `deadAndVoid(I)I` |
| `assembler/review/M2-T1e/Shape.evidence.json` | `voidKeepsBlock(I)I`, `refDropped(I)I`, `narrowResult(I)I`, `dup2x2OverRefs(I)I`, `callBeforeCycle(I)I`, `twoVoidCalls(I)I`, `boolParamCaller(ZI)I`, `refAcrossBlocks(I)I`, `reducibleVoid(I)I` |
| `assembler/review/M2-T2b/NopCallee.evidence.json` | `nopHeadedShape(I)I` |
| `assembler/review/M3-T1c/Refusals.evidence.json` | `ldcBeforeCheckNotNull([I)I`, `ldcBeforeNop([I)I`, `ldcAtTarget([II)I`, `acmp([I[I)I`, `deadAfterReturn([I)I`, `textEntry([I)I`, `checkNotNullBare([I)I`, `expressionValue([I)I` |
| `assembler/review/M3-T1c/Shapes.evidence.json` | `arrayResultCycle(I)I`, `nullArgCycle(I)I`, `arrayArgReducible([II)I`, `arrayStoredCycle(I)I` |
| `ecj/java/spec/CallStatic.evidence.json` | `callPick(II)I` |
| `ecj/java/spec/UnsupClassLiteral.evidence.json` | `classHash(I)I`, `classHashLong(J)J` |
| `ecj/java/spec/UnsupLambda.evidence.json` | `addOne(I)I`, `capture(II)I`, `twoArgs(II)I` |
| `ecj/java/spec/UnsupMethodRef.evidence.json` | `viaAbs(I)I`, `viaSum(II)I` |
| `ecj/java/spec/UnsupStringConcat.evidence.json` | `concatInt(I)I`, `concatLong(JI)I` |
| `ecj/java/spec/UnsupTryCatch.evidence.json` | `safeDiv(II)I`, `safeRem(II)I`, `safeLongDiv(JJ)J` |
| `ecj/java/spec/UnsupTryFinally.evidence.json` | `returnInTry(II)I`, `doubleInTry(I)I`, `longInTry(JJ)J` |
| `ecj/java/spec/UnsupTryResources.evidence.json` | `useResource(I)I`, `useResourceLocal(I)I` |
| `ecj/review/M3-T1a/Calls.evidence.json` | `caller1([I)I`, `caller2(I)I`, `caller3(I)I`, `caller4(I)I`, `caller6([I)I` |
| `ecj/review/M3-T1a/Refusals.evidence.json` | `ident([I[I)I`, `cast(Ljava/lang/Object;)I` |
| `ecj/review/M3-T1c/Deferred.evidence.json` | `callsBoolOk(I)I`, `callsArr(I)I`, `callsV(I)I`, `callsRetShort(I)I` |
| `javac/java/pitfall/PitNullFirst.evidence.json` | `nullFirst([I)I` |
| `javac/java/spec/CallStatic.evidence.json` | `callPick(II)I` |
| `javac/java/spec/UnsupClassLiteral.evidence.json` | `classHash(I)I`, `classHashLong(J)J` |
| `javac/java/spec/UnsupLambda.evidence.json` | `addOne(I)I`, `capture(II)I`, `twoArgs(II)I` |
| `javac/java/spec/UnsupMethodRef.evidence.json` | `viaAbs(I)I`, `viaSum(II)I` |
| `javac/java/spec/UnsupStringConcat.evidence.json` | `concatInt(I)I`, `concatLong(JI)I` |
| `javac/java/spec/UnsupTryCatch.evidence.json` | `safeDiv(II)I`, `safeRem(II)I`, `safeLongDiv(JJ)J` |
| `javac/java/spec/UnsupTryFinally.evidence.json` | `returnInTry(II)I`, `doubleInTry(I)I`, `longInTry(JJ)J` |
| `javac/java/spec/UnsupTryResources.evidence.json` | `useResource(I)I`, `useResourceLocal(I)I` |
| `javac/review/M1-S1/Mixed.evidence.json` | `inst(I)I` |
| `javac/review/M1-T1a/Refuse.evidence.json` | `inst(Lreview/Refuse;)I` |
| `javac/review/M2-T1a/Calls2.evidence.json` | `useZ(I)I`, `zArgJdk(I)I` |
| `javac/review/M2-T1e/RefArgument.evidence.json` | `toObject(I)I`, `subToBase(I)I`, `exactType(I)I` |
| `javac/review/M2-T1e/RefJoin.evidence.json` | `joinTwo(I)I`, `joinJdk(I)I`, `joinSame(I)I` |
| `javac/review/M3-T1a/Calls.evidence.json` | `caller1([I)I`, `caller2(I)I`, `caller3(I)I`, `caller4(I)I`, `caller6([I)I` |
| `javac/review/M3-T1a/Refusals.evidence.json` | `ident([I[I)I`, `cast(Ljava/lang/Object;)I` |
| `javac/review/M3-T1c/Deferred.evidence.json` | `callsBoolOk(I)I`, `callsArr(I)I`, `callsV(I)I`, `callsRetShort(I)I` |
| `kotlinc/kotlin/spec/ArrLength.evidence.json` | `lenRows([[I)I` |
| `kotlinc/kotlin/spec/ArrNested.evidence.json` | `rows([[I)I`, `sumAll([[I)I`, `fillAll([[II)V` |
| `kotlinc/kotlin/spec/CallStatic.evidence.json` | `callPick(II)I` |
| `kotlinc/kotlin/spec/UnsupClassLiteral.evidence.json` | `classHash(I)I`, `classHashLong(J)J` |
| `kotlinc/kotlin/spec/UnsupLambda.evidence.json` | `addOne(I)I`, `capture(II)I`, `twoArgs(II)I` |
| `kotlinc/kotlin/spec/UnsupMethodRef.evidence.json` | `viaAbs(I)I`, `viaSum(II)I` |
| `kotlinc/kotlin/spec/UnsupStringConcat.evidence.json` | `concatInt(I)I`, `concatLong(JI)I` |
| `kotlinc/kotlin/spec/UnsupTryCatch.evidence.json` | `safeDiv(II)I`, `safeRem(II)I`, `safeLongDiv(JJ)J` |
| `kotlinc/kotlin/spec/UnsupTryFinally.evidence.json` | `returnInTry(II)I`, `doubleInTry(I)I`, `longInTry(JJ)J` |
| `kotlinc/kotlin/tricky/ArrEnhancedFor.evidence.json` | `sumRows([[I)I`, `countEmptyRows([[I)I`, `zeroFirst([[I)V` |
| `kotlinc/kotlin/tricky/ArrPrefixSum.evidence.json` | `prefixRows([[I)V` |
| `kotlinc/review/M3-T1a/Intrinsics.evidence.json` | `callPriv([I)I` |

## Known pins for round 1

As the person's two scoped prerequisites and the reviewer's latest handoff specify, the `review/M3-T1c` Refusals pin and README row are left for round 1. The saved candidate changes its six F7 judged methods. The waiting `review/M4-T1c` pins move only by F6's removal of non-object constructor records: ExnCtorLink/assembler, ExnMembers/javac, ExnMembers/ecj, FillIn/javac, FillIn/ecj, HiddenExn/javac, Itf/assembler and Members/assembler. No reviewer-owned file is edited by this continuation.

## Single foreground gate

**FAILED only over budget, 603.1/600 seconds, exit 2; every completed step ok, no OVER CAP or assertion failure.** Not rerun. Cut at remaining slices: M2-T1e, M1-T1d, M2-T2a and M2-T1d; M3-T3b received no time. Generated Lean builds and quick conformance pass. Quick differential: **8,203 methods / 1,784,377 rows, zero mismatches, failures, not-modeled results or errors; all 8,203 method results memoized.** Host load was 7.99 at the start and 2.95 at the end; a mid-run sample reached 12.78. The probe factor rose to 3.92 (see table), explaining long review wall times without any judged CPU-cap failure. The gate counts under the budget-only rule; the merge gate must still be green.

Unstarted non-review checks: full goldens, `make check-roles`, determinism and `evidence --all`. Full goldens and evidence passed separately before this gate; role-path scope was also inspected, with no out-of-role edit. The **39 unstarted review sets** are:

`M0-T3b`, `M0-T4`, `M0-T5`, `M0-T6`, `M1-S2`, `M1-T3`, `M1-T4b`, `M1-T6`, `M2-S1`, `M2-T1a`, `M2-T1c`, `M2-T2b`, `M2-T3a`, `M2-T6a`, `M3-R2`, `M3-S1`, `M3-T11`, `M3-T13a`, `M3-T16b`, `M3-T18`, `M3-T1a`, `M3-T1c`, `M3-T2`, `M3-T3a`, `M3-T4a`, `M3-T6`, `M4-T15a`, `M4-T15b`, `M4-T16b`, `M4-T16c`, `M4-T1a`, `M4-T1c`, `M4-T1d`, `M4-T1e`, `M4-T2a`, `M4-T2b`, `M4-T3a`, `M4-T4b`, `M4-T8e`.

M3-T6, M4-T2a and M3-T3c were also run separately above and pass. The gate itself never reached the known Refusals pin or the eight waiting M4-T1c pins reserved for round 1. No new reviewer-owned blocker was found.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.4    597.9      0.3
achates fixtures lint                        ok                  1.1    596.8      0.9
achates fixtures build                       ok                  2.8    595.7      2.4
achates fixtures list                        ok                  0.9    592.8      1.0
no forbidden keyword in AchatesExec          ok                  0.0    591.8      0.0
mutation runner self-test                    ok                  7.7    591.8     10.2
make check-promise                           ok                  0.1    584.0      0.1
lake build AchatesExec AchatesProof conformance ok                  0.2    598.5      0.0
review fixtures: M2-T1e                      OVER BUDGET       127.3    127.0     38.3
review fixtures: M1-T1d                      OVER BUDGET         3.6      3.4      0.0
review fixtures: M2-T2a                      OVER BUDGET        36.3     35.9     21.2
review fixtures: M2-T1d                      OVER BUDGET        28.4     28.2      2.6
gradle build                                 ok                  4.7    596.8      0.7
review fixtures: M1-S1                       ok                 94.3    519.5     48.2     1.01     47.7   901/88396ms
review fixtures: M1-T1a                      ok                113.8    117.9     50.4     1.84     27.3 1127/169599ms
review fixtures: M1-T2                       ok                 84.4    113.0     20.4     1.84     11.0  834/120830ms
review fixtures: M2-T3b                      ok                263.5    391.0    170.4     3.22     52.9 2635/446775ms
review fixtures: M3-D2spike                  ok                127.6    518.8     47.5     1.01     47.0 1232/138627ms
review fixtures: M3-T12                      ok                363.5    424.9     57.8     3.22     17.9 3634/603815ms
review fixtures: M3-T3b                      OVER BUDGET         0.0      0.0      0.0
review fixtures: M3-T3c                      ok                307.9    421.6     96.7     3.22     30.0 3080/518430ms
review fixtures: M4-T16d                     ok                277.4    396.1     90.0     3.22     27.9 2774/469997ms
review fixtures: M4-T4a                      ok                 97.2    519.2     36.1     1.01     35.7   929/90906ms
build of generated code                      ok                 85.4    519.6     40.3
conformance --profile quick                  ok                 24.4     60.8      8.1
diff --profile quick, fixtures + generated   ok                 36.6    433.7     18.6
coverage rule (achates coverage)             ok                  6.7    591.8      4.6
licenses of the public fixtures (achates licenses check) ok                  0.6    591.8      0.4
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     80.5  took   5.2  cpu   2.0  factor 1.02
  at    105.7  took   5.5  cpu   2.0  factor 1.01
  at    131.2  took   5.6  cpu   2.0  factor 1.02
  at    156.8  took   7.8  cpu   2.0  factor 1.02
  at    184.6  took  18.1  cpu   7.3  factor 3.69
  at    222.7  took  15.7  cpu   6.6  factor 3.35
  at    258.4  took  22.0  cpu   6.7  factor 3.38
  at    300.4  took  23.1  cpu   7.3  factor 3.69
  at    343.5  took  25.8  cpu   6.9  factor 3.49
  at    389.4  took  19.7  cpu   6.3  factor 3.22
  at    429.2  took  18.9  cpu   7.7  factor 3.92
  at    468.2  took  16.5  cpu   6.9  factor 3.49
  at    504.7  took  16.0  cpu   7.4  factor 3.77
  at    540.8  took  14.1  cpu   3.6  factor 1.84
  at    574.9  took  19.8  cpu   5.8  factor 2.97
total                                        FAILED, over budget    603.1    600.0
```

## Continuation

Step 4 is complete and formal round 1 is requested in `docs/reviews/M4-T2a.md`, range `main...M4-T2a` and merge range `20da4245..M4-T2a`. The F1–F7 source/spec/tests and all 55 inspected outputs are committed in this continuation. No activation or waiting-line change. The Done lines of M4-T1c and M4-T2a, waiting-line removal, new goldens/results and `AFFECTED=1 make deep` belong to step 5 after round-1 approval, as `plan/M4-tasks.md` specifies. The scale generator is not run by this task.

Run tables stay in this allowed notes path for triage to transfer to `docs/runs/M4.md`. Ignored logs: `build/m4-t2a-step4-final/`.

## Commit checks

Foreground `make t0`: **exit 0, 14.7/60 seconds** (14.766 elapsed). All steps pass. Affected smoke differential: **1,309 methods / 77,156 rows, zero mismatches, failures, not-modeled results or errors; 1,305 memoized**. The initial T0 attempt failed only over budget at 61.5/60 seconds, during its Gradle step; the completed Lake build was ok, with no assertion failure. Completed that exact interrupted Gradle/CLI step once in the foreground (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0, 131.753 seconds), then retried T0 at low one-minute host load 1.80. No time or input budget changed. The normal commit hook also runs T0.

Initial budget-only T0:

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
gradle test (excluding deep, gate)           OVER BUDGET        58.3     58.3      0.0
lake build AchatesExec                       ok                  0.1     58.8      0.0
total                                        FAILED, over budget     61.5     60.0
```

Passing T0:

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
gradle test (excluding deep, gate)           ok                  0.7     58.3      0.6
install the achates command                  ok                  0.2     57.1      0.3
achates fixtures lint                        ok                  0.6     56.9      0.8
achates fixtures build (--affected)          ok                  1.4     56.3      2.4
achates fixtures list                        ok                  0.7     54.8      1.0
golden IR and Lean of the fixtures (--affected) ok                  1.9     54.1      2.9
lake build AchatesExec                       ok (memoized)       0.0        -        -
achates diff --affected --profile smoke      ok                  6.7     52.1      8.0
total                                        ok                 14.7     60.0
```

