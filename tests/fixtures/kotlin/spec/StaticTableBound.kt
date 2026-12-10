// achates-fixture
// source: jvm-spec
// feature: StaticTableBound
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics

package spec

// Twin of the Java file for the accepted one-dimensional case. The bound of docs/ir-spec.md L38.3 is N = 1024 elements over the
// allocation instructions of one initializer: the two arrays below are 512 + 512 = 1024, exactly N. A Kotlin file has one facade
// class, so the refused cases (N + 1) have no twin, and kotlinc has no source form for `multianewarray`.
private val A = IntArray(512)
private val B = IntArray(512)

fun atA(i: Int): Int = A[i]

fun atB(i: Int): Int = B[i]
