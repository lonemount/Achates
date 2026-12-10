# M3-T4b: the activation commit, attempt 1 (2026-10-04): a stop

Session: builder-trusted on `M3-T4b`, the instruction of decision "M3-T4b-done" (`plan/M3-tasks.md`, M3-T4b, "Amended at M3-T4b-done", steps 1 to 7). **Result: a stop at step 4/5.** Nothing of steps 2 to 6 is committed: the tree is restored (STATUS.md, `tests/fixtures/expected/`, the test below). Step 1 is committed (`f17600e`, the merge of `main` at `43aed74`). This note is the evidence for the "Findings" entries in `STATUS.md`; the logs are in `build/activation/` and `build/gate-logs/` (git-ignored).

## 1. What was done

1. **Merge of `main`** (`43aed74`: M3-genfast and M3-memcap): `git merge-tree` clean, `git merge --no-commit --no-ff main` clean (`STATUS.md` and `DiffUnits.java` auto-merged; read: the genfast pool and the `COMPILING` lock sit beside M3-T4b's `shapes`), `make t0` ok (50.3 s, cold), committed as `f17600e` (`make t0` again in the hook: 16.7 s).
2. **STATUS.md in the working tree:** the Done lines of M3-T1c and M3-T4b under "Done this milestone"; the 154 lines and the 7 comments under "Waiting fixtures" removed (heading and form comment kept). `bin/achates fixtures lint`: 669 valid, 0 waiting parts; `fixtures build`: 992 built, 0 waiting parts.
3. **Goldens:** `fixtures golden --update`: 992 documents, 992 manifests, 4,960 modules, 3,220 changed.
4. **Checks of step 4 (goldens):** `git status --porcelain -uall -- tests/fixtures/expected/` listed 3,220 files, all new (`??`), none modified, none deleted: 460 IR + 460 manifest + 2,300 Lean = 460 pairs x (1 + 1 + 5), the count `review/M3-T6` check 1 gave. By compiler: javac 164, ecj 163, kotlinc 123, assembler 10. Every pair has one IR, one manifest and five modules (checked by script).
5. **Evidence:** `evidence --all --update`: 5 min 16 s; **exit 1: 7,665 methods judged, 7,603 pass, 62 fail** (6,922 differential results read). 444 of the 460 results were written; the 16 pairs with a failing method got none (`--update` writes the results that pass). No result was deleted or changed. `evidence --all` then reads 976 equal, 16 missing: it does not exit 0, which step 4 requires. **That is the stop.**

I then went on, for the findings only (nothing of it is committed), to see what else the activation tree would show: the gate twice, and each step and set alone.

## 2. The 62 failing methods (16 pairs, 41 lines)

All are in files of the reviewers' sets `review/M3-T1a` and `review/M3-T1c`. Source: `bin/achates evidence --all --show 100`.

| fixture | method | compilers | what the check says |
|---|---|---|---|
| `review/M3-T1a/Guards.java` | `whileNull([I)I` | ecj, javac | header ACCEPT, manifest REJECTED: NULL_ELEMENTS, NULL_ELEMENTS |
| `review/M3-T1a/MergeLift.java` | `cloneSame(Z[[I[[I)I` | ecj, javac | header ACCEPT, manifest REJECTED: AMBIGUOUS_PATH |
| `review/M3-T1a/MergeLift.java` | `loopSame(I[[I[[I)I` | ecj, javac | header ACCEPT, manifest REJECTED: AMBIGUOUS_PATH |
| `review/M3-T1a/MergeLift.java` | `nullOne(Z[[I)I` | ecj, javac | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1a/MergeLift.java` | `rowAndArr(Z[[I[I)I` | ecj, javac | header ACCEPT, manifest REJECTED: AMBIGUOUS_PATH |
| `review/M3-T1a/MergeLift.java` | `rowSame(Z[[I[[[I)I` | ecj, javac | header ACCEPT, manifest REJECTED: AMBIGUOUS_PATH |
| `review/M3-T1a/MergeLift.java` | `same(Z[[I[[I)I` | ecj, javac | header ACCEPT, manifest REJECTED: AMBIGUOUS_PATH |
| `review/M3-T1a/MergeLift.java` | `sameObj(Z[[I[[I)I` | ecj, javac | header ACCEPT, manifest REJECTED: AMBIGUOUS_PATH |
| `review/M3-T1a/MergeLift.java` | `serialSame(Z[[I[[I)I` | ecj, javac | header ACCEPT, manifest REJECTED: AMBIGUOUS_PATH |
| `review/M3-T1a/MergeStack.asm` | `sameAtJoin(Z[[I[[I)I` | assembler | header ACCEPT, manifest REJECTED: AMBIGUOUS_PATH |
| `review/M3-T1a/MergeStack.asm` | `sameLoopStack(I[[I[[I)I` | assembler | header ACCEPT, manifest REJECTED: AMBIGUOUS_PATH |
| `review/M3-T1a/NullShapes.asm` | `loopMerge(I[I)I` | assembler | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1a/NullShapes.asm` | `retNull2()[[J` | assembler | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1a/NullShapes.asm` | `switchTyped(I[I[J)I` | assembler | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1a/Nulls.java` | `elemJoin(Z[I[II)I` | ecj, javac | header ACCEPT, manifest REJECTED: AMBIGUOUS_PATH |
| `review/M3-T1a/Nulls.java` | `joinOne(Z[I)I` | ecj, javac | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1a/Nulls.java` | `lenJoin(Z[I[I)I` | ecj, javac | header ACCEPT, manifest REJECTED: AMBIGUOUS_PATH |
| `review/M3-T1a/Nulls.java` | `loopNull(I)I` | ecj, javac | header ACCEPT, manifest REJECTED: NULL_ELEMENTS, NULL_ELEMENTS, NULL_ELEMENTS |
| `review/M3-T1a/Nulls.java` | `mixedSlot(I)I` | ecj, javac | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1a/Nulls.java` | `nullIndex([[II)I` | ecj, javac | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1a/Nulls.java` | `retNull(ZI)[I` | ecj, javac | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1a/Nulls.java` | `storeJoin(Z[I[III)V` | ecj, javac | header ACCEPT, manifest REJECTED: AMBIGUOUS_PATH |
| `review/M3-T1a/Nulls.java` | `switchNull(I[I[I)I` | ecj, javac | header ACCEPT, manifest REJECTED: AMBIGUOUS_PATH, NULL_ELEMENTS |
| `review/M3-T1a/Refusals.java` | `objFromNull(Z[I)I` | ecj, javac | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1c/Kt.kt` | `elvisChain([I[I)I` | kotlinc | header ACCEPT, manifest REJECTED: AMBIGUOUS_PATH |
| `review/M3-T1c/NullIf.java` | `loopExitNull([I)I` | ecj, javac | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1c/NullIf.java` | `whileNotNull([II)I` | ecj, javac | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1c/NullTable.asm` | `aastoreNull([[JI)V` | assembler | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1c/NullTable.asm` | `flushNullVar(Z[C)I` | assembler | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1c/NullTable.asm` | `nullUnderDupX2([[II)[I` | assembler | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1c/NullTable.asm` | `returnNull()[[S` | assembler | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1c/NullTable.asm` | `storeNullOneType(I)[J` | assembler | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1c/NullTable.asm` | `storeNullThenLoadNull(I)[B` | assembler | header ACCEPT, manifest REJECTED: NULL_ELEMENTS |
| `review/M3-T1c/Refusals.asm` | `aastoreCube([[[J[[J)V` | assembler | header ACCEPT, manifest REJECTED: ALIAS_STORE |
| `review/M3-T1c/Refusals.asm` | `aastoreRow([[I[I)V` | assembler | header ACCEPT, manifest REJECTED: ALIAS_STORE |
| `review/M3-T1c/Refusals.asm` | `checkNotNullBare([I)I` | assembler | differential fail: the JVM throws NoClassDefFoundError (kotlin/jvm/internal/Intrinsics is not on an assembler fixture's class path), the model answers ok, 128 of 128 rows |
| `review/M3-T1c/Refusals.asm` | `expressionValue([I)I` | assembler | differential fail: the JVM throws NoClassDefFoundError (kotlin/jvm/internal/Intrinsics is not on an assembler fixture's class path), the model answers ok, 128 of 128 rows |
| `review/M3-T1c/Refusals.asm` | `ldcBeforeCheckNotNull([I)I` | assembler | header lists UNKNOWN_EXTERNAL, the manifest has UNSUPPORTED_INSN:ldc only |
| `review/M3-T1c/Refusals.asm` | `textEntry([I)I` | assembler | differential fail: the JVM throws NoClassDefFoundError (kotlin/jvm/internal/Intrinsics is not on an assembler fixture's class path), the model answers ok, 128 of 128 rows |
| `review/M3-T1c/Stack.asm` | `lenInFlush(Z[I[I)I` | assembler | header ACCEPT, manifest REJECTED: AMBIGUOUS_PATH |
| `review/M3-T1c/Stack.asm` | `lenReadsStack(Z[I[I)I` | assembler | header ACCEPT, manifest REJECTED: AMBIGUOUS_PATH |

Counts: 58 are "header ACCEPT, manifest REJECTED", 1 is a reason-list difference, 3 are the differential. The codes follow the rules of `docs/ownership.md` (`null-elements`, `merge-paths`, `access-paths`, `params-borrowed`); the reviewer's `review/M3-T3c` check 2 writes all 992 manifests again from the IR goldens with the prototype checker and the text, **byte for byte, 0 failures** (7,748 entries), so the manifests are not the emitter's or the checker's alone. These headers were written before the checker existed; the fixtures waited, so no manifest or result ever stood beside them until this activation.

## 3. The gate (twice; not the gate of record, the tree is restored)

**Run 1** (the tree of section 1, host load 2.8): FAILED at 65.9 s at `gradle build` (23.3 s): `:frontend:own:test`, `GoldenDocumentsTest.everyGoldenDocumentIsCheckedAndEveryScalarMethodIsAccepted`, a `ClassCastException` (`Manifest$Rejected` to `Manifest$Accepted`). The tier stops at the first red, so no set ran.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  1.0        -        -
install the achates command                  ok                  0.2    598.5      0.3
achates fixtures lint                        ok                  1.8    597.5      2.0
achates fixtures build                       ok                  7.3    595.6      6.6
achates fixtures list                        ok                  2.7    588.2      1.8
no forbidden keyword in AchatesExec          ok                  0.0    585.5      0.0
mutation runner self-test                    ok                  4.8    585.4      3.6
make check-promise                           ok                  0.3    580.5      0.1
lake build AchatesExec AchatesProof conformance ok                  0.1    598.8      0.0
gradle build                                 FAILED (1)         23.3    597.5      2.3
coverage rule (achates coverage)             ok                  2.9    585.5      1.4
total                                        FAILED             65.9    600.0

```

**Run 2** (the same tree plus the uncommitted fix of the test, section 5a; host load 2.2): FAILED at 339.2 s at `review fixtures: M3-T3c` (check 3, section 4); the failure cancelled `M1-S1`, `M2-T1a`, `M2-T3b` and `build of generated code`, and the later steps never started. Not over budget.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  1.0        -        -
install the achates command                  ok                  0.9    598.5      1.0
achates fixtures lint                        ok                  0.6    596.8      0.7
achates fixtures build                       ok                  2.5    596.2      2.6
achates fixtures list                        ok                  1.0    593.6      0.9
no forbidden keyword in AchatesExec          ok                  0.0    592.5      0.0
mutation runner self-test                    ok                  2.7    592.4      3.0
make check-promise                           ok                  0.0    589.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.9      0.0
review fixtures: M3-T3c                      FAILED (1)        131.9    397.0     34.8
gradle build                                 ok                  8.4    596.9      0.8
review fixtures: M1-S1                       cancelled             -        -        -
review fixtures: M1-T6                       ok                152.7    470.9     51.4     1.01     50.5
review fixtures: M2-T1a                      cancelled             -        -        -
review fixtures: M2-T3b                      cancelled             -        -        -
review fixtures: M3-R2                       ok                165.3    545.9     58.0     1.01     57.0
review fixtures: M3-T12                      ok                149.3    546.7     26.7     1.01     26.2
review fixtures: M3-T13a                     ok                 75.4    546.5     30.2     1.34     22.4
build of generated code                      cancelled             -        -        -
coverage rule (achates coverage)             ok                  2.4    592.5      1.2
total                                        FAILED            339.2    600.0

```

**Each remaining step and set alone** (evidence, not the gate; sets three at a time, so timings are not the gate's):

| step or set | result |
|---|---|
| `fixtures golden` | ok, 992 packages, 4,960 modules equal (12 s) |
| `make check-roles` | ok (2 s) |
| `scripts/determinism.sh` | ok, 992 documents, 992 manifests, 672 package files identical (147 s) |
| `conformance --profile quick` | ok, 81 operations (6 s) |
| `diff --method all --profile quick` | 7,777 methods: 7,716 pass, 3 fail, 58 not modeled, 384 mismatches (all memoized; the 3 and the 58 are the 62 of section 2) |
| `scripts/build-generated.sh` (JOBS=3) | **FAILED, 2 packages** (section 5b), 27 s |
| `review/M3-T6` | FAILED, check 1 only: 16 (fixture, compiler) pairs without a result: the 16 pairs of section 2 (the set's 7 plants are reported) |
| `review/M3-T3c` | FAILED, check 3 only: 16 failures, the same pairs (check 2, the 992 manifests written again, ok) |
| `review/M2-T6a` | FAILED: `the goldens (528 at M2-T6a)`: 992 judged, 290 failures in 103 pairs (section 4, item 2); the set shows 40 lines, the whole list is `build/activation/set-M2-T6a-full.log` (a copy of its script with the cap off, run on the regenerated activation tree) |
| `review/M3-T4a` | FAILED: `goldens same 986, different 6, skipped 0, partial 394` against `same 532, different 0, partial 0`; 5 `EXC call of ... #lenOfNew(I)I which has no model` (`OwnCalleeAccepted` javac, ecj, kotlinc; `M3-T1c/Deferred` javac, ecj) and 1 `DIFF` (`javac/review/M3-T1a/Refusals`, `objFromNullUnused(Z[I)I`: the reader's block is not in `Funs.lean`) |
| `review/M1-T4b` | FAILED at 118 s in the batch (six `stress SLOW` lines, a timed set run beside two others); **ok alone**, 27 s, 0 failures |
| `M3-D2spike`, `M0-T3b`, `M0-T4`, `M0-T5`, `M0-T6`, `M1-S1`, `M1-S2`, `M1-T1a`, `M1-T1d`, `M1-T2`, `M1-T3`, `M2-S1`, `M2-T1a`, `M2-T1c`, `M2-T1d`, `M2-T1e`, `M2-T2a`, `M2-T2b`, `M2-T3a`, `M2-T3b`, `M3-S1`, `M3-T11`, `M3-T16b`, `M3-T1a`, `M3-T1c`, `M3-T2`, `M3-T3a`, `M3-T3b` | ok alone (`M3-D2spike` 21 s) |
| `M1-T6`, `M3-R2`, `M3-T12`, `M3-T13a` | ok in run 2 |
| `review/M3-T4b` | no `run.sh`: its eight fixtures are judged by the pipeline |

## 4. Findings and owners

1. **16 pairs, 62 methods: the reviewers' headers against the checker** (section 2). Owner: **a reviewer step on this branch** (reviewer's files, `tests/fixtures/review/M3-T1a/` and `M3-T1c/`). The reviewer derives each header again from `docs/ownership.md`, `docs/ir-spec.md` and `docs/fixture-format.md`, as M3-T4b's round 1 did for the four `Refuse`/`Nop` headers. Three kinds:
   - **58 methods, `ACCEPT` against `REJECTED` (`NULL_ELEMENTS`, `AMBIGUOUS_PATH`, `ALIAS_STORE`).** They are the lifter's null and merge programs. The checker's rules reject them (`docs/ownership.md`, the rules `null-elements`, `merge-paths`, `access-paths` and `params-borrowed`: `Null ⊔ Ref(p)` is not usable; two paths at a join; a store of a parameter's array or row into a row). `aastoreRow` and `aastoreCube` of `M3-T1c/Refusals.asm` store a parameter's array into a row of another parameter: the text's own example `storeParam` is `ALIAS_STORE`. A method that the checker rejects is `REJECT` with the code; its evidence is the code's (`none`, and `monitor` for `ALIAS_STORE`: `docs/ownership.md` section 7, the table of codes, and `docs/fixture-format.md` 6.1).
   - **`ldcBeforeCheckNotNull([I)I`:** the header lists `UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL`; the lifter and the manifest give `UNSUPPORTED_INSN:ldc` only. `Intrinsics.checkNotNull(Object)V` is the intrinsic of L29, so no `UNKNOWN_EXTERNAL` is written for the call; the reviewer's own comment in the file groups this method with the cases "an ldc of a String that no intrinsic follows", not with "an ordinary call: UNKNOWN_EXTERNAL beside the ldc". The header is the slip.
   - **`textEntry`, `checkNotNullBare`, `expressionValue` of `M3-T1c/Refusals.asm`:** `ACCEPT`, `diff+monitor`, but the JVM answers `NoClassDefFoundError` at the call: `kotlin/jvm/internal/Intrinsics` is on the class path of a `kotlinc` fixture only (`docs/fixture-format.md` section 3, "The pinned library": "A Java fixture sees nothing but the JDK"), and the file's own comment says so ("The Intrinsics class is not on the class path"). Either the evidence cannot be had and the PLAN §11.8 route applies (the test writer drops the method, with a note in `CATALOG.md`), or the reviewer gives the three methods another evidence the format allows. Not the product: the model's answer (`ok`, the IR's `check.nonnull`) is the text's.
2. **Two sets that judge every golden with readers that do not know M3:** `review/M2-T6a` (290 failures in 103 pairs) and `review/M3-T4a` (5 `EXC`, 1 `DIFF`, and the pinned count `same 532`). Both read the waiting lines, so they judged only the 532 goldens of the scalar fixtures. Owner: **a reviewer step**. `M2-T6a`: (a) 96 kotlinc documents (`kotlin/ownership` 36, `kotlin/pitfall` 19, `kotlin/spec` 18, `kotlin/tricky` 13, five reviewer files) fail twice each, "the golden IR differs from the second reading at the ids differ" and "the records are [the user's methods], the run set of 7.1 is [Intrinsics#checkNotNullParameter, createParameterIsNullExceptionMessage, sanitizeStackTrace, throwParameterIsNullNPE, ...]", and 91 of them a third time, "Spec2 reports V-DOC-2 methods is empty": M2's second reading follows the closure of an `Intrinsics` call and does not know L29 (the calls are `check.nonnull`, not callees); (b) `review/M3-T1c/Refusals.asm` `ldcAtTarget([II)I`, the same cause (`UNKNOWN_EXTERNAL:Intrinsics#checkNotNullParameter@10` not in the record); (c) five documents "docs/naming.md refuses this document: call of ...#lenOfNew(I)I which has no model" (`OwnCalleeAccepted` javac, ecj, kotlinc; `review/M3-T1c/Deferred` javac, ecj); (d) `javac/review/M3-T1a/Refusals` `objFromNullUnused(Z[I)I` (below). 96 x 2 + 91 + 1 + 5 + 1 = 290. The `EXC` is the reader's: a scalar caller of an accepted method that uses an array (`OwnCalleeAccepted#lenOfNew(I)I`) has a callee with no model *in the reader*. The `DIFF` on `objFromNullUnused(Z[I)I` (parameter `[I`, a local `Object o` that holds it, result `1`) I did not resolve: the golden has the method, and the reader's block is not found in it; whether the reader or the emitter is wrong is the reviewer's to say against `docs/naming.md`. The counts `532 at M2-T6a` and `532 at M3-T4a` pin the waiting state itself.
3. **`GoldenDocumentsTest` (`frontend/own`, a module test of mine) asserts that every scalar method of every golden is accepted.** The 22 lifted scalar methods in `java/ownership/OwnCalleeRejected`, `review/M3-T3a/{Closure,DeadCall}` and `review/M3-T3b/{Callees,OverloadScalar}` (javac, ecj; kotlinc for `OwnCalleeRejected`) are rejected through a callee, with `UNKNOWN_EXTERNAL` only, as `docs/ownership.md` section 8 ("Callees") says. The test predates those documents. Owner: **builder-trusted**. Fix (section 5a): the scalar branch asserts exactly the rule (every reason is `UNKNOWN_EXTERNAL` and names a method of the document that is itself `Rejected`), and counts the 22. The patch is `docs/notes/m3-t4b-activation/golden-documents-test.patch`, applied to the working tree during run 2 and then taken out; **not committed**.
4. **The emitter writes a binder `none` of array type, and Lean's linter refuses it** (`build of generated code`, 2 packages: `build/fixtures-lean/{javac,ecj}/review/M3-T4b/_pack-Checks`). The reviewer's `review/M3-T4b/Names.java`, `globals(int[] some, int[] none, int Option, int Nat, int Java)`, gives `def review.Names.globals (some : JArrayRef JInt) (none : JArrayRef JInt) ...`, and Lean 4.34's `linter.constructorNameAsVariable` says `Funs.lean:522:64: Local variable 'none' resembles constructor 'Option.none'` (`JArrayRef α` is `Option (JArray α)`; the linter warns for a binder named like a nullary constructor of its type; `some` has a field and is not flagged). `build-generated.sh` allows no warning. `docs/naming.md` ("Arrays, narrow types and the checker (M3)") says that `some` and `none` are written `_root_.Option.some` and `_root_.Option.none`, "so a local of the program called `some` or `none` hides nothing": true, and not the point. Owner: **builder-trusted** (emitter, `docs/naming.md`), then `AFFECTED=1 make deep` once, as the amendment says. Proposed fix, for the architect to confirm because it is a naming rule: add `none`, `true` and `false` (the nullary constructors of `Option` and `Bool`, the only types a variable has that have one; `BitVec` and `Subtype` have one constructor with fields) to the rename of "Variables" (`LeanNames.java:49`, `Set.of("Java", ...)`): `none_`. It changes no committed golden (no existing Lean golden has such a binder; `grep` of `tests/fixtures/expected/lean`: only the two `Names` files of this activation). The other way, `set_option linter.constructorNameAsVariable false` in every `Funs` header, changes all 992 goldens and is not proposed.
5. **`M1-T4b` timed set:** not a finding. Red in a batch of three sets at a time, ok alone.

## 5. What the next sessions do (the amendment's order)

1. A reviewer step on this branch for findings 1 and 2 (and the test writer for the three `NoClassDefFoundError` methods if the reviewer finds the evidence cannot be had).
2. A builder-trusted step for findings 3 and 4: the patch, the rename with its tests (`NamesTest`) and the text of `docs/naming.md`, `AFFECTED=1 make deep` once (the generator step stays the person's), and a review of the fix with round 2.
3. The activation again, from step 2 of the amendment (merge `main` again if it merges cleanly). Expected: 460 pairs, 3,220 new golden files, 460 evidence results, the gate red only where the amendment allows. If `review/M3-T4a`'s count and `review/M2-T6a`'s are all that remain, they are the allowed red.

## 6. Commands, to redo it

```
git merge-tree --write-tree HEAD main && git merge main    # then make t0
# STATUS.md: the two Done lines; the lines and comments under "Waiting fixtures" (keep the heading and its first comment)
bin/achates fixtures lint && bin/achates fixtures build --out build/fixtures
bin/achates fixtures golden --update          # 3,220 new files, none modified
bin/achates evidence --all --update           # must exit 0; --show 100 lists every failure
```
