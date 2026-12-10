package rg;

/** A hook that returns null: a fixture error. */
public final class GNull {
    int v;

    static GNull gen(int seed) { return null; }
}
