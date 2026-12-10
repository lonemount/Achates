// achates-fixture
// source: jvm-spec
// feature: JdkArraysFill
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: fillI
// method: fillJ
// method: fillB
// method: fillS
// method: fillC
// method: fillZ
// method: fillByteMax
// method: fillByteMin
// method: fillShortMin
// method: fillCharMax
// method: fillLongMin
// method: fillTrue
// method: fillThenSum
// method: fillTwice
// method: fillFresh
// bound: n in -3..40
// method: rangeI
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([IIII)V
// evidence: none
// method: rangeJ
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([JIIJ)V
// evidence: none
// method: rangeB
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([BIIB)V
// evidence: none
// method: rangeS
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([SIIS)V
// evidence: none
// method: rangeC
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([CIIC)V
// evidence: none
// method: rangeZ
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#fill([ZIIZ)V
// evidence: none

package spec;

// `java.util.Arrays.fill`, both forms (docs/ir-spec.md 7.2 E1). The whole-array form `fill(T[], T)` is a row of the table for each of
// the six primitive element types: it throws `NullPointerException` for a null array and otherwise stores the value in every
// element, an empty array included (docs/naming.md "Behaviour on the pinned JDK"; `fillThenSum` and `fillTwice` read the result back,
// `fillFresh` fills a new array of the caller's length, and the constants `fillByteMax` ... `fillTrue` store the ends of each element
// type: 127, -128, -32768, 65535, `Long.MIN_VALUE`, `true`, each an in-range argument for the `byte`, `short`, `char` and
// `boolean` parameters, docs/ir-spec.md 3.2.3 rule 1). The range form `fill(T[], int, int, T)` is not a row: its range check builds
// the message of its `IllegalArgumentException` with code outside the closed grammar of E3 (docs/ir-spec.md 7.2, "The committed
// verdicts": the six range descriptors are blocked), so a caller of `rangeI` ... `rangeZ` is refused with `UNKNOWN_EXTERNAL` and the
// descriptor of the call. The call of the whole-array form inside the same file is unaffected by that refusal.
public final class JdkArraysFill {
    static void fillI(int[] a, int v) { java.util.Arrays.fill(a, v); }
    static void fillJ(long[] a, long v) { java.util.Arrays.fill(a, v); }
    static void fillB(byte[] a, byte v) { java.util.Arrays.fill(a, v); }
    static void fillS(short[] a, short v) { java.util.Arrays.fill(a, v); }
    static void fillC(char[] a, char v) { java.util.Arrays.fill(a, v); }
    static void fillZ(boolean[] a, boolean v) { java.util.Arrays.fill(a, v); }
    static void fillByteMax(byte[] a) { java.util.Arrays.fill(a, Byte.MAX_VALUE); }
    static void fillByteMin(byte[] a) { java.util.Arrays.fill(a, Byte.MIN_VALUE); }
    static void fillShortMin(short[] a) { java.util.Arrays.fill(a, Short.MIN_VALUE); }
    static void fillCharMax(char[] a) { java.util.Arrays.fill(a, Character.MAX_VALUE); }
    static void fillLongMin(long[] a) { java.util.Arrays.fill(a, Long.MIN_VALUE); }
    static void fillTrue(boolean[] a) { java.util.Arrays.fill(a, true); }
    static int fillThenSum(int[] a, int v) {
        java.util.Arrays.fill(a, v);
        int s = a.length;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
    static int fillTwice(int[] a, int v, int w) {
        java.util.Arrays.fill(a, v);
        java.util.Arrays.fill(a, w);
        return a.length == 0 ? 0 : a[0];
    }
    static int[] fillFresh(int n, int v) {
        int[] t = new int[n];
        java.util.Arrays.fill(t, v);
        return t;
    }
    static void rangeI(int[] a, int from, int to, int v) { java.util.Arrays.fill(a, from, to, v); }
    static void rangeJ(long[] a, int from, int to, long v) { java.util.Arrays.fill(a, from, to, v); }
    static void rangeB(byte[] a, int from, int to, byte v) { java.util.Arrays.fill(a, from, to, v); }
    static void rangeS(short[] a, int from, int to, short v) { java.util.Arrays.fill(a, from, to, v); }
    static void rangeC(char[] a, int from, int to, char v) { java.util.Arrays.fill(a, from, to, v); }
    static void rangeZ(boolean[] a, int from, int to, boolean v) { java.util.Arrays.fill(a, from, to, v); }
}
