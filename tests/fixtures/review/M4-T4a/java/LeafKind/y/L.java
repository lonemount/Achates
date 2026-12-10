package y;

public class L {
    int v;
    public L(int v) { this.v = v; }
    public static int read(L l) { return l.v; }
    public static L make(int v) { return new L(v); }
}
