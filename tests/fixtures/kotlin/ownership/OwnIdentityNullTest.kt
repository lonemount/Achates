// achates-fixture
// source: ownership-rule
// feature: OwnIdentityNullTest
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:identity
// method: isNull
// method: isSet
// method: guard
// method: boxNull
// method: boxSet

package ownership

// Twin of the Java file: a comparison with `null` is a test of a value, not of identity. The parameters are declared nullable so
// that the compiler keeps the tests (for a non-null type it may fold them away); the claim assumes every reference parameter non-null.
fun isNull(a: IntArray?): Int {
    if (a == null) {
        return 1
    }
    return 0
}

fun isSet(a: IntArray?): Int {
    if (a != null) {
        return 1
    }
    return 0
}

fun guard(a: IntArray?): Int {
    if (a == null) {
        return -1
    }
    return a.size
}

fun boxNull(b: Box?): Boolean = b == null

fun boxSet(b: Box?): Boolean = b != null

class Box {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray = IntArray(4)
}
