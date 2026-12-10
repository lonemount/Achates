# M4-T2a step 4 — reviewer findings

Latest continuation after reader prerequisite `867cd9f0`: both preserved candidates are applied, acceptance and M3-T6 pass, and step 4 is complete with formal round 1 requested. The single gate fails only over budget, every completed step ok. Exact outputs, source inspection and table: [m4-t2a-step4-final.md](m4-t2a-step4-final.md). The earlier stops below and in [m4-t2a-step4-retry.md](m4-t2a-step4-retry.md) are historical.

## Earlier stop at named evidence

Builder-trusted, 2026-10-07. Continued from reviewer step 3 at `989d538d`.
**Stopped at the named-evidence prerequisite; no step-4 product/spec/test/result change is committed.** The candidate repairs are preserved, unapplied, in `docs/notes/m4-t2a-step4-candidate.patch`, against `989d538d`. `git apply --check` passes after restoration. This is before the gate and formal round-1 request; activation and round 2 remain later steps.

## Sources inspected

- [JVMS 21 5.4.5 and 5.4.6](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.5): transitive overriding of a package-private method needs intermediate declarations in classes below the resolved declaration. A method above it cannot supply that intermediate. Interface selection also considers inherited public class methods even when their declaring superclass does not implement the interface. The D7 unit program returns 1 on the JVM, selecting A.m, rather than C.m's 3.
- [JVMS 21 4.2.1 and 4.2.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.2.1): internal-name components exclude period, semicolon, left bracket and forward slash. A backslash and a hyphen are legal. Therefore `META-INF/x/Sub` is a class name, and a jar entry's literal backslash must survive lookup. IR writability is a separate question from reading the class file.
- [Java 21 Path](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/Path.html#resolve(java.lang.String)): string resolution uses the filesystem's parser and separator. Directory enumeration converts that separator, rather than every backslash; zip entry names use slash separators and preserve literal backslashes.
- Local authoritative contracts: `docs/ir-spec.md` 2.6, L29, L34, 7.1; `docs/scan.md` section 2; `docs/ownership.md` sections 3, 5.1 and 7. Only versioned archive entries are excluded from the root-only jar view; an ordinary META-INF package is retained.

## Repairs

In the candidate, F7's text comes first: L29 explicitly restricts its three functions to the pinned Kotlin standard library, identified by origin under 2.6. A user's class with the same name is an ordinary call. This clarifies the existing pinned-library assumption; it adds no assumption vocabulary or same-behavior rule, and relaxes no acceptance rule. Recognition in the scan, text-entry test, translator and closure uses the same origin check. The positive historical M3 module tests now supply the actual pinned library; their exact document comparisons are unchanged.

F1: open types still reject a method, but the checker also retains class-flow reasons from the ordinary reachable analysis using final summaries. It discards that analysis's other reasons, facts and effects: no open method becomes accepted or contributes a summary. Reasons remain a sorted set. The regression checks the argument's receiving descriptor and source line beside the open-class reason, and excludes a flow after an always-throwing null check.

F2: dispatch's overriding chain excludes a declaration above the resolved class, while retaining inherited implementations of interface methods. F3: every concrete CHA receiver must itself be writable before its selection is read, including the sole interface implementor. F4/F5: directory and archive enumeration retains META-INF package classes, excludes only archive META-INF/versions entries, and preserves literal backslashes in binary names and zip lookups. Unwritable classes still poison their analysed ancestors. F6: closure adds a constructor only for an object class. An explicit throwable-constructor entry still receives its refused record, and the caller retains its UNKNOWN_EXTERNAL when the constructor has no model.

The reviewer fixtures and pins are unchanged. F6 is expected to remove throwable-constructor records from the M4-T1c pins listed by the reviewer; a reviewer must derive those records again. No promise, fixture header, comparison, time budget, or input count is changed.

## Validation and stop

Every command ran in the foreground. Final combined module acceptance was `./gradlew :frontend:lift:test :frontend:structure:test :frontend:own:test :frontend:cli:installDist --console=plain`: exit 0, Gradle 51 s; 453 lift tests / 39 suites, 305 structure tests / 17 suites, 395 own tests / 29 suites, zero failures. This includes the task's acceptance command and the changed checker. Earlier attempts exposed the two positive Intrinsics tests' missing pinned library and a regression helper's inability to take class arguments; the exact comparisons were retained and the final JVM regression uses a no-argument runner.

| Candidate check | Exit | Wall seconds | Result |
| --- | ---: | ---: | --- |
| Module acceptance and CLI install | 0 | 51 | 1,153 tests pass |
| Unedited review/M4-T2a | 0 | 9.114 | 53 ok, 0 FAIL, 0 FAIL FINDING |
| Unedited review/M4-T1c | 1 | 5.202 | 116 ok, 8 FAIL, 0 OPEN; F6's removed constructor records |
| fixtures golden, read-only | 1 | 15.280 | 991/992 IR, 990/992 manifests, 4,956/4,960 Lean modules equal |
| evidence --update, 38 named files | 1 | 5.771 | 418 methods: 398 pass, 14 pending, 6 fail; 240 differential results read |
| make gate | — | — | Not reached: the named-evidence stop precedes it |

The golden differences are precisely the F1 reason of `javac/review/M2-T1e/RefArgument` (manifest and Funs) and the F7 shadow class of `assembler/review/M3-T1c/Refusals` (IR, manifest, Funs, Bridge and Main). No golden was updated.

The named-evidence command selected the 21 test-writer files of `09e5032e..4018ac05`, the 16 reviewer files of `4018ac05..23124022`, and `review/M2-T1e/AbsentRef.asm` (38 files; the complete list follows). It attempted 47 changed existing evidence results, no added result, and did not write Refusals.asm's failing result. Every changed result was parsed and compared by method with its committed result; the changes follow the step-2/3 headers, including the receiving Base descriptor beside Sub in RefArgument. All attempted result edits are restored under the stop rule, so the committed evidence remains stale until the retry.

**Blocker, owner reviewer:** `tests/fixtures/review/M3-T1c/Refusals.asm` contains its own analysed `kotlin/jvm/internal/Intrinsics` (comment lines 101–105, the class at the end). Its header and explanations still take those methods as pinned-library intrinsics by name. Under 2.6 and candidate L29, they are ordinary calls; their Object parameter prevents a model. Six header disagreements:

- `ldcBeforeCheckNotNull`, `ldcBeforeNop`, `ldcAtTarget`: UNKNOWN_EXTERNAL must accompany the existing ldc refusal.
- `textEntry`, `expressionValue`: the analysed-class call has UNKNOWN_EXTERNAL and the String ldc is UNSUPPORTED_INSN:ldc.
- `checkNotNullBare`: UNKNOWN_EXTERNAL.

The last three headers currently say ACCEPT with diff+monitor. Their differential runs consequently report missing modeled write-parameter metadata; this follows the rejected method and is not a JVM/model mismatch. A reviewer must derive the headers and the set's independent readings and pins from 2.6/L29/7.1; do not weaken origin recognition or label these user bytes as platform bytes. The reviewer may choose actual pinned-library positive fixtures separately, within its role.

**F6 pins, owner reviewer:** the eight unedited M4-T1c failures are `ExnCtorLink/assembler`, `ExnMembers/javac`, `ExnMembers/ecj`, `FillIn/javac`, `FillIn/ecj`, `HiddenExn/javac`, `Itf/assembler`, `Members/assembler`. The only discrepancies are non-object constructor records removed by 7.1. This waiting M4 set is an allowed step-4 red; its round-1 reviewer derives the pins again. No reviewer-owned file was changed.

Following `plan/M4-tasks.md`, M4-T2a, "A stop", all candidate product, spec, module tests and the 47 attempted evidence changes are restored. No Done line, waiting line, activation or deep change is made. The single gate is not run after the earlier evidence stop; no formal round-1 readiness claim is made. Resume with the reviewer prerequisite, apply the saved candidate, regenerate/inspect only the allowed goldens, rerun named evidence and read every result, then the acceptance command, one foreground gate and round-1 request. Step 5 alone writes Done lines after round-1 approval.

Run tables belong here because `docs/runs/` is outside the builder-trusted allowlist; triage can transfer them to `docs/runs/M4.md`.

### Named fixtures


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

### Attempted evidence results (restored)

- `assembler/review/M2-T1a/Refusals.evidence.json`: `review.Refusals#deadNotReported(I)I`.
- `assembler/review/M2-T1e/AbsentRef.evidence.json`: `review.AbsentRef#arrayThrough(I)I`, `review.AbsentRef#arrayJoin(I)I`, `review.AbsentRef#arrayToCloneable(I)I`, `review.AbsentRef#arrayOfArrays(I)I`.
- `assembler/review/M2-T1e/Closure.evidence.json`: `review.Clo#callsVoid(I)I`.
- `assembler/review/M2-T1e/IrreducibleCaller.evidence.json`: `review.IrreducibleCaller#voidCallee(I)I`, `review.IrreducibleCaller#deadAndVoid(I)I`.
- `assembler/review/M2-T1e/Shape.evidence.json`: `review.Shape#voidKeepsBlock(I)I`, `review.Shape#refDropped(I)I`, `review.Shape#narrowResult(I)I`, `review.Shape#dup2x2OverRefs(I)I`, `review.Shape#callBeforeCycle(I)I`, `review.Shape#twoVoidCalls(I)I`, `review.Shape#boolParamCaller(ZI)I`, `review.Shape#refAcrossBlocks(I)I`, `review.Shape#reducibleVoid(I)I`.
- `assembler/review/M2-T2b/NopCallee.evidence.json`: `review.NopCallee#nopHeadedShape(I)I`.
- `assembler/review/M3-T1c/Shapes.evidence.json`: `review.Shapes#arrayResultCycle(I)I`, `review.Shapes#nullArgCycle(I)I`, `review.Shapes#arrayArgReducible([II)I`, `review.Shapes#arrayStoredCycle(I)I`.
- `ecj/java/spec/CallStatic.evidence.json`: `spec.CallStatic#callPick(II)I`.
- `ecj/java/spec/UnsupClassLiteral.evidence.json`: `spec.UnsupClassLiteral#classHash(I)I`, `spec.UnsupClassLiteral#classHashLong(J)J`.
- `ecj/java/spec/UnsupLambda.evidence.json`: `spec.UnsupLambda#addOne(I)I`, `spec.UnsupLambda#capture(II)I`, `spec.UnsupLambda#twoArgs(II)I`.
- `ecj/java/spec/UnsupMethodRef.evidence.json`: `spec.UnsupMethodRef#viaAbs(I)I`, `spec.UnsupMethodRef#viaSum(II)I`.
- `ecj/java/spec/UnsupStringConcat.evidence.json`: `spec.UnsupStringConcat#concatInt(I)I`, `spec.UnsupStringConcat#concatLong(JI)I`.
- `ecj/java/spec/UnsupTryCatch.evidence.json`: `spec.UnsupTryCatch#safeDiv(II)I`, `spec.UnsupTryCatch#safeRem(II)I`, `spec.UnsupTryCatch#safeLongDiv(JJ)J`.
- `ecj/java/spec/UnsupTryFinally.evidence.json`: `spec.UnsupTryFinally#returnInTry(II)I`, `spec.UnsupTryFinally#doubleInTry(I)I`, `spec.UnsupTryFinally#longInTry(JJ)J`.
- `ecj/java/spec/UnsupTryResources.evidence.json`: `spec.UnsupTryResources#useResource(I)I`, `spec.UnsupTryResources#useResourceLocal(I)I`.
- `ecj/review/M3-T1a/Calls.evidence.json`: `review.Calls#caller1([I)I`, `review.Calls#caller2(I)I`, `review.Calls#caller3(I)I`, `review.Calls#caller4(I)I`, `review.Calls#caller6([I)I`.
- `ecj/review/M3-T1a/Refusals.evidence.json`: `review.Refusals#ident([I[I)I`, `review.Refusals#cast(Ljava/lang/Object;)I`.
- `ecj/review/M3-T1c/Deferred.evidence.json`: `review.Deferred#callsBoolOk(I)I`, `review.Deferred#callsArr(I)I`, `review.Deferred#callsV(I)I`, `review.Deferred#callsRetShort(I)I`.
- `javac/java/pitfall/PitNullFirst.evidence.json`: `pitfall.PitNullFirst#nullFirst([I)I`.
- `javac/java/spec/CallStatic.evidence.json`: `spec.CallStatic#callPick(II)I`.
- `javac/java/spec/UnsupClassLiteral.evidence.json`: `spec.UnsupClassLiteral#classHash(I)I`, `spec.UnsupClassLiteral#classHashLong(J)J`.
- `javac/java/spec/UnsupLambda.evidence.json`: `spec.UnsupLambda#addOne(I)I`, `spec.UnsupLambda#capture(II)I`, `spec.UnsupLambda#twoArgs(II)I`.
- `javac/java/spec/UnsupMethodRef.evidence.json`: `spec.UnsupMethodRef#viaAbs(I)I`, `spec.UnsupMethodRef#viaSum(II)I`.
- `javac/java/spec/UnsupStringConcat.evidence.json`: `spec.UnsupStringConcat#concatInt(I)I`, `spec.UnsupStringConcat#concatLong(JI)I`.
- `javac/java/spec/UnsupTryCatch.evidence.json`: `spec.UnsupTryCatch#safeDiv(II)I`, `spec.UnsupTryCatch#safeRem(II)I`, `spec.UnsupTryCatch#safeLongDiv(JJ)J`.
- `javac/java/spec/UnsupTryFinally.evidence.json`: `spec.UnsupTryFinally#returnInTry(II)I`, `spec.UnsupTryFinally#doubleInTry(I)I`, `spec.UnsupTryFinally#longInTry(JJ)J`.
- `javac/java/spec/UnsupTryResources.evidence.json`: `spec.UnsupTryResources#useResource(I)I`, `spec.UnsupTryResources#useResourceLocal(I)I`.
- `javac/review/M1-S1/Mixed.evidence.json`: `review.Mixed#inst(I)I`.
- `javac/review/M1-T1a/Refuse.evidence.json`: `review.Refuse#inst(Lreview/Refuse;)I`.
- `javac/review/M2-T1a/Calls2.evidence.json`: `review.Calls2#useZ(I)I`, `review.Calls2#zArgJdk(I)I`.
- `javac/review/M2-T1e/RefArgument.evidence.json`: `review.RefArgument#toObject(I)I`, `review.RefArgument#subToBase(I)I`, `review.RefArgument#exactType(I)I`.
- `javac/review/M2-T1e/RefJoin.evidence.json`: `review.RefJoin#joinTwo(I)I`, `review.RefJoin#joinJdk(I)I`, `review.RefJoin#joinSame(I)I`.
- `javac/review/M3-T1a/Calls.evidence.json`: `review.Calls#caller1([I)I`, `review.Calls#caller2(I)I`, `review.Calls#caller3(I)I`, `review.Calls#caller4(I)I`, `review.Calls#caller6([I)I`.
- `javac/review/M3-T1a/Refusals.evidence.json`: `review.Refusals#ident([I[I)I`, `review.Refusals#cast(Ljava/lang/Object;)I`.
- `javac/review/M3-T1c/Deferred.evidence.json`: `review.Deferred#callsBoolOk(I)I`, `review.Deferred#callsArr(I)I`, `review.Deferred#callsV(I)I`, `review.Deferred#callsRetShort(I)I`.
- `kotlinc/kotlin/spec/ArrLength.evidence.json`: `spec.ArrLengthKt#lenRows([[I)I`.
- `kotlinc/kotlin/spec/ArrNested.evidence.json`: `spec.ArrNestedKt#rows([[I)I`, `spec.ArrNestedKt#sumAll([[I)I`, `spec.ArrNestedKt#fillAll([[II)V`.
- `kotlinc/kotlin/spec/CallStatic.evidence.json`: `spec.CallStaticKt#callPick(II)I`.
- `kotlinc/kotlin/spec/UnsupClassLiteral.evidence.json`: `spec.UnsupClassLiteralKt#classHash(I)I`, `spec.UnsupClassLiteralKt#classHashLong(J)J`.
- `kotlinc/kotlin/spec/UnsupLambda.evidence.json`: `spec.UnsupLambdaKt#addOne(I)I`, `spec.UnsupLambdaKt#capture(II)I`, `spec.UnsupLambdaKt#twoArgs(II)I`.
- `kotlinc/kotlin/spec/UnsupMethodRef.evidence.json`: `spec.UnsupMethodRefKt#viaAbs(I)I`, `spec.UnsupMethodRefKt#viaSum(II)I`.
- `kotlinc/kotlin/spec/UnsupStringConcat.evidence.json`: `spec.UnsupStringConcatKt#concatInt(I)I`, `spec.UnsupStringConcatKt#concatLong(JI)I`.
- `kotlinc/kotlin/spec/UnsupTryCatch.evidence.json`: `spec.UnsupTryCatchKt#safeDiv(II)I`, `spec.UnsupTryCatchKt#safeRem(II)I`, `spec.UnsupTryCatchKt#safeLongDiv(JJ)J`.
- `kotlinc/kotlin/spec/UnsupTryFinally.evidence.json`: `spec.UnsupTryFinallyKt#returnInTry(II)I`, `spec.UnsupTryFinallyKt#doubleInTry(I)I`, `spec.UnsupTryFinallyKt#longInTry(JJ)J`.
- `kotlinc/kotlin/tricky/ArrEnhancedFor.evidence.json`: `tricky.ArrEnhancedForKt#sumRows([[I)I`, `tricky.ArrEnhancedForKt#countEmptyRows([[I)I`, `tricky.ArrEnhancedForKt#zeroFirst([[I)V`.
- `kotlinc/kotlin/tricky/ArrPrefixSum.evidence.json`: `tricky.ArrPrefixSumKt#prefixRows([[I)V`.
- `kotlinc/review/M3-T1a/Intrinsics.evidence.json`: `review.IntrinsicsKt#callPriv([I)I`.

## Restored-tree commit check

Foreground `make t0` passes in 6.7/60 s, exit 0. Only STATUS, review/notes and the unapplied patch change; no fixture/method is affected. The normal commit hook is also required.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  1.4     57.9      0.9
achates fixtures lint                        ok                  0.6     56.5      0.8
achates fixtures build (--affected)          ok                  0.6     55.9      0.9
achates fixtures list                        ok                  0.8     55.2      1.0
golden IR and Lean of the fixtures (--affected) ok                  0.6     54.4      0.9
lake build AchatesExec                       ok                  0.1     58.8      0.0
achates diff --affected --profile smoke      ok                  0.3     53.7      0.5
total                                        ok                  6.7     60.0
```
