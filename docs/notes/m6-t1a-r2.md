# M6-T1a, the second redesign after step 0's round 2: the probes it rests on

Written by the architect on 2026-10-13, branch `M6-T1a`, for decision "M6-T1a-r2" and `plan/M6-tasks.md`, "Task 1: the design" (cited there as "r2 note, section n"). The reviewer's round 2 is `docs/reviews/M6-T1a.md`, "Step 0, round 2", and the set `tests/fixtures/review/M6-T1a/` (81 checks); this note adds what the redesign needed and the round did not measure. The files are in `docs/notes/m6-t1a-r2/`.

## 1. The write rule against the record (KN4 (a′))

The rule: every `store` whose base is usable is `write(q)` of its slot, whatever its value and whatever it reports, and a call writes each shape of its callee's `W` at its arguments. Today's section 5 has no write in four rows: the store of a path that is not a bare fresh root (`ALIAS_STORE`), of `null` into a row (`NULL_ELEMENTS`), of `null`, `Null` or a maybe-null into a field (`NULLABLE_FIELD`). In an accepted method none of them occurs (each reports), and an accepted method's callees are accepted, so the rule changes no accepted method. What it can change is the reasons of rejected methods (a later use of a path through the slot becomes `AMBIGUOUS_PATH`) and of their callers (a `W` that grows).

`wcensus.py <repo root>` over this branch's goldens (`tests/fixtures/expected/manifest/` and `ir/`), output `wcensus.txt`:
- **168** stores of `const null` or of a reference local on a line that carries `NULLABLE_FIELD`, `NULL_ELEMENTS` or `ALIAS_STORE`, in **134** rejected, lifted (method, compiler) rows.
- **18** rows (9 methods; javac and ECJ twins, and one assembler method twice) where a local that reads through the stored slot (read from the same field or a row of the same array, copied, read below, or moved into the slot) is used after the store's line. The census is line-granular and matches a slot by field name or by "a row", so it over-approximates. Read one by one (the bodies are printed by hand from the goldens):
  - `OwnMoveRowTwice.moveTwice`, `review/M4-T3a/Paths.moveTwice`, `review/M4/ShareStores.twoRows` and `localAndRow`: `store m[0] := t` (the move), then `store m[1] := t` (`ALIAS_STORE`); the second store writes `(P(0), [1])`, which does not cover `t`'s path `(P(0), [0])` (two constant indices differ, section 4, "Covering"), and nothing follows;
  - `OwnMoveIntoTwoRows.moveBoth`, `ShareStores.twoFields`, `twoObjs`: the second store is into another parameter's tree, another root;
  - `ShareStores.dupStore`: `t3[1] := r` writes `(P(0), .m, [1])`, not `r`'s `(P(0), .m, [0])`, and nothing follows;
  - `review/M4-T3a/ValueFinalWrites`'s `Seg.<init>` (assembler): a value-class parameter stored into fields (`p1.a := p0`, `this.a := p0`); `p0`'s own path has no step for a write to cover.
  
  So no reason is added in any of them.
- **132** methods gain a shape in `W` (a refused store into a slot rooted at a parameter), called at **17** calls, every caller rejected already. None holds a local read through an argument across the call and uses it after, and none passes two arguments with one root (the constructors' fresh receivers beside parameters; `review/M4/KRejects.swap`'s fresh result of a getter beside a parameter; `RecursionArray.spreadRec`'s one argument). So no `AMBIGUOUS_PATH` and no `ALIAS_ARGS` is added.

The census is a reading, not a run of the checker: M6-T1e's goldens are the measurement. Round 2's members (`review2.F`) are not on record; their readings under the rule are in `plan/M6-tasks.md`, KN4 (a′) and (f).

## 2. The library's own model of its API (KN1)

`SelfModel.java` reads, with the pinned `kotlin-metadata-jvm` 2.4.20 in strict mode, the library's own `kotlin.Metadata` of `KmFunction`, `KmConstructor`, `KmProperty`, `KmValueParameter`, `KmType`, `KmTypeProjection` and `KmFlexibleTypeUpperBound` (all metadata version 2.4.0), and lists each property with its Kotlin type and nullability (`self-model.txt`). `SelfSig.java` reads the file facade `JvmExtensionsKt` the same way and lists the extension properties whose type is a JVM signature (`self-signatures.txt`). What they show:
- The properties that may be absent, among those of a value: `KmFunction.receiverParameterType`, `KmProperty.receiverParameterType`, **`KmProperty.setterParameter`** (round 2's F4: absent for a default setter), `KmProperty.setter`, `KmValueParameter.varargElementType`, `KmType.abbreviatedType`, `outerType`, `flexibleTypeUpperBound`, and `KmTypeProjection.variance` and `type` (both absent: a star). `returnType`, `type`, `classifier`, the lists and `getter` are never absent.
- **Seven recorded JVM signatures, each nullable:** `KmFunction.signature`, `KmConstructor.signature`, and `KmProperty.fieldSignature`, `getterSignature`, `setterSignature`, `syntheticMethodForAnnotations`, `syntheticMethodForDelegate`.
- `KmClassifier` has three subclasses (`Class`, `TypeAlias`, `TypeParameter`); `KmVariance` has `INVARIANT`, `IN`, `OUT`.

So a test that reads the library's own model sees what round 1's test by Java reflection did not: which values may be absent. The reader's table gives each absent value a meaning (no receiver; the setter's value is the property's `returnType`; a star projection) and each recorded signature a list or no fact.

## 3. KN2's forms, and the redesign on round 2's members

`Kn2r2.kt` (kotlinc 2.4.20 of the CLI's install, the fixture flags of `docs/fixture-format.md` section 5) adds the shapes that a fixed form per type would misread:
- **an override boxes a scalar return:** `GI : G<Int>`'s `get` is `get([I)Ljava/lang/Integer;` while its `put` is `put(I[I)V`; `Cov`'s `f` (overriding `fun f(): Any`) is `f([I)Ljava/lang/Integer;`. A table that gives `kotlin/Int` the form `I` alone refuses both members, and their `b: IntArray?` loses its flag (round 2's F2 again, at a return);
- **a value class in an override** is unboxed with a mangled name: `GP : G<PBox>`'s `get-C-NeRQ4([I)I` and `put-cumqYAo(I[I)V`; `GN : G<NBox?>`'s `get-sgjwkys([I)[I` (a nullable value class over a non-null array, unboxed);
- **variance and star:** `Array<in Rec>` and `Array<*>` are `[Ljava/lang/Object;`, `Array<out Rec>` is `[Lr2/Rec;`, `Array<out IntArray?>` is `[[I`;
- **setters:** `private set` writes no setter method (no setter signature); `set(@Suppress(...) value)` has a `setterParameter`; a `lateinit` setter and a default setter have none.

`Facts3.java` is the reviewer's `tools/Facts.java` with the redesign's three changes (its header says which): the setter's value falls back to `returnType`, the two synthetic signatures get no fact, and the third guard compares only the sets of `plan/M6-tasks.md`, KN2, and places each flag by the descriptor. On `Kn2r2.kt` (`facts3-r2.txt`) every member above gets its fact, and only the value classes' own `equals-impl`, `hashCode-impl` and `toString-impl` are refused (the arity).

On the review set's probes, compiled by the same kotlinc (`kn2-compare.txt`): the same 248 members; 44 lines change, and none from a fact to no fact except `getSp$annotations()V` (R2-N8). The changes:
- F2: `arrInt`, `arrBool`, `arrUInt` get their fact (`b` flagged);
- F3: `pbox`, `rbox`, `extOnBox`, `extOnPBox`, `boxParam` (no flag: `Box` is not marked nullable) and `nboxParam` (`b` flagged: `NBox?` is `[I`) get their fact; `pboxN`, `rboxN` keep theirs;
- F4: `setV`, `setDv`, `setDg`, `setTop`, `setMfTop`, `Ob.setSp`, `Acc.stash`, `H.setW`, `K.setW`, `O2.setW` get their fact, flagged `nullable`; `K.setL` (`lateinit`) gets it with no flag;
- `unitRet` (`Unit?`, `Lkotlin/Unit;`) gets its fact;
- positions the placement now flags by the descriptor where round 2's table did not map them: `D.equals`'s `other: Any?`, `genericNN`'s `T?`, `boxedInt`'s `Int?`, `uArr`'s `UIntArray?`. Each can be `null`, so each flag is right; the first three have a JDK type in the IR, which the checker refuses as today;
- the rest only stop printing "unmapped".

21 members get no fact: 19 by the arity (a value class's own members, an enum's and an inner class's constructor, a `suspend` function), the delegated field, and `getSp$annotations()V`.

## Where it ran

Lane L1, the architect's session. Two kotlinc compiles of seconds (`Kn2r2.kt`; the review set's probes into `build/m6t1a-r2/rvout`), three `javac` compiles, five `java` runs of the library and the probe readers, `wcensus.py` over the goldens. The library jar is the reviewer's copy from Maven Central under `build/rv6t1a/lib/` (sha1 `779f05a8ace2ec0612af15f12ccc4820284d28e2`). No store, tier, gate, `extract` or review set ran.
