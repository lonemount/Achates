package achates.own;

import achates.ir.Ir;

/**
 * A step of a path ({@code docs/ownership.md} section 4, "Paths"): {@code [e]}, the element or row {@code e} of an array node, with the index
 * <em>expression</em> as the IR writes it (compared as trees), or {@code .f}, the child of an object node for the field {@code f}. A child of an object
 * node has one declaring class, so its name alone identifies that step.
 */
public sealed interface PathStep permits PathStep.Index, PathStep.Field {
    /** {@code [e]}: the element {@code e} of an array node. */
    record Index(Ir.Expr expr) implements PathStep {
        @Override
        public String toString() {
            return "[" + Exprs.show(expr) + "]";
        }
    }

    /** {@code .f}: the field {@code f} of an object node. It has no expression, so no assignment to a local ends it. */
    record Field(String name) implements PathStep {
        @Override
        public String toString() {
            return "." + name;
        }
    }

    /** The step {@code [e]}. */
    static PathStep index(Ir.Expr e) {
        return new Index(e);
    }

    /** The step {@code .f}. */
    static PathStep field(String name) {
        return new Field(name);
    }

}
