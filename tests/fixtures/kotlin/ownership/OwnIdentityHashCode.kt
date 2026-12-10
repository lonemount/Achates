// achates-fixture
// source: ownership-rule
// feature: OwnIdentityHashCode
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: OwnIdentityHashCodeDriver#run
// covers: rule:identity
// method: sameHash
// method: hash

package ownership

// Twin of the Java file: `System.identityHashCode(a)` is the object's identity as a number.
fun sameHash(a: IntArray, b: IntArray): Boolean = System.identityHashCode(a) == System.identityHashCode(b)

fun hash(a: IntArray): Int = System.identityHashCode(a)

object OwnIdentityHashCodeDriver {
    @JvmStatic
    fun run(shared: Boolean): Int {
        val x = intArrayOf(1, 2, 3)
        val y = if (shared) x else x.copyOf()
        val h = hash(x)
        return if (sameHash(x, y) && h == hash(x)) 1 else 0
    }
}
