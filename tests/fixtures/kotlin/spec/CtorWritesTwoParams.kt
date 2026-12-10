// achates-fixture
// source: jvm-spec
// feature: CtorWritesTwoParams
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: Sink#<init>([ILspec/Cell;I)V
// method: Sink#<init>([ILspec/Cell;)V
// method: build

package spec

// Twin of the Java file: a primary constructor that writes an array parameter and an object parameter, and a secondary constructor
// that delegates to it with `this(...)` and writes both again (docs/ownership.md section 2, `params-borrowed`; section 5.1).
fun build(out: IntArray, c: Cell, k: Int): Int {
    val a = Sink(out, c, k)
    val b = Sink(out, c)
    return a.count * 31 + b.count + out[0] + c.v + c.w[0]
}

class Cell {
    @JvmField var v: Int = 0
    @JvmField var w: IntArray = IntArray(2)
}

class Sink(out: IntArray, c: Cell, k: Int) {
    @JvmField var log: IntArray = IntArray(3)
    @JvmField var count: Int = k

    init {
        out[0] = k
        c.v = k + out.size
        c.w[0] = k - 1
    }

    constructor(out: IntArray, c: Cell) : this(out, c, 7) {
        out[1] = c.v
        c.w[1] = out[0]
    }
}
