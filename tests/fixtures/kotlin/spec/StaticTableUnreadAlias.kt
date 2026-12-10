// achates-fixture
// source: jvm-spec
// feature: StaticTableUnreadAlias
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: cAt(I)I
// method: aAt(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none

package spec

// Twin of the Java file. B names the same array as A and nothing reads B; `aAt` reads A only. Extraction reads every static final
// field of the class whatever is asked for (docs/ir-spec.md 2.7), so the sharing is found and `aAt` is `CLINIT_SIDE_EFFECT`.
// C is reached by nothing else: `cAt` is accepted.
private val A: IntArray = intArrayOf(7, 7)
private val B: IntArray = A
private val C: IntArray = intArrayOf(3, 1, 4)

fun aAt(i: Int): Int = A[i]

fun cAt(i: Int): Int = C[i]
