package rv;

/** A value class whose equals says every Q is equal: a monitor that compares values with equals cannot see a change of x. */
public final class Q {
    final int x;

    Q() { x = 0; }
    Q(int x) { this.x = x; }

    @Override public boolean equals(Object o) { return o instanceof Q; }
    @Override public int hashCode() { return 1; }
}
