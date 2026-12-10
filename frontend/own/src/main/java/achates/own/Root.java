package achates.own;

import achates.ir.Ir;
import java.util.Optional;

/**
 * A root of {@code docs/ownership.md} section 2: a place that holds a tree by itself. {@code P(k)} is the k-th parameter of the method (counted from 0
 * over all parameters, scalars included), as the argument's array object was at entry; {@code A(n)} is the object that the latest run of the n-th
 * allocation statement made, until it is moved. The allocation statements are numbered 0, 1, 2, ... in the order of the text, as the labels of
 * {@code docs/ir-spec.md} 3.5 are: the {@code body} first (a statement before the arrays it holds, the arrays in the order they are written), then
 * the body of each outline in the order of {@code outlines}.
 */
public record Root(boolean parameter, int index, Optional<Ir.FieldKey> constant) {
    public Root {
        if (index < 0) {
            throw new IllegalArgumentException("a root with a negative index: " + index);
        }
        if (constant.isPresent() && (parameter || index != 0 || !constant.get().type().isArray())) {
            throw new IllegalArgumentException("a frozen root names an array constant, with no parameter or allocation index");
        }
    }

    /** Compatibility constructor for P(k) and A(s). */
    public Root(boolean parameter, int index) {
        this(parameter, index, Optional.empty());
    }

    /** S(F): a read-only root, never a movable allocation. */
    public static Root frozen(Ir.FieldKey key) {
        return new Root(false, 0, Optional.of(key));
    }

    public boolean frozen() {
        return constant.isPresent();
    }

    public boolean allocation() {
        return !parameter && !frozen();
    }

    /** {@code P(index)}. */
    public static Root param(int index) {
        return new Root(true, index);
    }

    /** {@code A(index)}. */
    public static Root alloc(int index) {
        return new Root(false, index);
    }

    @Override
    public String toString() {
        if (frozen()) {
            Ir.FieldKey key = constant.orElseThrow();
            return "S(" + key.className() + "#" + key.name() + ":" + key.type().descriptor() + ")";
        }
        return (parameter ? "P(" : "A(") + index + ")";
    }
}
