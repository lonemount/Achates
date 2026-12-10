// achates-fixture
// source: pitfall
// feature: PitBooleanArray
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:boolean-array
// method: primesUpTo
// bound: n in -3..120
// method: same
// method: markPositive
// method: orIn
// method: asInt
// method: countTrue
// method: toBits
// method: negateAll
// method: storeThenLoad
// method: storeFalseThenLoad
// method: fromComparison

package pitfall

// Twin of the Java file. BooleanArray is newarray boolean; `a[i] = x > 0` stores the 0 or 1 of the comparison; `or` on two
// Booleans is ior.
fun primesUpTo(n: Int): Int {
    val composite = BooleanArray(n + 1)
    var count = 0
    var i = 2
    while (i <= n) {
        if (!composite[i]) {
            count++
            var j = i * 2
            while (j <= n) {
                composite[j] = true
                j += i
            }
        }
        i++
    }
    return count
}

fun same(a: BooleanArray, i: Int, j: Int): Boolean = a[i] == a[j]

fun markPositive(a: BooleanArray, x: IntArray, i: Int) {
    a[i] = x[i] > 0
}

fun orIn(a: BooleanArray, i: Int, x: Int) {
    a[i] = a[i] or (x > 0)
}

fun asInt(a: BooleanArray, i: Int): Int = if (a[i]) 1 else 0

fun countTrue(a: BooleanArray): Int {
    var n = 0
    var i = 0
    while (i < a.size) {
        n += if (a[i]) 1 else 0
        i++
    }
    return n
}

fun toBits(a: BooleanArray): Int {
    var bits = 0
    var i = 0
    while (i < a.size && i < 32) {
        bits = bits or ((if (a[i]) 1 else 0) shl i)
        i++
    }
    return bits
}

fun negateAll(a: BooleanArray) {
    var i = 0
    while (i < a.size) {
        a[i] = !a[i]
        i++
    }
}

fun storeThenLoad(a: BooleanArray, i: Int): Boolean {
    a[i] = true
    return a[i]
}

fun storeFalseThenLoad(a: BooleanArray, i: Int): Boolean {
    a[i] = false
    return a[i]
}

fun fromComparison(a: BooleanArray, i: Int, x: Int, y: Int): Int {
    a[i] = x < y
    return if (a[i]) 1 else 0
}
