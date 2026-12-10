// achates-fixture
// source: ownership-rule
// feature: OwnClinitLoopModeled
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: read(I)I

package ownership

// Twin of the Java file: the initializer fills the table in a loop that calls `Math.abs` (the constructor with an initializer lambda is
// inline: a counted loop, a backward branch, and the call). Both are outside L38.3's closed list, so the reader is `CLINIT_SIDE_EFFECT`.
private val T = IntArray(8) { Math.abs(it - 4) }

fun read(i: Int): Int = T[i]
