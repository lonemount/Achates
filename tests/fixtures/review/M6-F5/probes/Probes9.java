package ownership;

import java.util.Arrays;

// The reviewer's probes of M6-F5 (no marker: run.sh prepends a header in a scratch root and runs the CLI on them; expected/probes.txt
// pins each record, from docs/ir-spec.md 7, 7.1, 7.2 and L38 and docs/ownership.md 5.2 and 6, and tools/scan9.py derives the lifter's).
public final class Probes9 {
    static final int[] T = {1, 2, 3, 4};
    static final int[] EMPTY = new int[0];
    static final int[] T2 = {7, 8};
    static final int[][] G = {{1, 2}, {3, 4}};

    // P1 (5.2, "Writes into statics": "even for zero length, an empty fill or equal copy positions"): the file M6-F5 dropped
    static void zeroEqual() { System.arraycopy(T, 0, T, 0, 0); }

    // P2 the empty fill of a frozen table, also dropped by M6-F5's notes
    static void emptyFill(int v) { Arrays.fill(EMPTY, v); }

    // P3 "transitively through a lifted wrapper's W": a wrapper of a wrapper
    static void fillAny(int[] a, int v) { Arrays.fill(a, v); }

    static void mid(int[] a, int v) { fillAny(a, v); }

    static void outer(int v) { mid(T, v); }

    // P4 a table copied into a fresh array that is returned
    static int[] copyOut() {
        int[] d = new int[4];
        System.arraycopy(T, 0, d, 0, 4);
        return d;
    }

    // P5 ownership.md 6, statics: a table passed to a read-only helper whose closure reads a reference static is ALIAS_ARGS
    static int peekBoth(int[] a) { return a[0] + T2[0]; }

    static int viaPeek() { return peekBoth(T); }

    // P6 the same helper without the static read: accepted
    static int peek(int[] a) { return a[0]; }

    static int viaPlainPeek() { return peek(T); }

    // P7 7.2 E2 item 3, second paragraph: a caller that 7.1 alone refuses has the analysis, so its int[] copy links
    static int fl(int x) {
        float f = x;
        return (int) f;
    }

    static int copyThenRefusedCallee(int[] a, int[] b) {
        System.arraycopy(a, 0, b, 0, 1);
        return fl(a[0]);
    }

    // P8 a type-row caller whose copy has a null source: "A known null entry takes that type from the other operand"
    static void mergeNullSrc(boolean c, int[] ia, long[] la, int[] d) {
        Object o = c ? ia : la;
        System.arraycopy(null, 0, d, 0, 0);
        if (o == null) { d[0] = 0; }
    }

    // P9 the same with two long[] operands: links
    static void mergeLongs(boolean c, int[] ia, long[] la, long[] lb) {
        Object o = c ? ia : la;
        System.arraycopy(la, 0, lb, 0, 1);
        if (o == null) { lb[0] = 0; }
    }

    // P10 boolean[] into byte[]: "[Z and [B are distinct", no link
    static void mergeBoolByte(boolean c, int[] ia, long[] la, boolean[] z, byte[] b) {
        Object o = c ? ia : la;
        System.arraycopy(z, 0, b, 0, 0);
        if (o == null) { ia[0] = 0; }
    }

    // P11 copyOf of a table's row, the copy written: the row is untouched, accepted
    static int rowCopyWrite(int r, int v) {
        int[] c = Arrays.copyOf(G[r], 2);
        c[0] = v;
        return c[0] + G[r][0];
    }

    // P12 a store into a row of a table: the lifter's STATIC_ARRAY_WRITE (step 3, L38)
    static void storeRow(int r, int v) { G[r][0] = v; }

    // P13 a range fill, a blocked row (7.2, "The committed verdicts"): UNKNOWN_EXTERNAL
    static void rangeFill(int[] a, int v) { Arrays.fill(a, 0, 1, v); }
}
