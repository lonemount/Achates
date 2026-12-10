// achates-fixture
// source: tricky-source
// feature: WhileTrueBreak
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:while-true-break
// method: firstPow2Above
// method: countDown
// bound: n in 0..3000
// method: bitLength
// method: gcdBreak
// method: sqrtFloor
// bound: x in 0..100000
// method: ownLine

package tricky

// Twin of the Java file. `while (true)` has no test in the bytecode, only a `goto` back; the loop is left by `break`. Each
// function terminates for every input, except that `countDown` and `sqrtFloor` take their iteration count from a parameter and
// are bounded.
// Layout: kotlinc writes a `nop` for a source line that has no code of its own, such as `while (true) {` or `when {` with the first
// condition on the next line, and docs/ir-spec.md section 6 translates it as an instruction with no effect (L21: no statement, no
// block of its own). So `ownLine` has the natural layout and is an ACCEPT like the others, which put the first statement or
// condition on the line of `while (true) {` and `when {` (a layout from the time when `nop` was refused). Under L21 the loop header
// of `ownLine` is the block that starts at the `nop`.
fun firstPow2Above(n: Int): Int {
    var p = 1
    while (true) { if (p > n) break
        p = p shl 1
        if (p <= 0) break
    }
    return p
}
fun countDown(n: Int): Int {
    var m = n
    var c = 0
    while (true) { if (m <= 0) break
        m -= 3
        c++
    }
    return c
}
fun bitLength(x: Int): Int {
    var y = x
    var n = 0
    while (true) { if (y == 0) break
        y = y ushr 1
        n++
    }
    return n
}
fun gcdBreak(a: Long, b: Long): Long {
    var x = a
    var y = b
    while (true) { if (y == 0L) break
        val t = x % y
        x = y
        y = t
    }
    return x
}
fun sqrtFloor(x: Int): Int {
    var i = 0
    while (true) { if ((i + 1) * (i + 1) > x) break
        i++
    }
    return i
}
// The natural layout: `while (true) {` alone on its line. kotlinc writes a `nop` for that line, and it is the target of the `goto`
// back (it starts the loop). At most 32 iterations for any `n` (`ushr` shifts a bit out each time), so no `bound`.
fun ownLine(n: Int): Int {
    var i = n
    while (true) {
        if (i == 0) break
        i = i ushr 1
    }
    return i
}
