# M6-T1a, the redesign after step 0's round 1: the probes it rests on

Written by the architect on 2026-10-13, branch `M6-T1a`, for decision "M6-T1a-r1" and `plan/M6-tasks.md`, "Task 1: the design" (cited there as "r1 note, section n"). The reviewer's round 1 is `docs/reviews/M6-T1a.md` and `tests/fixtures/review/M6-T1a/`; this note adds what the redesign needed and the round did not measure. The files are in `docs/notes/m6-t1a-r1/`.

## 1. The IR that today's lifter writes for the null shapes, under kotlinc, javac and ECJ

`Shapes.kt`, `Twice.kt` (kotlinc 2.4.20 of the CLI's install, the fixture flags of `docs/fixture-format.md` section 5) and `JShapes.java` (javac and ECJ with their fixture flags), lifted by `bin/achates extract` (one `--entry` per method; `--closure` for `Twice.kt`) and checked by `bin/achates check`, both at this branch's base (`9ad4c4a1`'s trees). `show.py` prints each body as pseudo-code with today's verdict: `shapes-ir.txt`. No flag is set (the lifter writes `false` until M6-T1c), so every verdict below is today's.

What the bodies show, which the design reads:
- **`dup; ifnull` is a copy before the test.** `elvisSize` (`a?.size ?: -1`): `s0 := a; if (isnull a) … else { check.nonnull s0; s0_1 := alen(s0) }`. The same for `letArg` (`it := s0` in the non-null arm, then `call sum(it)`: no check on `it`), `alsoW` (`l1 := s0; it := l1`), `runF`, `elvisRet` (`val b = a ?: return -1`: the null arm returns, `b := s0` after the `if`), `twiceVar` (`t1 := this.v; s0 := t1; if (isnull t1) …`), `localNull`, `useMk`, `copyArg`. Only the copy is dereferenced or passed.
- **A smart cast tests the local itself.** `smart` (`if (a != null) return sum(a)`): `if (isnull a) return 0; t1 := call sum(a)`.
- **A smart cast on a `val` property reads the field twice, and the second read has no check.** `valArg` and `privArg` (`if (w != null) sum2(w) else 0`): `t1 := this.w; if (isnull t1) … else { t2 := this.w; t3 := call sum2(t2) }`. `twiceVal` (`if (w != null) w.size`) is the same with `check.nonnull t2` before the `alen` (V-NN-1's check of the dereference, not Kotlin's). Through another object (`otherObj`: `g.w`) kotlinc calls the getter twice, and the getter of an array field is refused (`ALIAS_RETURN`).
- **A nullable return of a fresh array is a join at the `return`.** `mk` (`if (n > 0) IntArray(n) else null`): `if (…) s0 := null else { t1 := newarray; s0 := t1 }; return s0`. `copyArg` (`a?.copyOf()`) the same, with the JDK call's result in one arm.
- **`?: IntArray(0)` joins two fresh roots.** `mkOrEmpty` (`mk(n) ?: IntArray(0)`): `AMBIGUOUS_PATH` today, from merge-paths, whatever the nullness.
- **The previous iteration's object.** `prev`, the same body under all three compilers: `y := null; loop { t1 := newarray; t := t1; if (notnull y) { check.nonnull y; t2 := y[0]; acc := acc + t2 }; …; y := t }`. At the head `y` is `Null ⊔ Ref((A(s)))`. A refinement at `notnull y` with no other rule would bind `y` to the object that `t1 := newarray` has just made, where the JVM's `y` holds the one of the iteration before: `prev(2)` is 1 on the JVM and 0 in such a model.
- **Java's maybe-null locals.** `localTest` (OwnMaybeNullUse's `testedFirst`), `copyTest` (`u := t` before the test of `t`, then `call sum(u)`) and `ternTest`: a join of `Null` and a path, tested; ECJ's bodies equal javac's.
- **Stores into a `var` property.** `setV(n)` (`v = if (n > 0) IntArray(n) else null`): `store s0.v := s1` with `s1` the join; `clearV`: `store this.v := null`. Today both are `NULLABLE_FIELD`.

## 2. The pinned library's model of a member's values

`km-model.txt`: `javap` of `kotlin-metadata-jvm-2.4.20.jar` (sha1 `779f05a8ace2ec0612af15f12ccc4820284d28e2`, the reviewer's copy under `build/rv6t1a/lib/`). The getters whose type is `KmType`, `KmValueParameter` or a list of either:
- `KmFunction`: `getContextParameters`, `getContextReceiverTypes`, `getReceiverParameterType`, `getValueParameters`, `getReturnType` (and `getTypeParameters`, whose bounds are no value);
- `KmConstructor`: `getValueParameters`;
- `KmProperty`: `getContextParameters`, `getContextReceiverTypes`, `getReceiverParameterType`, `getSetterParameter`, `getReturnType` (and `getTypeParameters`);
- `KmValueParameter`: `getType`, `getVarargElementType`.
The JVM signatures are `JvmExtensionsKt.getSignature` (function, constructor), `getGetterSignature`, `getSetterSignature`, `getFieldSignature` (property); `Attributes.isDelegated(KmProperty)` and `Attributes.isNullable(KmType)` exist.

**The order on the JVM** (`CtxP.kt`; the reviewer's `Facts.java` on it: `facts-ctx.txt`): a getter with a context parameter and an extension receiver is `getCp(Lrd/C1;[I)I`, a setter `setCq(Lrd/C1;[II)V`, an anonymous context parameter `context(_: C1)` is a JVM parameter too (`anon(Lrd/C1;[I)I`); an inner class's constructor has the outer instance first and one more parameter than its fact (`<init>(Lrd/In2;[I)V`, arity 2 against 1). With the review set's `ctx(Lreview/Ctx;[II)I`: context parameters, then the extension receiver, then the value parameters (or the setter's value).

**Context receivers** (`CtxR.kt`): kotlinc 2.4.20 refuses `-Xcontext-receivers` ("experimental context receivers are superseded by context parameters"), so no pinned compiler writes them, and their order was not measured.

## 3. The census of what a refinement of maybe-null bindings would move

`census.py` over `tests/fixtures/expected/manifest/` and `ir/` at this branch's base: every `REJECTED` method that the lifter lifted and the checker refused with `NULL_ELEMENTS`, and the statements on the line of each such reason (`census.txt`, one line per method and compiler). 124 such rows; at 99 of them a `nullcmp` or a `check.nonnull` stands on every line of a `NULL_ELEMENTS` reason. They are candidates, not the list: a test on the same line as a store of `null` into a row (`OwnNullStoreRow`) is no test of a maybe-null, and a method can have other reasons. The files they are in:
- the test writer's: `java/ownership/{OwnMaybeNullUse,OwnCalleeRejected,OwnCalleeAfterNpe,OwnNullStoreRow}`, `java/pitfall/{PitNullNotAssumedLocal,PitNullCompare,PitNullDefensiveCopy}`, and the Kotlin twins `kotlin/ownership/{OwnMaybeNullUse,OwnCalleeRejected,OwnCalleeAfterNpe,OwnNullStoreRow}`, `kotlin/pitfall/PitNullNotAssumedLocal`;
- the reviewers' sets: `review/M3-T1a` (`Nulls`, `Guards`, `MergeLift`, `Refusals`, `NullShapes`), `review/M3-T1c` (`NullIf`, `NullTable`), `review/M3-T3a` (`NullFlow`, `DeadArm`, `DeadCall`, `Closure`, `AllocAgain`, `Intrinsics`), `review/M3-T3b` (`Callees`, `OverloadScalar`, `Switches`, `Lengths`), `review/M3-T4b` (`Snapshots`), `review/M4-T3a` (`Paths`), `review/M4` (`Rejects`).

`OwnCalleeRejected.f`, `OwnCalleeAfterNpe.f` and the sets' `bad`, `rejectedCallee` and `h` are the same method: `int[] t = null; if (n > 0) t = new int[n]; return t == null ? 0 : t[0];`, the record's usual "rejected callee". Accepted, it takes its callers' `UNKNOWN_EXTERNAL` with it, so `callee-models` and `nonnull-params` each need a reject that stays one. `mutation/catalog.toml`'s `own-off-null-elements-maybe-null-use` plants the very relaxation at the tests.

## Where it ran

Lane L1 (cores 8 and 10), on the light lane of the architect, 1-minute load about 2. Four kotlinc compiles of seconds, one javac and one ECJ compile, five `extract` and `check` runs with `ACHATES_CACHE` under `build/m6t1a-probe/` (B4), `javap` of the library jar, `census.py` over the goldens. No store, tier, gate or review set ran.
