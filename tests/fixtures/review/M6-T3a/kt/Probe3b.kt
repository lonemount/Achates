package review

interface IC { companion object { val x = 1 ; const val C = 2 ; val arr = intArrayOf(1) } }
class Lz { companion object { val x by lazy { 5 } } ; fun readX(): Int = x }
class Cmp { companion object : Comparator<Int> { override fun compare(a: Int, b: Int): Int = a - b ; val x = 6 } ; fun readX(): Int = x }
class Ov { @JvmOverloads fun f(a: Int, b: Int = 2): Int = a + b }
class Ex(msg: String = "x") : Exception(msg)
class K1b { companion object { const val C = 5 ; val x = 1 ; @JvmField val arr = intArrayOf(1, 2) } }
class Reader { fun c(): Int = K1b.C ; fun x(): Int = K1b.x ; fun arr(): Int = K1b.arr[0] ; fun icx(): Int = IC.x ; fun icc(): Int = IC.C ; fun ica(): Int = IC.arr[0] }
fun callOv(o: Ov): Int = o.f(1)
fun mkEx(): Ex = Ex()
