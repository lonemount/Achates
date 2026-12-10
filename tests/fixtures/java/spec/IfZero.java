// achates-fixture
// source: jvm-spec
// feature: IfZero
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// The six `if<cond>` instructions against zero (JVMS 6.5: `ifeq`, `ifne`, `iflt`, `ifge`, `ifgt`, `ifle`), one method per
// source condition. A compiler writes the inverse test to jump over the `then` arm (`x == 0` becomes `ifne`), so the six
// methods use all six opcodes. Each arm returns a different number, so a swapped arm or a wrong test changes the result at 0,
// at -1 and at 1, and at MIN and MAX. `signum3` and `classify` chain the tests; `zeroOfExpr` tests an expression, `modTest`
// a remainder (`x % 2 == 0` on a negative odd number is -1, not 0).
public final class IfZero {
    static int eqZero(int x) {
        if (x == 0) return 10;
        return 20;
    }
    static int neZero(int x) {
        if (x != 0) return 10;
        return 20;
    }
    static int ltZero(int x) {
        if (x < 0) return 10;
        return 20;
    }
    static int geZero(int x) {
        if (x >= 0) return 10;
        return 20;
    }
    static int gtZero(int x) {
        if (x > 0) return 10;
        return 20;
    }
    static int leZero(int x) {
        if (x <= 0) return 10;
        return 20;
    }
    static int signum3(int x) {
        if (x > 0) return 1;
        if (x < 0) return -1;
        return 0;
    }
    static int classify(int x) {
        int r = 0;
        if (x == 0) r += 1;
        if (x != 0) r += 2;
        if (x < 0) r += 4;
        if (x >= 0) r += 8;
        if (x > 0) r += 16;
        if (x <= 0) r += 32;
        return r;
    }
    static int zeroOfExpr(int a, int b) {
        if (a - b == 0) return 1;
        return 0;
    }
    static int modTest(int x) {
        if (x % 2 == 0) return 1;
        if (x % 2 < 0) return -1;
        return 0;
    }
    static int elseArm(int x) {
        int r;
        if (x > 0) r = 5;
        else r = 6;
        return r + x;
    }
}
