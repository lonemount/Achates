package demo;

/** Small static methods in the subset Achates supports as of M3: int, branches, a loop, an array parameter. */
public final class Demo {
    private Demo() {}

    /** Wrapping 32-bit addition. */
    public static int add(int a, int b) {
        return a + b;
    }

    /** The larger of two ints (signed). */
    public static int max(int a, int b) {
        if (a >= b) {
            return a;
        }
        return b;
    }

    /** x limited to the range lo..hi; assumes lo <= hi. */
    public static int clamp(int x, int lo, int hi) {
        if (x < lo) {
            return lo;
        }
        if (x > hi) {
            return hi;
        }
        return x;
    }

    /** 0 + 1 + ... + (n - 1); the sum wraps like any int sum. */
    public static int sumBelow(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            s += i;
        }
        return s;
    }

    /** Division can throw: ArithmeticException when d is 0. */
    public static int quotient(int a, int d) {
        return a / d;
    }

    /** Writes a parameter: a[0] = v. Throws NullPointerException or ArrayIndexOutOfBoundsException. */
    public static void setFirst(int[] a, int v) {
        a[0] = v;
    }
}
