package rg;

/** An owned class with a hook: gen(seed) is the input, fresh each time. */
public final class GOk {
    int[] w;
    int n;

    GOk() {}

    static GOk gen(int seed) {
        GOk g = new GOk();
        g.w = new int[] {seed, seed + 1};
        g.n = seed * 10;
        return g;
    }
}
