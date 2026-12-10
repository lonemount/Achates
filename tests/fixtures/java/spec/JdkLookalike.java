// achates-fixture
// source: jvm-spec
// feature: JdkLookalike
// compilers: javac, ecj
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

package spec;

// A class of the fixture's own whose static methods have the names and descriptors of listed JDK rows. Its simple name is the JDK
// class's (`Math`, `Integer`, `Arrays` here, in package `spec`, so inside this file a bare `Math.abs` is `spec.Math.abs`, JLS 6.4.1: a
// type of the package shadows the on-demand import of `java.lang`). The call is an ordinary call of an analysed method, judged and
// emitted as one (docs/ir-spec.md 2.6 and 7.2 E2 item 1: the owner must be string-equal to the JDK's, and "a user class with a
// lookalike method name and descriptor gains no JDK model"). The lookalikes compute something else (`abs` returns the negative,
// `min` the larger, `bitCount` the low byte, `fill` stores `v + 1`), so a call that was linked to the JDK model by its simple name
// would disagree with the JVM, which runs the user's code. The `viaJdk...` methods call the real classes by their full names, and
// are linked to the models: the control that tells the two apart in one file.
public final class JdkLookalike {
    static int viaOwnAbs(int x) { return Math.abs(x); }
    static int viaJdkAbs(int x) { return java.lang.Math.abs(x); }
    static int viaOwnMinMax(int a, int b) { return Math.min(a, b) * 3 + Math.max(a, b); }
    static int viaJdkMinMax(int a, int b) { return java.lang.Math.min(a, b) * 3 + java.lang.Math.max(a, b); }
    static int viaOwnBits(int x) { return Integer.bitCount(x) + Integer.numberOfLeadingZeros(x) + Integer.rotateLeft(x, 1); }
    static int viaJdkBits(int x) {
        return java.lang.Integer.bitCount(x) + java.lang.Integer.numberOfLeadingZeros(x) + java.lang.Integer.rotateLeft(x, 1);
    }
    static void viaOwnFill(int[] a, int v) { Arrays.fill(a, v); }
    static void viaJdkFill(int[] a, int v) { java.util.Arrays.fill(a, v); }
    static int[] viaOwnCopyOf(int[] a, int n) { return Arrays.copyOf(a, n); }
    static int[] viaJdkCopyOf(int[] a, int n) { return java.util.Arrays.copyOf(a, n); }
}

final class Math {
    static int abs(int x) { return x < 0 ? x : -x; }
    static int min(int a, int b) { return a < b ? b : a; }
    static int max(int a, int b) { return a < b ? a : b; }
}

final class Integer {
    static int bitCount(int x) { return x & 0xFF; }
    static int numberOfLeadingZeros(int x) { return x >> 24; }
    static int rotateLeft(int x, int d) { return x << d; }
}

final class Arrays {
    static void fill(int[] a, int v) {
        for (int i = 0; i < a.length; i++) { a[i] = v + 1; }
    }
    static int[] copyOf(int[] a, int n) {
        int[] r = new int[n];
        for (int i = 0; i < n && i < a.length; i++) { r[i] = a[i] + 1; }
        return r;
    }
}
