// achates-fixture
// source: jvm-spec
// feature: LongArith
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: ladd, lsub, lmul, lneg on Long, one function each.
fun add(a: Long, b: Long): Long = a + b
fun sub(a: Long, b: Long): Long = a - b
fun mul(a: Long, b: Long): Long = a * b
fun neg(a: Long): Long = -a
