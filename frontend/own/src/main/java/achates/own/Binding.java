package achates.own;

import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.Set;

/**
 * The binding of a reference local ({@code docs/ownership.md} section 4): a flag {@code nullable}, a set of paths and a flag {@code stale}. It is one
 * of: unassigned (no flag, no path), {@link #NULL}, {@code Ref(p)} (one path, no flag), {@code M(p)} (nullable, one path, not stale),
 * or unusable. Copy groups keep one such binding each.
 */
record Binding(boolean nullable, Set<Path> paths, boolean stale) {
    /** Not assigned yet on any path. V-USE-2 forbids a load of it. */
    static final Binding UNASSIGNED = new Binding(false, Set.of(), false);

    /** {@code null} on every path that reaches here. */
    static final Binding NULL = new Binding(true, Set.of(), false);

    Binding {
        paths = Collections.unmodifiableSet(new LinkedHashSet<>(paths));
    }

    /** The object at {@code p}, non-null, on every path. */
    static Binding ref(Path p) {
        return new Binding(false, Set.of(p), false);
    }

    /** The join: the flags are or-ed and the path sets united. */
    Binding join(Binding o) {
        Set<Path> ps = new LinkedHashSet<>(paths);
        ps.addAll(o.paths);
        return new Binding(nullable || o.nullable, ps, stale || o.stale);
    }

    boolean isUnassigned() {
        return !nullable && paths.isEmpty() && !stale;
    }

    boolean isNull() {
        return nullable && paths.isEmpty() && !stale;
    }

    boolean isRef() {
        return !nullable && paths.size() == 1 && !stale;
    }

    boolean isMaybe() {
        return nullable && paths.size() == 1 && !stale;
    }

    /** The one path of a {@code Ref} or {@code M}. */
    Path path() {
        if (!isRef() && !isMaybe()) {
            throw new IllegalStateException("not a Ref binding: " + this);
        }
        return paths.iterator().next();
    }

    Binding makeStale() {
        return new Binding(nullable, paths, true);
    }

    /** The resolution's view at a permitted use (including M at tests/boundaries). */
    Bound bound() {
        if (isNull()) {
            return new Bound.Null();
        }
        if (isMaybe()) {
            return new Bound.Maybe(path());
        }
        return new Bound.Ref(path());
    }

    @Override
    public String toString() {
        if (isNull()) {
            return "null";
        }
        if (isRef()) {
            return path().toString();
        }
        return "unusable{" + (nullable ? "null " : "") + (stale ? "stale " : "") + paths + "}";
    }
}
