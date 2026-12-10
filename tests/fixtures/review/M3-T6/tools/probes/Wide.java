// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Wide
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: WideDriver#run
// covers: rule:params-borrowed

package probe;

public final class Wide {
    static long mix(long a, int[][] b, double c, int[][] d, byte e, boolean z, char ch, short s, float f, int[] last) {
        b[0] = d[0];
        return a + (long) c + e + (z ? 1 : 0) + ch + s + (long) f + last.length;
    }
}
final class WideDriver {
    static void run() {
        long r = Wide.mix(1L << 40, new int[1][1], 2.5, new int[1][1], (byte) -3, true, 'A', (short) -7, 9.75f, new int[4]);
        long want = (1L << 40) + 2 - 3 + 1 + 65 - 7 + 9 + 4;
        if (r != want) throw new AssertionError("the wrapper changed the arguments: " + r + " != " + want);
    }
}
