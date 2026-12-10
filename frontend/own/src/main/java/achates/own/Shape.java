package achates.own;

import java.util.ArrayList;
import java.util.List;

/**
 * A shape of {@code docs/ownership.md} section 5.1, "Summaries": a parameter position {@code k} and a list of steps in which every index step is
 * {@code [*]} ("some index") and every field step is {@code .f}. {@code read(q)} and {@code write(q)} of the analysis add the shape of a path {@code q}
 * that is rooted at a parameter to the sets {@code R} and {@code W} of the method's summary. Position 0 is the receiver of an instance method and of a
 * constructor.
 *
 * <p>The sets are what the manifest's {@code reads} and {@code writes} are made of, by parameter (section 8); call sites (M4-T2b) use the shapes.
 */
public record Shape(int param, List<Step> steps) implements Comparable<Shape> {
    /** A step of a shape: {@link #STAR}, or a field. */
    public sealed interface Step permits Star, Field {}

    /** {@code [*]}: some index. */
    public record Star() implements Step {
        @Override
        public String toString() {
            return "[*]";
        }
    }

    /** {@code .f}. */
    public record Field(String name) implements Step {
        @Override
        public String toString() {
            return "." + name;
        }
    }

    public static final Star STAR = new Star();

    public Shape {
        steps = List.copyOf(steps);
    }

    /** The shape of {@code p}, when it is rooted at a parameter: every index becomes {@code [*]}. */
    static Shape of(Path p) {
        if (!p.root().parameter()) {
            return null;
        }
        List<Step> s = new ArrayList<>();
        for (PathStep st : p.parts()) {
            s.add(switch (st) {
                case PathStep.Index i -> STAR;
                case PathStep.Field f -> new Field(f.name());
            });
        }
        return new Shape(p.root().index(), s);
    }

    @Override
    public int compareTo(Shape o) {
        int c = Integer.compare(param, o.param);
        if (c != 0) {
            return c;
        }
        for (int i = 0; i < Math.min(steps.size(), o.steps.size()); i++) {
            c = toString(steps.get(i)).compareTo(toString(o.steps.get(i)));
            if (c != 0) {
                return c;
            }
        }
        return Integer.compare(steps.size(), o.steps.size());
    }

    private static String toString(Step s) {
        return s.toString();
    }

    @Override
    public String toString() {
        StringBuilder sb = new StringBuilder("P").append(param);
        steps.forEach(sb::append);
        return sb.toString();
    }
}
