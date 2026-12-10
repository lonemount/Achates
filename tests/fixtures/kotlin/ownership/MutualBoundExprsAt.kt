// achates-fixture
// source: ownership-rule
// feature: MutualBoundExprsAt
// compilers: kotlinc
// milestone: M12
// covers: rule:fixpoint-block
// method: f0(II[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40, x in -50..50, len(a) in 8..12, elem(a) in -9..9
// method: entry(II[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40, x in -50..50, len(a) in 8..12, elem(a) in -9..9

package ownership

// A cycle of 3 methods; each call's argument is an expression of 64 terms (in every method), every term an array read.
fun f0(n: Int, x: Int, a: IntArray): Int {
    if (n <= 0) return x
    return f1(n - 1, (((((((a[(x and 0)] + 1) * (a[(x and 1)] + 2)) + ((a[(x and 2)] + 3) * (a[(x and 3)] + 4))) + (((a[(x and 4)] + 5) * (a[(x and 5)] + 6)) + ((a[(x and 6)] + 7) * (a[(x and 7)] + 8)))) + ((((a[(x and 0)] + 9) * (a[(x and 1)] + 10)) + ((a[(x and 2)] + 11) * (a[(x and 3)] + 12))) + (((a[(x and 4)] + 13) * (a[(x and 5)] + 14)) + ((a[(x and 6)] + 15) * (a[(x and 7)] + 16))))) + (((((a[(x and 0)] + 17) * (a[(x and 1)] + 18)) + ((a[(x and 2)] + 19) * (a[(x and 3)] + 20))) + (((a[(x and 4)] + 21) * (a[(x and 5)] + 22)) + ((a[(x and 6)] + 23) * (a[(x and 7)] + 24)))) + ((((a[(x and 0)] + 25) * (a[(x and 1)] + 26)) + ((a[(x and 2)] + 27) * (a[(x and 3)] + 28))) + (((a[(x and 4)] + 29) * (a[(x and 5)] + 30)) + ((a[(x and 6)] + 31) * (a[(x and 7)] + 32)))))) + ((((((a[(x and 0)] + 33) * (a[(x and 1)] + 34)) + ((a[(x and 2)] + 35) * (a[(x and 3)] + 36))) + (((a[(x and 4)] + 37) * (a[(x and 5)] + 38)) + ((a[(x and 6)] + 39) * (a[(x and 7)] + 40)))) + ((((a[(x and 0)] + 1) * (a[(x and 1)] + 2)) + ((a[(x and 2)] + 3) * (a[(x and 3)] + 4))) + (((a[(x and 4)] + 5) * (a[(x and 5)] + 6)) + ((a[(x and 6)] + 7) * (a[(x and 7)] + 8))))) + (((((a[(x and 0)] + 9) * (a[(x and 1)] + 10)) + ((a[(x and 2)] + 11) * (a[(x and 3)] + 12))) + (((a[(x and 4)] + 13) * (a[(x and 5)] + 14)) + ((a[(x and 6)] + 15) * (a[(x and 7)] + 16)))) + ((((a[(x and 0)] + 17) * (a[(x and 1)] + 18)) + ((a[(x and 2)] + 19) * (a[(x and 3)] + 20))) + (((a[(x and 4)] + 21) * (a[(x and 5)] + 22)) + ((a[(x and 6)] + 23) * (a[(x and 7)] + 24))))))), a)
}

fun f1(n: Int, x: Int, a: IntArray): Int {
    if (n <= 0) return x
    return f2(n - 1, (((((((a[(x and 1)] + 2) * (a[(x and 2)] + 3)) + ((a[(x and 3)] + 4) * (a[(x and 4)] + 5))) + (((a[(x and 5)] + 6) * (a[(x and 6)] + 7)) + ((a[(x and 7)] + 8) * (a[(x and 0)] + 9)))) + ((((a[(x and 1)] + 10) * (a[(x and 2)] + 11)) + ((a[(x and 3)] + 12) * (a[(x and 4)] + 13))) + (((a[(x and 5)] + 14) * (a[(x and 6)] + 15)) + ((a[(x and 7)] + 16) * (a[(x and 0)] + 17))))) + (((((a[(x and 1)] + 18) * (a[(x and 2)] + 19)) + ((a[(x and 3)] + 20) * (a[(x and 4)] + 21))) + (((a[(x and 5)] + 22) * (a[(x and 6)] + 23)) + ((a[(x and 7)] + 24) * (a[(x and 0)] + 25)))) + ((((a[(x and 1)] + 26) * (a[(x and 2)] + 27)) + ((a[(x and 3)] + 28) * (a[(x and 4)] + 29))) + (((a[(x and 5)] + 30) * (a[(x and 6)] + 31)) + ((a[(x and 7)] + 32) * (a[(x and 0)] + 33)))))) + ((((((a[(x and 1)] + 34) * (a[(x and 2)] + 35)) + ((a[(x and 3)] + 36) * (a[(x and 4)] + 37))) + (((a[(x and 5)] + 38) * (a[(x and 6)] + 39)) + ((a[(x and 7)] + 40) * (a[(x and 0)] + 1)))) + ((((a[(x and 1)] + 2) * (a[(x and 2)] + 3)) + ((a[(x and 3)] + 4) * (a[(x and 4)] + 5))) + (((a[(x and 5)] + 6) * (a[(x and 6)] + 7)) + ((a[(x and 7)] + 8) * (a[(x and 0)] + 9))))) + (((((a[(x and 1)] + 10) * (a[(x and 2)] + 11)) + ((a[(x and 3)] + 12) * (a[(x and 4)] + 13))) + (((a[(x and 5)] + 14) * (a[(x and 6)] + 15)) + ((a[(x and 7)] + 16) * (a[(x and 0)] + 17)))) + ((((a[(x and 1)] + 18) * (a[(x and 2)] + 19)) + ((a[(x and 3)] + 20) * (a[(x and 4)] + 21))) + (((a[(x and 5)] + 22) * (a[(x and 6)] + 23)) + ((a[(x and 7)] + 24) * (a[(x and 0)] + 25))))))), a)
}

fun f2(n: Int, x: Int, a: IntArray): Int {
    if (n <= 0) return x
    return f0(n - 1, (((((((a[(x and 2)] + 3) * (a[(x and 3)] + 4)) + ((a[(x and 4)] + 5) * (a[(x and 5)] + 6))) + (((a[(x and 6)] + 7) * (a[(x and 7)] + 8)) + ((a[(x and 0)] + 9) * (a[(x and 1)] + 10)))) + ((((a[(x and 2)] + 11) * (a[(x and 3)] + 12)) + ((a[(x and 4)] + 13) * (a[(x and 5)] + 14))) + (((a[(x and 6)] + 15) * (a[(x and 7)] + 16)) + ((a[(x and 0)] + 17) * (a[(x and 1)] + 18))))) + (((((a[(x and 2)] + 19) * (a[(x and 3)] + 20)) + ((a[(x and 4)] + 21) * (a[(x and 5)] + 22))) + (((a[(x and 6)] + 23) * (a[(x and 7)] + 24)) + ((a[(x and 0)] + 25) * (a[(x and 1)] + 26)))) + ((((a[(x and 2)] + 27) * (a[(x and 3)] + 28)) + ((a[(x and 4)] + 29) * (a[(x and 5)] + 30))) + (((a[(x and 6)] + 31) * (a[(x and 7)] + 32)) + ((a[(x and 0)] + 33) * (a[(x and 1)] + 34)))))) + ((((((a[(x and 2)] + 35) * (a[(x and 3)] + 36)) + ((a[(x and 4)] + 37) * (a[(x and 5)] + 38))) + (((a[(x and 6)] + 39) * (a[(x and 7)] + 40)) + ((a[(x and 0)] + 1) * (a[(x and 1)] + 2)))) + ((((a[(x and 2)] + 3) * (a[(x and 3)] + 4)) + ((a[(x and 4)] + 5) * (a[(x and 5)] + 6))) + (((a[(x and 6)] + 7) * (a[(x and 7)] + 8)) + ((a[(x and 0)] + 9) * (a[(x and 1)] + 10))))) + (((((a[(x and 2)] + 11) * (a[(x and 3)] + 12)) + ((a[(x and 4)] + 13) * (a[(x and 5)] + 14))) + (((a[(x and 6)] + 15) * (a[(x and 7)] + 16)) + ((a[(x and 0)] + 17) * (a[(x and 1)] + 18)))) + ((((a[(x and 2)] + 19) * (a[(x and 3)] + 20)) + ((a[(x and 4)] + 21) * (a[(x and 5)] + 22))) + (((a[(x and 6)] + 23) * (a[(x and 7)] + 24)) + ((a[(x and 0)] + 25) * (a[(x and 1)] + 26))))))), a)
}

fun entry(n: Int, x: Int, a: IntArray): Int {
    return f0(n, x, a)
}
