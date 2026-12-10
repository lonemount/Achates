package achates.own;

import java.util.ArrayList;
import java.util.List;

/**
 * The position of a statement, or of an array of statements, in the text of a method ({@code docs/ownership.md} section 9: "the body, or the body of
 * an outline, and the indices of the arrays that lead to it"). {@code outline} is -1 for {@code body} and the outline's id otherwise; {@code steps}
 * alternate between an index into an array and a choice of array inside the statement at that index: {@code if}: 0 is {@code then}, 1 is
 * {@code else}; {@code switch}: k is the body of case k (from 0) and the number of cases is {@code default}; {@code loop} and {@code block}: 0 is
 * {@code body}. An {@code outlined} statement holds no array: its outline has an address of its own, {@code list(n)}.
 *
 * <p>An address with an even number of steps is that of an array of statements ({@code list(-1)} is the {@code body}); one with an odd number is
 * that of a statement. {@code list(-1).at(2).in(1).at(0)} is the first statement of the {@code else} of the third statement of the body.
 */
public record StmtAddr(int outline, List<Integer> steps) implements Comparable<StmtAddr> {
    public StmtAddr {
        if (outline < -1) {
            throw new IllegalArgumentException("an outline id below -1: " + outline);
        }
        steps = List.copyOf(steps);
    }

    /** The array of statements of the body ({@code outline} -1) or of the outline {@code outline}. */
    public static StmtAddr list(int outline) {
        return new StmtAddr(outline, List.of());
    }

    /** The statement {@code index} of the array at this address. */
    public StmtAddr at(int index) {
        if (steps.size() % 2 != 0) {
            throw new IllegalStateException("not the address of an array: " + this);
        }
        List<Integer> s = new ArrayList<>(steps);
        s.add(index);
        return new StmtAddr(outline, s);
    }

    /** The array {@code which} (see above) of the statement at this address. */
    public StmtAddr in(int which) {
        if (steps.size() % 2 != 1) {
            throw new IllegalStateException("not the address of a statement: " + this);
        }
        List<Integer> s = new ArrayList<>(steps);
        s.add(which);
        return new StmtAddr(outline, s);
    }

    @Override
    public int compareTo(StmtAddr o) {
        int c = Integer.compare(outline, o.outline);
        if (c != 0) {
            return c;
        }
        for (int i = 0; i < Math.min(steps.size(), o.steps.size()); i++) {
            c = Integer.compare(steps.get(i), o.steps.get(i));
            if (c != 0) {
                return c;
            }
        }
        return Integer.compare(steps.size(), o.steps.size());
    }

    @Override
    public String toString() {
        StringBuilder sb = new StringBuilder(outline < 0 ? "body" : "outline" + outline);
        for (int i = 0; i < steps.size(); i++) {
            sb.append(i % 2 == 0 ? "[" : "/").append(steps.get(i)).append(i % 2 == 0 ? "]" : "");
        }
        return sb.toString();
    }
}
