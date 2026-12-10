package p;

public final class A {
    int x;
    int[] w;
    boolean f;
    byte b;

    public A(int x, int n) {
        this.x = x;
        this.w = new int[n];
    }

    public A(int x) {
        this(x, 4);
    }

    public int get() { return x; }

    public void set(int v) {
        this.x = v;
        this.b = (byte) v;
        this.f = v > 0;
    }

    public int first() { return w[0]; }

    private int twice(int v) { return v + v; }

    public int use(int v) { return twice(v) + get(); }

    public static A make(int k) { return new A(k > 0 ? k : -k, 2); }
}
