// achates-fixture
// source: tricky-source
// feature: AlgoPopCount
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-popcount@int, tricky:algo-popcount@long

package tricky

// Twin of the Java file. Population count three ways: by testing the low bit, by clearing the lowest set bit (Kernighan), and
// by the parallel bit tricks (masks, shifts and a multiply); on Int and on Long. Each ends in at most 64 turns. The tricks use
// constants and `ushr`; `0xF0F0F0F0` would be a `Long` in Kotlin, so the masks used here all fit an `Int` or are written as
// `Long`.
fun popLoop(x: Int): Int {
    var y = x
    var c = 0
    while (y != 0) {
        c += y and 1
        y = y ushr 1
    }
    return c
}
fun popKernighan(x: Int): Int {
    var y = x
    var c = 0
    while (y != 0) {
        y = y and (y - 1)
        c++
    }
    return c
}
fun popTricks(x: Int): Int {
    var y = x
    y = y - ((y ushr 1) and 0x55555555)
    y = (y and 0x33333333) + ((y ushr 2) and 0x33333333)
    y = (y + (y ushr 4)) and 0x0F0F0F0F
    return (y * 0x01010101) ushr 24
}
fun popLong(x: Long): Int {
    var y = x
    var c = 0
    while (y != 0L) {
        c += (y and 1L).toInt()
        y = y ushr 1
    }
    return c
}
fun popLongTricks(x: Long): Int {
    var y = x
    y = y - ((y ushr 1) and 0x5555555555555555L)
    y = (y and 0x3333333333333333L) + ((y ushr 2) and 0x3333333333333333L)
    y = (y + (y ushr 4)) and 0x0F0F0F0F0F0F0F0FL
    return ((y * 0x0101010101010101L) ushr 56).toInt()
}
fun sameCount(a: Int, b: Int): Boolean = popKernighan(a) == popTricks(b)
