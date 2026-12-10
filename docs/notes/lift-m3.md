# The lifter for M3 (M3-T1c)

Written by the trusted builder on 2026-10-04 (branch `M3-T1c`). What was read, what the analysis does with references, how the rules L22 to L29 are arranged in `frontend/lift`, what was found by running them, and what the tests are. The text is `docs/ir-spec.md` sections 6 (L1 to L29) and 7; `docs/notes/lift.md` is the lifter of M1 and M2, `docs/notes/ir-spec-m3.md` the reasons for the M3 text.

## 1. What changed where

| File | M3 |
|---|---|
| `TypeAnalysis` | `Kind` and `Sort`: the analysis tells `null`, a primitive array (by its `Ir.ArrayType`) and *another reference* apart; `Verifier.merge` is L12's merge (`mergeTypes`); the frame check (`crossCheck`) is L12's "the frame's type is the analysis' type, or one it is assignable to" |
| `TypeRows` | the five type rows of section 7, step 3 (new) |
| `Refusal` | the rows of step 1 for the new types, `anewarray`, `multianewarray`, `newarray` of `float`/`double`, and the text entry of L29 |
| `Translator` | L22 (references, `null` entries, `astore` of a `null`), L23 to L26 (array reads, writes, `arraylength`, allocation), L27 (`ifnull`, `ifnonnull`), L28 (`i2b`, `i2s`, `i2c`), L29 (the three Kotlin calls and the text entry), L7 for `B`, `S` and `C`, L8 for `areturn` and `return` |
| `Flow` | `areturn` and `return` end a block; `leaders` moved here (the type rows and the scan need it) |
| `Calls` | `isIntrinsic`: the three Kotlin functions are no callees of the run |
| `Lifter` | the order of the checks (below) |
| `frontend/structure` `Build` | the negation of a `nullcmp` (13.5) and a block that ends in a `return` with no value |
| `frontend/emit` `Deferred` | an interim, see section 6 |

## 2. The order of the checks in `Lifter.candidates`

L12 says that the type rows are asked before the JVM's verifier, so that a method a row refuses is refused on a class HotSpot rejects too (ECJ's `Object[] o = c ? m : n`). So, for a method that step 1 and step 2 let through: `TypeAnalysis.analyze` (what ASM throws, `AssertionError` of `SimpleVerifier.getElementValue` included, is a `LiftFailure`), `crossCheck` against the StackMapTable (a disagreement is a `LiftFailure`), `TypeRows.reasons` (a refusal), and only then `JvmVerifier.require` and the translation. Before M3 the verifier came first. `Lifter.lift` (the M1 entry point, frozen with its bytes) keeps the old order and the old reasons.

## 3. The analysis

- ASM's `SimpleVerifier` with `isSubTypeOf` always true (HotSpot has verified assignability; the lifter compares references by their types and loads no class) and `merge` overridden by L12's rule: `null` and a type give the type; two array types whose element types are both references give an array of the merge of the elements; anything else different gives `java/lang/Object`. The recursion strips one `[` from both types, so it ends.
- `Kind` is what the IR can hold: `INT`, `LONG`, `NULL`, `ARRAY(type)`, plus `FLOAT`, `DOUBLE`, `OTHER` (a class, an array of classes, what a merge made) and `UNSET` for the refusals and the checks. `kind(Type)` gives the kind of a descriptor, for a call's result.
- `ClassNode` is read with `EXPAND_FRAMES`: a `FrameNode` is compared by `Form` (`ARRAY`, `ANY_ARRAY_SUPERTYPE` for `Object`, `Cloneable`, `Serializable`; `ARRAY_OF_ANY_ARRAY_SUPERTYPE` with a number of dimensions; `OTHER`). Against another reference the frame may say any reference that is neither `null` nor a primitive array.

## 4. The translator

- **Entries.** `Entry.form` is `VALUE` (a tree and its type), `NULL` (L22: no tree, no type until the instruction that consumes it gives one), `TEXT` (L29) or, in a shape only, `OPAQUE` (a result that the IR has no type for: the load of the temporary that the call assigned, of type `I` or `J` by its size, as in M2). `words()` is 2 for a `long` or `double` entry and 1 for the rest, so `dup2` on an array and an index copies both entries (L2).
- **`null`.** `typedNull` gives `const null` of the type the consumer says (L22's table): `astore` the slot's one array type (`slotArrays`: every array type the slot has at any instruction), `areturn` the return type, `aastore` the element type, `ifnull` and the Kotlin calls `[I`. An array instruction that takes a `null` entry as its array writes `assign(t, const null)` (`asLocal`), after the stores of L13 for its other operands and before its checks. `aaload` and `aastore` of a `null` array are refused by a type row (the element type of a `null` is not known).
- **`astore` of a `null`** into a slot with no array type writes nothing (no `aload` reads that slot at an array type; the IR has no local for it). `firstStore` (the name of a local, 2.5) counts such an `astore` only when it writes a statement.
- **L13.** `bounded` stores an entry of depth 64 before a node is built over it: the index of a heap read, the count of `newarray`, each count of `multianewarray` (left to right), the operand of `i2b`, `i2s`, `i2c` and of the narrowing `ireturn`. A `store`, `check.index` and `check.newsize` hold their operands as they stand.
- **`alen`** is a pending entry that *reads* the local of its array (L3): `materializeReading` stores it before an assignment to that local.
- **The flush of L15** writes a `null` entry as `const null` of the one array type that the frames of the block's successors give for its position; it writes nothing when no successor gives one, and a block whose successors give two types is refused by a type row.
- **`multianewarray D 1`** is `newarray D`; `multianewarray D d` with `d` the number of dimensions of `D` is lifted; fewer counts (`new int[n][]`) is `NULL_ELEMENTS`.
- **Shapes.** A call whose callee has no model (a result that is a reference, a `float`, a `double`, `void`, an array of classes; any parameter of another kind) is still asked about, as in M2 (L19): `Translator.shape`. In M3 the call's arguments may be arrays, null entries or opaque results. An `aaload` of an opaque array (an array of a class, a call's result) is the three statements of `aaload` over the stand-in `[[I` and leaves an opaque entry; an `aastore` into one has only a `null` value, since TypeRows refuses any other. No statement of a shape is a document's; what is asked of it is `IRREDUCIBLE_CFG`, which depends on which blocks have a statement.

## 5. What running it showed

- **The spec's examples and the reviewer's documents are byte for byte what the lifter and the structurer write** on the first run that compiled: the 38 methods of the seven `m3-…` examples (`ExpectedDocumentsTest`) and the 35 documents of `tests/fixtures/review/M3-T1a` (`ReviewedM3DocumentsTest`: `javac` and `ecj` for 14 sources and 2 programs, 6 listings, the Kotlin file). They were written by a lifter of the same text, so they check this one against a second reading; they do not check the text.
- **The text is checked against the JVM** by `ArraysPipelineTest` (75 methods of array shapes through `javac` and `ecj`) and by running every lifted method of the reviewer's documents (`ArrayChecks`): result, exception class and the contents of every array argument after the run, on `null`, empty, short, nested and aliased arguments. The block form and the structured method also leave the same trace.
- **`OutOfMemoryError` is A9's.** A first run of the battery hung the test JVM in `Array.newInstance` for `new int[Integer.MAX_VALUE]`: the JVM answers `OutOfMemoryError`, which the model does not have (A9). The input domain of a method that allocates keeps its `int` and `long` values small (`ArrayChecks.scalars`, `allocates`).
- **A loop bounded by a parameter** (`for (i = 0; i < n; i++)` with `n = 2^31 - 1`) runs 2·10⁹ steps on the JVM in a second and never in the interpreter: the battery's loops are bounded by a constant too.
- **An `astore` of a class** (`Object o = f()`) and of a lambda (`invokedynamic`) lifts nothing: the scan refuses the method for its other instructions, and the type rows (which would refuse the later `aload`) are only asked when step 1 and 2 find nothing (section 7). The goldens of the `Unsup…` fixtures lose the reasons `astore` and `aload` for this reason, and nothing else.
- **`areturn` is translated in a method that returns a class.** The row for the type (`UNSUPPORTED_TYPE`) refuses the method, and the instruction needs no reason of its own: the reasons of `s(I)Ljava/lang/String;` are the type and the `ldc`.
- **The shape of `refAcrossBlocks`** (`review/M2-T1e/Shape.asm`): a call to `r()[I` whose result is held across a branch had `UNSUPPORTED_INSN:pop` twice in M2 (a reference at a join). An array is an entry the IR holds, so the stack-entry row no longer fires, and the shape (L19) is asked: `IRREDUCIBLE_CFG` at 4 beside `UNKNOWN_EXTERNAL`, as its sibling `refDropped` has since M2.

## 5a. The waiting M3 fixtures (merged from `main` at `33e700f`)

`FixtureTreeTest` (deep) reads the parts of milestone M3 now, as `--with-waiting` does: 538 fixtures, 2,157 parts, 5,591 `ACCEPT` methods that agree with the JVM (576,508 runs; arrays by `ArrayChecks.againstJvm`, with the part's `bound` and `len(p)`), 208 `REJECT` methods whose reasons are the lifter's and match their headers, and 123 `REJECT` methods of the checker's (`ALIAS_STORE`, a maybe-null local, a callee the checker rejected: the lifter lifts them, M3-T3b says no). `NULL_ELEMENTS` is the lifter's for `anewarray` and an incomplete `multianewarray` and the checker's for a null stored in an array; `UNKNOWN_EXTERNAL` of a callee that the lifter lifts is the checker's. Five `ACCEPT` methods that the compilers write and the text refuses (the second group is decided: decision "M3-S2" item 9 keeps `checkcast` refused in M3, so those headers are the test writer's):

- `pitfall/PitNullCompare#nullFirst`: `null == a` is `aconst_null; aload; if_acmpne` under `javac` (ECJ writes `ifnonnull`). L16 refuses `if_acmp<cond>` for M4's `IDENTITY`. A comparison with a `null` *entry* is a `nullcmp` of the other operand, and both are unambiguous; a rule of the text would say so (section 6, L16 and L27; section 7: the row becomes a type row for two entries of which none is `null`).
- `tricky/ArrEnhancedFor.kt` (`sumRows`, `countEmptyRows`, `zeroFirst`) and `ArrPrefixSum.kt` (`prefixRows`): `for (row in m)` over an `Array<IntArray>` is `aload m; checkcast [Ljava/lang/Object;; arraylength`. Section 7 refuses `checkcast`. A cast to a type that the entry is already assignable to cannot throw (JVMS 6.5), so it is no node; the analysis types the entry `[Ljava/lang/Object;` afterwards (kind `OTHER`), which a rule of the text would have to say how to take (the entry stays the load of its local).

They are filed in `FixtureTreeTest.OPEN_FINDINGS` and `STATUS.md` (the first for the architect: a rule, or a `REJECT` header; the four Kotlin methods for the test writer), and **the Done line of M3-T1c waits for it** (`plan/M3-tasks.md`, "The builder of a task that fixtures wait for").

`fixtures golden --with-waiting` over `tests/fixtures/java` and `kotlin` lifts and emits every waiting fixture with no failure (the Lean of an M3 method is `Deferred`); its first run found the transitive case of section 6. `fixtures build --with-waiting` reports 12 lint errors in `tests/fixtures/review/M3-T1a/Nulls.java` (a file-level `// bound: n in -3..40` is inherited by every part, and six methods have no parameter `n`), which the reviewer's set must fix before the Done line activates it.

## 6. The emitter until M3-T4b

`fixtures golden`, `fixtures ir` and `fixtures lean` emit Lean for every lifted method of a document, closure included, and the emitter has no Lean type for an array. Twelve methods of fixtures of earlier milestones lift under M3 (a callee that returns an array, a method that returns nothing, a `char` result, `i2b`): `review/M1-T1a/Refuse`, `review/M2-T1e/{AbsentRef,Closure,IrreducibleCaller,Shape}`, `review/M2-T2b/{NopCallee,NopDead}`. A part of an earlier milestone never waits (lint `waiting-active`), so the goldens of those fixtures had to be written, and the loud `default` of the emitter (`IllegalStateException`, M3-T1b) stopped the whole command.

`frontend/emit` therefore has `Deferred`: a lifted method that uses a type or a construct of M3 is listed in `Funs.lean` under `-- Lifted, and not yet modeled: …` and written nowhere else (`Emitted.NotEmitted.deferred`, `isDeferred()`: no reasons). A method that calls a deferred method is deferred too, up the calls (`Deferred.of`): a method with an `int` signature and an array in its body has callers (`ownership/OwnCalleeAccepted#callsLenOfNew`, found by the waiting fixtures, where the first form of the rule wrote a call to a function that is not written); a method with an array, a narrow type or `V` in its *descriptor* has none (V-CALL-1). The Lean goldens of those fixtures hold the comment and nothing else new. **M3-T4b removes `Deferred`** with the loud `default`s it stands in front of; `DeferredTest` pins the interim. `achates lean` (the CLI, M3-T3c's) still says "not emitted (refused by the lifter)" for a deferred method.

## 7. The goldens

25 IR documents and 25 `Funs.lean` change, and nothing else of `tests/fixtures/expected`. Every change was read:

- **Reasons that went away** because the instruction is translated: `astore`, `aload`, `aconst_null`, `ifnull`, `ifnonnull`, `areturn`, `return`, `UNSUPPORTED_TYPE:V`, `UNSUPPORTED_TYPE:[I` (an array parameter), `UNSUPPORTED_INSN:i2b`, `i2c` (22 files, the `Unsup…` fixtures, `Refusals`, `RefArgument`, `RefJoin`, `UnsupJsrRet`).
- **Methods that were refused and are lifted**: `review.Refuse#arrays([I[I)I`, `#v()V`; `AbsentRef` `Helper#grid`, `#ints`, `#longs` (a `null` returned as an array); `Closure`, `IrreducibleCaller`, `NopCallee`: a method that returns nothing; `Shape#c(I)C` (`toChar(i2c(p0))`), `Shape#nothing()V`, `Shape#r()[I`; `NopDead#nopBesideRefused(I)I` (`return i2b(p0)`).
- **A reason that appeared**: `IRREDUCIBLE_CFG@4` of `Shape#refAcrossBlocks` (section 5).

## 8. Findings for the test writer and the reviewer

The headers that the lifter now contradicts, found by comparing every active part with its golden (`build/scan/headers.py`, not kept: the same comparison as `FixtureTreeTest`, over the review sets too): 43 judged methods.

- **`tests/fixtures/java/spec` and `kotlin/spec` (the test writer's, 34 methods in 9 files):** `UnsupJsrRet.asm`, `UnsupLambda.java`/`.kt`, `UnsupMethodRef.java`/`.kt`, `UnsupTryCatch.java`/`.kt`, `UnsupTryFinally.java`/`.kt`. Each header lists `UNSUPPORTED_INSN:aload` and `:astore` among the reasons; section 6's table translates both, and section 7's step 1 has no row for them, so the rows of step 3 (which would refuse an `aload` of a class) are not asked of a method that step 1 refused. `FixtureTreeTest` (deep) carries the 34 in `OPEN_FINDINGS` until the test-writer step.
- **The reviewers' sets (9 methods, not the test writer's):** `review/M1-T1a/Refuse.java` (`arrays`, `mixedRefuse`, `str`, `tryDiv`, `v`), `review/M2-T1a/Refusals.asm` (`deadNotReported`: `aconst_null` is translated, so the unreachable code stays behind `athrow` alone), `review/M2-T1e/Shape.asm` (`refAcrossBlocks`), `review/M2-T2b/NopCallee.asm` (`voidCallee`), `review/M2-T2b/NopDead.asm` (`nopBesideRefused`). Their expected documents are the reviewers'; `ExpectedDocumentsTest` of the lifter and of the structurer expect the text's answer for `deadNotReported` (`changedByM3`) and the sets' own `run.sh` read their kits and not this lifter.

## 9. The tests

`frontend/lift`: `BlockCheck` is the part of the validator that applies to a graph of blocks (types, V-ELEM-1, V-HEAP-1, V-STORE-1, the three guards of V-NN-1, V-IDX-1 and V-NEW-1, V-BOOL-1, V-RET-1); `IrInterp` and `BlockInterp` keep the heap in Java's own arrays. The M2 tests that pinned a refusal that M3 lifts (`AssembledFlowTest`, `ClosureTest`, `DocumentTest`, `NopTest`, `ReferenceKindTest`, `ShapeTest`, `BlockRefusalTest`) say what the text says now. `frontend/structure`: `ExpectedDocumentsTest` (the `m3-…` examples), `ReviewedM3DocumentsTest` (the 35 documents, and the meaning of their lifted methods), `ArraysPipelineTest`, `ArrayChecks`; `Eval`, `Interp` and `LiteralStructurer` know the M3 nodes, the null test and the return with no value. `frontend/emit`: `DeferredTest`.

## 10. After the test-writer step (builder-trusted, step 4, 2026-10-04)

The 39 entries of `FixtureTreeTest.OPEN_FINDINGS` are gone, and the list is empty (the three groups of sections 5a and 8, resolved by `cc87cd9`): the 34 `Unsup…` headers no longer list `aload` and `astore`; the four Kotlin methods (`ArrEnhancedFor.kt`, `ArrPrefixSum.kt`) are `REJECT` parts with `UNSUPPORTED_INSN:checkcast`, as decision "M3-S2" item 9 says; `nullFirst` is `java/pitfall/PitNullFirst.java` (javac only, `REJECT`, `UNSUPPORTED_INSN:if_acmpne`), as decision "M3-T1c-nullcmp" says (the rule for `if_acmp<cond>` with a `null` entry is M4's). No lifter, text or golden changed in this step; the lifter was not changed to meet a header.

`FixtureTreeTest` on the tree after the test-writer step: 539 fixtures, 2,180 parts, **5,590 `ACCEPT` methods** (576,503 runs, 126 past the interpreter's budget, none run on the JVM), **213 `REJECT` methods of the lifter's reasons** (208 + the four Kotlin methods + `nullFirst`), 123 of the checker's, **0 failures, 0 open findings**. The goldens agree with the new headers without a change: `fixtures golden` 455 documents and 2,275 modules equal, none failing (`--with-waiting`: 818 and 4,090, 363 missing that wait for M3-T15a, `PitNullFirst` among them). The nine reviewer sets of the third entry of "Findings" are the reviewer step's; they were not touched.
