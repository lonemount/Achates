// achates-fixture
// source: pitfall
// feature: PitRemMinLong
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:min-div-minus-one@long

package pitfall;

// Corner (JVMS 6.5 lrem): MIN % -1 is 0 and does not throw.
public final class PitRemMinLong {
    public static long rem(long a, long b) { return a % b; }
    public static long remByNegOne(long a) { return a % -1L; }
    public static long minRemBy(long b) { return Long.MIN_VALUE % b; }
}
