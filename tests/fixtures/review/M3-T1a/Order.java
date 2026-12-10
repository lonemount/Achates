// achates-fixture
// source: promoted:review-M3-T1a
// feature: Order
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: divIdx([III)I
// method: storeDiv([IIII)V
// method: neg(II)[[I
// bound: n in -2..6, m in -2..6
// method: neg3(III)[[[I
// bound: n in -2..5, m in -2..5, k in -2..5
// method: nested([I[II)I
// method: copy([I[III)I
// method: lenDiv([II)I
// method: divLen(I[I)I
// method: newDiv(II)I
// bound: n in -40..40
// method: two([I[II)I
// method: sizeThenNull([II)I
// bound: n in -3..40
// method: inLoop([II)I
// bound: n in -3..12
package review;

// Reviewer fixture (M3-T1a, question 1 and section 5, rules 1 and 8): the order of the four exception classes. A division
// in an index (`ArithmeticException` before `NullPointerException`), a division in a stored value, every count of a
// `multianewarray` tested before anything is allocated (`new int[0][-1]` throws), a read nested in an index (the inner
// array's checks come first), a copy between two arrays (the read's checks before the write's), `alen` as a divisor and
// as a dividend, a count that divides, and a loop whose last turn divides by zero after an index that is out of range.
public class Order {
    public static int divIdx(int[] a, int i, int j) {
        return a[i / j];
    }

    public static void storeDiv(int[] a, int i, int x, int y) {
        a[i] = x / y;
    }

    public static int[][] neg(int n, int m) {
        return new int[n][m];
    }

    public static int[][][] neg3(int n, int m, int k) {
        return new int[n][m][k];
    }

    public static int nested(int[] a, int[] b, int i) {
        return a[b[i]];
    }

    public static int copy(int[] a, int[] b, int i, int j) {
        a[i] = b[j];
        return a[i];
    }

    public static int lenDiv(int[] a, int x) {
        return a.length / x;
    }

    public static int divLen(int x, int[] a) {
        return x / a.length;
    }

    public static int newDiv(int n, int d) {
        int[] a = new int[n / d];
        return a.length;
    }

    public static int two(int[] a, int[] b, int i) {
        return a[i] + b[i];
    }

    public static int sizeThenNull(int[] a, int n) {
        int[] b = new int[n];
        return b[a.length];
    }

    public static int inLoop(int[] a, int n) {
        int s = 0;
        for (int i = 0; i <= n; i++) {
            s += a[i] / (n - i);
        }
        return s;
    }
}
