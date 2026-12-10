// achates-fixture
// source: promoted:review-M2-T3b
// feature: Overloads
// milestone: M2
// compilers: javac
// verdict: ACCEPT
// evidence: diff+monitor
// method: f(I)I
// bound: n in -7..7
// method: f(J)J
// bound: n in -7..7
// method: f(II)I
// bound: a in -7..7, b in -7..7
// method: zloop(ZIZ)I
// bound: n in -7..7
// method: zret(I)Z
// bound: n in -7..7
package rv;

/**
 * Overloads with loops that call each other (their loop functions carry the overload suffix), boolean parameters in loops.
 * The recursion is well founded (M2-T2c): f(int) sums f(long i) for i below n; f(long) calls f(int, int) with b = 1; and
 * f(int, int) raises r by at least 1 each round (f(r) is 0 or more), so every call ends, and the bounds keep the counts small.
 */
public class Overloads {
    static int f(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            s += (int) f((long) i);
            if (s > 50) break;
        }
        return s;
    }

    static long f(long n) {
        long s = 1;
        for (long i = 0; i < n; i++) {
            s = s * 2 + f((int) i - 2, 1);
            if (s > 500) return s;
        }
        return s;
    }

    static int f(int a, int b) {
        int r = a;
        while (r < b) {
            r = r + 1 + f(r);
            if (r == 13) break;
        }
        return r;
    }

    /** A boolean parameter read inside a loop and inside a switch; never written. */
    static int zloop(boolean a, int n, boolean b) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            if (a) s++;
            switch (i % 3) { case 0: if (b) s += 10; break; case 1: s += a ? 1 : 2; break; default: if (a && b) continue; s--; }
            if (s > 40) break;
        }
        return s + (b ? 100 : 0);
    }

    static boolean zret(int n) {
        for (int i = 0; i < n; i++) {
            if (i * i > n) return true;
        }
        return n < 0;
    }
}
