// achates-fixture
// source: ownership-rule
// feature: OwnDispatchFinalMethod
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch, rule:type-classes
// method: run
// method: viaNew
// method: Gauge#<init>(I)V
// method: Gauge#read()I
// method: Gauge#raise(I)V

package ownership

// Twin of the Java file: a member `fun` is final in Kotlin unless it says `open`, so `read` and `raise` are final methods of an
// `open class` that nothing extends. The call is `dispatch: exact` (docs/ir-spec.md L34, step 2) and the method lists
// `closed_world` because it names a leaf class (docs/ownership.md section 6, `dispatch`).
fun run(g: Gauge, d: Int): Int {
    g.raise(d)
    return g.read()
}

fun viaNew(d: Int): Int {
    val g = Gauge(d)
    g.raise(1)
    return g.read()
}

open class Gauge(@JvmField var level: Int) {
    fun read(): Int = level

    fun raise(d: Int) {
        level += d
    }

    companion object {
        @JvmStatic
        fun gen(seed: Int): Gauge = Gauge(seed * 4 - 5)
    }
}
