// achates-fixture
// source: ownership-rule
// feature: OwnTypeLeafCtor
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes, rule:field-nonnull, rule:fresh-allocations
// method: makeCtr
// method: ctrSumNew
// method: callsInside
// method: Ctr#<init>(I)V
// method: Ctr#<init>(II)V
// method: Ctr#<init>(IZ)V

package ownership

// Twin of the Java file: a function that builds a leaf-class object with a constructor call and returns it, one that keeps it in a
// local and reads two fields, and one that calls the second, so the callee alone names the leaf class (docs/ownership.md section 8,
// item 7). The constructors assign the array field before they return: `(I)V` allocates two elements, `(II)V` a masked length, and
// `(IZ)V` delegates with `this(...)`.
fun makeCtr(n: Int): Ctr = Ctr(n)

fun ctrSumNew(n: Int): Int {
    val t = Ctr(n)
    return t.n + t.w.size
}

fun callsInside(n: Int): Int = ctrSumNew(n) + 1

open class Ctr {
    @JvmField var n: Int
    @JvmField var w: IntArray

    constructor(n: Int) {
        this.n = n
        this.w = IntArray(2)
    }

    constructor(n: Int, m: Int) {
        this.n = n
        this.w = IntArray(m and 3)
    }

    constructor(n: Int, flag: Boolean) : this(n)
}
