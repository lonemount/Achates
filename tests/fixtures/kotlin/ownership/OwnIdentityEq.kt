// achates-fixture
// source: ownership-rule
// feature: OwnIdentityEq
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: OwnIdentityEqDriver#run
// covers: rule:identity
// method: same
// method: pick

package ownership

// Twin of the Java file: `a === b` on two arrays compares identity (`if_acmpne`/`if_acmpeq` with no `null` operand). Kotlin's `==`
// would call `equals`, so the referential form is the one that the entry is about.
fun same(a: IntArray, b: IntArray): Boolean = a === b

fun pick(a: IntArray, b: IntArray): Int {
    if (a === b) {
        return 1
    }
    return 0
}

object OwnIdentityEqDriver {
    @JvmStatic
    fun run(shared: Boolean): Int {
        val x = intArrayOf(1, 2, 3)
        val y = if (shared) x else x.copyOf()
        return (if (same(x, y)) 2 else 0) + pick(x, y)
    }
}
