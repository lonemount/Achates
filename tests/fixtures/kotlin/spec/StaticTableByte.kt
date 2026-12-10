// achates-fixture
// source: jvm-spec
// feature: StaticTableByte
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics, pitfall:signed-bytes

package spec

// Twin of the Java file: a `ByteArray` with elements on both sides of zero; `baload` sign-extends, so `at` of the last element
// is -56 and `unsigned` gives 200.
private val TABLE = byteArrayOf(-128, 127, -1, 0, 100, 200.toByte())

fun at(i: Int): Int = TABLE[i].toInt()

fun atByte(i: Int): Byte = TABLE[i]

fun unsigned(i: Int): Int = TABLE[i].toInt() and 0xFF

fun sum(): Int {
    var s = 0
    for (i in 0 until TABLE.size) {
        s += TABLE[i]
    }
    return s
}
