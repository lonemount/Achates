package rg;

/** A hook whose results share one value object (an immutable GV): allowed, value objects may be shared. */
public final class GValShare {
    static final GV SHARED = new GV(7);
    GV a;
    GV b;
    int n;

    GValShare() {}

    static GValShare gen(int seed) {
        GValShare g = new GValShare();
        g.a = SHARED;
        g.b = SHARED;
        g.n = seed;
        return g;
    }
}
