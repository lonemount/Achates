package rg;

/** A hook whose results share one array (GBuf.BUF): the second result shares mutable state with the first, a fixture error. */
public final class GShare {
    int[] w;

    GShare() {}

    static GShare gen(int seed) {
        GShare g = new GShare();
        g.w = GBuf.BUF;
        return g;
    }
}
