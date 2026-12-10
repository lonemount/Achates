// achates-fixture
// source: jvm-spec
// feature: ArrCompound
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:narrow-compound

package spec;

// Compound assignment and increment on an array element: the array and the index are evaluated once (dup2), the element is
// read, combined and written back. `a[i++] = v` stores at the old index and leaves i one higher (`indexOnce`, `storeAdvance`).
// On byte, short and char elements the combined value is narrowed again before the store (`a[i] += x` is baload, iadd, i2b,
// bastore). `postInc` returns the value from before the increment, `preInc` the one after.
public final class ArrCompound {
    static void addTo(int[] a, int i, int x) { a[i] += x; }
    static void incr(int[] a, int i) { a[i]++; }
    static int postInc(int[] a, int i) { return a[i]++; }
    static int preInc(int[] a, int i) { return ++a[i]; }
    static int postDec(int[] a, int i) { return a[i]--; }
    static void storeAdvance(int[] a, int i, int v) { a[i++] = v; a[i++] = v + 1; }
    static int indexOnce(int[] a, int i) { a[i++] += 5; return i; }
    static int storeIncReturn(int[] a, int i, int v) { a[i++] = v; return i; }
    static void bits(int[] a, int i) { a[i] <<= 3; a[i] >>>= 1; a[i] ^= 0x55; }
    static void longAdd(long[] a, int i, long x) { a[i] += x; }
    static long longPostInc(long[] a, int i) { return a[i]++; }
    static void byteAdd(byte[] a, int i, int x) { a[i] += x; }
    static void byteIncr(byte[] a, int i) { a[i]++; }
    static void shortMul(short[] a, int i, int x) { a[i] *= x; }
    static void charIncr(char[] a, int i) { a[i]++; }
    static void charAdd(char[] a, int i, int x) { a[i] += x; }
}
