// achates-fixture
// source: jvm-spec
// feature: UnsupClassLiteral
// compilers: kotlinc
// milestone: M2
// verdict: REJECT
// reason: UNSUPPORTED_INSN:ldc, IDENTITY
// evidence: shared-vs-copied
// witness: UnsupClassLiteralDriver#run
package spec

// Twin of the Java file: `String::class.java` is an `ldc` of a CONSTANT_Class (UNSUPPORTED_INSN:ldc, docs/ir-spec.md 7); `Class`
// has no `hashCode`, so the call is `Object.hashCode()I` resolved: IDENTITY (L37). The witness compares two identity hashes.
fun classHash(x: Int): Int = x + String::class.java.hashCode()
fun classHashLong(x: Long): Long = x + Integer::class.java.hashCode()

object UnsupClassLiteralDriver {
    @JvmStatic
    fun run(shared: Boolean): Int {
        val x = intArrayOf(1, 2, 3)
        val y = if (shared) x else x.copyOf()
        val h = classHash(0) + classHashLong(0L).toInt()
        return if (System.identityHashCode(x) == System.identityHashCode(y) && h == classHash(0) + classHashLong(0L).toInt()) 1 else 0
    }
}
