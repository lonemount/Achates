// achates-fixture
// source: jvm-spec
// feature: IfZero
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: the six `if<cond>` against zero, one function per condition (kotlinc writes the inverse test to jump over
// the `then` arm, as javac does), and the chains that use them together. `modTest` on a negative odd `x` has a remainder of -1.
fun eqZero(x: Int): Int {
    if (x == 0) return 10
    return 20
}
fun neZero(x: Int): Int {
    if (x != 0) return 10
    return 20
}
fun ltZero(x: Int): Int {
    if (x < 0) return 10
    return 20
}
fun geZero(x: Int): Int {
    if (x >= 0) return 10
    return 20
}
fun gtZero(x: Int): Int {
    if (x > 0) return 10
    return 20
}
fun leZero(x: Int): Int {
    if (x <= 0) return 10
    return 20
}
fun signum3(x: Int): Int {
    if (x > 0) return 1
    if (x < 0) return -1
    return 0
}
fun classify(x: Int): Int {
    var r = 0
    if (x == 0) r += 1
    if (x != 0) r += 2
    if (x < 0) r += 4
    if (x >= 0) r += 8
    if (x > 0) r += 16
    if (x <= 0) r += 32
    return r
}
fun zeroOfExpr(a: Int, b: Int): Int {
    if (a - b == 0) return 1
    return 0
}
fun modTest(x: Int): Int {
    if (x % 2 == 0) return 1
    if (x % 2 < 0) return -1
    return 0
}
fun elseArm(x: Int): Int {
    val r: Int
    if (x > 0) r = 5
    else r = 6
    return r + x
}
