// achates-fixture
// source: jvm-spec
// feature: ArrNullLocal
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null

package spec;

// A local that holds null is indexed or measured: every such method but the last ends in NullPointerException (JVMS 6.5:
// iaload, iastore, arraylength and the rest throw it when the array reference is null; `fineAfterAssign` replaces the null
// first and returns). The null check comes before the bounds check, so
// `indexAfterNull(x)` throws NullPointerException for every x, also for an index that is out of range. These methods have no
// array parameter; the checker sees a local bound to null and must still accept them (the model throws too).
public final class ArrNullLocal {
    static int loadNull() { int[] a = null; return a[0]; }
    static void storeNull(int i) { int[] a = null; a[i] = 1; }
    static int lengthNull() { int[] a = null; return a.length; }
    static long loadNullLong() { long[] a = null; return a[0]; }
    static int loadNullByte() { byte[] a = null; return a[0]; }
    static int loadNullShort() { short[] a = null; return a[0]; }
    static int loadNullChar() { char[] a = null; return a[0]; }
    static boolean loadNullBool() { boolean[] a = null; return a[0]; }
    static void storeNullLong(long v) { long[] a = null; a[0] = v; }
    static int indexAfterNull(int x) { int[] a = null; int v = a[x]; return v + 1; }
    static int fineAfterAssign(int x) { int[] a = null; a = new int[4]; return a[x & 3]; }
}
