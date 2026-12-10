// achates-fixture
// source: tricky-source
// feature: KtElvis
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:elvis, rule:nonnull-params
// method: lenOr
// method: firstOr
// method: lenChain
// method: cellOr
// method: sumOr
// method: writeOr
// method: arrays
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: tricky:elvis, rule:merge-paths
// method: fresh
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: tricky:elvis, rule:merge-paths

package tricky

// `a ?: b` on a nullable parameter. kotlinc writes `aload a; dup; ifnonnull L; pop; <b>; L:` (or `ifnull` for a scalar result), so the
// test is on the local's own reference and the non-null arm holds the tested value. By docs/ownership.md section 4 ("The two null
// refinements") a nullable parameter starts as the maybe-null binding M(P(k)), the test refines its whole copy group to Ref(P(k)) in the
// non-null arm, and a use after it is not a maybe-null use. So `lenOr`, `lenChain` (scalar results), `firstOr`, `cellOr`, `sumOr` and
// `writeOr` (an early `return` or the value of the elvis bound to a local) are ACCEPT. The model must behave as the JVM on a null
// argument (the harness passes null for a parameter the IR marks nullable) and on a present one, writes included.
//
// `arrays` and `fresh` join the tested parameter with another reference on the value of the elvis (`b`, a second parameter, and a fresh
// `IntArray(4)`): at the join the stack entry is stored to a temporary whose binding is the join of Ref(P(0)) with Ref(P(1)) or with
// Ref(A(s)), two paths (section 4, "Join"); the use `.size` of it is AMBIGUOUS_PATH (rule `merge-paths`). No sharing is shown by a run,
// so the evidence is `none`.

class Cell(@JvmField var v: Int) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Cell = Cell(seed)
    }
}

fun lenOr(a: IntArray?, d: Int): Int = a?.size ?: d

fun firstOr(a: IntArray?, d: Int): Int {
    val b = a ?: return d
    return if (b.size == 0) d else b[0]
}

fun lenChain(a: IntArray?, b: IntArray?): Int = a?.size ?: b?.size ?: 0

fun cellOr(c: Cell?, d: Int): Int {
    val k = c ?: return d
    return k.v
}

fun arrays(a: IntArray?, b: IntArray): Int = (a ?: b).size

fun fresh(a: IntArray?): Int = (a ?: IntArray(4)).size

fun sumOr(a: IntArray?, n: Int): Int {
    val b = a ?: return -1
    var s = 0
    var i = 0
    while (i < n && i < b.size) {
        s += b[i]
        i++
    }
    return s
}

fun writeOr(a: IntArray?, i: Int, v: Int): Int {
    val b = a ?: return 0
    b[i] = v
    return b[i]
}
