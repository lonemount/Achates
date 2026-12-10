// achates-fixture
// source: ownership-rule
// feature: OwnRecordToString
// compilers: kotlinc
// milestone: M6
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: rule:records
// method: text

package ownership

// Twin of the Java file: a call of a `@JvmRecord data class`'s `toString`. kotlinc generates it with an `invokedynamic`
// (`makeConcatWithConstants`, not javac's `ObjectMethods`), and L39 asks only for an `invokedynamic` in the code of the record's
// method, so the call is refused with `INVOKEDYNAMIC` (docs/ir-spec.md L39). The result (a `String`) is dropped, so no platform type is in the
// signature or in a local.
fun text(a: Pnt): Int {
    a.toString()
    return 1
}

@JvmRecord
data class Pnt(val x: Int, val y: Int)
