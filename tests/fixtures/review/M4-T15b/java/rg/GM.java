package rg;

/** The methods that take the hook classes. */
public final class GM {
    static int nondet(GNondet g) { return g.n; }
    static int ok(GOk g) { return g.n + g.w[0]; }
    static int vals(GValShare g) { return g.a.k + g.b.k + g.n; }
    static int recs(RB r) { return r.w()[0]; }
    static int deep(D1 d) { return d.d.d.v; }
}
