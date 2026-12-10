package rd
class C1(val n: Int)
context(c: C1) val IntArray.cp: Int get() = size + c.n
context(c: C1) var IntArray?.cq: Int
    get() = (this?.size ?: 0) + c.n
    set(v) { this?.set(0, v + c.n) }
context(_: C1) fun anon(a: IntArray?): Int = a?.size ?: 0
class In2(val q: IntArray?) { inner class I3(val r: IntArray?) }
