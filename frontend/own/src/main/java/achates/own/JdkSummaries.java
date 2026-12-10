package achates.own;

import achates.ir.JdkModels;
import java.util.List;
import java.util.Set;

/** Fixed ownership.md 5.2 summaries, never inferred from JDK code or argument values. */
final class JdkSummaries {
    private JdkSummaries() {}

    static Summary of(JdkModels.Row row) {
        if (row.arraycopy()) {
            return new Summary(Set.of(new Shape(0, List.of()), new Shape(0, List.of(Shape.STAR)),
                    new Shape(2, List.of())), Set.of(new Shape(2, List.of(Shape.STAR))));
        }
        if (!row.writes().isEmpty()) {
            return new Summary(Set.of(new Shape(0, List.of())), Set.of(new Shape(0, List.of(Shape.STAR))));
        }
        if (row.ret().isReference()) {
            return new Summary(Set.of(new Shape(0, List.of()), new Shape(0, List.of(Shape.STAR))), Set.of());
        }
        return Summary.EMPTY;
    }
}
