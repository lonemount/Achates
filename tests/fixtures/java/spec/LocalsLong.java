// achates-fixture
// source: jvm-spec
// feature: LocalsLong
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// lload/lstore: a long takes two slots, so the second long parameter of chain is in slot 2 and its locals start at slot 4.
public final class LocalsLong {
    static long chain(long a, long b) {
        long c = a + b;
        long d = c * a;
        long e = d - b;
        return e ^ c;
    }

    static long five(long a, long b, long c) {
        long d = a + b;
        long e = b + c;
        long f = d * e;
        long g = f - a;
        long h = g ^ c;
        return h + d + e + f + g;
    }

    static long overwrite(long a, long b) {
        long t = a;
        t = t + b;
        a = t * 2;
        t = a - b;
        b = t ^ a;
        return a + b + t;
    }
}
