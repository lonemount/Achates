// achates-fixture
// source: tricky-source
// feature: AlgoLimbAdd
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:carry-chain, tricky:in-place-update, pitfall:compare-signed, pitfall:overflow@long

package tricky

// Twin of the Java file. `Long.MIN_VALUE` is a compile-time constant (0x8000000000000000), so the bias that turns the unsigned
// order into the signed one is an `ldc2_w` here too, and no `compareUnsigned` call is made.
fun addLimbs(a: LongArray, b: LongArray, out: LongArray): Long {
    var carry = 0L
    var i = 0
    while (i < a.size) {
        val x = a[i]
        val y = b[i]
        val s = x + y
        val c1 = if ((s xor Long.MIN_VALUE) < (x xor Long.MIN_VALUE)) 1L else 0L
        val t = s + carry
        val c2 = if ((t xor Long.MIN_VALUE) < (s xor Long.MIN_VALUE)) 1L else 0L
        out[i] = t
        carry = c1 or c2
        i++
    }
    return carry
}

fun addInPlace(a: LongArray, b: LongArray): Long {
    var carry = 0L
    var i = 0
    while (i < a.size) {
        val x = a[i]
        val s = x + b[i] + carry
        carry = if ((s xor Long.MIN_VALUE) < (x xor Long.MIN_VALUE)) 1L else (if (carry == 1L && s == x) 1L else 0L)
        a[i] = s
        i++
    }
    return carry
}

fun incrementLimbs(a: LongArray): Long {
    var i = 0
    while (i < a.size) {
        a[i]++
        if (a[i] != 0L) {
            return 0L
        }
        i++
    }
    return 1L
}

fun halfLimbs(a: LongArray, b: LongArray): Long {
    var carry = 0L
    var i = 0
    while (i < a.size) {
        val s = (a[i] and 0xffffffffL) + (b[i] and 0xffffffffL) + carry
        a[i] = s and 0xffffffffL
        carry = s ushr 32
        i++
    }
    return carry
}

fun isZero(a: LongArray): Boolean {
    var i = 0
    while (i < a.size) {
        if (a[i] != 0L) {
            return false
        }
        i++
    }
    return true
}

fun compareLimbs(a: LongArray, b: LongArray): Int {
    var i = a.size - 1
    while (i >= 0) {
        val x = a[i] xor Long.MIN_VALUE
        val y = b[i] xor Long.MIN_VALUE
        if (x != y) {
            return if (x < y) -1 else 1
        }
        i--
    }
    return 0
}
