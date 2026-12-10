package rg;

/** A gen that is not the hook (an instance method): the default builder is used. */
public final class GWrongSig {
    int v;

    GWrongSig() {}

    GWrongSig gen(int seed) { return new GWrongSig(); }
}
