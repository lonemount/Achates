// achates-fixture
// source: jvm-spec
// feature: ConstNull
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: nullTest
// method: nullNotTest
// method: nullGuard
// method: nullThenFresh
// bound: n in -3..40

package spec

// Twin of the Java file: a null in an array local, tested and overwritten. The local is declared nullable (`IntArray?`). kotlinc
// folds the tests of a `val` that holds the constant null (`nullTest` is `aconst_null`, `astore`, `iconst_1`, and the dead arm of
// `nullGuard` is gone), so `ifnull` and `ifnonnull` are in the Java file only; `nullThenFresh` has no fold.
fun nullTest(): Int {
    val t: IntArray? = null
    return if (t == null) 1 else 0
}

fun nullNotTest(): Int {
    val t: IntArray? = null
    if (t != null) {
        return 5
    }
    return 6
}

fun nullGuard(x: Int): Int {
    val t: IntArray? = null
    if (t == null) {
        return x
    }
    return t[0] + x
}

fun nullThenFresh(n: Int): Int {
    var t: IntArray? = null
    t = IntArray(n)
    return t.size
}
