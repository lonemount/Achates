// achates-fixture
// source: tricky-source
// feature: AlgoReverseBits
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-reverse-bits@int, tricky:algo-reverse-bits@long

package tricky;

// Bit reversal by a loop of 32 or 64 turns, and by swapping halves with masks and shifts (`reverseMasks`), on int and long.
// The result is checked against nothing here: the differential run compares the JVM with the model on each input.
public final class AlgoReverseBits {
    static int reverseLoop(int x) {
        int r = 0;
        for (int i = 0; i < 32; i++) {
            r = (r << 1) | (x & 1);
            x >>>= 1;
        }
        return r;
    }
    static int reverseMasks(int x) {
        x = ((x >>> 1) & 0x55555555) | ((x & 0x55555555) << 1);
        x = ((x >>> 2) & 0x33333333) | ((x & 0x33333333) << 2);
        x = ((x >>> 4) & 0x0F0F0F0F) | ((x & 0x0F0F0F0F) << 4);
        x = ((x >>> 8) & 0x00FF00FF) | ((x & 0x00FF00FF) << 8);
        return (x >>> 16) | (x << 16);
    }
    static long reverseLong(long x) {
        long r = 0;
        for (int i = 0; i < 64; i++) {
            r = (r << 1) | (x & 1L);
            x >>>= 1;
        }
        return r;
    }
    static boolean palindrome(int x) { return reverseLoop(x) == x; }
}
