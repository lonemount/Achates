// achates-fixture
// source: jvm-spec
// feature: NamesOverloadVoid
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: `Unit` functions that overload one name (`clear`, `bump`), and one overload that returns an `Int`. The
// suffix spells a `void` return as `V` (`docs/naming.md`, "Overloads").
fun clear(a: IntArray) {
    for (i in a.indices) {
        a[i] = 0
    }
}

fun clear(a: IntArray, v: Int) {
    for (i in a.indices) {
        a[i] = v
    }
}

fun clear(m: Array<IntArray>) {
    for (i in 0 until m.size) {
        clear(m[i])
    }
}

fun clear(a: LongArray): Int {
    for (i in a.indices) {
        a[i] = 0L
    }
    return a.size
}

fun bump(x: Int) {
}

fun bump(x: Int, y: Long) {
}

fun callAll(a: IntArray, b: IntArray, m: Array<IntArray>, l: LongArray, v: Int): Int {
    clear(a)
    clear(b, v)
    clear(m)
    bump(v)
    bump(v, 3L)
    return clear(l) + v
}
