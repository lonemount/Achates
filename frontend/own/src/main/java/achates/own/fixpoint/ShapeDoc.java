package achates.own.fixpoint;

// Independent IR layout interpreter for FixpointCheck. This copy never writes a package.
// Keep its expansion rules synchronized with docs/notes/c2-t1w.md; the emitter checks its counts.


import java.util.List;
import java.util.Optional;
import java.util.function.Function;

/**
 * The body of one generated function as a tree, before it is written as text.
 *
 * <p>Every function is a tail form (docs/naming.md, "Control flow"): a run of steps ({@link Line}) that ends in a term
 * that gives the result of the function ({@link Done}, {@link If}, {@link Jump}). Nothing follows an
 * {@code if}, a {@code match} or a call that ends a function, so each jump of the IR is a tail call and a loop of a
 * million iterations does not grow the stack.
 *
 * <p>The code that follows a compound statement is shared by the paths that reach it through a {@link Cont}. Whether it
 * is one local function (a <em>join point</em>) or is written once at the one place that jumps to it is decided when the
 * text is written, from the number of jumps: a continuation that is jumped to once is that code, a continuation that is
 * jumped to twice or more is a join point, so no code is ever written twice.
 */
sealed interface ShapeDoc {
    /** A piece of text; it may name functions, which are spelled when the function that holds it is written. */
    interface Piece {
        String render(Resolver r);

        /** The function that this text names, or null. */
        default ShapeFn target() {
            return null;
        }

        static Piece of(String s) {
            return r -> s;
        }

        /**
         * {@code prefix}, then a call of {@code target}: its name as the function being written refers to it and the
         * arguments, {@code args} (each with a space in front, none for a function that takes none).
         */
        static Piece call(String prefix, ShapeFn target, String args) {
            return new Piece() {
                @Override
                public String render(Resolver r) {
                    return prefix + r.call(target, args);
                }

                @Override
                public ShapeFn target() {
                    return target;
                }
            };
        }
    }

    /** How a function refers to another: from the root, or by its own name when both are in one recursive block. */
    interface Resolver {
        String ref(ShapeFn target);

        /** A call of {@code target}: its name, the fuel it takes if it is in a cycle written with fuel, and {@code args}. */
        String call(ShapeFn target, String args);
    }

    /** A step of a {@code do} block, then {@code next}. */
    record Line(Piece text, Optional<Integer> line, ShapeDoc next) implements ShapeDoc {}

    /** The last term of a function (or of one arm of it): its result. */
    record Done(Piece text, Optional<Integer> line) implements ShapeDoc {}

    /** {@code if cond then <then> else <els>}: both arms give the result of the function. */
    record If(String cond, Optional<Integer> line, ShapeDoc then, ShapeDoc els) implements ShapeDoc {}

    /** Continue with the code that {@code cont} stands for, with the variables that it takes held in the current names. */
    record Jump(Cont cont) implements ShapeDoc {
        public Jump {
            cont.uses++;
        }
    }

    /** Where {@code cont} is defined if it turns out to be a join point; then {@code next}. */
    record LetCont(Cont cont, ShapeDoc next) implements ShapeDoc {}

    /**
     * Code that several paths continue with. {@code names} are the Lean names of the variables it takes (those that the
     * paths may assign and that the code reads), {@code types} their Lean types, {@code result} the result type of the
     * function the code is part of.
     */
    final class Cont {
        final List<String> names;
        final List<String> types;
        /** Every variable that the code reads before it assigns it, with its type: what a function made of the code takes. */
        final List<String> liveNames;
        final List<String> liveTypes;
        final String result;
        final int resultWidth;
        ShapeDoc body;
        int uses;
        /** The function the code became, when it is in a function that is part of a cycle (docs/naming.md); else null. */
        ShapeFn lifted;

        Cont(List<String> names, List<String> types, List<String> liveNames, List<String> liveTypes, String result, int resultWidth) {
            this.names = names;
            this.types = types;
            this.liveNames = liveNames;
            this.liveTypes = liveTypes;
            this.result = result;
            this.resultWidth = resultWidth;
        }
    }

    // ---- what a function names ----

    /**
     * The functions that {@code doc} names, as the text will have it once written: the code that stands where a
     * continuation is jumped to once, the definitions of the join points that are written here, the calls of the
     * functions that continuations were made into, and every call. Code that a function of its own holds is not entered.
     */
    static java.util.Set<ShapeFn> named(ShapeDoc doc) {
        java.util.Set<ShapeFn> out = new java.util.LinkedHashSet<>();
        java.util.ArrayDeque<ShapeDoc> work = new java.util.ArrayDeque<>();
        work.push(doc);
        while (!work.isEmpty()) {
            ShapeDoc d = work.pop();
            switch (d) {
                case Line l -> {
                    if (l.text().target() != null) {
                        out.add(l.text().target());
                    }
                    work.push(l.next());
                }
                case Done x -> {
                    if (x.text().target() != null) {
                        out.add(x.text().target());
                    }
                }
                case Jump j -> {
                    if (j.cont().lifted != null) {
                        out.add(j.cont().lifted);
                    } else if (j.cont().uses == 1) {
                        work.push(j.cont().body);
                    }
                }
                case LetCont lc -> {
                    if (lc.cont().lifted == null && lc.cont().uses >= 2) {
                        work.push(lc.cont().body);
                    }
                    work.push(lc.next());
                }
                case If i -> {
                    work.push(i.then());
                    work.push(i.els());
                }
            }
        }
        return out;
    }

    /**
     * The continuations that are written as local functions in {@code doc} (jumped to twice or more, not made into
     * functions yet), without those that are inside the code of one of them: in the order they are defined.
     */
    static java.util.List<Cont> joinPoints(ShapeDoc doc) {
        java.util.List<Cont> out = new java.util.ArrayList<>();
        java.util.ArrayDeque<ShapeDoc> work = new java.util.ArrayDeque<>();
        work.push(doc);
        while (!work.isEmpty()) {
            ShapeDoc d = work.pop();
            switch (d) {
                case Line l -> work.push(l.next());
                case Done x -> { }
                case Jump j -> {
                    if (j.cont().lifted == null && j.cont().uses == 1) {
                        work.push(j.cont().body);
                    }
                }
                case LetCont lc -> {
                    Cont c = lc.cont();
                    if (c.lifted == null && c.uses >= 2) {
                        out.add(c); // its own code is not entered: it has the joins that are inside it
                    }
                    work.push(lc.next());
                }
                case If i -> {
                    work.push(i.els());
                    work.push(i.then());
                }
            }
        }
        return out;
    }

    // ---- writing ----

    /** Writes {@code doc} as the lines of a {@code do} block at {@code indent} spaces. */
    static void write(ShapeDoc doc, int indent, StringBuilder out, Resolver names, Function<String, Boolean> taken) {
        new Writer(out, names, taken).write(doc, indent);
    }

    final class Writer {
        private final StringBuilder out;
        private final Resolver names;
        private final Function<String, Boolean> taken;
        private final java.util.IdentityHashMap<Cont, String> named = new java.util.IdentityHashMap<>();
        private int jps;

        Writer(StringBuilder out, Resolver names, Function<String, Boolean> taken) {
            this.out = out;
            this.names = names;
            this.taken = taken;
        }

        private void line(int indent, String text, Optional<Integer> line) {
            out.append(" ".repeat(indent)).append(text);
            line.ifPresent(l -> out.append("  -- line ").append(l));
            out.append('\n');
        }

        /** {@code jp1}, {@code jp2}, ... for the join points of this function, skipping a name that a variable has. */
        private String jpName(Cont c) {
            String n = named.get(c);
            if (n == null) {
                do {
                    n = "jp" + ++jps;
                } while (taken.apply(n));
                named.put(c, n);
            }
            return n;
        }

        private String callText(Cont c) {
            if (c.lifted != null) {
                return names.call(c.lifted, c.lifted.argsText());
            }
            StringBuilder sb = new StringBuilder(jpName(c));
            if (c.names.isEmpty()) {
                sb.append(" ()");
            }
            for (String a : c.names) {
                sb.append(' ').append(a);
            }
            return sb.toString();
        }

        void write(ShapeDoc d, int indent) {
            while (true) {
                switch (d) {
                    case Line l -> {
                        line(indent, l.text().render(names), l.line());
                        d = l.next();
                    }
                    case Done x -> {
                        line(indent, x.text().render(names), x.line());
                        return;
                    }
                    case Jump j -> {
                        if (j.cont().lifted == null && j.cont().uses == 1) {
                            d = j.cont().body;
                        } else {
                            line(indent, callText(j.cont()), Optional.empty());
                            return;
                        }
                    }
                    case LetCont lc -> {
                        Cont c = lc.cont();
                        if (c.lifted == null && c.uses >= 2) {
                            define(c, indent);
                        }
                        d = lc.next();
                    }
                    case If i -> {
                        line(indent, "if " + i.cond() + " then", i.line());
                        write(i.then(), indent + 2);
                        ShapeDoc e = resolve(i.els());
                        while (e instanceof If j) {
                            line(indent, "else if " + j.cond() + " then", j.line());
                            write(j.then(), indent + 2);
                            e = resolve(j.els());
                        }
                        line(indent, "else", Optional.empty());
                        write(e, indent + 2);
                        return;
                    }
                }
            }
        }

        /** The join point's definition: a local function of the variables it takes. */
        private void define(Cont c, int indent) {
            StringBuilder head = new StringBuilder("let ").append(jpName(c)).append(" : ");
            if (c.names.isEmpty()) {
                head.append(ShapeNames.ROOT).append("Unit → ");
            }
            for (String t : c.types) {
                head.append(t).append(" → ");
            }
            head.append(c.result).append(" := fun");
            if (c.names.isEmpty()) {
                head.append(" (_ : ").append(ShapeNames.ROOT).append("Unit)");
            }
            for (int k = 0; k < c.names.size(); k++) {
                head.append(" (").append(c.names.get(k)).append(" : ").append(c.types.get(k)).append(')');
            }
            head.append(" => do");
            line(indent, head.toString(), Optional.empty());
            write(c.body, indent + 2);
        }

        /** The doc that {@code d} stands for once the continuations that are jumped to once are replaced by their code. */
        private static ShapeDoc resolve(ShapeDoc d) {
            while (true) {
                if (d instanceof Jump j && j.cont().lifted == null && j.cont().uses == 1) {
                    d = j.cont().body;
                } else if (d instanceof LetCont lc && (lc.cont().lifted != null || lc.cont().uses < 2)) {
                    d = lc.next();
                } else {
                    return d;
                }
            }
        }
    }
}
