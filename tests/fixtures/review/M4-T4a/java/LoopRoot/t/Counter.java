package t;

public final class Counter {
    int x;
    public Counter(int x) { this.x = x; }
    public void count(int n) { for (int i = 0; i < n; i++) { x = x + 1; } }
    public int until(int k) { while (true) { if (x >= k) return x; x = x + 1; } }
    public void rec(int n) { if (n > 0) { x = x + 1; rec(n - 1); } }
    public int sum(int[] a) { int s = 0; for (int i = 0; i < a.length; i++) { s = s + a[i]; x = s; a[i] = 0; } return s; }
}
