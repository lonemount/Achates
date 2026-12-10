// achates-fixture
// source: jvm-spec
// feature: ArrLiteral
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// An array initialiser is newarray, then for each element dup, the index, the value, the store. The constants of a byte,
// short, char or boolean array are written by the same stores (a byte -128 is the int -128 stored by bastore). Indexing a
// literal outside its length throws. A nested initialiser is anewarray, which the lifter refuses (`UnsupPartialMulti`'s
// rule), so it is not here.
public final class ArrLiteral {
    static int[] three() { return new int[] {1, 2, 3}; }
    static int sumLit() { int[] a = {10, 20, 30, 40}; return a[0] + a[1] + a[2] + a[3]; }
    static int pick(int i) { int[] t = {5, 4, 3, 2, 1}; return t[i]; }
    static long pickLong(int i) { long[] t = {1L << 40, -1L, 0L}; return t[i]; }
    static byte[] bytes() { return new byte[] {-1, 0, 127, -128}; }
    static int pickByte(int i) { byte[] t = {-1, 0, 127, -128}; return t[i]; }
    static int pickChar(int i) { char[] t = {'a', 'z', '￿'}; return t[i]; }
    static int pickShort(int i) { short[] t = {-1, 32767, -32768}; return t[i]; }
    static boolean pickBool(int i) { boolean[] t = {true, false, true}; return t[i]; }
    static int[] fromParams(int x, int y) { return new int[] {x, y, x + y}; }
    static int emptyLen() { int[] t = {}; return t.length; }
}
