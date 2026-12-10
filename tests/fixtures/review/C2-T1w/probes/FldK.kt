// C2-T1w review probe (F2), not a fixture of the suite: Fld.java's Kotlin twin. Two fields of one class whose Lean
// spellings are one, beside a loop whose block is far within the bound.
class FldK(@JvmField val sorry: Int, @JvmField val so_rry: Int)

fun getK(f: FldK): Int = f.sorry + f.so_rry

fun runK(n: Int): Int {
    var s = 0
    var i = 0
    while (i < n) {
        if ((i and 1) == 0) s += i
        s = s xor 3
        i++
    }
    return s
}
