// achates-fixture
// source: promoted:review-M3-T1a
// feature: Fresh
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: lenAssign([I[I)I
// method: elemAssign([I[II)I
// method: storeAssign([I[III)I
// method: readStoreRead([II)I
// method: twoParams([I[I)I
// method: indexAssign([II)I
// method: indexInc([II)I
// method: postIndex([II)I
// method: lenLen([I[I)I
// method: chain([J[JIIJ)J
// method: chainMixed([I[III)I
// method: lenOfNew(I)I
// bound: n in -3..40
// method: drop([II)V
// bound: i in -3..40
package review;

// Reviewer fixture (M3-T1a, "where to push" 2: L3 against L23 to L25). An entry that reads an array local when the local
// is assigned (`a.length + (a = b).length`, `(a = b)[i]`, `a[i] = (a = b)[j]`), a read, a store and a read of one element
// (the second read sees the store: a heap read is a statement), two parameters that may be one object, an index that is
// assigned after it was pushed (`a[i] = i = 3`, `a[i++] = i`, `a[i] + (i = 1) + a[i]`), chained stores through `dup_x2`
// and `dup2_x2`, and allocations whose result is dropped or only measured.
public class Fresh {
    public static int lenAssign(int[] a, int[] b) {
        return a.length + (a = b).length;
    }

    public static int elemAssign(int[] a, int[] b, int i) {
        return (a = b)[i];
    }

    public static int storeAssign(int[] a, int[] b, int i, int j) {
        a[i] = (a = b)[j];
        return a[i];
    }

    public static int readStoreRead(int[] a, int i) {
        int s = a[i];
        a[i] = 5;
        return s + a[i];
    }

    public static int twoParams(int[] a, int[] b) {
        a[0] = 1;
        b[0] = 2;
        return a[0];
    }

    public static int indexAssign(int[] a, int i) {
        a[i] = i = 3;
        return a[3] + i;
    }

    public static int indexInc(int[] a, int i) {
        a[i++] = i;
        return i;
    }

    public static int postIndex(int[] a, int i) {
        return a[i] + (i = 1) + a[i];
    }

    public static int lenLen(int[] a, int[] b) {
        int n = a.length;
        a = b;
        return n + a.length;
    }

    public static long chain(long[] a, long[] b, int i, int j, long v) {
        return a[i] = b[j] = v;
    }

    public static int chainMixed(int[] a, int[] b, int i, int j) {
        return a[i] = b[j]++;
    }

    public static int lenOfNew(int n) {
        return new int[n].length;
    }

    public static void drop(int[] a, int i) {
        int[] x = new int[i];
        int y = a[i];
    }
}
