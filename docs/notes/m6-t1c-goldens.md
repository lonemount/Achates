# M6-T1c: every changed product golden read against KN5

Read on 2026-10-20, against main `da7f45ae4`; the reviewer prerequisite is `f23c31b6f`.
Every IR delta is a listed nullable bit, false to true; descriptors, code, locals, constants and class membership are identical.
The corresponding 19 manifests name the new canonical IR digest. No unsigned flag changes on these fixtures.
Field/return verdict effects are KN4 (d), ownership 5.0; their emitted forms follow E1–E3.

| IR golden under `tests/fixtures/expected/ir/kotlinc/` (each has its corresponding manifest) | Slots changed (KN5) |
|---|---|
| `kotlin/ownership/OwnCalleeAfterNpe.ir.json` | `ownership.OwnCalleeAfterNpeKt#dead([II)I a nullable` |
| `kotlin/ownership/OwnIdentityNullTest.ir.json` | `ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z b nullable`; `ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z b nullable`; `ownership.OwnIdentityNullTestKt#guard([I)I a nullable`; `ownership.OwnIdentityNullTestKt#isNull([I)I a nullable`; `ownership.OwnIdentityNullTestKt#isSet([I)I a nullable` |
| `kotlin/ownership/OwnKtNullableField.ir.json` | `ownership.OwnKtNullableField.w nullable` |
| `kotlin/ownership/OwnNullCheckThenUse.ir.json` | `ownership.OwnNullCheckThenUseKt#guardedWrite([II)V a nullable`; `ownership.OwnNullCheckThenUseKt#nt([I)I a nullable`; `ownership.OwnNullCheckThenUseKt#ntElse([I)I a nullable` |
| `kotlin/ownership/OwnNullFieldSetter.ir.json` | `ownership.OwnNullFieldSetter.w nullable` |
| `kotlin/ownership/OwnNullGuardAssign.ir.json` | `ownership.OwnNullGuardAssignKt#guardAssign([I)I a nullable` |
| `kotlin/ownership/OwnNullReturn.ir.json` | `ownership.OwnNullReturnKt#maybe(I)[I ret nullable`; `ownership.OwnNullReturnKt#nothing()[I ret nullable` |
| `kotlin/ownership/OwnTypeBoxed.ir.json` | `ownership.Slot.boxed nullable` |
| `kotlin/ownership/OwnTypeFinalFieldMutableObj.ir.json` | `ownership.Holder.sb nullable` |
| `kotlin/pitfall/PitObjEqualsLike.ir.json` | `pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z b nullable` |
| `kotlin/spec/FieldDefaults.ir.json` | `spec.NullArray.w nullable`; `spec.NullObject.d nullable` |
| `kotlin/spec/KtIntrinsicsCheckNotNull.ir.json` | `spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I a nullable`; `spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I a nullable`; `spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I a nullable`; `spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J a nullable`; `spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I m nullable`; `spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I a nullable`; `spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V a nullable`; `spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I a nullable` |
| `review/M3-T1a/Intrinsics.ir.json` | `review.IntrinsicsKt#firstOrNull([I)I a nullable`; `review.IntrinsicsKt#letSize([I)I a nullable`; `review.IntrinsicsKt#maybe([I)I a nullable`; `review.IntrinsicsKt#size([I)I a nullable`; `review.IntrinsicsKt#whenNull([I)I a nullable` |
| `review/M3-T1c/Kt.ir.json` | `KtKt#bang([I)I a nullable`; `KtKt#elvisChain([I[I)I a nullable`; `KtKt#elvisChain([I[I)I b nullable`; `KtKt#firstOrNeg([I)I a nullable`; `KtKt#lenOrZero([I)I a nullable`; `KtKt#whenNull([I)I a nullable` |
| `review/M3-T4b/Arrs.ir.json` | `review.ArrsKt#sizeOrNeg([I)I a nullable` |
| `review/M4-T3a/ValueInitLeak.ir.json` | `review.Wrap.pt nullable` |
| `review/M4-T3a/ValueInitOrder.ir.json` | `review.Wrap.pt nullable`; `review.Wrap.late nullable` |
| `review/M4/KAccepts.ir.json` | `review.KAcceptsKt#bang(Lreview/KABox;)I b nullable`; `review.KAcceptsKt#safeCall(Lreview/KABox;)I b nullable` |
| `review/M4/KRejects.ir.json` | `review.KRHold#setP(Lreview/KRPt;)V _set___ nullable`; `review.KRejectsKt#elvis(Lreview/KRBox;)I b nullable`; `review.KRHold.p nullable` |

Exactly 47 flag bits in 19 IR goldens, matching the prerequisite list.

## Every semantic manifest change

`tests/fixtures/expected/manifest/kotlinc/kotlin/ownership/OwnKtNullableField.manifest.json` (ownership 5.0 / KN4 (d)):
- `ownership.OwnKtNullableField#<init>()V`: REJECTED NULLABLE_FIELD → ACCEPTED

`tests/fixtures/expected/manifest/kotlinc/kotlin/ownership/OwnNullFieldSetter.manifest.json` (ownership 5.0 / KN4 (d)):
- `ownership.OwnNullFieldSetter#set([IZ)V`: REJECTED NULLABLE_FIELD → REJECTED ALIAS_STORE

`tests/fixtures/expected/manifest/kotlinc/kotlin/ownership/OwnNullReturn.manifest.json` (ownership 5.0 / KN4 (d)):
- `ownership.OwnNullReturnKt#maybe(I)[I`: REJECTED NULL_ELEMENTS → ACCEPTED
- `ownership.OwnNullReturnKt#nothing()[I`: REJECTED NULL_ELEMENTS → ACCEPTED

`tests/fixtures/expected/manifest/kotlinc/kotlin/spec/FieldDefaults.manifest.json` (ownership 5.0 / KN4 (d)):
- `spec.FieldDefaultsKt#nullArrayRead()I`: REJECTED UNKNOWN_EXTERNAL → ACCEPTED
- `spec.FieldDefaultsKt#nullObjectRead()I`: REJECTED UNKNOWN_EXTERNAL → ACCEPTED
- `spec.NullArray#<init>()V`: REJECTED NULLABLE_FIELD → ACCEPTED
- `spec.NullObject#<init>()V`: REJECTED NULLABLE_FIELD → ACCEPTED

`tests/fixtures/expected/manifest/kotlinc/review/M4/KRejects.manifest.json` (ownership 5.0 / KN4 (d)):
- `review.KRHold#<init>()V`: REJECTED NULLABLE_FIELD → ACCEPTED

9 method entries move; every other entry in all 19 manifests is identical (apart from the document digest).

## Every Lean golden changed

Read in full against the changed methods above: newly emitted nullable returns/default-null constructors and their callers; boundary snapshots/conditional reconstruction use E2. The setter rejection changes only its emitted comment. Types, Consts and package configuration are unchanged.

- `tests/fixtures/expected/lean/kotlinc/kotlin/ownership/OwnKtNullableField/Bridge.lean`
- `tests/fixtures/expected/lean/kotlinc/kotlin/ownership/OwnKtNullableField/Funs.lean`
- `tests/fixtures/expected/lean/kotlinc/kotlin/ownership/OwnKtNullableField/Main.lean`
- `tests/fixtures/expected/lean/kotlinc/kotlin/ownership/OwnNullFieldSetter/Funs.lean`
- `tests/fixtures/expected/lean/kotlinc/kotlin/ownership/OwnNullReturn/Bridge.lean`
- `tests/fixtures/expected/lean/kotlinc/kotlin/ownership/OwnNullReturn/Funs.lean`
- `tests/fixtures/expected/lean/kotlinc/kotlin/ownership/OwnNullReturn/Main.lean`
- `tests/fixtures/expected/lean/kotlinc/kotlin/spec/FieldDefaults/Bridge.lean`
- `tests/fixtures/expected/lean/kotlinc/kotlin/spec/FieldDefaults/Funs.lean`
- `tests/fixtures/expected/lean/kotlinc/kotlin/spec/FieldDefaults/Main.lean`
- `tests/fixtures/expected/lean/kotlinc/review/M4/KRejects/Bridge.lean`
- `tests/fixtures/expected/lean/kotlinc/review/M4/KRejects/Funs.lean`
- `tests/fixtures/expected/lean/kotlinc/review/M4/KRejects/Main.lean`

The test spec example and its byte mirror are also changed: `docs/ir-spec.md` section 11, `m3-kotlin`, and `frontend/ir/src/test/resources/ir/valid/m3-kotlin.json`. Only `p.AKt#size([I)I` parameter `a` gains nullable, by KN5.

N7 changes no product golden: `review/M3-T1c/Refusals.asm` defines its own analysed Intrinsics class (its lines 102–111 explain the origin rule), so `checkNotNullTwoArgs` stays refused. `review/M6-G5#nn2Itf` also stays refused because of its interface method reference. These correct the reviewer prerequisite's N7 predictions. The kit-only platform call `review/M3-T1a/programs/Intrinsics.asm#ktTwoArg` does change, as the explicit module expectation records.

No evidence golden or verdict fixture is changed here. Product headers needing re-derivation remain the owners' task: OwnNullReturn, OwnKtNullableField, FieldDefaults, OwnNullFieldSetter; the reviewer owns KRejects. The Refusals header needs no change.

`review.KRHold#setP` keeps its accepted manifest entry but gains E2's conditional
snapshot value at the nullable-field store (`maybe1`); its Funs body is therefore
not byte-identical. This is a boundary use of `M(P(1))`, unlike a test-only
flagged method. `OwnNullFieldSetter#set` is the distinct rejected setter whose
Lean change is a comment only.

The complete path inventory is `docs/notes/m6-t1c-golden-paths.txt` (all 51 changed product golden paths).
