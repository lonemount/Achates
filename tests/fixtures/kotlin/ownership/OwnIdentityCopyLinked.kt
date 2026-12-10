// achates-fixture
// source: ownership-rule
// feature: OwnIdentityCopyLinked
// compilers: kotlinc
// milestone: M6
// covers: rule:identity, rule:callee-models
// method: copyThenSame([I[II)Z
// verdict: REJECT
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: OwnIdentityCopyLinkedDriver#run
// method: compareFirst([I[II)I
// verdict: REJECT
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: OwnIdentityCopyLinkedDriver#runFirst
// method: copyOnly([I[II)V
// verdict: ACCEPT
// evidence: diff+monitor

package ownership

// Twin of the Java file: a caller that only the identity row of step 3 refuses (`a === b` is `if_acmpne` with no `null` operand,
// L37), whose `System.arraycopy` between two `int[]` operands links because step 3's analysis exists (docs/ir-spec.md 7.2, E2 item 3).
// Its one reason is `IDENTITY`. `copyOnly` is the same call with no comparison.
fun copyThenSame(a: IntArray, b: IntArray, n: Int): Boolean {
    System.arraycopy(a, 0, b, 0, n)
    return a === b
}

fun compareFirst(a: IntArray, b: IntArray, n: Int): Int {
    if (a === b) {
        return 0
    }
    System.arraycopy(a, 0, b, 0, n)
    return 1
}

fun copyOnly(a: IntArray, b: IntArray, n: Int) {
    System.arraycopy(a, 0, b, 0, n)
}

object OwnIdentityCopyLinkedDriver {
    @JvmStatic
    fun run(shared: Boolean): Int {
        val x = intArrayOf(1, 2, 3)
        val y = if (shared) x else x.copyOf()
        return if (copyThenSame(x, y, 2)) 1 else 0
    }

    @JvmStatic
    fun runFirst(shared: Boolean): Int {
        val x = intArrayOf(1, 2, 3)
        val y = if (shared) x else x.copyOf()
        return compareFirst(x, y, 2)
    }
}
