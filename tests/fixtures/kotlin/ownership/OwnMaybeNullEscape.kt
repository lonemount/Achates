// achates-fixture
// source: ownership-rule
// feature: OwnMaybeNullEscape
// compilers: kotlinc
// milestone: M6
// method: first
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:callee-models
// method: sameGroup
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params, rule:null-elements
// method: storeMaybe
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:nonnull-params, rule:null-elements

package ownership

// Twin of the Java file, for the two parts that Kotlin can write with a stable verdict (M6-T1e). A maybe-null local cannot be passed to a parameter of type
// `IntArray` without `!!`, which refines it (`sameGroup`: `u` is in the group of `t`, so the test of `t` has refined it and the `check.nonnull` of `u` is a no-op);
// and a function that returns `IntArray?` gets a nullable return from the metadata (M6-T1b, M6-T1c) and is then accepted, so it is no fixture of this rule.
// `storeMaybe` stores a local that is a fresh array or `null` into a row: no flag admits it (docs/ownership.md section 5.0, "array row").
fun first(x: IntArray): Int = x[0]

fun sameGroup(a: IntArray, c: Boolean): Int {
    val t = if (c) a else null
    val u = t
    return if (t != null) first(u!!) else 0
}

fun storeMaybe(m: Array<IntArray?>, n: Int) {
    var t: IntArray? = null
    if (n > 0) {
        t = IntArray(n)
    }
    m[0] = t
}
