// achates-fixture
// source: jvm-spec
// feature: CallCha
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch
// method: areaOf
// method: areaNew
// method: cellsOf
// method: grow
// method: callsInside
// method: Sq#<init>(I)V
// method: Sq#area()I
// method: Sq#cells()[I
// method: Sq#grow(I)V

package spec

// Twin of the Java file: `open fun` members of an `open class` that nothing extends, called with the receiver as a parameter, as an
// object that the function made, with a fresh array as the result, and from a function that names no leaf class itself. Every
// call is `dispatch: cha` and the manifests list `closed_world`.
fun areaOf(q: Sq): Int = q.area()

fun areaNew(s: Int): Int {
    val q = Sq(s)
    return q.area()
}

fun cellsOf(q: Sq): IntArray = q.cells()

fun grow(q: Sq, d: Int): Int {
    q.grow(d)
    return q.area()
}

fun callsInside(s: Int): Int = areaNew(s) + 1

open class Sq(@JvmField var s: Int) {
    open fun area(): Int = s * s

    open fun cells(): IntArray {
        val r = IntArray(s)
        for (i in 0 until s) {
            r[i] = i
        }
        return r
    }

    open fun grow(d: Int) {
        s += d
    }

    companion object {
        @JvmStatic
        fun gen(seed: Int): Sq = Sq(seed + 2)
    }
}
