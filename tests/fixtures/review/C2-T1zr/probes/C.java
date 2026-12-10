package t;

public class C {
    // its model is planted wrong: the theorem fails in both directions
    static int f(int b, int n) {
        if (n > 0) { b = 1; }
        return b + n;
    }
    // honest and self-recursive: its forward proof reads the association that the backward walk records
    static long pa(int x, int y) {
        if (y <= 0) { return x; }
        return pa(x + 1, y - 1) + 1;
    }
    // the diagnosis's caller: the failing callee, then the recursive one
    public static int m(int x) { f(x, x); pa(x, 5); return x; }
    // a recursive caller: the forward walk meets pa before f's own step
    public static int rm(int x) {
        if (x <= 0) { return 0; }
        f(x, x);
        pa(x, 5);
        return rm(x - 1) + 1;
    }
    // the recursive callee first
    public static int q(int x) { pa(x, 5); f(x, x); return x; }
    // a recursive caller, the recursive callee first
    public static int rq(int x) {
        if (x <= 0) { return 0; }
        pa(x, 5);
        f(x, x);
        return rq(x - 1) + 1;
    }
    // a caller of honest methods only, beside the others
    public static long ok(int x) { return pa(x, 3) + 2; }
}
