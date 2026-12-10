// achates-fixture
// source: pitfall
// feature: PitCharIncWrap
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:char-width, tricky:narrow-compound
// method: inc
// method: dec
// method: incAsInt
// method: postIncValue
// method: preIncValue
// method: incMax
// method: decZero
// method: loopWrap
// bound: n in 0..40
// method: loopDown
// bound: n in 0..40

package pitfall;

// Pitfall: `c++` on a char at '\uffff' gives 0, and `c--` at 0 gives '\uffff': the increment is `(char) (c + 1)`, an i2c after the
// iadd, not a 16-bit-aware instruction. `incAsInt` reads the wrapped value back as an int, so it is 0 and never 65536.
// `postIncValue` returns the old value and `preIncValue` the new, both as chars. `loopWrap` starts at any char, with edge
// values near 0xFFFF, and takes up to 40 steps, so it passes the wrap.
public final class PitCharIncWrap {
    static char inc(char c) { c++; return c; }
    static char dec(char c) { c--; return c; }
    static int incAsInt(char c) { c++; return c; }
    static char postIncValue(char c) { return c++; }
    static char preIncValue(char c) { return ++c; }
    static int loopWrap(char start, int n) {
        char c = start;
        for (int i = 0; i < n; i++) { c++; }
        return c;
    }
    static int loopDown(char start, int n) {
        char c = start;
        for (int i = 0; i < n; i++) { c--; }
        return c;
    }
    static char incMax() { char c = '\uffff'; c++; return c; }
    static char decZero() { char c = 0; c--; return c; }
}
