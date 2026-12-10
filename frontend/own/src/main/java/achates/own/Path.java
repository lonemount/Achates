package achates.own;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;

/**
 * A path of {@code docs/ownership.md} section 4: a root and a list of {@linkplain PathStep steps}, an index expression of the IR (compared as trees, as
 * records compare by value) or a field name. A path denotes a location when each index expression is evaluated, in the state of the moment at which the path
 * is used.
 *
 * <p>{@link #steps()} is the accessor of M3, when a path was a root and index expressions: it gives those, and refuses a path that goes through a field
 * ({@link #parts()} has every step). A consumer that knows arrays only (the reviewer's tools of M3, which this task may not edit) keeps compiling and
 * meaning what it meant; one that reads objects reads {@link #parts()}.
 */
public record Path(Root root, List<PathStep> parts) {
    public Path {
        parts = List.copyOf(parts);
    }

    /** The index expressions of a path that has no field step, in order: M3's accessor. */
    public List<Ir.Expr> steps() {
        List<Ir.Expr> out = new ArrayList<>();
        for (PathStep s : parts) {
            switch (s) {
                case PathStep.Index i -> out.add(i.expr());
                case PathStep.Field f -> throw new IllegalStateException("the path " + this + " goes through the field " + f.name() + ": read parts(), not steps()");
            }
        }
        return out;
    }

    /** The path with {@code s} added at the end. */
    Path plus(PathStep s) {
        List<PathStep> n = new ArrayList<>(parts);
        n.add(s);
        return new Path(root, n);
    }

    /** The path with {@code rest} added at the end. */
    Path append(List<PathStep> rest) {
        List<PathStep> n = new ArrayList<>(parts);
        n.addAll(rest);
        return new Path(root, n);
    }

    @Override
    public String toString() {
        StringBuilder sb = new StringBuilder(root.toString());
        for (PathStep s : parts) {
            sb.append(s);
        }
        return sb.toString();
    }
}
