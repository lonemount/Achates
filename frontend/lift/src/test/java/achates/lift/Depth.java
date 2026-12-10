package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import java.util.ArrayDeque;
import java.util.Deque;

/**
 * The depth of an expression, as {@code docs/ir-spec.md} 3.4 defines it, counted here and not by the validator, and without
 * recursion, so that a tree the lifter got wrong reports its depth instead of overflowing the test's stack.
 */
final class Depth {
    private Depth() {}

    /** A {@code const} or a {@code load} is 1 (the place of a load does not count); a node is 1 plus its deepest operand. */
    static int of(Ir.Expr root) {
        record Item(Ir.Expr e, int depth) {}
        int deepest = 0;
        Deque<Item> todo = new ArrayDeque<>();
        todo.push(new Item(root, 1));
        while (!todo.isEmpty()) {
            Item item = todo.pop();
            deepest = Math.max(deepest, item.depth);
            switch (item.e) {
                case Ir.Test t -> todo.push(new Item(t.arg(), item.depth + 1));
                case Ir.Const c -> { }
                case Ir.Load l -> {
                    if (l.place() instanceof Ir.ElemPlace p) {
                        todo.push(new Item(p.index(), item.depth + 1)); // a heap read: one level above its index (3.4)
                    }
                }
                case Ir.Alen a -> { } // a leaf: its array is a local
                case Ir.New n -> { } // a leaf (3.4); a load of a field is one level too: its base is a local
                case Ir.Unop u -> todo.push(new Item(u.arg(), item.depth + 1));
                case Ir.Conv c -> todo.push(new Item(c.arg(), item.depth + 1));
                case Ir.Binop b -> {
                    todo.push(new Item(b.left(), item.depth + 1));
                    todo.push(new Item(b.right(), item.depth + 1));
                }
                case Ir.NewArray n -> todo.push(new Item(n.length(), item.depth + 1));
                case Ir.MultiNewArray n -> n.lengths().forEach(x -> todo.push(new Item(x, item.depth + 1)));
            }
        }
        return deepest;
    }

    /** The depth of the expression of a statement: its {@code value} or its {@code divisor}. */
    static int of(Ir.Stmt s) {
        return switch (s) {
            case Ir.Assign a -> of(a.value());
            case Ir.Return r -> of(r.value());
            case Ir.CheckDivisor c -> of(c.divisor());
            case Ir.Throw t -> 0; // no expression (3.4)
        };
    }

    /** The depth of a statement of any kind (3.4): zero for the ones that hold no expression; the arrays that a statement holds are not counted. */
    static int ofStatement(Ir.Code c) {
        return switch (c) {
            case Ir.Stmt s -> of(s);
            case Ir.Store s -> Math.max(of(s.value()), of(((Ir.ElemPlace) s.place()).index()));
            case Ir.CheckIndex k -> of(k.index());
            case Ir.CheckNewSize k -> of(k.length());
            case Ir.CallStmt k -> 1 + k.call().args().stream().mapToInt(Depth::of).max().orElse(0);
            case Ir.AssignCall k -> 1 + k.call().args().stream().mapToInt(Depth::of).max().orElse(0);
            case Ir.If i -> 1 + Math.max(0, depthOfCondition(i.cond()) - 1);
            case Ir.Switch s -> of(s.selector());
            default -> 0;
        };
    }

    /** The depth of a condition: a {@code cmp} counts one level above its operands, a {@code nullcmp} above its argument. */
    static int depthOfCondition(Ir.Cond c) {
        return switch (c) {
            case Ir.Cmp m -> 1 + Math.max(of(m.left()), of(m.right()));
            case Ir.NullCmp n -> 1 + of(n.arg());
        };
    }

    /** The largest depth of a statement of a lifted method (the arrays its statements hold and its outlines included), 0 for a refused method. */
    static int max(Ir.Method m) {
        int deepest = 0;
        if (m instanceof Ir.Lifted l) {
            java.util.Deque<Ir.Code> todo = new ArrayDeque<>(l.code());
            l.outlines().forEach(o -> todo.addAll(o.body()));
            while (!todo.isEmpty()) {
                Ir.Code c = todo.pop();
                deepest = Math.max(deepest, ofStatement(c));
                switch (c) {
                    case Ir.If i -> {
                        deepest = Math.max(deepest, depthOfCondition(i.cond()));
                        todo.addAll(i.then());
                        todo.addAll(i.els());
                    }
                    case Ir.Switch s -> {
                        s.cases().forEach(k -> todo.addAll(k.body()));
                        todo.addAll(s.dflt());
                    }
                    case Ir.Loop k -> todo.addAll(k.body());
                    case Ir.Block k -> todo.addAll(k.body());
                    default -> { }
                }
            }
        }
        return deepest;
    }

    static int max(Ir.Document doc) {
        int deepest = 0;
        for (Ir.Method m : doc.methods()) {
            deepest = Math.max(deepest, max(m));
        }
        return deepest;
    }

    /**
     * What the lifter promises of every document it writes (3.4, L13): no statement is deeper than 64, and the document is
     * valid (section 10, which has the same bound as V-SYN-4). Returns the deepest statement, so a caller can tell whether
     * the bound was reached.
     */
    static int assertBounded(Ir.Document doc) {
        for (Ir.Method m : doc.methods()) {
            int d = max(m);
            assertTrue(d <= Ir.MAX_EXPR_DEPTH, m.id() + ": a statement is " + d + " deep (3.4: at most 64)");
        }
        assertEquals(java.util.List.of(), IrValidator.validate(IrWriter.write(doc)), "the document is valid");
        return max(doc);
    }
}
