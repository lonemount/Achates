// achates-fixture
// source: jvm-spec
// feature: UnsupTryCatch
// compilers: kotlinc
// milestone: M2
// verdict: REJECT
// reason: EXCEPTION_HANDLER, IDENTITY
// evidence: shared-vs-copied
// witness: UnsupTryCatchDriver#run
package spec

// Twin of the Java file: `try`/`catch` is an exception table and a handler that stores the exception and calls it (`astore`, `aload`: no
// reason from M3, L22; `hashCode()` resolves to `Object.hashCode()I`: IDENTITY, L37, no UNKNOWN_EXTERNAL). Each function returns in the `try`
// and in the handler. `kotlinc` starts a `try` with a `nop` (L21): no reason. The witness compares the identity hashes of an array and a copy.
fun safeDiv(a: Int, b: Int): Int {
    try {
        return a / b
    } catch (e: ArithmeticException) {
        return e.hashCode()
    }
}
fun safeRem(a: Int, b: Int): Int {
    try {
        return a % b
    } catch (e: RuntimeException) {
        return -e.hashCode()
    }
}
fun safeLongDiv(a: Long, b: Long): Long {
    try {
        return a / b
    } catch (e: Exception) {
        return e.hashCode().toLong()
    }
}

object UnsupTryCatchDriver {
    @JvmStatic
    fun run(shared: Boolean): Int {
        val x = intArrayOf(1, 2, 3)
        val y = if (shared) x else x.copyOf()
        safeDiv(7, 0)
        safeRem(7, 0)
        safeLongDiv(7L, 0L)
        return if (System.identityHashCode(x) == System.identityHashCode(y)) 1 else 0
    }
}
