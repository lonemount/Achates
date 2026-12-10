// achates-fixture
// source: jvm-spec
// feature: LocalsMixed
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// int and long parameters and locals interleaved in one frame. In mixInt the slots are a=0, b=1-2, c=3, d=4-5, e=6, f=7-8, g=9:
// the slot number of a local after a long is not its position in the source.
public final class LocalsMixed {
    static long mix(int a, long b, int c, long d) {
        int e = a + c;
        long f = b * d;
        return f + e - a + (long) c;
    }

    static int mixInt(int a, long b, int c, long d) {
        int e = a ^ c;
        long f = b + d;
        int g = (int) f + e;
        return g - a;
    }

    static long afterLong(long a, int b) {
        int c = b + 1;
        long d = a + c;
        int e = c * 3;
        return d + e;
    }

    static int beforeAndAfter(int a, long b, int c) {
        long t = b + a;
        int u = (int) t + c;
        return u;
    }

    static long widenMix(int a, int b, long c) {
        long sum = a;
        sum += b;
        sum += c;
        return sum;
    }
}
