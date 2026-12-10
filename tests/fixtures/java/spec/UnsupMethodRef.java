// achates-fixture
// source: jvm-spec
// feature: UnsupMethodRef
// compilers: javac, ecj
// milestone: M2
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNKNOWN_EXTERNAL
// evidence: none

package spec;

import java.util.function.IntBinaryOperator;
import java.util.function.IntUnaryOperator;

// A method reference is an `invokedynamic` of `LambdaMetafactory` with no synthetic method (target `Math.abs` or `Integer.sum`):
// INVOKEDYNAMIC. The reference is kept by `astore` and `aload` (L22) and called by `invokeinterface` on a JDK interface, translated from
// M4 (L34); its callee is a platform method with no model (L34 step 3, 7.1): `UNKNOWN_EXTERNAL`, beside `INVOKEDYNAMIC`.
public final class UnsupMethodRef {
    static int viaAbs(int x) {
        IntUnaryOperator f = Math::abs;
        return f.applyAsInt(x);
    }
    static int viaSum(int a, int b) {
        IntBinaryOperator g = Integer::sum;
        return g.applyAsInt(a, b);
    }
}
