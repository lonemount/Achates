// achates-fixture
// source: jvm-spec
// feature: JdkUnsignedInt
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:divide-by-zero@int, pitfall:compare-signed@int

package spec

// The Kotlin twin: the same four JDK methods called by name from Kotlin on signed `Int`s (the Kotlin standard library's own unsigned types
// are `KtUnsigned*`). kotlinc writes the same `invokestatic java/lang/Integer.<name>`; the J rows link as in the Java file, and every method
// is ACCEPT. `Integer.toUnsignedLong` has no ordinary kotlinc conversion site (docs/ir-spec.md 7.2: "the row serves Java callers (and an
// explicit Kotlin call of that Java method)"), so this explicit call is how Kotlin reaches it.
fun div(a: Int, b: Int): Int = java.lang.Integer.divideUnsigned(a, b)

fun rem(a: Int, b: Int): Int = java.lang.Integer.remainderUnsigned(a, b)

fun cmp(a: Int, b: Int): Int = java.lang.Integer.compareUnsigned(a, b)

fun wide(a: Int): Long = java.lang.Integer.toUnsignedLong(a)

fun less(a: Int, b: Int): Boolean = java.lang.Integer.compareUnsigned(a, b) < 0

fun atLeast(a: Int, b: Int): Boolean = java.lang.Integer.compareUnsigned(a, b) >= 0

fun divConst(a: Int): Int = java.lang.Integer.divideUnsigned(a, 10)

fun remConst(a: Int): Int = java.lang.Integer.remainderUnsigned(a, 1000000007)

fun divZero(a: Int): Int = java.lang.Integer.divideUnsigned(a, 0)

fun remZero(a: Int): Int = java.lang.Integer.remainderUnsigned(a, 0)

fun quotRem(a: Int, b: Int): Int =
    java.lang.Integer.divideUnsigned(a, b) * b + java.lang.Integer.remainderUnsigned(a, b)

fun widenSum(a: Int, b: Int): Long = java.lang.Integer.toUnsignedLong(a) + java.lang.Integer.toUnsignedLong(b)

fun minU(a: Int, b: Int): Int = if (java.lang.Integer.compareUnsigned(a, b) <= 0) a else b

fun digits(n: Int): Int {
    var d = 0
    var x = n
    while (x != 0) {
        x = java.lang.Integer.divideUnsigned(x, 10)
        d++
    }
    return d
}
