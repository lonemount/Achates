// achates-fixture
// source: jvm-spec
// feature: LocalsSlotReuse
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Block-scoped locals of different types share one slot: in reuse, slot 5 holds an int t, then a long u (slots 5-6), then an int
// v. The type of a slot is not fixed for the method. Every method is straight-line, so the blocks are plain scopes.
public final class LocalsSlotReuse {
    static long reuse(int x, long y) {
        long r;
        {
            int t = x + 1;
            r = t;
        }
        {
            long u = y * 2;
            r += u;
        }
        {
            int v = x ^ 7;
            r += v;
        }
        return r;
    }

    static int reuseBack(long x, int y) {
        int r;
        {
            long t = x * 3;
            r = (int) t;
        }
        {
            int u = y + r;
            r = u * 2;
        }
        {
            long v = x - y;
            r += (int) v;
        }
        return r;
    }

    static long reuseThree(int a, int b) {
        long r = 0;
        {
            int p = a + b;
            r += p;
        }
        {
            long q = (long) a * b;
            r += q;
        }
        {
            int s = a - b;
            r += s;
        }
        {
            long z = (long) a << 33;
            r ^= z;
        }
        return r;
    }
}
