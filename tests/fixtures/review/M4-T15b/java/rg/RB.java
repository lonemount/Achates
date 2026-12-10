package rg;

/** An owned record with a hook. */
public record RB(int[] w) {
    static RB gen(int seed) { return new RB(new int[] {seed}); }
}
