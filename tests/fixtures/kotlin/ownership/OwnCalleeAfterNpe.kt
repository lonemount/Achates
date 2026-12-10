// achates-fixture
// source: ownership-rule
// feature: OwnCalleeAfterNpe
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: f
// bound: n in -3..40
// covers: rule:null-elements
// method: afterNpe
// bound: n in -3..40
// covers: rule:callee-models
// method: dead
// bound: n in -3..40
// covers: rule:callee-models
// method: afterNpeGood
// covers: rule:callee-models

package ownership

// Twin of the Java file: the callees are read from the IR whatever the state at the call. The null local is a `var`, so that
// kotlinc keeps the `!!` and the code after it. M6-T1e: `f` has a model (its test of a maybe-null local is admitted), so all four are accepted.
// The call of a callee that stays rejected is `OwnCalleeRow`'s.

fun f(n: Int): Int {
    var t: IntArray? = null
    if (n > 0) {
        t = IntArray(n)
    }
    return if (t == null) 0 else t[0]
}

fun h(n: Int): Int = n + 1

fun afterNpe(n: Int): Int {
    var r: IntArray? = null
    val v = r!![0]
    return f(n) + v
}

fun afterNpeGood(n: Int): Int {
    var r: IntArray? = null
    val v = r!![0]
    return h(n) + v
}

fun dead(a: IntArray?, n: Int): Int {
    if (a == null) return f(n)
    return a[0]
}
