// achates-fixture
// source: tricky-source
// feature: ArrBubbleSort
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:nested-loops-array, pitfall:signed-bytes, pitfall:char-width, pitfall:compare-signed

package tricky

// Twin of the Java file. Byte compares as signed, Char as unsigned (a `Char` comparison is an int comparison of the
// two codes), Long over 64 bits. The nested `for` loops of Java are `while` loops here.
fun sort(a: IntArray) {
    var i = 0
    while (i < a.size - 1) {
        var j = 0
        while (j < a.size - 1 - i) {
            if (a[j] > a[j + 1]) {
                val t = a[j]
                a[j] = a[j + 1]
                a[j + 1] = t
            }
            j++
        }
        i++
    }
}

fun sortDescending(a: IntArray) {
    var i = 0
    while (i < a.size - 1) {
        var j = 0
        while (j < a.size - 1 - i) {
            if (a[j] < a[j + 1]) {
                val t = a[j]
                a[j] = a[j + 1]
                a[j + 1] = t
            }
            j++
        }
        i++
    }
}

fun sortBySubtraction(a: IntArray) {
    var i = 0
    while (i < a.size - 1) {
        var j = 0
        while (j < a.size - 1 - i) {
            if (a[j] - a[j + 1] > 0) {
                val t = a[j]
                a[j] = a[j + 1]
                a[j + 1] = t
            }
            j++
        }
        i++
    }
}

fun sortBytes(a: ByteArray) {
    var i = 0
    while (i < a.size - 1) {
        var j = 0
        while (j < a.size - 1 - i) {
            if (a[j] > a[j + 1]) {
                val t = a[j]
                a[j] = a[j + 1]
                a[j + 1] = t
            }
            j++
        }
        i++
    }
}

fun sortChars(a: CharArray) {
    var i = 0
    while (i < a.size - 1) {
        var j = 0
        while (j < a.size - 1 - i) {
            if (a[j] > a[j + 1]) {
                val t = a[j]
                a[j] = a[j + 1]
                a[j + 1] = t
            }
            j++
        }
        i++
    }
}

fun sortLongs(a: LongArray) {
    var i = 0
    while (i < a.size - 1) {
        var j = 0
        while (j < a.size - 1 - i) {
            if (a[j] > a[j + 1]) {
                val t = a[j]
                a[j] = a[j + 1]
                a[j + 1] = t
            }
            j++
        }
        i++
    }
}

fun sortFlag(a: IntArray): Int {
    var passes = 0
    var swapped = true
    while (swapped) {
        swapped = false
        passes++
        var j = 0
        while (j < a.size - 1) {
            if (a[j] > a[j + 1]) {
                val t = a[j]
                a[j] = a[j + 1]
                a[j + 1] = t
                swapped = true
            }
            j++
        }
    }
    return passes
}

fun sortSwaps(a: IntArray): Int {
    var swaps = 0
    var i = 0
    while (i < a.size - 1) {
        var j = 0
        while (j < a.size - 1 - i) {
            if (a[j] > a[j + 1]) {
                val t = a[j]
                a[j] = a[j + 1]
                a[j + 1] = t
                swaps++
            }
            j++
        }
        i++
    }
    return swaps
}

fun isSorted(a: IntArray): Boolean {
    var i = 1
    while (i < a.size) {
        if (a[i - 1] > a[i]) {
            return false
        }
        i++
    }
    return true
}
