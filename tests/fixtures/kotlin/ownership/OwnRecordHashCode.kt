// achates-fixture
// source: ownership-rule
// feature: OwnRecordHashCode
// compilers: kotlinc
// milestone: M6
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:records, rule:callee-models
// method: hash

package ownership

// Twin of the Java file, and not its verdict: a call of a `@JvmRecord data class`'s `hashCode`. kotlinc writes the body of a data
// class (`Integer.hashCode` of each component, combined by `* 31`), not the `ObjectMethods` `invokedynamic` of javac (only the
// record's `toString` has an `invokedynamic`, see `OwnRecordToString`), so L39 does not apply. The method calls `Integer.hashCode`,
// which no JDK row of 7.2 admits, so it is refused (`UNKNOWN_EXTERNAL`) and so is its caller (docs/ir-spec.md 7.1). The method
// that the call resolves to is the record's own, not `Object.hashCode()`, so the reason is not `IDENTITY` (L37).
fun hash(a: Pnt): Int = a.hashCode()

@JvmRecord
data class Pnt(val x: Int, val y: Int)
