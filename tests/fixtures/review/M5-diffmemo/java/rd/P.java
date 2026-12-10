package rd;

/** Hook deterministic in its seed in any one JVM; its factor depends on which of H1, H2 the JVM initialized first. */
public final class P {
    int x;

    static P gen(int seed) {
        P p = new P();
        p.x = seed * H1.K;
        return p;
    }
}
