package w;

public final class Box {
    P p;
    int n;
    public Box(int n) { this.p = new P(n, n); this.n = n; }
    public Box() { this(1); }
    public static int sum(Box b) { return b.p.x() + b.n; }
    public static Box fresh(int n) { E e = new E(); return new Box(n); }
}
