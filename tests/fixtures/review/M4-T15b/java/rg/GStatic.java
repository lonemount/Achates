package rg;

/** A hook whose result holds an array that a static field of its own class reaches: a fixture error at the first seed. */
public final class GStatic {
    static int[] MINE = new int[2];
    int[] w;

    GStatic() {}

    static GStatic gen(int seed) {
        GStatic g = new GStatic();
        g.w = MINE;
        return g;
    }
}
