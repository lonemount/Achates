// achates-fixture
// source: pitfall
// feature: PitCharArith
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:char-width

package pitfall;

// Pitfall: arithmetic on chars is arithmetic on ints. `c + 1` is an int, so it is 65536 for 0xFFFF and `c - 1` is -1 for 0;
// `(char) (c + 1)` wraps. `a - b` of two chars is negative when `a < b`, and `a * b` can pass 2^31 (0xFFFF * 0xFFFF wraps in
// the int). `'0' + d` is an int, so a char result needs the cast. `hash` multiplies and wraps like String.hashCode does.
public final class PitCharArith {
    static int plusOneInt(char c) { return c + 1; }
    static char plusOneChar(char c) { return (char) (c + 1); }
    static int minusOneInt(char c) { return c - 1; }
    static char minusOneChar(char c) { return (char) (c - 1); }
    static int diff(char a, char b) { return a - b; }
    static int product(char a, char b) { return a * b; }
    static char sumChars(char a, char b) { return (char) (a + b); }
    static int average(char a, char b) { return (a + b) / 2; }
    static char digit(int d) { return (char) ('0' + d); }
    static int digitValue(char c) { return c - '0'; }
    static char toUpper(char c) { return (char) (c >= 'a' && c <= 'z' ? c - 32 : c); }
    static int hash(char[] a) {
        int h = 7;
        for (int i = 0; i < a.length; i++) { h = h * 31 + a[i]; }
        return h;
    }
}
