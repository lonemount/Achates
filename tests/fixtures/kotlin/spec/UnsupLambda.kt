// achates-fixture
// source: jvm-spec
// feature: UnsupLambda
// compilers: kotlinc
// milestone: M2
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNKNOWN_EXTERNAL
// evidence: none
// method: addOne
// method: capture
// method: twoArgs

package spec

import java.util.function.IntBinaryOperator
import java.util.function.IntUnaryOperator

// Twin of the Java file. A SAM conversion of a Java interface is an `invokedynamic` of `LambdaMetafactory` (`kotlinc` 2.x, `-jvm-target
// 21`), then the call is an `invokeinterface`. INVOKEDYNAMIC, and UNKNOWN_EXTERNAL for the call: `invokeinterface` on a JDK interface is
// translated from M4 (L34) and its callee is a platform method with no model (L34 step 3, 7.1). (`astore` and `aload` of the reference
// are translated from M3, L22: no reason.) The parts name the three functions the file is about. kotlinc also writes each lambda's body
// as a method of the class (`addOne$lambda$0`, `capture$lambda$0`, `twoArgs$lambda$0`: `private static final`, not synthetic, so a
// header with no method part would judge them too; javac and ECJ put the body in a synthetic method). They carry no expectation here: by
// docs/ir-spec.md they are plain int arithmetic with no reason, and tests/fixtures/CATALOG.md says what they would be.
fun addOne(x: Int): Int {
    val f = IntUnaryOperator { y -> y + 1 }
    return f.applyAsInt(x)
}
fun capture(k: Int, x: Int): Int {
    val f = IntUnaryOperator { y -> y + k }
    return f.applyAsInt(x)
}
fun twoArgs(a: Int, b: Int): Int {
    val g = IntBinaryOperator { p, q -> p * q }
    return g.applyAsInt(a, b)
}
