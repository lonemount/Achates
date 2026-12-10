# M6-T1c: the two Kotlin near-miss recipes, repaired

Builder (untrusted), 2026-10-21, lane S1 (cores 12-15). Starting HEAD
`22c13b953`, clean. The owner step is builder-trusted's stop
(`m6-t1c-lane-t4.md`) and F1's "Separate owner finding"
(`m6-t1c-f1.md`): `NearMissCommandTest.allRecipesRejectWithOnlyIntendedCodeAndControlsAcceptUnderAllCompilers`,
seed 1, count 11, features m4. Only `generator/src/main/java/achates/gen/NearMissPrograms.java`
(two Kotlin recipe pairs and one helper class) and `docs/generator.md` section 11
change. The test, `NearMissCommand`, the Java forms, the descriptors, the ids,
the intended codes and the manifest are byte for byte as before.

## Reproduced first

`ACHATES_CACHE=<scratch> bin/achates near-miss --seed 1 --count 11 --out <scratch>`
on the starting tree (15.7 s): javac and ECJ give 11 of 11 intended rejections;
kotlinc gives 9 and two mismatches, `gen.G0003#probe()[I: expected NULL_ELEMENTS,
got ACCEPTED` and `gen.G0004#probe(Lgen/G0004Box;)V: expected NULLABLE_FIELD,
got ACCEPTED`. The same two lines as the handoff.

## Reading the two recipes against the text

| Recipe | Kotlin form before | What the text says of it now |
|---|---|---|
| `null-elements`, `NULL_ELEMENTS` | `fun probe(): IntArray? = null` | ir-spec 6a, KN1/KN2 placement: a nullable `IntArray?` return on a descriptor `[I` gets `nullable`. ownership 5.0, "return where the method `ret` is `nullable`": "`const null`, `Null`, `M(p)` report no null reason". **Accepted**, correctly. |
| `field-nonnull`, `NULLABLE_FIELD` | `b.r = null` into `var r: IntArray?` | KN1 (`fieldSignature`, `returnType`) flags the field. ownership 5.0: "store `const null` or `Null` into a `nullable` reference field: no `NULLABLE_FIELD` for nullness". **Accepted**, correctly. |

Neither recipe breaks its rule any more. Neither is a case for the stop
("the text now accepts that form" for every Kotlin form): the text gives Kotlin
a way to write a null into a slot that has no flag. KN2's placement paragraph
(ir-spec 6a): "A value class not marked nullable whose underlying reference can
be null, **or a type parameter bounded by a nullable type, gets no nullable
flag**." KN3: "A false flag where null can arrive leaves entry executions
outside `nonnull(p)` **or refuses the document's null writer**." And 5.0:
"unflagged reference field: a null/`Null`/maybe-null store is `NULLABLE_FIELD`";
"return where the method `ret` is `nullable` ... without the flag each reports
`NULL_ELEMENTS`".

Other Kotlin forms considered and not used:

- A row store (`Array<IntArray?>`, `a[0] = null`) breaks `NULL_ELEMENTS` under
  any flags ("array elements have no flag"), but it has another descriptor
  (`([[I)V`); the id is shared by the three compilers, so the Java recipe would
  change too, and the "unflagged return" case would go. Not needed.
- `lateinit var` keeps the constructor's obligation (`NULLABLE_FIELD` at
  `Box#<init>`), but the constructor of a helper class is no entry
  (`DiffUnits.generatedIds`), and the probe would be a setter call.
- A value class around `IntArray?` stored in a property: the accessors are
  mangled, so the store is a call (`NULL_ELEMENTS` at the callee's parameter).
- `x!!`, `as IntArray`, `?:`: each checks or refines the value before the store.

## The forms now

| | good (control, accepted) | bad (intended code only) |
|---|---|---|
| `null-elements` `()[I` | `fun <T : IntArray?> probe(): T = IntArray(K) as T` | `fun <T : IntArray?> probe(): T = null as T` |
| `field-nonnull` `(Lgen/OWNERBox;)V` | `fun probe(b: OWNERBox<IntArray?>) { b.r = IntArray(K) }` | `fun probe(b: OWNERBox<IntArray?>) { b.r = null }` |
| its helper | `class OWNERBox<T : IntArray?> { @JvmField var r: T = IntArray(1) as T }` | the same |

`T : IntArray?` erases to `[I`, the descriptor of the Java form (checked in the
bytes, kotlinc, `gen.G0003` and `gen.G0004`): the bad return is
`aconst_null; areturn`, the bad store is `aconst_null; putfield G0004Box.r:[I`.
`achates extract --compiler=kotlinc` on the two bad classes: the `ret` of
`probe()` and the parameter, field and return records of `G0004` all have
`"nullable":false`; `achates check` on each: one method, REJECTED, `NULL_ELEMENTS`
alone and `NULLABLE_FIELD` alone. The good twins accept (196 accepted in the
valid tree, as for javac and ECJ).

`K` in a recipe is replaced by the program's constant in the whole method text
(`extend`), so a recipe must not hold a capital K elsewhere: this is why the
unchecked casts carry no `@Suppress("UNCHECKED_CAST")`. kotlinc's warnings for
them are not errors (`SourceSet.compile` reports errors only).

## Results

| Command | Result |
|---|---|
| `bin/achates near-miss --seed 1 --count 11` | 33 exact-code rejections, 1,143 accepted, 0 failures, 21.6 s |
| the same, seed 2 and seed 17, count 22 | 66 exact-code rejections each, 2,352 / 2,292 accepted, 0 failures |
| `./gradlew :frontend:cli:gateTest --tests achates.cli.NearMissCommandTest :generator:test :generator:gateTest` | **PASS**, W37.9 s: `NearMissCommandTest` 1 test, 0 failures, 20.1 s; generator `test` 80 tests (9 classes, `NearMissGeneratorTest` 2), `gateTest` 1 (`M5CompiledTest`), 0 failures/errors/skips |

Log: `m6-t1c-data/nearmiss-recipes-tests.log`.

## What this relies on

The two Kotlin forms rest on a sentence of KN2's placement paragraph that the
text also lists among its coverage limits ("nullable-bounded type parameters",
the "Hidden constructor marker" paragraph). If a later text flags such a type
parameter (a redesign of those limits), both forms are accepted again, and the
near-miss step names `gen.G0003#probe()[I` and `gen.G0004#probe(Lgen/G0004Box;)V`
as it did here: that is a text change for builder-trusted and the reviewer, and
for the builder to follow with another recipe. Nothing is loosened: no
comparison, count, compiler or recipe changed or was dropped.

For builder-trusted and the reviewer: no finding on the trusted text. The
recipes were stale, not the checker.

## Commit checks

After the final STATUS edit, once, in the foreground (decision "M4-S3",
item 11): `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`,
**PASS, exit 0**, no output, no MutationNativeTraceTest stop (no M6-flake3
occurrence). The result files of the modules' `test` tasks hold 3,480 tests,
0 failures, 0 errors, 0 skipped. Wall about 5 min (start 18:14:07.9, the
creation time of `m6-t1c-data/nearmiss-recipes-root.log`; the last result file
18:19:16.5): my own timer failed (`bc` is not in the container), so this is read
from file times, not measured by the command. The host was busy: the 1-minute
load was 15.65 at the start and 7.24 at the end (lane S1 is cores 12-15, nproc 4).
The log is empty because the command is quiet.

The commit's own hook (`a7fe2ce44`): `make t0` **total ok**, wall 30.6/60 s,
C47.8, f1.67, judged 28.5/240 CPU s, Q4/1; every row ok, including
`achates diff --affected --profile smoke` (4,221 methods, 4,221 pass, 0
mismatches, all memoized) and the gradle step; no native-trace stop. Full hook
output was read from the commit run; it is not kept as a file.
