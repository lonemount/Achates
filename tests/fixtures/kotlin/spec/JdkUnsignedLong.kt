// achates-fixture
// source: jvm-spec
// feature: JdkUnsignedLong
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:divide-by-zero@long, pitfall:compare-signed@long

package spec

// The Kotlin twin of `JdkUnsignedLong`: the same three JDK methods called by name on signed `Long`s; the J rows link as in the Java file
// and every method is ACCEPT.
fun div(a: Long, b: Long): Long = java.lang.Long.divideUnsigned(a, b)

fun rem(a: Long, b: Long): Long = java.lang.Long.remainderUnsigned(a, b)

fun cmp(a: Long, b: Long): Int = java.lang.Long.compareUnsigned(a, b)

fun less(a: Long, b: Long): Boolean = java.lang.Long.compareUnsigned(a, b) < 0

fun atLeast(a: Long, b: Long): Boolean = java.lang.Long.compareUnsigned(a, b) >= 0

fun divConst(a: Long): Long = java.lang.Long.divideUnsigned(a, 10L)

fun remConst(a: Long): Long = java.lang.Long.remainderUnsigned(a, 1000000007L)

fun divZero(a: Long): Long = java.lang.Long.divideUnsigned(a, 0L)

fun remZero(a: Long): Long = java.lang.Long.remainderUnsigned(a, 0L)

fun quotRem(a: Long, b: Long): Long =
    java.lang.Long.divideUnsigned(a, b) * b + java.lang.Long.remainderUnsigned(a, b)

fun maxU(a: Long, b: Long): Long = if (java.lang.Long.compareUnsigned(a, b) >= 0) a else b

fun digitSum(n: Long): Int {
    var s = 0
    var x = n
    while (x != 0L) {
        s += java.lang.Long.remainderUnsigned(x, 10L).toInt()
        x = java.lang.Long.divideUnsigned(x, 10L)
    }
    return s
}
