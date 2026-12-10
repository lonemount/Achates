public class Mixed3 {
    static int f(int n) { return n > 0 ? g(n - 1) : n; }
    static int g(int n) { int[] a = new int[1]; for (int i = 0; i < n; i++) { a[0] = a[0] + i; } return f(a[0] / 2); }
}
