// achates-fixture
// source: pitfall
// feature: PitSubOverflowInt
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:overflow@int

package pitfall;

// Pitfall: int subtraction wraps: MIN - 1 == MAX, 0 - MIN == MIN.
public final class PitSubOverflowInt {
    public static int sub(int a, int b) { return a - b; }
    public static int subOne(int a) { return a - 1; }
    public static int fromZero(int b) { return 0 - b; }
    public static int subMax(int a) { return a - Integer.MAX_VALUE; }
    public static int subMin(int a) { return a - Integer.MIN_VALUE; }
}
