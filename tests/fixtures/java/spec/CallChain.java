// achates-fixture
// source: jvm-spec
// feature: CallChain
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// A chain of five calls (`e1` calls `e2` ... `e5`) with a different step at each level, so a call that takes its argument from
// the wrong slot changes the result. `argOrder` passes three call results to a method that weighs its parameters differently:
// the order of evaluation and of parameters shows in the sum. `leftOperand` keeps a value on the operand stack across two calls.
// `divArgs` makes the second argument a divisor that is zero for some inputs, so the call throws after the first was evaluated.
// `mixedChain` alternates int and long parameters down the chain.
public final class CallChain {
    static int e5(int x) { return x * 7; }
    static int e4(int x) { return e5(x ^ 3) + x; }
    static int e3(int x) { return e4(x) - x; }
    static int e2(int x) { return e3(x + 2) * 2; }
    static int e1(int x) { return e2(x) + 1; }
    static int chain(int x) { return e1(x); }
    static int weigh(int a, int b, int c) { return a * 100 + b * 10 + c; }
    static int step(int x) { return x * 3 + 1; }
    static int argOrder(int x, int y, int z) { return weigh(step(x), step(y) - 1, step(z) + e1(z)); }
    static int leftOperand(int x, int y) { return x - e1(y) - e1(x); }
    static int quot(int a, int b) { return a / b; }
    static int shrink(int b) { return b - (b / 4) * 4; }
    static int divArgs(int a, int b) { return quot(e1(a), shrink(b)); }
    static long m5(int x) { return x * 5L; }
    static int m4(long x) { return (int) x + 1; }
    static long m3(int x) { return m4(x * 2L) - 3L; }
    static int m2(long x) { return (int) (m3((int) x) >> 1); }
    static long mixedChain(int x) { return m2(m5(x) + 1L); }
}
