// achates-fixture
// source: pitfall
// feature: PitNullNotAssumedLocal
// compilers: kotlinc
// milestone: M3
// covers: pitfall:null, rule:nonnull-params
// method: viaParam
// verdict: ACCEPT
// evidence: diff+monitor
// method: reassignedUnconditionally
// verdict: ACCEPT
// evidence: diff+monitor
// method: maybeFromParam
// verdict: ACCEPT
// evidence: diff+monitor
// method: maybeFresh
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -3..40
// method: nullTestOfMaybe
// verdict: ACCEPT
// evidence: diff+monitor
// method: nullInLoop
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -3..40

package pitfall

// Twin of the Java file, without `paramNullTest`: a Kotlin `IntArray` is non-null by its type, so `a == null` is a constant false
// that kotlinc folds away (it adds no test the model could keep). The locals are nullable `IntArray?` and are used with `!!`
// (`Intrinsics.checkNotNull`, the IR's `check.nonnull`). `viaParam` is the first accepted one, `Intrinsics.checkNotNullParameter` on the
// parameter being a no-op under `nonnull(a)`. M6-T1e: a `check.nonnull` or a null test of a maybe-null local (`M`, docs/ownership.md section 4,
// "The two null refinements") is admitted, so the four methods that were NULL_ELEMENTS are accepted too; the model throws where the local is null.
// `maybeFresh` and `nullInLoop` take their count from the argument, so the differential run bounds it (docs/fixture-format.md 9.2).
fun viaParam(a: IntArray): Int = a[0]

fun reassignedUnconditionally(a: IntArray): Int {
    var t: IntArray? = null
    t = a
    return t[0]
}

fun maybeFromParam(a: IntArray, c: Boolean): Int {
    var t: IntArray? = a
    if (c) {
        t = null
    }
    return t!![0]
}

fun maybeFresh(n: Int): Int {
    var t: IntArray? = null
    if (n > 0) {
        t = IntArray(n)
    }
    return t!![0]
}

fun nullTestOfMaybe(a: IntArray, c: Boolean): Int {
    val t = if (c) a else null
    if (t != null) {
        return t[0]
    }
    return 0
}

fun nullInLoop(n: Int): Int {
    var t: IntArray? = null
    var i = 0
    while (i < n) {
        t = IntArray(i + 1)
        i++
    }
    return t!!.size
}
