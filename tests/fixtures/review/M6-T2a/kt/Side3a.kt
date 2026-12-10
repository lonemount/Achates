// Reviewer probe for M6-T2a, step 0, round 3 (plan/M6-tasks.md, KU3 part (b), KU5's sentence 3): a public function whose only
// platform call is L29's checkNotNullParameter and whose result is a read of an extracted constant (M5, L38: a static final
// int[] of its own class, built by an initializer in L38.3's grammar). tools/Forms3a.java runs it on the pinned JVM with the
// harness's loader after the program's own code has defined a class named kotlin.jvm.internal.Intrinsics with
// Lookup.defineClass (the r2 note's `inject` form), whose checkNotNullParameter behaves as the pinned one on what it is given
// and also writes T[0]. Compiled with the pinned kotlinc and the fixture flags; not a fixture (no marker).
package review

@JvmField val T = intArrayOf(7)

fun g(x: IntArray): Int = T[0]
