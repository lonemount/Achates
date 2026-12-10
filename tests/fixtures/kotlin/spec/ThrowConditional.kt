// achates-fixture
// source: jvm-spec
// feature: ThrowConditional
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: checkedStore
// method: divide
// method: clamp
// method: scan
// method: Counter#add(I)V
// method: Counter#addChecked(I)I

package spec

// Twin of the Java file: throw under a condition, return otherwise, with the check before a write, so a failing call changes
// nothing. `checkedStore` has two guards of different classes and then writes an element of a parameter's array; `divide` throws
// its own `ArithmeticException` before the divide-by-zero check of the JVM; `clamp` throws on a bad range; `scan` throws from
// inside a loop; `Counter.add` guards a write to a field of `this`.
fun checkedStore(a: IntArray, i: Int, v: Int): Int {
    if (i < 0) throw IllegalArgumentException("negative index")
    if (i >= a.size) throw ArrayIndexOutOfBoundsException()
    a[i] = v
    return a[i]
}

fun divide(a: Int, b: Int): Int {
    if (b == 0) throw ArithmeticException("zero")
    return a / b
}

fun clamp(x: Int, lo: Int, hi: Int): Int {
    if (lo > hi) throw IllegalArgumentException()
    if (x < lo) return lo
    if (x > hi) return hi
    return x
}

fun scan(a: IntArray) {
    var i = 0
    while (i < a.size) {
        if (a[i] < 0) throw IllegalStateException()
        i++
    }
}

class Counter {
    @JvmField var n: Int = 0

    fun add(d: Int) {
        if (d < 0) throw IllegalArgumentException("negative")
        this.n += d
    }

    fun addChecked(d: Int): Int {
        if (this.n > 1000) throw UnsupportedOperationException()
        this.n += d
        return this.n
    }
}
