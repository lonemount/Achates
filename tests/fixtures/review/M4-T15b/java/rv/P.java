package rv;

/** A value class: final, one final int. */
public final class P {
    final int x;

    P() { x = 0; }
    P(int x) { this.x = x; }

    int plus(int k) { return x + k; }
}
