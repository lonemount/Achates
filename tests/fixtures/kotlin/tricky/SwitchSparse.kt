// achates-fixture
// source: tricky-source
// feature: SwitchSparse
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:switch-sparse
// method: sparse
// method: sparseExtremes
// method: sparseSingle
// method: sparseShifted
// bound: x in -3..3
// method: sparseSum
// bound: x in -3..3

package tricky

// Twin of the Java file. A `when` over int constants that are far apart: a `tableswitch` would need a table of up to 2^32
// slots, so kotlinc writes a `lookupswitch` (JVMS 6.5) with the keys sorted. `sparse` and `sparseExtremes` have keys that the
// edge values reach (0, 1, -1, MIN, MAX); `sparseShifted` and `sparseSum` switch on `x shl 20`, so that the bounded `x`
// reaches every case. A `when` has no fall-through: `sparseSum` writes out the statements that the Java file reaches by
// falling from one case into the next.
fun sparse(x: Int): Int {
    when (x) {
        1 -> return 10
        100 -> return 20
        10000 -> return 30
        1000000 -> return 40
        else -> return -1
    }
}
fun sparseExtremes(x: Int): Int {
    when (x) {
        Int.MIN_VALUE -> return 1
        -1000 -> return 2
        0 -> return 3
        7777 -> return 4
        Int.MAX_VALUE -> return 5
        else -> return 0
    }
}
fun sparseSingle(x: Int): Int {
    when (x) {
        42 -> return 1
        else -> return 0
    }
}
fun sparseShifted(x: Int): Int {
    when (x shl 20) {
        0 -> return 100
        1048576 -> return 101
        2097152 -> return 102
        -1048576 -> return 99
        3145728 -> return 103
        else -> return -1
    }
}
fun sparseSum(x: Int): Long {
    var r = 0L
    when (x shl 20) {
        1048576 -> {
            r = 1L shl 40
            r += 7
            r += 1
        }
        2097152 -> {
            r += 7
            r += 1
        }
        -3145728 -> r += 1
    }
    return r
}
