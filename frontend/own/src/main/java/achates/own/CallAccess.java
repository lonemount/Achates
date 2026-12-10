package achates.own;

import java.util.List;

/**
 * An argument path followed by a callee's shape (docs/ownership.md 5.1, rules 3 and 4).
 * Keeps the caller's concrete indices and the callee's [*] distinct; never enters a local binding or the emitter's resolution.
 */
record CallAccess(Path argument, List<Shape.Step> suffix) {
    CallAccess {
        suffix = List.copyOf(suffix);
    }

    private int size() {
        return argument.parts().size() + suffix.size();
    }

    // Normalize fields, keep index expressions, and use Shape.STAR for the summary's wildcard.
    private Object step(int i) {
        if (i >= argument.parts().size()) {
            return suffix.get(i - argument.parts().size());
        }
        return switch (argument.parts().get(i)) {
            case PathStep.Index x -> x;
            case PathStep.Field f -> new Shape.Field(f.name());
        };
    }

    private static boolean mayEqual(Object a, Object b) {
        if (a instanceof Shape.Field || b instanceof Shape.Field) {
            return a instanceof Shape.Field && a.equals(b);
        }
        if (a instanceof PathStep.Index x && b instanceof PathStep.Index y) {
            return MethodAnalysis.mayEqual(x, y);
        }
        return true; // [*] with an index or another [*]
    }

    boolean overlaps(CallAccess other) {
        if (!argument.root().equals(other.argument.root())) {
            return false;
        }
        for (int i = 0; i < Math.min(size(), other.size()); i++) {
            if (!mayEqual(step(i), other.step(i))) {
                return false;
            }
        }
        return true;
    }

    boolean covers(Path binding) {
        return binding.parts().size() >= size() && overlaps(new CallAccess(binding, List.of()));
    }

    Shape shape() {
        Shape base = Shape.of(argument);
        if (base == null) {
            return null;
        }
        var steps = new java.util.ArrayList<>(base.steps());
        steps.addAll(suffix);
        return new Shape(base.param(), steps);
    }
}
