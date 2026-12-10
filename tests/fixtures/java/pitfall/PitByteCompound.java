// achates-fixture
// source: pitfall
// feature: PitByteCompound
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:signed-bytes, pitfall:narrow-cast, tricky:narrow-compound
// method: plusOneAssign
// method: plusOneCast
// method: times2
// method: incPost
// method: incInto
// method: at127
// method: atMinus128
// method: loopWrap
// bound: n in 0..300
// method: loopInc
// bound: n in 0..300

package pitfall;

// Pitfall: `b += 1` on a byte is not `b = b + 1` (that does not compile): the compiler adds the cast, `b = (byte) (b + 1)`, so
// the byte wraps. `at127` is 127 + 1 = -128 and `atMinus128` is -128 - 1 = 127. `times2` of 100 is -56. `loopWrap` and
// `loopInc` wrap the byte many times (n runs to 300, so `b++` goes round more than once); a loop that counts to a parameter
// has a bound on it (`docs/fixture-format.md` section 9.2), not on the behavior under test, which is the wrap.
public final class PitByteCompound {
    static byte plusOneAssign(byte b) { b += 1; return b; }
    static byte plusOneCast(byte b) { b = (byte) (b + 1); return b; }
    static byte times2(byte b) { b *= 2; return b; }
    static byte incPost(byte b) { b++; return b; }
    static int incInto(byte b) { b++; return b; }
    static int at127() { byte b = 127; b += 1; return b; }
    static int atMinus128() { byte b = -128; b -= 1; return b; }
    static int loopWrap(int n, int step) {
        byte b = 0;
        for (int i = 0; i < n; i++) { b += step; }
        return b;
    }
    static int loopInc(int n) {
        byte b = 0;
        for (int i = 0; i < n; i++) { b++; }
        return b;
    }
}
