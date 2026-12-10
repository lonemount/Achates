// achates-fixture
// source: pitfall
// feature: PitBoundsNegSize
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks
// method: shrink
// method: sizeFromDiff
// bound: a in 0..30, b in 0..30
// method: sizeFromLong
// bound: n in -5..30
// method: sizeOverflow
// bound: n in 2..4
// method: sizeOverflowByte
// bound: n in 2..4
// method: sizeFromByte
// method: sizeFromChar
// method: sizeFromShort
// method: fill
// bound: n in -4..30
// method: minusOneConst
// method: negThenCatchless
// bound: n in -4..30

package pitfall

// Twin of the Java file; `IntArray(n)` with a negative `n` throws NegativeArraySizeException.
fun shrink(a: IntArray): Int {
    val b = IntArray(a.size - 1)
    return b.size
}

fun sizeFromDiff(a: Int, b: Int): Int = IntArray(a - b).size

fun sizeFromLong(n: Long): Int = IntArray(n.toInt()).size

fun sizeOverflow(n: Int): Int = IntArray(n * 0x40000000).size

fun sizeOverflowByte(n: Int): Int = ByteArray(n * 0x40000000).size

fun sizeFromByte(b: Byte): Int = IntArray(b.toInt()).size

fun sizeFromChar(c: Char): Int = IntArray(c.code).size

fun sizeFromShort(s: Short): Int = LongArray(s.toInt()).size

fun fill(n: Int): Int {
    val a = IntArray(n)
    var i = 0
    while (i < n) {
        a[i] = i
        i++
    }
    return a.size
}

fun minusOneConst(): Int {
    val a = IntArray(-1)
    return a.size
}

fun negThenCatchless(n: Int): Int {
    val a = IntArray(n)
    a[0] = 1
    return a[0]
}
