package p;
public class A {
    public static int sum(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) { s += i; }
        return s;
    }
    public static int skip(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            if (i % 3 == 0) continue;
            s += i;
        }
        return s;
    }
    public static int digits(int n) {
        int c = 0;
        do { c++; n /= 10; } while (n != 0);
        return c;
    }
    public static int steps(long n) {
        int k = 0;
        while (n != 1 && k < 200) { n = (n & 1) == 0 ? n / 2 : 3 * n + 1; k++; }
        return k;
    }
}
