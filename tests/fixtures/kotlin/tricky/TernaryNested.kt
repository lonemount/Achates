// achates-fixture
// source: tricky-source
// feature: TernaryNested
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:ternary@int, tricky:ternary@long

package tricky

// Twin of the Java file: `if` expressions nested in the else arm, in both arms, and in the operands of a condition.
fun sign(a: Int): Int = if (a > 0) 1 else if (a < 0) -1 else 0
fun median3(a: Int, b: Int, c: Int): Int =
    if (a > b) (if (b > c) b else (if (a > c) c else a)) else (if (a > c) a else (if (b > c) c else b))
fun clampRange(x: Int, lo: Int, hi: Int): Int = if (x < lo) lo else if (x > hi) hi else x
fun armsNested(f: Boolean, g: Boolean, a: Int, b: Int, c: Int): Int = if (f) (if (g) a else b) else c
fun bucket(x: Int): Int = if (x < 0) (if (x < -100) 0 else 1) else (if (x < 100) 2 else 3)
fun signLong(a: Long): Long = if (a > 0) 1L else if (a < 0) -1L else 0L
fun fourWay(a: Int, b: Int): Int = if (a == b) 0 else if (a < b) (if (a < 0) 1 else 2) else (if (b < 0) 3 else 4)
