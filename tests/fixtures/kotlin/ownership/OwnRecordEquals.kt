// achates-fixture
// source: ownership-rule
// feature: OwnRecordEquals
// compilers: kotlinc
// milestone: M6
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:records, rule:callee-models
// method: same

package ownership

// Twin of the Java file, and not its verdict: a call of a `@JvmRecord data class`'s `equals`. The class is a record (its `super`
// is `java.lang.Record`), but kotlinc does not write the `ObjectMethods` `invokedynamic` that javac writes for `equals` and
// `hashCode`: its `equals(Object)` is the ordinary body of a data class (`instanceof`, `checkcast`, field comparisons), and
// only `toString` has an `invokedynamic` (`makeConcatWithConstants`, see `OwnRecordToString`). L39 refuses with `INVOKEDYNAMIC`
// a call whose resolved method "has an `invokedynamic` instruction in its code", and this one has none. So the call is the call
// of a method that the lifter refused for its `Object` parameter (`UNSUPPORTED_TYPE:Ljava/lang/Object;`): no model for the call,
// `UNKNOWN_EXTERNAL` (docs/ir-spec.md 7.1). The call is written `a.equals(b)`: `a == b` would be a call of `Intrinsics.areEqual`.
fun same(a: Pnt, b: Pnt): Boolean = a.equals(b)

@JvmRecord
data class Pnt(val x: Int, val y: Int)
