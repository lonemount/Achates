// achates-fixture
// source: pitfall
// feature: PitCharCompare
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:char-width, pitfall:signed-bytes

package pitfall;

// Pitfall: chars compare as unsigned numbers (they widen to a non-negative int). `less` of 0x8000 and 0x7fff is false, where
// the same two as shorts (`lessAsShort`) are -32768 < 32767, true. `c < -1` is never true. `equalsMax` meets 0xffff, which is
// not -1. `maxChar` of an array with a 0xffff element is 65535, not 0.
public final class PitCharCompare {
    static boolean isHigh(char c) { return c > 0x7fff; }
    static boolean less(char a, char b) { return a < b; }
    static boolean lessAsShort(char a, char b) { return (short) a < (short) b; }
    static boolean equalsMax(char c) { return c == 0xffff; }
    static int compare(char a, char b) { return a < b ? -1 : (a == b ? 0 : 1); }
    static boolean inRange(char c, char lo, char hi) { return lo <= c && c <= hi; }
    static boolean isUpperAscii(char c) { return c >= 'A' && c <= 'Z'; }
    static boolean lessThanNegative(char c) { return c < -1; }
    static boolean arrayLess(char[] a, int i, int j) { return a[i] < a[j]; }
    static int maxChar(char[] a) {
        char m = 0;
        for (int i = 0; i < a.length; i++) { if (a[i] > m) { m = a[i]; } }
        return m;
    }
}
