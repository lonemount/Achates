// achates-fixture
// source: jvm-spec
// feature: FieldArray
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: first
// method: at
// method: put
// method: length
// method: sum
// method: replace
// bound: n in -3..40
// method: fillFresh
// bound: n in -3..40
// method: lane
// method: Grid#<init>()V
// method: Grid#<init>(I)V
// bound: len in -3..40
// method: Grid#total()I
// method: Lanes#<init>(I)V
// bound: len in -3..40
// method: Lanes#<init>()V

package spec

// Twin of the Java file, without the two-dimensional field: Kotlin has no `multianewarray`, and `Array(2) { IntArray(3) }`
// is `anewarray` with null rows (`NULL_ELEMENTS`), so a class with such a field has no accepted constructor here. A field
// of an array type: `getfield` gives the array, an element access reads or writes it in place, `putfield` of a fresh
// array moves the new array into the field, and the constructors assign every array field before they return.
fun first(g: Grid): Int = g.w[0]

fun at(g: Grid, i: Int): Int = g.w[i]

fun put(g: Grid, i: Int, v: Int) {
    g.w[i] = v
}

fun length(g: Grid): Int = g.w.size

fun sum(g: Grid): Int {
    var s = 0
    var i = 0
    while (i < g.w.size) {
        s += g.w[i]
        i++
    }
    return s
}

fun replace(g: Grid, n: Int) {
    g.w = IntArray(n)
}

fun fillFresh(g: Grid, n: Int) {
    g.w = IntArray(n)
    g.n = n
    var i = 0
    while (i < n) {
        g.w[i] = i * i
        i++
    }
}

fun lane(l: Lanes, i: Int): Long = l.big[i] + l.small[i] + (if (l.on[i]) 1 else 0)

class Grid(len: Int) {
    @JvmField var w: IntArray = IntArray(len)
    @JvmField var n: Int = len

    constructor() : this(4)

    fun total(): Int = this.w.size + this.n
}

class Lanes(len: Int) {
    @JvmField var big: LongArray = LongArray(len)
    @JvmField var small: ByteArray = ByteArray(len)
    @JvmField var on: BooleanArray = BooleanArray(len)

    constructor() : this(2)
}
