package p

// The Kotlin counterpart of BranchesTest's source (M2-T2b): every `if<cond>` and `if_icmp<cond>` in both polarities, `lcmp` with each
// condition, `if` as an expression, short circuits, Boolean values made from comparisons, a value held on the stack across a join,
// divisions around branches, and loops of every shape. kotlinc jumps on the negation of the source's test, as javac does, so the
// test and its negation give both instructions of each pair. Loops are bounded by a mask. A line that has no code of its own gets a
// `nop` from kotlinc (docs/ir-spec.md section 7 refuses it): every construct below keeps its first statement on its own line's code.

// if<cond> on zero
fun zeq(a: Int): Int { if (a == 0) { return 1 }; return 2 }
fun zne(a: Int): Int { if (a != 0) { return 1 }; return 2 }
fun zlt(a: Int): Int { if (a < 0) { return 1 }; return 2 }
fun zge(a: Int): Int { if (a >= 0) { return 1 }; return 2 }
fun zgt(a: Int): Int { if (a > 0) { return 1 }; return 2 }
fun zle(a: Int): Int { if (a <= 0) { return 1 }; return 2 }
fun nzeq(a: Int): Int { if (!(a == 0)) { return 1 }; return 2 }
fun nzne(a: Int): Int { if (!(a != 0)) { return 1 }; return 2 }
fun nzlt(a: Int): Int { if (!(a < 0)) { return 1 }; return 2 }
fun nzge(a: Int): Int { if (!(a >= 0)) { return 1 }; return 2 }
fun nzgt(a: Int): Int { if (!(a > 0)) { return 1 }; return 2 }
fun nzle(a: Int): Int { if (!(a <= 0)) { return 1 }; return 2 }

// if_icmp<cond>
fun ieq(a: Int, b: Int): Int { if (a == b) { return 1 }; return 2 }
fun ine(a: Int, b: Int): Int { if (a != b) { return 1 }; return 2 }
fun ilt(a: Int, b: Int): Int { if (a < b) { return 1 }; return 2 }
fun ige(a: Int, b: Int): Int { if (a >= b) { return 1 }; return 2 }
fun igt(a: Int, b: Int): Int { if (a > b) { return 1 }; return 2 }
fun ile(a: Int, b: Int): Int { if (a <= b) { return 1 }; return 2 }
fun nieq(a: Int, b: Int): Int { if (!(a == b)) { return 1 }; return 2 }
fun nine(a: Int, b: Int): Int { if (!(a != b)) { return 1 }; return 2 }
fun nilt(a: Int, b: Int): Int { if (!(a < b)) { return 1 }; return 2 }
fun nige(a: Int, b: Int): Int { if (!(a >= b)) { return 1 }; return 2 }
fun nigt(a: Int, b: Int): Int { if (!(a > b)) { return 1 }; return 2 }
fun nile(a: Int, b: Int): Int { if (!(a <= b)) { return 1 }; return 2 }

// lcmp, then if<cond>
fun leq(a: Long, b: Long): Int { if (a == b) { return 1 }; return 2 }
fun lne(a: Long, b: Long): Int { if (a != b) { return 1 }; return 2 }
fun llt(a: Long, b: Long): Int { if (a < b) { return 1 }; return 2 }
fun lge(a: Long, b: Long): Int { if (a >= b) { return 1 }; return 2 }
fun lgt(a: Long, b: Long): Int { if (a > b) { return 1 }; return 2 }
fun lle(a: Long, b: Long): Int { if (a <= b) { return 1 }; return 2 }
fun nleq(a: Long, b: Long): Int { if (!(a == b)) { return 1 }; return 2 }
fun nlne(a: Long, b: Long): Int { if (!(a != b)) { return 1 }; return 2 }
fun nllt(a: Long, b: Long): Int { if (!(a < b)) { return 1 }; return 2 }
fun nlge(a: Long, b: Long): Int { if (!(a >= b)) { return 1 }; return 2 }
fun nlgt(a: Long, b: Long): Int { if (!(a > b)) { return 1 }; return 2 }
fun nlle(a: Long, b: Long): Int { if (!(a <= b)) { return 1 }; return 2 }

// `if` as an expression; a value held on the stack across a join
fun tern(a: Int, b: Int): Int = if (a > b) a - b else b - a
fun nested(a: Int, b: Int, c: Int): Int = if (a > 0) (if (b > 0) 1 else (if (c > 0) 2 else 3)) else (if (c > 0) 4 else 5)
fun heldAcross(a: Int, b: Int): Int = a * 3 + (if (b > 0) a else b) * 5
fun ternLong(a: Long, b: Long): Long = if (a < b) a else b
fun mixedTern(a: Int, b: Long): Long = if (a > 0) a.toLong() else b
fun inCondition(a: Int, b: Int): Int = if ((if (a > b) a else b) > 10) 1 else 0
fun twoHeld(a: Int, b: Int, c: Int): Int = a * 7 - b + (if (c > 0) a else b) * (if (c < 5) b else a)
fun longHeld(a: Long, b: Int): Long = a * 3 + (if (b > 0) a else b.toLong())

// short circuits, and Boolean values made from comparisons
fun and(a: Int, b: Int): Boolean = a > 0 && b > 0
fun or(a: Int, b: Int): Boolean = a > 0 || b > 0
fun mix(a: Int, b: Int, c: Int): Boolean = a > 0 && b > 0 || c > 0
fun mix2(a: Int, b: Int, c: Int): Boolean = a > 0 || b > 0 && c > 0
fun not(a: Int): Boolean = !(a > 0)
fun cmpValue(a: Int, b: Int): Boolean = a == b
fun longCmpValue(a: Long, b: Long): Boolean = a >= b
fun boolArith(p: Boolean, q: Boolean): Int = (if (p) 1 else 0) + (if (q) 2 else 0)
fun boolParam(p: Boolean, a: Int): Boolean = if (p) a > 0 else a < 0
fun xorBool(p: Boolean, q: Boolean): Boolean = p != q
fun xorBool2(p: Boolean, q: Boolean): Boolean = p xor q
fun boolAnd(p: Boolean, q: Boolean, a: Int): Boolean = p && q || a > 3
fun boolNonShort(p: Boolean, q: Boolean, a: Int): Boolean = (p and q) or (a > 3)
fun boolLocal(a: Int): Int {
    val big = a > 100
    val neg = a < 0
    return if (big) 1 else if (neg) -1 else 0
}

// divisions around branches
fun guard(a: Int, b: Int): Int { if (b != 0) { return a / b }; return -1 }
fun divInArm(a: Int, b: Int): Int = if (a > 0) a / b else a % b
fun divCond(a: Int, b: Int): Int { if (a / b > 3) { return 1 }; return 2 }
fun safeDiv(a: Int, b: Int): Int = if (b != 0 && a / b > 1) 1 else 0
fun ldivArm(a: Long, b: Long): Long = if (a != 0L) b / a else a

// loops, bounded by masks
fun forLoop(n: Int): Int { var s = 0; for (i in 0 until (n and 63)) { s += i * 3 }; return s }
fun whileLoop(n: Int): Int { var s = 1; var k = n and 31; while (k > 0) { s = s * 3 + k; k-- }; return s }
fun doWhile(n: Int): Int { var s = 0; var k = n and 15; do { s += k; k-- } while (k > 0); return s }
fun breakContinue(n: Int): Int {
    var s = 0
    for (i in 0 until 40) { if (i == (n and 7)) { continue }; if (s > 500) { break }; s += i }
    return s
}
fun nested2(n: Int, m: Int): Int {
    var s = 0
    for (i in 0 until (n and 7)) { for (j in 0 until (m and 7)) { if (j > i) { break }; s += i * j + 1 } }
    return s
}
fun longCounter(n: Long): Long { var s = 0L; var i = 0L; while (i < (n and 31L)) { s += i * i; i++ }; return s }
fun boolLoop(p: Boolean, n: Int): Boolean { var q = p; var k = n and 15; while (k > 0) { k--; q = !q }; return q }
fun loopDiv(a: Int, b: Int): Int { var s = 0; for (i in 0 until 5) { s += a / (b - i) }; return s }
fun whileTrue(n: Int): Int {
    var i = 0
    while (true) { if (i * i > (n and 255)) { return i }; i++ }
}
fun labeled(n: Int): Int {
    var c = 0
    outer@ for (i in 0 until 6) {
        for (j in 0 until 6) { if (i + j > (n and 7)) { continue@outer }; if (i * j > 9) { break@outer }; c++ }
    }
    return c
}
fun manyReturns(a: Int, b: Int): Int {
    if (a < 0) { return -1 }
    for (i in 0 until 4) { if (a == i) { return i * 10 } }
    if (b > a) { return b }
    return a
}

// when on an Int: a switch for constants, a chain of tests for ranges
fun denseWhen(k: Int): Int = when (k) { 0 -> 10; 1 -> 11; 2 -> 12; 3 -> 13; else -> -1 }
fun sparseWhen(k: Int): Int = when (k) { 1 -> 1; 100 -> 2; 10000 -> 3; else -> 0 }
fun negativeWhen(k: Int): Int = when (k) { -3 -> 1; -2 -> 2; -1 -> 3; 0 -> 4; else -> 5 }
fun extremesWhen(k: Int): Int = when (k) { Int.MIN_VALUE -> 1; -1 -> 2; 0 -> 3; Int.MAX_VALUE -> 4; else -> 5 }
fun sharedWhen(k: Int): Int = when (k) { 1, 2, 3 -> 1; 4, 6 -> 2; else -> 0 }
fun rangeWhen(k: Int): Int = when (k) { in 1..3 -> 1; in 10..20 -> 2; -5 -> 3; else -> 0 }
fun whenInLoop(n: Int): Int {
    var s = 0
    for (i in 0 until (n and 15)) {
        when (i % 4) { 0 -> { s += 1; continue }; 1 -> s += 10; 2 -> s += 100; else -> s += 1000 }
        s++
    }
    return s
}
fun selectorExpr(a: Int, b: Int): Int = when (a * 2 + b) { 3 -> 1; 4 -> 2; 7 -> 3; else -> 0 }
fun selectorDiv(a: Int, b: Int): Int = when (a / b) { 0 -> 1; 1 -> 2; else -> 3 }
fun nestedWhen(a: Int, b: Int): Int = when (a) { 0 -> when (b) { 0 -> 1; 1 -> 2; else -> 3 }; 1 -> 4; else -> 5 }
fun heldUnderWhen(a: Int, k: Int): Int = a * 5 + when (k) { 0 -> 1; 1 -> 2; else -> 3 }
fun longInWhen(a: Long, k: Int): Long { var r = a; when (k) { 0 -> r += 1; 2 -> r *= 3 }; return r }
