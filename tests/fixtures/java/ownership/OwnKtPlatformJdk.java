// achates-fixture
// source: ownership-rule
// feature: OwnKtPlatformJdk
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params, rule:callee-models
// method: copyThree
// method: copyN
// bound: n in -3..40

package ownership;

import java.util.Arrays;

// Java twin of the Kotlin file: the call of the admitted JDK row `Arrays.copyOf([II)[I`, whose result is a fresh array
// (docs/ownership.md 5.2), is returned. Java adds no check after the call, where Kotlin adds `checkNotNullExpressionValue`
// for the platform type of the result: both are accepted. Kotlin's `a.copyOf(n)` has no Java form.
public final class OwnKtPlatformJdk {
    static int[] copyThree(int[] a) {
        int[] r = Arrays.copyOf(a, 3);
        return r;
    }

    static int[] copyN(int[] a, int n) { return Arrays.copyOf(a, n); }
}
