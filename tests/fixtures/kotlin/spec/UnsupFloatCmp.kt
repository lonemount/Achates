// achates-fixture
// source: jvm-spec
// feature: UnsupFloatCmp
// compilers: kotlinc
// milestone: M2
// verdict: REJECT
// reason: FLOAT
// evidence: none

package spec

// Twin of the Java file: `<` and `>` on `Float` and `Double` locals are `fcmpg`/`fcmpl` and `dcmpg`/`dcmpl` followed by a branch.
// The signatures use Int and Long, so every reason is the FLOAT of an instruction.
// The `if` and `goto` are translated from M2 (docs/ir-spec.md 7, the M2 groups), so they are no reason; the verdict is FLOAT alone.
fun cmpFloat(a: Int, b: Int): Int {
    val x = a.toFloat()
    val y = b.toFloat()
    return if (x < y) 1 else if (x > y) 2 else 0
}
fun cmpDouble(a: Long, b: Long): Int {
    val x = a.toDouble()
    val y = b.toDouble()
    return if (x < y) 1 else if (x > y) 2 else 0
}
