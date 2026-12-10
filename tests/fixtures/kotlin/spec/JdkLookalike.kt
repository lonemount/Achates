// achates-fixture
// source: jvm-spec
// feature: JdkLookalike
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: viaOwnAbs
// method: viaJdkAbs
// method: viaOwnMinMax
// method: viaJdkMinMax
// method: viaOwnBits
// method: viaJdkBits
// method: viaOwnFill
// method: viaJdkFill
// method: viaOwnCopyOf
// bound: n in -3..40
// method: viaJdkCopyOf
// bound: n in -3..40

package spec

// Twin of the Java file: an `object` of the file's own named `Math`, `Integer` and `Arrays`, whose `@JvmStatic` functions have the
// names and descriptors of listed JDK rows and compute something else (docs/ir-spec.md 2.6 and 7.2 E2 item 1). Inside this file a
// bare `Math.abs` is `spec.Math.abs` (a declaration of the package beats the default import of `java.lang`); the `viaJdk...` functions name the
// JDK classes in full. A `@JvmStatic` function of an `object` is a static method of the class, which is what the call site must
// use for the callee to be a static method (`invokestatic spec/Math.abs`, checked with `javap`).
fun viaOwnAbs(x: Int): Int = Math.abs(x)

fun viaJdkAbs(x: Int): Int = java.lang.Math.abs(x)

fun viaOwnMinMax(a: Int, b: Int): Int = Math.min(a, b) * 3 + Math.max(a, b)

fun viaJdkMinMax(a: Int, b: Int): Int = java.lang.Math.min(a, b) * 3 + java.lang.Math.max(a, b)

fun viaOwnBits(x: Int): Int = Integer.bitCount(x) + Integer.numberOfLeadingZeros(x) + Integer.rotateLeft(x, 1)

fun viaJdkBits(x: Int): Int =
    java.lang.Integer.bitCount(x) + java.lang.Integer.numberOfLeadingZeros(x) + java.lang.Integer.rotateLeft(x, 1)

fun viaOwnFill(a: IntArray, v: Int) {
    Arrays.fill(a, v)
}

fun viaJdkFill(a: IntArray, v: Int) {
    java.util.Arrays.fill(a, v)
}

fun viaOwnCopyOf(a: IntArray, n: Int): IntArray = Arrays.copyOf(a, n)

fun viaJdkCopyOf(a: IntArray, n: Int): IntArray = java.util.Arrays.copyOf(a, n)

object Math {
    @JvmStatic
    fun abs(x: Int): Int = if (x < 0) x else -x

    @JvmStatic
    fun min(a: Int, b: Int): Int = if (a < b) b else a

    @JvmStatic
    fun max(a: Int, b: Int): Int = if (a < b) a else b
}

object Integer {
    @JvmStatic
    fun bitCount(x: Int): Int = x and 0xFF

    @JvmStatic
    fun numberOfLeadingZeros(x: Int): Int = x shr 24

    @JvmStatic
    fun rotateLeft(x: Int, d: Int): Int = x shl d
}

object Arrays {
    @JvmStatic
    fun fill(a: IntArray, v: Int) {
        for (i in a.indices) {
            a[i] = v + 1
        }
    }

    @JvmStatic
    fun copyOf(a: IntArray, n: Int): IntArray {
        val r = IntArray(n)
        var i = 0
        while (i < n && i < a.size) {
            r[i] = a[i] + 1
            i++
        }
        return r
    }
}
