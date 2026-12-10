// achates-fixture
// source: ownership-rule
// feature: MutualBoundCheckedLongPast
// compilers: kotlinc
// milestone: M12
// covers: rule:fixpoint-block
// method: a(III[I)I
// verdict: REJECT
// reason: FIXPOINT_BLOCK
// evidence: none
// method: entry(III[I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none

package ownership

// Two methods that call each other; `a` holds 6 statements, each an expression of 35 terms; 60 divisions in all and the other terms array reads or plain. `entry` is outside.
fun a(n: Int, x0: Int, d: Int, a: IntArray): Int {
    if (n <= 0) return x0
    var x = x0
    var dd = (d or 1)
    x = ((((((x / dd + 1) * (x / dd + 2)) + ((x / dd + 3) * (x / dd + 4))) + (((x / dd + 5) * (x / dd + 6)) + ((x / dd + 7) * (x / dd + 8)))) - ((((x / dd + 9) * (x / dd + 10)) + ((a[(x and 2)] * 11) * (x + 12))) - (((a[(x and 4)] * 13) * (x + 14)) - ((a[(x and 6)] * 15) xor ((x + 16) + (a[(x and 0)] * 17)))))) xor (((((x + 18) + (a[(x and 2)] * 19)) * ((x + 20) + (a[(x and 4)] * 21))) xor (((x + 22) + (a[(x and 6)] * 23)) xor ((x + 24) - ((a[(x and 0)] * 25) * (x + 26))))) + ((((a[(x and 2)] * 27) * (x + 28)) + ((a[(x and 4)] * 29) * (x + 30))) - (((a[(x and 6)] * 31) * (x + 32)) - ((a[(x and 0)] * 33) xor ((x + 34) + (a[(x and 2)] * 35)))))))
    x = ((((((x / dd + 2) * (x / dd + 3)) + ((x / dd + 4) * (x / dd + 5))) + (((x / dd + 6) * (x / dd + 7)) + ((x / dd + 8) * (x / dd + 9)))) - ((((x / dd + 10) * (x / dd + 11)) + ((a[(x and 2)] * 12) * (x + 13))) - (((a[(x and 4)] * 14) * (x + 15)) - ((a[(x and 6)] * 16) xor ((x + 17) + (a[(x and 0)] * 18)))))) xor (((((x + 19) + (a[(x and 2)] * 20)) * ((x + 21) + (a[(x and 4)] * 22))) xor (((x + 23) + (a[(x and 6)] * 24)) xor ((x + 25) - ((a[(x and 0)] * 26) * (x + 27))))) + ((((a[(x and 2)] * 28) * (x + 29)) + ((a[(x and 4)] * 30) * (x + 31))) - (((a[(x and 6)] * 32) * (x + 33)) - ((a[(x and 0)] * 34) xor ((x + 35) + (a[(x and 2)] * 36)))))))
    x = ((((((x / dd + 3) * (x / dd + 4)) + ((x / dd + 5) * (x / dd + 6))) + (((x / dd + 7) * (x / dd + 8)) + ((x / dd + 9) * (x / dd + 10)))) - ((((x / dd + 11) * (x / dd + 12)) + ((a[(x and 2)] * 13) * (x + 14))) - (((a[(x and 4)] * 15) * (x + 16)) - ((a[(x and 6)] * 17) xor ((x + 18) + (a[(x and 0)] * 19)))))) xor (((((x + 20) + (a[(x and 2)] * 21)) * ((x + 22) + (a[(x and 4)] * 23))) xor (((x + 24) + (a[(x and 6)] * 25)) xor ((x + 26) - ((a[(x and 0)] * 27) * (x + 28))))) + ((((a[(x and 2)] * 29) * (x + 30)) + ((a[(x and 4)] * 31) * (x + 32))) - (((a[(x and 6)] * 33) * (x + 34)) - ((a[(x and 0)] * 35) xor ((x + 36) + (a[(x and 2)] * 37)))))))
    x = ((((((x / dd + 4) * (x / dd + 5)) + ((x / dd + 6) * (x / dd + 7))) + (((x / dd + 8) * (x / dd + 9)) + ((x / dd + 10) * (x / dd + 11)))) - ((((x / dd + 12) * (x / dd + 13)) + ((a[(x and 2)] * 14) * (x + 15))) - (((a[(x and 4)] * 16) * (x + 17)) - ((a[(x and 6)] * 18) xor ((x + 19) + (a[(x and 0)] * 20)))))) xor (((((x + 21) + (a[(x and 2)] * 22)) * ((x + 23) + (a[(x and 4)] * 24))) xor (((x + 25) + (a[(x and 6)] * 26)) xor ((x + 27) - ((a[(x and 0)] * 28) * (x + 29))))) + ((((a[(x and 2)] * 30) * (x + 31)) + ((a[(x and 4)] * 32) * (x + 33))) - (((a[(x and 6)] * 34) * (x + 35)) - ((a[(x and 0)] * 36) xor ((x + 37) + (a[(x and 2)] * 38)))))))
    x = ((((((x / dd + 5) * (x / dd + 6)) + ((x / dd + 7) * (x / dd + 8))) + (((x / dd + 9) * (x / dd + 10)) + ((x / dd + 11) * (x / dd + 12)))) - ((((x / dd + 13) * (x / dd + 14)) + ((a[(x and 2)] * 15) * (x + 16))) - (((a[(x and 4)] * 17) * (x + 18)) - ((a[(x and 6)] * 19) xor ((x + 20) + (a[(x and 0)] * 21)))))) xor (((((x + 22) + (a[(x and 2)] * 23)) * ((x + 24) + (a[(x and 4)] * 25))) xor (((x + 26) + (a[(x and 6)] * 27)) xor ((x + 28) - ((a[(x and 0)] * 29) * (x + 30))))) + ((((a[(x and 2)] * 31) * (x + 32)) + ((a[(x and 4)] * 33) * (x + 34))) - (((a[(x and 6)] * 35) * (x + 36)) - ((a[(x and 0)] * 37) xor ((x + 38) + (a[(x and 2)] * 39)))))))
    x = ((((((x / dd + 6) * (x / dd + 7)) + ((x / dd + 8) * (x / dd + 9))) + (((x / dd + 10) * (x / dd + 11)) + ((x / dd + 12) * (x / dd + 13)))) - ((((x / dd + 14) * (x / dd + 15)) + ((a[(x and 2)] * 16) * (x + 17))) - (((a[(x and 4)] * 18) * (x + 19)) - ((a[(x and 6)] * 20) xor ((x + 21) + (a[(x and 0)] * 22)))))) xor (((((x + 23) + (a[(x and 2)] * 24)) * ((x + 25) + (a[(x and 4)] * 26))) xor (((x + 27) + (a[(x and 6)] * 28)) xor ((x + 29) - ((a[(x and 0)] * 30) * (x + 31))))) + ((((a[(x and 2)] * 32) * (x + 33)) + ((a[(x and 4)] * 34) * (x + 35))) - (((a[(x and 6)] * 36) * (x + 37)) - ((a[(x and 0)] * 38) xor ((x + 39) + (a[(x and 2)] * 40)))))))
    return b(n - 1, x, d, a)
}

fun b(n: Int, x: Int, d: Int, a: IntArray): Int {
    if (n <= 0) return x
    return a(n - 1, x + 1, d, a)
}

fun entry(n: Int, x: Int, d: Int, a: IntArray): Int {
    return a(n, x, d, a)
}
