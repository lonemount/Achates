// achates-fixture
// source: pitfall
// feature: PitRemMinInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:min-div-minus-one@int

package pitfall

// Twin of the Java file. Corner (JVMS 6.5 irem): MIN % -1 is 0 and does not throw; the Rust `%` panics on it.
fun rem(a: Int, b: Int): Int = a % b
fun remByNegOne(a: Int): Int = a % -1
fun minRemBy(b: Int): Int = Int.MIN_VALUE % b
