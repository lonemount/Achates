// achates-fixture
// source: ownership-rule
// feature: OwnArgsFreshAndParam
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:fresh-allocations
// method: freshAndParam
// method: useFresh
// method: freshBox

package ownership

// Twin of the Java file: a fresh array (or object) and a parameter in one call. The fresh one is a root of its own.
fun copy(a: IntArray, b: IntArray) {
    a[0] = b[0]
}

fun copyX(a: Box, b: Box) {
    a.x = b.x
}

fun freshAndParam(a: IntArray) {
    copy(IntArray(3), a)
}

fun useFresh(a: IntArray): Int {
    val t = IntArray(3)
    copy(t, a)
    return t[0]
}

fun freshBox(b: Box): Int {
    val t = Box()
    copyX(t, b)
    return t.x
}

class Box {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray = IntArray(4)
}
