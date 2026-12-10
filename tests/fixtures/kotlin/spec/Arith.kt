// achates-fixture
// source: jvm-spec
// feature: Arith
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: iadd, isub, imul, ineg on Int, one function each, with wrap-around at the ends of the range. The id is
// spec.ArithKt#add(II)I.
fun add(a: Int, b: Int): Int = a + b
fun sub(a: Int, b: Int): Int = a - b
fun mul(a: Int, b: Int): Int = a * b
fun neg(a: Int): Int = -a
