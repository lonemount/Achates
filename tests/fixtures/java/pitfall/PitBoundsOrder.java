// achates-fixture
// source: pitfall
// feature: PitBoundsOrder
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks, pitfall:null
// method: valueBeforeCheck
// method: indexBeforeValue
// method: compoundLoadFirst
// method: nullStoreValueFirst
// method: nullLoadIndexFirst
// method: nullBeforeBounds
// method: nullLength
// method: sizeBeforeIndex
// bound: n in -3..40
// method: loadsLeftToRight
// method: storeLeftIndexFirst

package pitfall;

// Pitfall: the order in which the JVM checks and evaluates things, seen through which exception comes out (only the class is
// compared). For `a[i] = e` (JLS 15.26.1, JVMS 6.5 iastore): the array reference, the index and the value `e` are all evaluated
// first, and only then is the array tested for null and the index for range. So `a[i] = 100 / d` with d = 0 throws
// ArithmeticException even when `i` is out of range (`valueBeforeCheck`), and `a[i / d] = a[i]` evaluates the index `i / d`
// (ArithmeticException for d = 0) before the right side `a[i]`. `a[i] += 100 / d` is the other way: the load of `a[i]` is part
// of the compound and comes first, so a bad `i` throws ArrayIndexOutOfBoundsException before the division (`compoundLoadFirst`).
// On a null local the same order holds: `n[0] = 100 / d` throws ArithmeticException for d = 0 and NullPointerException
// otherwise; a load `n[10 / d]` evaluates its index first; and a null array is tested before any bounds test (`nullBeforeBounds`
// throws NullPointerException for every `i`). The array parameters of the other methods are never null (assumption `nonnull`).
public final class PitBoundsOrder {
    static void valueBeforeCheck(int[] a, int i, int d) { a[i] = 100 / d; }
    static void indexBeforeValue(int[] a, int i, int d) { a[i / d] = a[i]; }
    static void compoundLoadFirst(int[] a, int i, int d) { a[i] += 100 / d; }
    static int nullStoreValueFirst(int d) { int[] n = null; n[0] = 100 / d; return 0; }
    static int nullLoadIndexFirst(int d) { int[] n = null; return n[10 / d]; }
    static int nullBeforeBounds(int i) { int[] n = null; return n[i]; }
    static int nullLength(int d) { int[] n = null; return n.length + d; }
    static int sizeBeforeIndex(int[] a, int i, int n) { int[] b = new int[n]; return a[i] + b.length; }
    static int loadsLeftToRight(int[] a, int[] b, int i, int j) { return a[i] + b[j]; }
    static void storeLeftIndexFirst(int[] a, int[] b, int i, int j) { a[i] = b[j]; }
}
