// achates-fixture
// source: jvm-spec
// feature: IfIcmp
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// The six `if_icmp<cond>` instructions (JVMS 6.5), one method per source condition: a compiler writes the inverse test to
// jump over the `then` arm, so the six methods use all six opcodes. Both operands are parameters, so the generated inputs
// reach equal operands, neighbours (a and a+1), and MIN against MAX both ways. The order of the operands matters (`a < b` is
// not `b < a`), and the comparison is signed. `diffLess` compares `a - b` with a constant after the subtraction wrapped.
// `constRight` compares with a constant that does not fit in a byte, `constLeft` puts the constant on the left.
public final class IfIcmp {
    static int eq(int a, int b) {
        if (a == b) return 10;
        return 20;
    }
    static int ne(int a, int b) {
        if (a != b) return 10;
        return 20;
    }
    static int lt(int a, int b) {
        if (a < b) return 10;
        return 20;
    }
    static int ge(int a, int b) {
        if (a >= b) return 10;
        return 20;
    }
    static int gt(int a, int b) {
        if (a > b) return 10;
        return 20;
    }
    static int le(int a, int b) {
        if (a <= b) return 10;
        return 20;
    }
    static int diffLess(int a, int b) {
        if (a - b < 0) return 1;
        return 0;
    }
    static int constRight(int x) {
        if (x > 100000) return 1;
        if (x < -100000) return -1;
        return 0;
    }
    static int constLeft(int x) {
        if (7 <= x) return 1;
        return 0;
    }
    static int exprBoth(int a, int b, int c) {
        if (a + b > b + c) return 1;
        if (a * 2 == c) return 2;
        return 3;
    }
    static int max(int a, int b) {
        int m = a;
        if (b > a) m = b;
        return m;
    }
    static int clamp(int x, int lo, int hi) {
        if (x < lo) return lo;
        if (x > hi) return hi;
        return x;
    }
    static int cmp3(int a, int b) {
        if (a < b) return -1;
        if (a > b) return 1;
        return 0;
    }
}
