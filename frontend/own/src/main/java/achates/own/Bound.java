package achates.own;

/**
 * What the resolution says a reference local holds at a use ({@code docs/ownership.md} sections 4 and 9): {@code null}, or the object at a path. A
 * method that is accepted also admits {@link Maybe} at null tests and nullable boundaries.
 */
public sealed interface Bound permits Bound.Null, Bound.Ref, Bound.Maybe {
    /** Null or the object at the path; tests and nullable boundaries consult the snapshot. */
    record Maybe(Path path) implements Bound {}
    /** The local holds {@code null} on every path that reaches the statement. */
    record Null() implements Bound {
        @Override
        public String toString() {
            return "null";
        }
    }

    /** The local holds the non-null object at {@code path}. */
    record Ref(Path path) implements Bound {
        @Override
        public String toString() {
            return path.toString();
        }
    }
}
