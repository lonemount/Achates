package achates.verify;

/**
 * SplitMix64: a small generator whose output is fixed by its definition, so the same seed gives the same values on every
 * JDK. Inputs and generated programs depend on it; nothing here reads the clock or the environment.
 */
public final class Rng {
  private long state;

  public Rng(long seed) {
    this.state = seed;
  }

  /** A generator for one named stream of a base seed: equal (seed, name) pairs give equal streams. */
  public static Rng forStream(long seed, String name) {
    long h = seed;
    for (int i = 0; i < name.length(); i++) {
      h = mix(h + name.charAt(i) + 0x9E3779B97F4A7C15L);
    }
    return new Rng(mix(h));
  }

  /** The SplitMix64 output function. */
  public static long mix(long z) {
    z = (z ^ (z >>> 30)) * 0xBF58476D1CE4E5B9L;
    z = (z ^ (z >>> 27)) * 0x94D049BB133111EBL;
    return z ^ (z >>> 31);
  }

  public long nextLong() {
    state += 0x9E3779B97F4A7C15L;
    return mix(state);
  }

  public int nextInt() {
    return (int) (nextLong() >>> 32);
  }

  /** A value in [0, bound). */
  public int nextInt(int bound) {
    if (bound <= 0) {
      throw new IllegalArgumentException("bound must be positive: " + bound);
    }
    return (int) Long.remainderUnsigned(nextLong(), bound);
  }

  /** True with probability {@code percent}/100. */
  public boolean chance(int percent) {
    return nextInt(100) < percent;
  }

  /** An element of {@code items}. */
  public <T> T pick(java.util.List<T> items) {
    return items.get(nextInt(items.size()));
  }
}
