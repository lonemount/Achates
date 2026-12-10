// achates-fixture
// source: ownership-rule
// feature: OwnClinitWritesOtherStatic
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: read(I)I

package ownership

// Twin of the Java file: `<clinit>` writes `Sink.hits`, a static field of another class (`@JvmField` in an `object` is a static field of
// the class). Kotlin has no assignment expression, and an inline lambda would leave a `nop` that L38.3 also refuses, so the write is
// the increment `Sink.hits++` inside the array literal: a `putstatic` (and a `getstatic`) that names a class other than D.
object Sink {
    @JvmField
    var hits: Int = 0
}

private val T = intArrayOf(Sink.hits++, 2)

fun read(i: Int): Int = T[i]
