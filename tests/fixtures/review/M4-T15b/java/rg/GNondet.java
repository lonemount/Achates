package rg;

/** A hook that is not deterministic in its seed: the input built for the call is not the line the model gets, a harness error. */
public final class GNondet {
    static int calls;
    int n;

    GNondet() {}

    static GNondet gen(int seed) {
        GNondet g = new GNondet();
        g.n = seed + calls++;
        return g;
    }
}
