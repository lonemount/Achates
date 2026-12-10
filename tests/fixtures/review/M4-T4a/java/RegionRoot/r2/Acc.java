package r2;

public final class Acc {
    int x;
    Acc(int x) { this.x = x; }
    int findOut(int k) { x = x + k; return x; }
    int mixed(int n) { int i = 0; while (i < n) { x = x + 1; if (x > 10) return x; i = i + 1; } return i; }
}
