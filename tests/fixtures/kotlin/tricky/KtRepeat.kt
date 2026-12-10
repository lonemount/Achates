// achates-fixture
// source: tricky-source
// feature: KtRepeat
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:repeat
// method: sumRepeat
// bound: n in -5..3000
// method: countTo
// bound: n in -5..3000
// method: indexUsed
// bound: n in -5..3000
// method: nestedRepeat
// bound: n in -5..60, m in -5..60
// method: longAcc
// bound: n in -5..3000

package tricky

// `repeat(n) { … }` is an `inline fun` of the standard library: the lambda is inlined, so there is no lambda object and no
// call of `repeat` in the bytecode, only a counted loop over a hidden local `i` (the lambda's `it`). The body may read the
// index. `repeat(n)` with `n` of 0 or less runs zero times. The loops that run `n` times are bounded.
fun sumRepeat(n: Int): Int {
    var s = 0
    repeat(n) { s += 3 }
    return s
}
fun countTo(n: Int): Int {
    var c = 0
    repeat(n) { c++ }
    return c
}
fun indexUsed(n: Int): Int {
    var s = 0
    repeat(n) { i -> s += i * i }
    return s
}
// An inline call inside an inline lambda: kotlinc writes a `nop` after the inner expansion (as in KtInlineFun, `nestedTwice`).
// docs/ir-spec.md section 6 translates `nop` as an instruction with no effect (L21), so this function is an ACCEPT like the others.
// It runs `n * m` times at most, so both counts are bounded (60 * 60 iterations).
fun nestedRepeat(n: Int, m: Int): Int {
    var s = 0
    repeat(n) { i ->
        repeat(m) { j -> s += i * 10 + j }
    }
    return s
}
fun longAcc(n: Int): Long {
    var acc = 1L
    repeat(n) { acc = acc * 31 + 7 }
    return acc
}
