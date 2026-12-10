// achates-fixture
// source: jvm-spec
// feature: UnsupMethodRef
// compilers: kotlinc
// milestone: M2
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNKNOWN_EXTERNAL
// evidence: none
// method: viaAbs
// method: viaSum

package spec

import java.util.function.IntBinaryOperator
import java.util.function.IntUnaryOperator

// Twin of the Java file: a callable reference to the JDK's `Math.abs` or `Integer.sum`, converted to a Java functional interface.
// INVOKEDYNAMIC, and UNKNOWN_EXTERNAL for the call: `invokeinterface` on a JDK interface is translated from M4 (L34) and its callee is a
// platform method with no model (L34 step 3, 7.1). (`astore`, `aload`: translated from M3, L22, no reason.) The parts name the two functions
// the file is about. kotlinc also writes a bridge for each reference (`viaAbs$abs`, `viaSum$sum`: `private static final`, not synthetic,
// whose body is an `invokestatic` of the JDK method), which a header with no method part would judge; javac and ECJ need none. They carry no
// expectation here: by docs/ir-spec.md 7.1 each is a refusal with `UNKNOWN_EXTERNAL` alone, and tests/fixtures/CATALOG.md says so.
fun viaAbs(x: Int): Int {
    val f = IntUnaryOperator(Math::abs)
    return f.applyAsInt(x)
}
fun viaSum(a: Int, b: Int): Int {
    val g = IntBinaryOperator(Integer::sum)
    return g.applyAsInt(a, b)
}
