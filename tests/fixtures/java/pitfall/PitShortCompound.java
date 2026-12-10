// achates-fixture
// source: pitfall
// feature: PitShortCompound
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:narrow-cast, tricky:narrow-compound
// method: plusOneAssign
// method: plusOneCast
// method: times2
// method: incPost
// method: at32767
// method: atMin
// method: loopWrap
// bound: n in 0..120
// method: loopInc
// bound: n in 0..300

package pitfall;

// Pitfall: `s += 1` on a short is `s = (short) (s + 1)`: 32767 + 1 is -32768 and -32768 - 1 is 32767. `times2` of 20000 is -25536.
// `loopWrap` adds a parameter `step` n times, so a step of 1000 goes round the short's range in 66 steps (n runs to 120); the
// bound is on the count, not on `step`, whose edge values are the point.
public final class PitShortCompound {
    static short plusOneAssign(short s) { s += 1; return s; }
    static short plusOneCast(short s) { s = (short) (s + 1); return s; }
    static short times2(short s) { s *= 2; return s; }
    static short incPost(short s) { s++; return s; }
    static int at32767() { short s = 32767; s += 1; return s; }
    static int atMin() { short s = -32768; s -= 1; return s; }
    static int loopWrap(int n, int step) {
        short s = 0;
        for (int i = 0; i < n; i++) { s += step; }
        return s;
    }
    static int loopInc(int n) {
        short s = 0;
        for (int i = 0; i < n; i++) { s++; }
        return s;
    }
}
