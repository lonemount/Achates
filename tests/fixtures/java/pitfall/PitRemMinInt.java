// achates-fixture
// source: pitfall
// feature: PitRemMinInt
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:min-div-minus-one@int

package pitfall;

// Corner (JVMS 6.5 irem): MIN % -1 is 0 and does not throw; the Rust `%` panics on it.
public final class PitRemMinInt {
    public static int rem(int a, int b) { return a % b; }
    public static int remByNegOne(int a) { return a % -1; }
    public static int minRemBy(int b) { return Integer.MIN_VALUE % b; }
}
