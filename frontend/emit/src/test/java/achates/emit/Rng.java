package achates.emit;

/** SplitMix64: the same numbers on every JDK. */
final class Rng {
    private long state;

    Rng(long seed) {
        this.state = seed;
    }

    long nextLong() {
        long z = (state += 0x9E3779B97F4A7C15L);
        z = (z ^ (z >>> 30)) * 0xBF58476D1CE4E5B9L;
        z = (z ^ (z >>> 27)) * 0x94D049BB133111EBL;
        return z ^ (z >>> 31);
    }

    /** Uniform in 0 (inclusive) to n (exclusive). */
    int below(int n) {
        return (int) Long.remainderUnsigned(nextLong(), n);
    }

    boolean chance(int percent) {
        return below(100) < percent;
    }

    <T> T pick(java.util.List<T> xs) {
        return xs.get(below(xs.size()));
    }
}
