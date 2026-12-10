package rg;

/** A hook that returns the same object every time (kept by another class): the second result is not fresh, a fixture error. */
public final class GSame {
    int n;

    GSame() {}

    static GSame gen(int seed) {
        if (GBuf.CACHED == null) {
            GBuf.CACHED = new GSame();
        }
        return (GSame) GBuf.CACHED;
    }
}
