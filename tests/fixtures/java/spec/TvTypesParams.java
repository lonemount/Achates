// achates-fixture
// source: jvm-spec
// feature: TvTypesParams
// compilers: javac, ecj
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-type-letters

package spec;

// Translation validation (M12-F1): every type letter of a parameter, a result, a local and a field. A boundary type (Z, B, S, C) is an `I`
// inside a body (docs/ir-spec.md section 1) and is crossed with the conversions of 3.2.1; a char widens unsigned, a byte and a short signed.
public final class TvTypesParams {
    static boolean idZ(boolean x) { return x; }
    static byte idB(byte x) { return x; }
    static short idS(short x) { return x; }
    static char idC(char x) { return x; }
    static int idI(int x) { return x; }
    static long idJ(long x) { return x; }
    static boolean notZ(boolean x) { return !x; }
    static int widenB(byte x) { return x; }
    static int widenS(short x) { return x; }
    static int widenC(char x) { return x; }
    static long widenIJ(int x) { return x; }
    static byte narrowB(int x) { return (byte) x; }
    static short narrowS(int x) { return (short) x; }
    static char narrowC(int x) { return (char) x; }
    static boolean isNeg(int x) { return x < 0; }
    static int mixed(boolean z, byte b, short s, char c, int i, long j) {
        int r = z ? 1 : 0;
        r += b;
        r += s;
        r += c;
        r += i;
        r += (int) j;
        return r;
    }
    static boolean firstZ(boolean[] a) { return a[0]; }
    static byte firstB(byte[] a) { return a[0]; }
    static short firstS(short[] a) { return a[0]; }
    static char firstC(char[] a) { return a[0]; }
    static int firstI(int[] a) { return a[0]; }
    static long firstJ(long[] a) { return a[0]; }
    static int corner(int[][] a) { return a[0][0]; }
    static long cornerJ(long[][] a) { return a[0][0]; }
    static int lenOf(byte[] a) { return a.length; }
    static int getAll(Cell c) { return c.i + c.b + c.s + c.c + (c.z ? 1 : 0) + (int) c.j; }
    static void setAll(Cell c, int v) {
        c.z = (v & 1) != 0;
        c.b = (byte) v;
        c.s = (short) v;
        c.c = (char) v;
        c.i = v;
        c.j = v;
    }
    static int firstOf(Cell c) { return c.a[0]; }
}

final class Cell {
    boolean z;
    byte b;
    short s;
    char c;
    int i;
    long j;
    int[] a = new int[4];

    static Cell gen(int seed) {
        Cell c = new Cell();
        c.z = (seed & 1) != 0;
        c.b = (byte) (seed * 37);
        c.s = (short) (seed * 4001);
        c.c = (char) (seed * 20011);
        c.i = seed * 1000003;
        c.j = seed * 4000000007L;
        c.a = new int[] {seed, 2, 3, 4};
        return c;
    }
}
