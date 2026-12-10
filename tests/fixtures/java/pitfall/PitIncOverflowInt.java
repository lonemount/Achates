// achates-fixture
// source: pitfall
// feature: PitIncOverflowInt
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@int

package pitfall;

// Pitfall: `iinc` wraps at MAX and MIN. Loop-free: the loop-counter half is PitLoopCounterOverflow (M2).
// `x++`, `x--`, `x += 127`, `x += -128` use the byte delta of `iinc`; `x += 1000` and `x += -32768` use `wide iinc`.
public final class PitIncOverflowInt {
    public static int incr(int x) { x++; return x; }
    public static int decr(int x) { x--; return x; }
    public static int postIncr(int x) { return x++; }
    public static int incrMax(int x) { x += 127; return x; }
    public static int incrMin(int x) { x += -128; return x; }
    public static int incrWide(int x) { x += 1000; return x; }
    public static int decrWide(int x) { x += -32768; return x; }
    public static int incrTwice(int x) { x++; x++; return x; }
}
