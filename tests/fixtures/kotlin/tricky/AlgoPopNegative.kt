// achates-fixture
// source: tricky-source
// feature: AlgoPopNegative
// compilers: kotlinc
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-popcount@int, tricky:algo-popcount@long, tricky:algo-pop-negative, pitfall:shift-masking@int, pitfall:overflow@int, rule:params-borrowed

package tricky

// Twin of the Java file (M8-F1). `Integer.bitCount` is `java.lang.Integer.bitCount`, a row of the JDK table.
fun popLoop(x0: Int): Int {
    var x = x0
    var c = 0
    while (x != 0) {
        c += x and 1
        x = x ushr 1
    }
    return c
}

fun popKernighan(x0: Int): Int {
    var x = x0
    var c = 0
    while (x != 0) {
        x = x and (x - 1)
        c++
    }
    return c
}

fun popSwar(x0: Int): Int {
    var x = x0
    x = x - ((x ushr 1) and 0x55555555)
    x = (x and 0x33333333) + ((x ushr 2) and 0x33333333)
    x = (x + (x ushr 4)) and 0x0f0f0f0f
    return (x * 0x01010101) ushr 24
}

fun popLib(x: Int): Int = java.lang.Integer.bitCount(x)

fun popLoopLong(x0: Long): Int {
    var x = x0
    var c = 0
    while (x != 0L) {
        c += (x and 1L).toInt()
        x = x ushr 1
    }
    return c
}

fun popKernighanLong(x0: Long): Int {
    var x = x0
    var c = 0
    while (x != 0L) {
        x = x and (x - 1)
        c++
    }
    return c
}

fun popSwarLong(x0: Long): Int {
    var x = x0
    x = x - ((x ushr 1) and 0x5555555555555555L)
    x = (x and 0x3333333333333333L) + ((x ushr 2) and 0x3333333333333333L)
    x = (x + (x ushr 4)) and 0x0f0f0f0f0f0f0f0fL
    return ((x * 0x0101010101010101L) ushr 56).toInt()
}

fun popArray(a: IntArray): Int {
    var c = 0
    var i = 0
    while (i < a.size) {
        c += popKernighan(a[i])
        i++
    }
    return c
}

fun popAgree(x: Int): Int = if (popLoop(x) == popSwar(x) && popSwar(x) == popLib(x)) 1 else 0

fun parity(x0: Int): Int {
    var x = x0
    x = x xor (x ushr 16)
    x = x xor (x ushr 8)
    x = x xor (x ushr 4)
    x = x xor (x ushr 2)
    x = x xor (x ushr 1)
    return x and 1
}
