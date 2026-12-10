// achates-fixture
// source: jvm-spec
// feature: IntShift
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// ishl, ishr, iushr on int with a variable count, including counts outside 0..31 (only the low five bits of the count are
// used) and negative counts.
public final class IntShift {
    static int shl(int a, int n) { return a << n; }
    static int shr(int a, int n) { return a >> n; }
    static int ushr(int a, int n) { return a >>> n; }
    static int shlTwice(int a, int n, int m) { return (a << n) << m; }
    static int rotl(int a, int n) { return (a << n) | (a >>> -n); }
    static int rotr(int a, int n) { return (a >>> n) | (a << -n); }
    static int shiftOfSum(int a, int n, int m) { return a >> (n + m); }
}
