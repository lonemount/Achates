package rd
class C0(val n: Int)
context(C0) fun IntArray?.cr(i: Int): Int = (this?.size ?: -1) + i
