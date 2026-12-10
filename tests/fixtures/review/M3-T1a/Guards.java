// achates-fixture
// source: promoted:review-M3-T1a
// feature: Guards
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: valueJoin(Z[IIII)V
// bound: c in 0..1
// method: addJoin(Z[II)V
// bound: c in 0..1
// method: switchElem([II)I
// method: longIndex([IJ)I
// method: charIndex([IC)I
// method: deep([III)I
// method: loopSwitch([II)I
// method: whileNull([I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: len(a) in 1..8
// method: bit([ZII)Z
package review;

// Reviewer fixture (M3-T1a, "where to push" 3: V-NN-1, V-IDX-1 and the structurer). A store whose value or index comes through a join (the array and the index are stack variables at the `iastore`), a `switch` on an element, a `long` and a `char` index, an element access 36 `if`s deep (the structurer outlines; the check and its use stay in one array), a `switch` inside a loop that reads and writes elements, a loop that assigns `null` to the array it tests, and a `boolean[]` written from an `int` expression.
// Verdicts (from docs/ownership.md, M6-T1a's text; M6-T1e's reviewer step): `whileNull` is accepted: at the loop head `a` is `M((P(0)))` (`Ref((P(0))) ⊔ Null`), and the `nullcmp` refines it (section 4, the two null refinements) before the `alen`. Its bound keeps the array non-empty: an empty one never ends the loop. The comment is two lines so that no line number moves.
public class Guards {
    public static void valueJoin(boolean c, int[] a, int i, int x, int y) {
        a[i] = c ? x : y;
    }

    public static void addJoin(boolean c, int[] a, int i) {
        a[i] += c ? 1 : 2;
    }

    public static int switchElem(int[] a, int i) {
        switch (a[i]) {
            case 1: return 10;
            case 2: return 20;
            default: return a[i] + 1;
        }
    }

    public static int longIndex(int[] a, long l) {
        return a[(int) l];
    }

    public static int charIndex(int[] a, char c) {
        return a[c];
    }

    public static int deep(int[] a, int i, int n) {
        if (n > 0) { if (n > 1) { if (n > 2) { if (n > 3) { if (n > 4) { if (n > 5) { if (n > 6) { if (n > 7) {
        if (n > 8) { if (n > 9) { if (n > 10) { if (n > 11) { if (n > 12) { if (n > 13) { if (n > 14) { if (n > 15) {
        if (n > 16) { if (n > 17) { if (n > 18) { if (n > 19) { if (n > 20) { if (n > 21) { if (n > 22) { if (n > 23) {
        if (n > 24) { if (n > 25) { if (n > 26) { if (n > 27) { if (n > 28) { if (n > 29) { if (n > 30) { if (n > 31) {
        if (n > 32) { if (n > 33) { if (n > 34) { if (n > 35) {
            a[i] = a[i] + n;
            return a[i];
        } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } } }
        return -1;
    }

    public static int loopSwitch(int[] a, int n) {
        int s = 0;
        for (int i = 0; i < a.length; i++) {
            switch (i % 3) {
                case 0: s += a[i]; break;
                case 1: a[i] = s; break;
                default: s -= a[i];
            }
        }
        return s;
    }

    public static int whileNull(int[] a) {
        int s = 0;
        while (a != null && s < 10) {
            s += a.length;
            if (s > 5) {
                a = null;
            }
        }
        return s;
    }

    public static boolean bit(boolean[] f, int i, int x) {
        f[i] = (x & 1) != 0;
        return f[i];
    }
}
