package z3;

public final class K {
    int k;
    K() {}
    static K mk() { K t = new K(); return t; }
    static int make(int v) { mk(); K u = new K(); u.k = v; return u.k + 1; }
}
