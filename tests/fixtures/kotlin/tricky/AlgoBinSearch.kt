// achates-fixture
// source: tricky-source
// feature: AlgoBinSearch
// compilers: kotlinc
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-binary-search, tricky:loop-zero-iterations, pitfall:overflow@int, rule:params-borrowed

package tricky

// Twin of the Java file (M8-F1).
fun search(a: IntArray, key: Int): Int {
    var lo = 0
    var hi = a.size - 1
    while (lo <= hi) {
        val mid = (lo + hi) ushr 1
        val v = a[mid]
        if (v < key) {
            lo = mid + 1
        } else if (v > key) {
            hi = mid - 1
        } else {
            return mid
        }
    }
    return -(lo + 1)
}

fun searchSafe(a: IntArray, key: Int): Int {
    var lo = 0
    var hi = a.size - 1
    while (lo <= hi) {
        val mid = lo + (hi - lo) / 2
        if (a[mid] < key) {
            lo = mid + 1
        } else if (a[mid] > key) {
            hi = mid - 1
        } else {
            return mid
        }
    }
    return -(lo + 1)
}

fun lowerBound(a: IntArray, key: Int): Int {
    var lo = 0
    var hi = a.size
    while (lo < hi) {
        val mid = (lo + hi) ushr 1
        if (a[mid] < key) {
            lo = mid + 1
        } else {
            hi = mid
        }
    }
    return lo
}

fun searchLong(a: LongArray, key: Long): Int {
    var lo = 0
    var hi = a.size - 1
    while (lo <= hi) {
        val mid = (lo + hi) ushr 1
        val v = a[mid]
        if (v < key) {
            lo = mid + 1
        } else if (v > key) {
            hi = mid - 1
        } else {
            return mid
        }
    }
    return -(lo + 1)
}
