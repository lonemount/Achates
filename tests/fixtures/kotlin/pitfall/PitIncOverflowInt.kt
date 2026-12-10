// achates-fixture
// source: pitfall
// feature: PitIncOverflowInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@int

package pitfall

// Twin of the Java file. Pitfall: `iinc` wraps at MAX and MIN. Loop-free: the loop-counter half is PitLoopCounterOverflow.
// `x++`, `x--`, `x += 127` and `x += -128` use the byte delta of `iinc`; `x += 1000` and `x += -32768` use `wide iinc`. A Kotlin
// parameter cannot be assigned, so each function works on a `var` copy.
fun incr(p: Int): Int { var x = p; x++; return x }
fun decr(p: Int): Int { var x = p; x--; return x }
fun postIncr(p: Int): Int { var x = p; return x++ }
fun incrMax(p: Int): Int { var x = p; x += 127; return x }
fun incrMin(p: Int): Int { var x = p; x += -128; return x }
fun incrWide(p: Int): Int { var x = p; x += 1000; return x }
fun decrWide(p: Int): Int { var x = p; x += -32768; return x }
fun incrTwice(p: Int): Int { var x = p; x++; x++; return x }
