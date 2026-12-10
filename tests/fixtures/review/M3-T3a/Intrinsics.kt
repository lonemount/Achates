// achates-fixture
// source: promoted:review-M3-T3a
// feature: Intrinsics
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params
// method: total([I)I
// method: rows([[II)I
// method: fill([[II)V
// method: bang([I)I
// method: pick([II)I
// verdict: ACCEPT
// evidence: diff+monitor
//
// covers: rule:null-elements
// method: pickTested([II)I
// verdict: ACCEPT
// evidence: diff+monitor
//
// covers: rule:null-elements
package review

// Reviewer fixture (M3-T3a, question 4 of the request, the Kotlin part). kotlinc writes Intrinsics.checkNotNullParameter
// for every array parameter and Intrinsics.checkNotNull for `!!`; docs/ir-spec.md L29 makes each a check.nonnull, and
// docs/ownership.md's rule `nonnull-params` makes a check.nonnull of a Ref binding a no-op (`total`, `rows`, `fill`,
// `bang`) and of a maybe-null binding `M((P(0)))` a refinement since M6-T1a's text (section 4): `pick` (the `!!` of a value that is a or null)
// and `pickTested` (the same value tested against null) are accepted. run.sh judges this file under --deep or with KOTLIN_LIB set.

fun total(a: IntArray): Int {
    var s = 0
    for (x in a) s += x
    return s
}

fun rows(m: Array<IntArray>, i: Int): Int {
    val r = m[i]
    return r[0]
}

fun fill(m: Array<IntArray>, i: Int) {
    m[i] = IntArray(3)
}

fun bang(a: IntArray): Int {
    val t: IntArray? = a
    return t!![0]
}

fun pick(a: IntArray, c: Int): Int {
    val t: IntArray? = if (c and 1 == 0) a else null
    return t!![0]
}

fun pickTested(a: IntArray, c: Int): Int {
    val t: IntArray? = if (c and 1 == 0) a else null
    if (t == null) return 0
    return t[0]
}
