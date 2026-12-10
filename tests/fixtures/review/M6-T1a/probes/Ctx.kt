package review
class Ctx(val n: Int)
context(c: Ctx) fun IntArray?.ctx(i: Int): Int = (this?.size ?: -1) + c.n + i
context(c: Ctx?) fun IntArray.ctxN(i: Int): Int = size + (c?.n ?: 0) + i
context(c: UInt) fun Int.ug(x: Int): Int = this + c.toInt() + x
