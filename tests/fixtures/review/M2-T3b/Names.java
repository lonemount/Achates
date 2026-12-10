// achates-fixture
// source: promoted:review-M2-T3b
// feature: Names
// milestone: M2
// compilers: javac
// verdict: ACCEPT
// evidence: diff+monitor
// method: f(IIIIIIIII)I
// bound: jp1 in -6..6, tag1 in -6..6, ret1 in -6..6, sel1 in -6..6, fuel in -6..6, q1 in -6..6, r1 in -6..6, b1 in -6..6, jp2 in -6..6
// method: g(I)Z
// bound: x in -6..6
// method: h(I)I
// bound: n in -6..6
// method: join1(III)I
// bound: loop0 in -6..6, outline0 in -6..6, join2 in -6..6
// method: ret1(II)I
// bound: ret1 in -6..6, ret2 in -6..6
package rv;

/** Variables spelled like the names the emitter makes (jp1, tag1, ret1, sel1, fuel, q1, r1, b1, t1, join1, loop0, outline0). */
public class Names {
    static int f(int jp1, int tag1, int ret1, int sel1, int fuel, int q1, int r1, int b1, int jp2) {
        int s = 0;
        for (int i = 0; i < jp1; i++) {
            switch ((i + tag1) % 3) {
                case 0: s += ret1; break;
                case 1: s += q1 / (r1 + 1); break;
                default: s += f(i - 1, 0, 0, 0, 0, 1, 1, 0, 0);
            }
            if (s > sel1) s = s - fuel; else s = s + b1;
            if (s > 100) return s + jp2;
        }
        return s;
    }

    static boolean g(int x) {
        return x > 0;
    }

    static int h(int n) {
        int b1 = 0;
        int fuel = n;
        int tag1 = 0;
        int t1 = 2;
        while (fuel > 0) {
            if (g(fuel)) b1++;
            fuel--;
            tag1 = tag1 + b1 * t1;
        }
        return tag1;
    }

    static int join1(int loop0, int outline0, int join2) {
        int jp1 = loop0;
        for (int sel1 = 0; sel1 < outline0; sel1++) {
            if (sel1 % 2 == 0) jp1 += join2; else jp1 -= 1;
            switch (jp1 % 4) { case 0: jp1 += 3; break; case 1: continue; default: jp1 = jp1 * 2; }
            if (jp1 > 60) return join1(loop0 - 1, outline0 - 1, join2);
        }
        return jp1;
    }

    static int ret1(int ret1, int ret2) {
        int q1 = ret2 == 0 ? 1 : ret2;
        int r2 = ret1 / q1;
        return r2 + ret1 % q1;
    }
}
