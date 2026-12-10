// achates-fixture
// source: jvm-spec
// feature: CallReturnsArray
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations
// method: make
// bound: n in -3..40
// method: copyOf
// method: useMade
// bound: n in -3..40
// method: makeAndSet
// bound: n in -3..40
// method: chain
// bound: n in -3..40
// method: keep
// bound: n in -3..40
// method: twoCalls
// bound: n in -3..40
// method: viaCopy

package spec

// Twin of the Java file: a function that returns an `IntArray`, called, read, written, returned and moved into a row of a
// parameter. No `grid`: kotlinc has no `multianewarray` (`Array(r) { IntArray(c) }` is `anewarray` with null rows, which is
// `NULL_ELEMENTS`, `docs/ir-spec.md` section 7).
fun make(n: Int, v: Int): IntArray {
    val t = IntArray(n)
    for (i in 0 until n) {
        t[i] = v
    }
    return t
}

fun copyOf(a: IntArray): IntArray {
    val r = IntArray(a.size)
    for (i in a.indices) {
        r[i] = a[i]
    }
    return r
}

fun useMade(n: Int): Int {
    val t = make(n, 3)
    var s = 0
    for (i in 0 until n) {
        s += t[i]
    }
    return s + t.size
}

fun makeAndSet(n: Int): IntArray {
    val t = make(n, 0)
    t[0] = 9
    return t
}

fun chain(n: Int): IntArray = make(n, 5)

fun keep(m: Array<IntArray>, n: Int) {
    m[0] = make(n, 1)
}

fun twoCalls(n: Int): Int {
    val a = make(n, 1)
    val b = copyOf(a)
    b[0] = 7
    return a[0] + b[0] + a.size
}

fun viaCopy(a: IntArray): Int {
    val c = copyOf(a)
    c[0] += 1
    return c[0] + a[0]
}
