// achates-fixture
// source: ownership-rule
// feature: OwnIdentityObjectHash
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: OwnIdentityObjectHashDriver#run
// covers: rule:identity
// method: sameHash
// method: hash

package ownership

// Twin of the Java file: `hashCode()` of a final class that does not override it resolves to `Object.hashCode()`, the identity hash.
fun sameHash(a: Box, b: Box): Boolean = a.hashCode() == b.hashCode()

fun hash(a: Box): Int = a.hashCode()

class Box {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray = IntArray(4)
}

object OwnIdentityObjectHashDriver {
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
        val h = hash(x)
        return if (sameHash(x, y) && h == hash(x)) 1 else 0
    }
}
