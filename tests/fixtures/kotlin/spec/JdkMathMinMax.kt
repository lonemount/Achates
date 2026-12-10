// achates-fixture
// source: jvm-spec
// feature: JdkMathMinMax
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: `Math.min` and `Math.max` for `Int` and `Long` (docs/ir-spec.md 7.2 E1), signed, with `MIN` and `MAX`
// as edge inputs. Kotlin's own `maxOf` and `minOf` are not used: these top-level functions are the file's.
fun minI(a: Int, b: Int): Int = Math.min(a, b)

fun maxI(a: Int, b: Int): Int = Math.max(a, b)

fun minJ(a: Long, b: Long): Long = Math.min(a, b)

fun maxJ(a: Long, b: Long): Long = Math.max(a, b)

fun minAtEdges(): Int = Math.min(Int.MIN_VALUE, 1) + Math.min(Int.MAX_VALUE, -1) + Math.min(Int.MIN_VALUE, Int.MAX_VALUE)

fun maxAtEdges(): Int = Math.max(Int.MIN_VALUE, 1) + Math.max(Int.MAX_VALUE, -1) + Math.max(Int.MIN_VALUE, Int.MAX_VALUE)

fun minAtEdgesLong(): Long = Math.min(Long.MIN_VALUE, 1L) + Math.min(Long.MAX_VALUE, -1L) + Math.min(Long.MIN_VALUE, Long.MAX_VALUE)

fun maxAtEdgesLong(): Long = Math.max(Long.MIN_VALUE, 1L) + Math.max(Long.MAX_VALUE, -1L) + Math.max(Long.MIN_VALUE, Long.MAX_VALUE)

fun clamp(x: Int, lo: Int, hi: Int): Int = Math.min(Math.max(x, lo), hi)

fun clampLong(x: Long, lo: Long, hi: Long): Long = Math.min(Math.max(x, lo), hi)

fun maxOf(a: IntArray): Int {
    var m = Int.MIN_VALUE
    for (i in a.indices) {
        m = Math.max(m, a[i])
    }
    return m
}

fun minOf(a: IntArray): Int {
    var m = Int.MAX_VALUE
    for (i in a.indices) {
        m = Math.min(m, a[i])
    }
    return m
}

fun maxOfLong(a: LongArray): Long {
    var m = Long.MIN_VALUE
    for (i in a.indices) {
        m = Math.max(m, a[i])
    }
    return m
}

fun minOfLong(a: LongArray): Long {
    var m = Long.MAX_VALUE
    for (i in a.indices) {
        m = Math.min(m, a[i])
    }
    return m
}
