// achates-fixture
// source: pitfall
// feature: PitRemMinLong
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:min-div-minus-one@long

package pitfall

// Twin of the Java file. Corner (JVMS 6.5 lrem): MIN % -1 is 0 and does not throw.
fun rem(a: Long, b: Long): Long = a % b
fun remByNegOne(a: Long): Long = a % -1L
fun minRemBy(b: Long): Long = Long.MIN_VALUE % b
