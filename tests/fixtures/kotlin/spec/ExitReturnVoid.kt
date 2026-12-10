// achates-fixture
// source: jvm-spec
// feature: ExitReturnVoid
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: a Unit function compiles to a `void` method and `return`. The array is the output.
fun zeroFirst(a: IntArray) {
    a[0] = 0
}

fun fillAll(a: IntArray, v: Int) {
    var i = 0
    while (i < a.size) {
        a[i] = v
        i++
    }
}

fun noopArray(a: IntArray) {
}

fun noopScalar(x: Int) {
}

fun earlyReturn(a: IntArray, i: Int) {
    if (i < 0) {
        return
    }
    if (i >= a.size) {
        return
    }
    a[i] = 1
}

fun firstMatch(a: IntArray, n: Int) {
    var i = 0
    while (i < a.size) {
        if (a[i] == n) {
            return
        }
        a[i] = n
        i++
    }
}

fun twoArrays(a: IntArray, b: LongArray) {
    a[0] = 1
    b[0] = 2L
}
