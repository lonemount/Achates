// achates-fixture
// source: jvm-spec
// feature: IntShift
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: ishl, ishr, iushr on Int with a variable count, including counts outside 0..31 (only the low five bits of
// the count are used) and negative counts. `shl`, `shr` and `ushr` call the infix `Int.shl`, `Int.shr` and `Int.ushr`.
fun shl(a: Int, n: Int): Int = a shl n
fun shr(a: Int, n: Int): Int = a shr n
fun ushr(a: Int, n: Int): Int = a ushr n
fun shlTwice(a: Int, n: Int, m: Int): Int = (a shl n) shl m
fun rotl(a: Int, n: Int): Int = (a shl n) or (a ushr -n)
fun rotr(a: Int, n: Int): Int = (a ushr n) or (a shl -n)
fun shiftOfSum(a: Int, n: Int, m: Int): Int = a shr (n + m)
