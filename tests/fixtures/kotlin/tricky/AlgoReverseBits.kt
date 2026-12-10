// achates-fixture
// source: tricky-source
// feature: AlgoReverseBits
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-reverse-bits@int, tricky:algo-reverse-bits@long

package tricky

// Twin of the Java file. Bit reversal by a loop of 32 or 64 turns, and by swapping halves with masks and shifts
// (`reverseMasks`), on Int and Long. The result is checked against nothing here: the differential run compares the JVM with
// the model on each input.
fun reverseLoop(x: Int): Int {
    var y = x
    var r = 0
    for (i in 0 until 32) {
        r = (r shl 1) or (y and 1)
        y = y ushr 1
    }
    return r
}
fun reverseMasks(x: Int): Int {
    var y = x
    y = ((y ushr 1) and 0x55555555) or ((y and 0x55555555) shl 1)
    y = ((y ushr 2) and 0x33333333) or ((y and 0x33333333) shl 2)
    y = ((y ushr 4) and 0x0F0F0F0F) or ((y and 0x0F0F0F0F) shl 4)
    y = ((y ushr 8) and 0x00FF00FF) or ((y and 0x00FF00FF) shl 8)
    return (y ushr 16) or (y shl 16)
}
fun reverseLong(x: Long): Long {
    var y = x
    var r = 0L
    for (i in 0 until 64) {
        r = (r shl 1) or (y and 1L)
        y = y ushr 1
    }
    return r
}
fun palindrome(x: Int): Boolean = reverseLoop(x) == x
