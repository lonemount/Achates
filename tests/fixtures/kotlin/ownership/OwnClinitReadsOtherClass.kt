// achates-fixture
// source: ownership-rule
// feature: OwnClinitReadsOtherClass
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: read(I)I

package ownership

// Twin of the Java file: `<clinit>` reads `Other.seed`, a `var` of an `object` that is a static field of another class and not a
// constant. A `getstatic` that names a class other than D is outside L38.3's closed list.
object Other {
    @JvmField
    var seed: Int = 5
}

private val T = intArrayOf(Other.seed, 2)

fun read(i: Int): Int = T[i]
