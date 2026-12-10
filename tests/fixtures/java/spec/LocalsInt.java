// achates-fixture
// source: jvm-spec
// feature: LocalsInt
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// iload/istore in the _0.._3 forms and the indexed form: the methods keep up to ten int locals live, so slots 4 and above use
// iload n / istore n.
public final class LocalsInt {
    static int sum6(int a, int b) {
        int c = a + b;
        int d = c * 2;
        int e = d - a;
        int f = e ^ b;
        int g = f + c;
        return g + d + e;
    }

    static int ten(int a, int b, int c) {
        int d = a + b;
        int e = b + c;
        int f = c + a;
        int g = d * e;
        int h = e * f;
        int i = f * d;
        int j = g - h;
        int k = h - i;
        int l = i - j;
        return j + k + l + g + h + i;
    }

    // a local assigned twice, and a parameter overwritten
    static int overwrite(int a, int b) {
        int t = a;
        t = t + b;
        a = t * 2;
        t = a - b;
        b = t ^ a;
        return a + b + t;
    }

    static int swapThroughLocal(int a, int b) {
        int t = a;
        a = b;
        b = t;
        return a * 31 + b;
    }
}
