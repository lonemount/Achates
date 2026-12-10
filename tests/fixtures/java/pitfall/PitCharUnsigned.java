// achates-fixture
// source: pitfall
// feature: PitCharUnsigned
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:char-width, pitfall:narrow-cast

package pitfall;

// Pitfall: a char is an unsigned 16-bit value. `(char) -1` is 65535; caload zero-extends, so an element never reads negative
// (`loadNegative` is always false, `shiftRight` of an element is never negative). Widening a char to int or long never
// smears a sign (`toLong`, `castToLong`); casting a byte or a short to char sign-extends first and then keeps 16 bits, so a
// negative byte becomes a char above 0xff00.
public final class PitCharUnsigned {
    static int castMinusOne() { return (char) -1; }
    static char minusOneChar() { return (char) -1; }
    static int fromInt(int x) { return (char) x; }
    static int fromNegByte(byte b) { return (char) b; }
    static int fromShort(short s) { return (char) s; }
    static boolean neverNegative(char c) { return c < 0; }
    static boolean aboveHalf(char c) { return c > 0x7fff; }
    static int loadAt(char[] a, int i) { return a[i]; }
    static boolean loadNegative(char[] a, int i) { return a[i] < 0; }
    static long toLong(char[] a, int i) { return a[i]; }
    static long castToLong(int x) { return (char) x; }
    static int shiftRight(char[] a, int i) { return a[i] >> 8; }
    static int sum(char[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
}
