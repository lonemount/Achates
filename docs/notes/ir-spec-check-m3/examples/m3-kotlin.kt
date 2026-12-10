package p

fun total(a: IntArray): Int {
    var s = 0
    for (x in a) {
        s += x
    }
    return s
}

fun size(a: IntArray?): Int = a!!.size
