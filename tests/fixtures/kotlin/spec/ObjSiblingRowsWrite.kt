// achates-fixture
// source: jvm-spec
// feature: ObjSiblingRowsWrite
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: one call writes `b.left.w[0]` and `b.right.w[0]` and its caller reads both back; `viaLocals` writes through
// two locals that name the rows; `swapRows` moves a value between a row of `a` and a row of `b` (docs/ownership.md sections 2 and 5.1).
fun putBoth(b: Box, x: Int) {
    b.left.w[0] = x
    b.right.w[0] = x + 1
}

fun run(b: Box, x: Int): Int {
    putBoth(b, x)
    return b.left.w[0] * 31 + b.right.w[0]
}

fun viaLocals(b: Box, x: Int): Int {
    val l = b.left
    val r = b.right
    l.w[0] = x
    r.w[0] = x * 2
    return b.left.w[0] - b.right.w[0]
}

fun swapRows(a: Box, b: Box): Int {
    val t = a.left.w[0]
    a.left.w[0] = b.right.w[0]
    b.right.w[0] = t
    return a.left.w[0] * 31 + b.right.w[0]
}

class Side {
    @JvmField var w: IntArray = IntArray(3)
}

class Box {
    @JvmField var left: Side = Side()
    @JvmField var right: Side = Side()
}
