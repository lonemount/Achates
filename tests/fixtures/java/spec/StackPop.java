// achates-fixture
// source: jvm-spec
// feature: StackPop
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: bump
// method: bumpLong
// method: quot
// method: quotLong
// method: popInt
// method: popLong
// method: discardDiv
// method: discardDivLong
// method: popTwice
// method: popMixed
// method: popAmongLive
// method: popInLoop
// bound: n in -5..2000

package spec;

// A call used as a statement leaves its result on the operand stack, and the compiler drops it: `pop` for an `int` result,
// `pop2` for a `long` (JVMS 6.5: `pop2` pops one category-2 value or two category-1 values). The call still happens, so the
// callee's throw is not lost: `discardDiv` throws for a zero divisor although the quotient is not used. `popInt` and `popLong`
// are the plain forms; `popTwice` drops two results; `popMixed` an `int` and then a `long`; `popAmongLive` keeps a value in a
// local and a value on the stack while a result is dropped; `popInLoop` drops a result in each turn (bounded by `n`).
public final class StackPop {
    static int bump(int x) { return x * 3 + 1; }
    static long bumpLong(long x) { return x * 3L + 1L; }
    static int quot(int a, int b) { return a / b; }
    static long quotLong(long a, long b) { return a / b; }
    static int popInt(int x) {
        bump(x);
        return x;
    }
    static long popLong(long x) {
        bumpLong(x);
        return x;
    }
    static int discardDiv(int a, int b) {
        quot(a, b);
        return a;
    }
    static long discardDivLong(long a, long b) {
        quotLong(a, b);
        return a;
    }
    static int popTwice(int x) {
        bump(x);
        bump(x + 1);
        return x + 2;
    }
    static int popMixed(int x, long y) {
        bump(x);
        bumpLong(y);
        return x - 1;
    }
    static long popAmongLive(int x, long y) {
        long keep = y + x;
        long r = keep + (long) bump(x);
        bumpLong(keep);
        bump((int) keep);
        return r + keep;
    }
    static int popInLoop(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            bump(i);
            bumpLong(i);
            s += i;
        }
        return s;
    }
}
