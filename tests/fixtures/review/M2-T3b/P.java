// achates-fixture
// source: promoted:review-M2-T3b
// feature: P
// milestone: M2
// compilers: javac
// verdict: ACCEPT
// evidence: diff+monitor
// method: f(III)I
// bound: p in -6..6, P in -6..6, f in -6..6
// method: loop0(I)I
// bound: p in -6..6
// method: g(I)I
// bound: p in -6..6
package p;

/** p.P.f names itself and its loop and joins without _root_: the parameters p and P must not hide them. */
public class P {
    static int f(int p, int P, int f) {
        int s = f;
        for (int i = 0; i < p; i++) {
            if (i > P) s = s + 1; else s = s * 2;
            if (s > 40) s = f(p - 1, P, s - 40);
        }
        return s;
    }

    static int loop0(int p) {
        return p + 1;
    }

    static int g(int p) {
        int q = 0;
        while (q < p) q = q + loop0(q);
        return q;
    }
}
