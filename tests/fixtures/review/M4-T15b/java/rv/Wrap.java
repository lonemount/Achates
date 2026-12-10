package rv;

/** Constructors: the constructed object is the result (docs/promise/same-behavior.md 3.4). */
public final class Wrap {
    static Wrap LAST;
    int[] w;

    Wrap(int[] w) { this.w = w; }
    Wrap(int[] w, int k) { this.w = w.clone(); }
    Wrap(boolean z) { this.w = new int[1]; LAST = this; }
    Wrap(Box b) { this.w = b.arr; }
    Wrap(int[] w, boolean z) { w[0] = 9; this.w = new int[] {1}; }
}
