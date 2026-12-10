// achates-fixture
// source: ownership-rule
// feature: OwnIdentityNe
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: OwnIdentityNeDriver#run
// covers: rule:identity
// method: differ
// method: pickNe

package ownership

// Twin of the Java file: `a !== b` on two objects of a final class: the same comparison of identity, over objects.
fun differ(a: Box, b: Box): Boolean = a !== b

fun pickNe(a: Box, b: Box): Int {
    if (a !== b) {
        return 1
    }
    return 0
}

class Box {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray = IntArray(4)
}

object OwnIdentityNeDriver {
    @JvmStatic
    fun run(shared: Boolean): Int {
        val x = Box()
        x.x = 5
        val y: Box
        if (shared) {
            y = x
        } else {
            y = Box()
            y.x = 5
        }
        return (if (differ(x, y)) 2 else 0) + pickNe(x, y)
    }
}
