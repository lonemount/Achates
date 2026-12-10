// achates-fixture
// source: ownership-rule
// feature: OwnCalleeRejected
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: f
// bound: n in -3..40
// covers: rule:null-elements
// method: g
// bound: n in -3..40
// covers: rule:callee-models
// method: h
// bound: n in -3..40
// covers: rule:callee-models

package ownership

// Twin of the Java file (M6-T1e): `f` tests its maybe-null local before it indexes it, which is admitted (docs/ownership.md section 4), so `f` has a model
// and `g` and `h` call it (the facade class is `OwnCalleeRejectedKt`). The rejected callee of this rule is `OwnCalleeRow`.
fun f(n: Int): Int {
    var t: IntArray? = null
    if (n > 0) {
        t = IntArray(n)
    }
    return if (t == null) 0 else t[0]
}

fun g(n: Int): Int = f(n) + 1

fun h(n: Int): Int = g(n) * 2
