// achates-fixture
// source: tricky-source
// feature: TernaryInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:ternary@int

package tricky

// Twin of the Java file. `if (c) a else b` as an expression: kotlinc leaves the chosen arm on the operand stack across the
// join of the two arms, as javac does for `?:`.
fun max(a: Int, b: Int): Int = if (a > b) a else b
fun min(a: Int, b: Int): Int = if (a < b) a else b
fun abs(a: Int): Int = if (a < 0) -a else a            // abs(MIN) is MIN
fun clampBelow(a: Int): Int = if (a >= 0) a else 0
fun selectEq(a: Int, b: Int, x: Int, y: Int): Int = if (a == b) x else y
fun selectNe(a: Int, b: Int): Int = if (a != b) a - b else b - a
fun selectLe(a: Int, b: Int): Int = if (a <= b) a * 2 else b * 3
fun onFlag(f: Boolean, a: Int, b: Int): Int = if (f) a else b
fun asOperand(a: Int, b: Int): Int = (if (a > b) a - b else b - a) * 3 + 1
fun compoundArm(a: Int): Int {
    var r = a xor 5
    r += if (a < 7) 1 else 2
    return r
}
fun constArms(a: Int): Int = if (a > 0) 100 else -100
// Source locals called `s0` and `t1`, the names a lifter would give its own stack variable and temporary, around an
// `if` expression: the source names must survive and the generated ones must not clash with them.
fun stackNames(a: Int): Int {
    val s0 = a * 3
    val t1 = if (s0 > 5) s0 else -s0
    return t1 + (if (s0 < t1) s0 else t1)
}
