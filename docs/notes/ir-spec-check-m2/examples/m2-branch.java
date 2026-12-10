package p;
public class A {
    public static int abs(int x) {
        if (x >= 0) return x;
        return -x;
    }
    public static int clamp(int x, int lo, int hi) {
        if (x < lo) return lo;
        else if (x > hi) return hi;
        return x;
    }
    public static int cmp(long a, long b) {
        if (a < b) return -1;
        if (a == b) return 0;
        return 1;
    }
    public static int pick(boolean p, int a, int b) {
        if (p) return a;
        return b;
    }
}
