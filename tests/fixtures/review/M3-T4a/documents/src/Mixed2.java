public class Mixed2 {
    static int p(int n) {
        int r;
        if (n > 3) { r = n - 1; } else { r = n + 2; }
        return q(r);
    }
    static int q(int n) {
        int[] a = new int[2];
        int s = 0;
        for (int i = 0; i < n; i++) { s += p(i % 3); a[0] = s; }
        return a[0];
    }
    static int z(int n) { return p(n) + q(n); }
    static int self(int n) { int[] a = new int[1]; if (n > 0) { a[0] = self(n - 1); } return a[0] + mid(n); }
    static int mid(int n) { return n > 5 ? self(n - 5) : n; }
}
