// achates-fixture
// source: jvm-spec
// feature: JdkMathMinMax
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `Math.min` and `Math.max` for `int` and `long`, four rows of the table (docs/ir-spec.md 7.2 E1; docs/naming.md `min_i`, `min_j`,
// `max_i`, `max_j`). Both compare signed values: the edge inputs `MIN` and `MAX` are the cases that an unsigned or a narrowed
// comparison gets wrong (`min(MIN, 1)` is `MIN`, `max(-1, 0)` is 0, `max(MIN, MAX)` is `MAX`). `clamp` nests the two calls;
// `maxOf` and `minOf` fold an array, with `MIN` and `MAX` as the neutral start, so an empty array returns that neutral value.
public final class JdkMathMinMax {
    static int minI(int a, int b) { return Math.min(a, b); }
    static int maxI(int a, int b) { return Math.max(a, b); }
    static long minJ(long a, long b) { return Math.min(a, b); }
    static long maxJ(long a, long b) { return Math.max(a, b); }
    static int minAtEdges() { return Math.min(Integer.MIN_VALUE, 1) + Math.min(Integer.MAX_VALUE, -1) + Math.min(Integer.MIN_VALUE, Integer.MAX_VALUE); }
    static int maxAtEdges() { return Math.max(Integer.MIN_VALUE, 1) + Math.max(Integer.MAX_VALUE, -1) + Math.max(Integer.MIN_VALUE, Integer.MAX_VALUE); }
    static long minAtEdgesLong() { return Math.min(Long.MIN_VALUE, 1L) + Math.min(Long.MAX_VALUE, -1L) + Math.min(Long.MIN_VALUE, Long.MAX_VALUE); }
    static long maxAtEdgesLong() { return Math.max(Long.MIN_VALUE, 1L) + Math.max(Long.MAX_VALUE, -1L) + Math.max(Long.MIN_VALUE, Long.MAX_VALUE); }
    static int clamp(int x, int lo, int hi) { return Math.min(Math.max(x, lo), hi); }
    static long clampLong(long x, long lo, long hi) { return Math.min(Math.max(x, lo), hi); }
    static int maxOf(int[] a) {
        int m = Integer.MIN_VALUE;
        for (int i = 0; i < a.length; i++) { m = Math.max(m, a[i]); }
        return m;
    }
    static int minOf(int[] a) {
        int m = Integer.MAX_VALUE;
        for (int i = 0; i < a.length; i++) { m = Math.min(m, a[i]); }
        return m;
    }
    static long maxOfLong(long[] a) {
        long m = Long.MIN_VALUE;
        for (int i = 0; i < a.length; i++) { m = Math.max(m, a[i]); }
        return m;
    }
    static long minOfLong(long[] a) {
        long m = Long.MAX_VALUE;
        for (int i = 0; i < a.length; i++) { m = Math.min(m, a[i]); }
        return m;
    }
}
