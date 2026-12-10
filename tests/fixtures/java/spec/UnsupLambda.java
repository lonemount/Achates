// achates-fixture
// source: jvm-spec
// feature: UnsupLambda
// compilers: javac, ecj
// milestone: M2
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNKNOWN_EXTERNAL
// evidence: none

package spec;

import java.util.function.IntBinaryOperator;
import java.util.function.IntUnaryOperator;

// A lambda is an `invokedynamic` of `LambdaMetafactory` (JVMS 6.5, 5.4.3.6): INVOKEDYNAMIC. The reference is kept by `astore` and `aload`
// (L22: no reason) and called by `invokeinterface` on a JDK interface, translated from M4 (L34); its callee is a platform method with no
// model (L34 step 3, 7.1): `UNKNOWN_EXTERNAL`. The lambda's own body is a synthetic method `lambda$...`, which is no entry.
public final class UnsupLambda {
    static int addOne(int x) {
        IntUnaryOperator f = y -> y + 1;
        return f.applyAsInt(x);
    }
    static int capture(int k, int x) {
        IntUnaryOperator f = y -> y + k;
        return f.applyAsInt(x);
    }
    static int twoArgs(int a, int b) {
        IntBinaryOperator g = (p, q) -> p * q;
        return g.applyAsInt(a, b);
    }
}
