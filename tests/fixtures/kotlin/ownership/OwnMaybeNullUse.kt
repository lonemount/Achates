// achates-fixture
// source: ownership-rule
// feature: OwnMaybeNullUse
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params, rule:null-elements
// method: may
// method: testedFirst
// bound: n in -3..40

package ownership
// Twin of the Java file (accepted, M6-T1e): `t!!` is `check.nonnull`, which refines the maybe-null local `t` (docs/ownership.md section 4, "The two null refinements").
fun may(a: IntArray, c: Boolean): Int {
    val t = if (c) a else null
    return t!![0]
}

fun testedFirst(n: Int): Int {
    var t: IntArray? = null
    if (n > 0) {
        t = IntArray(n)
    }
    return if (t == null) 0 else t[0]
}
