// achates-fixture
// source: pitfall
// feature: PitAddOverflowInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@int

package pitfall

// Twin of the Java file. Pitfall: Int addition wraps modulo 2^32; Rust's `+` panics (debug) or needs wrapping_add.
// The constant forms `x + 1` (MAX + 1 == MIN) and `x + MAX` are there beside the two-parameter sum.
fun add(a: Int, b: Int): Int = a + b
fun addOne(a: Int): Int = a + 1
fun addMax(a: Int): Int = a + Int.MAX_VALUE
fun addMin(a: Int): Int = a + Int.MIN_VALUE
fun sum3(a: Int, b: Int, c: Int): Int = a + b + c
