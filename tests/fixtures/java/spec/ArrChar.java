// achates-fixture
// source: jvm-spec
// feature: ArrChar
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:char-width
// method: fresh
// bound: n in -3..40
// method: load
// method: loadChar
// method: store
// method: storeChar
// method: roundTrip
// method: increment
// method: sum
// method: upperInPlace

package spec;

// newarray char, caload, castore. caload zero-extends: a char 0xFFFF reads as 65535 and never as -1; castore keeps the low 16
// bits (`roundTrip`: -1 comes back as 65535). `increment` wraps 65535 to 0. `upperInPlace` is the classic ASCII case change.
public final class ArrChar {
    static char[] fresh(int n, int v) {
        char[] a = new char[n];
        for (int i = 0; i < n; i++) { a[i] = (char) (v + i); }
        return a;
    }
    static int load(char[] a, int i) { return a[i]; }
    static char loadChar(char[] a, int i) { return a[i]; }
    static void store(char[] a, int i, int v) { a[i] = (char) v; }
    static void storeChar(char[] a, int i, char c) { a[i] = c; }
    static int roundTrip(char[] a, int i, int v) { a[i] = (char) v; return a[i]; }
    static void increment(char[] a, int i) { a[i]++; }
    static int sum(char[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
    static void upperInPlace(char[] a) {
        for (int i = 0; i < a.length; i++) {
            char c = a[i];
            if (c >= 'a' && c <= 'z') { a[i] = (char) (c - 32); }
        }
    }
}
