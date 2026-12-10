package achates.structure;

import achates.ir.Ir;
import achates.lift.BlockForm;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

/**
 * The construction of {@code docs/ir-spec.md} 13.4 and the {@code if} of 13.5: the statements of a method from its units.
 * It is a transcription of the spec's {@code gen}, {@code within}, {@code code}, {@code doBranch} and {@code mkIf}.
 *
 * <p>The labels are symbols (numbers from 0 in the order they are made) until {@link Finish} numbers them in the order of the
 * text (13.7). The context {@code ctx} of the spec, a stack of entries {@code (block-end c L)}, {@code (loop-exit c L)} and
 * {@code (loop-continue h L)}, is kept for each block: {@code ctx[b]} is the innermost entry whose block is {@code b}, and an
 * entry that is pushed is popped when its code is done, so a lookup is what the spec says ("the innermost") in constant time.
 *
 * <p>An array is built as an {@link Arr}, which knows its size (13.5: the statements it holds count too) and whether it can
 * complete normally (3.3), so that the rule of 13.5 never walks a tree. A {@code block} is written only when a {@code break}
 * of its label was written inside it; a {@code loop} can complete normally exactly when one was.
 */
final class Build {
    private enum Kind {
        BLOCK_END,
        LOOP_EXIT,
        LOOP_CONTINUE
    }

    /** What a jump to a block is: a {@code break} or a {@code continue} of the label {@code sym}; {@code shadowed} is the entry it hides. */
    private record Entry(Kind kind, int sym, Entry shadowed) {}

    /**
     * An array of statements under construction: a linked list, so that appending the statements of another array (13.4 writes
     * {@code stmts ++ gen(c1, …)} at every level, and 13.5 lets an arm follow its {@code if}) costs nothing, and each final array is
     * copied once, when a statement that holds it is made. An array that is appended or copied is not used again.
     */
    private static final class Arr {
        private static final class Node {
            final Ir.Code statement;
            Node next;

            Node(Ir.Code statement) {
                this.statement = statement;
            }
        }

        private Node head;
        private Node tail;
        /** The number of statements, the statements they hold counted too (13.5). */
        int size;
        /** Whether the array can complete normally (3.3): it is empty, or its last statement can. */
        boolean completes = true;

        void add(Ir.Code statement, int size, boolean completes) {
            Node n = new Node(statement);
            if (tail == null) {
                head = n;
            } else {
                tail.next = n;
            }
            tail = n;
            this.size += size;
            this.completes = completes;
        }

        void addAll(Arr other) {
            if (other.head == null) {
                return;
            }
            if (tail == null) {
                head = other.head;
            } else {
                tail.next = other.head;
            }
            tail = other.tail;
            size += other.size;
            completes = other.completes;
        }

        boolean isEmpty() {
            return head == null;
        }

        List<Ir.Code> list() {
            ArrayList<Ir.Code> out = new ArrayList<>();
            for (Node n = head; n != null; n = n.next) {
                out.add(n.statement);
            }
            return List.copyOf(out);
        }
    }

    private final Graph g;
    private final Regions r;
    private final BlockForm.Lifted m;
    private final Entry[] ctx;
    private final boolean[] generated;
    private int symbols;
    private int[] breaks = new int[16];

    Build(Graph g, Regions r, BlockForm.Lifted m) {
        this.g = g;
        this.r = r;
        this.m = m;
        this.ctx = new Entry[g.n];
        this.generated = new boolean[g.n];
    }

    /** The number of symbols made: the loops and blocks before outlining (they are numbered by {@link Finish}). */
    int symbols() {
        return symbols;
    }

    /** {@code body := gen(the unit of block 0, the method region, empty ctx, none)}; every live block is then generated once. */
    List<Ir.Code> run() throws StructureFailure {
        Arr body = gen(r.methodUnit(), -1, -1);
        for (int b = 0; b < g.n; b++) {
            if (g.live[b] != generated[b]) {
                throw new StructureFailure(g.id, "block " + b + (g.live[b] ? " was not generated" : " is not live and was generated"));
            }
            // threading drops a trivial block that no arm reaches (13.1), and nothing else is dropped (13.8): the lifter never writes
            // a block with a statement that no path reaches (L14, section 7 step 2), and a form that has one is not the lifter's
            if (!g.live[b] && !m.blocks().get(b).statements().isEmpty()) {
                throw new StructureFailure(g.id, "block " + b + " has statements and no arm reaches it (L14): the structure would lose them");
            }
        }
        return body.list();
    }

    private int newSymbol() {
        if (symbols == breaks.length) {
            breaks = Arrays.copyOf(breaks, symbols * 2);
        }
        return symbols++;
    }

    private void push(int block, Kind kind, int sym) {
        ctx[block] = new Entry(kind, sym, ctx[block]);
    }

    private void pop(int block) {
        ctx[block] = ctx[block].shadowed();
    }

    /** {@code gen(u, R, ctx, k)}: the code of the unit {@code u} of the region {@code region} and of what it dominates there. */
    private Arr gen(int u, int region, int k) throws StructureFailure {
        return within(u, r.labeledChildren(u), 0, region, k);
    }

    private Arr within(int u, int[] cs, int idx, int region, int k) throws StructureFailure {
        boolean loopUnit = r.isLoopUnit(u);
        int rem = cs.length - idx;
        if (rem >= 2 || (rem == 1 && !loopUnit)) {
            // the labeled child cs[idx] is reached by a break of a block that ends before its code
            int c = cs[idx];
            int sym = newSymbol();
            int cb = r.entry(c);
            push(cb, Kind.BLOCK_END, sym);
            Arr body = within(u, cs, idx + 1, region, cb);
            pop(cb);
            Arr out = new Arr();
            if (breaks[sym] > 0) {
                out.add(new Ir.Block(sym, body.list()), 1 + body.size, true);
            } else {
                out.addAll(body);
            }
            out.addAll(gen(c, region, k));
            return out;
        }
        if (rem == 1) {
            // a loop unit with one labeled child: the loop's own break goes to it
            int c = cs[idx];
            int sym = newSymbol();
            int cb = r.entry(c);
            push(cb, Kind.LOOP_EXIT, sym);
            Arr loop = loopStmt(u, sym);
            pop(cb);
            loop.addAll(gen(c, region, k));
            return loop;
        }
        if (loopUnit) {
            return loopStmt(u, newSymbol());
        }
        return code(u, region, k);
    }

    /** {@code loopStmt(h, ctx, L)}: {@code loop L { gen(h, the loop region of h, ctx + (loop-continue h L), h) }}, as an array of one statement. */
    private Arr loopStmt(int u, int sym) throws StructureFailure {
        int h = r.entry(u);
        push(h, Kind.LOOP_CONTINUE, sym);
        Arr body = gen(h, h, h);
        pop(h);
        Arr out = new Arr();
        out.add(new Ir.Loop(sym, body.list()), 1 + body.size, breaks[sym] > 0);
        return out;
    }

    /** {@code code(b, R, ctx, k)}: the statements of {@code b}, then the code of its terminator. */
    private Arr code(int b, int region, int k) throws StructureFailure {
        if (generated[b]) {
            throw new StructureFailure(g.id, "block " + b + " would be generated twice");
        }
        generated[b] = true;
        Arr out = new Arr();
        for (Ir.Code s : m.blocks().get(b).statements()) {
            if (s instanceof Ir.If || s instanceof Ir.Switch || s instanceof Ir.Loop || s instanceof Ir.Block || s instanceof Ir.Break
                    || s instanceof Ir.Continue || s instanceof Ir.Outlined) {
                throw new StructureFailure(g.id, "block " + b + " holds a control statement: " + s.getClass().getSimpleName());
            }
            // a return, with or without a value (L8), and a throw (L35) end the code
            out.add(s, 1, !(s instanceof Ir.Return || s instanceof Ir.ReturnVoid || s instanceof Ir.Throw));
        }
        BlockForm.Terminator t = g.term[b];
        if (t instanceof BlockForm.Goto go) {
            out.addAll(doBranch(go.target(), region, k));
        } else if (t instanceof BlockForm.Branch br) {
            Arr taken = doBranch(br.taken(), region, k);
            Arr fall = doBranch(br.fall(), region, k);
            out.addAll(mkIf(br.cond(), taken, fall, br.line()));
        } else if (t instanceof BlockForm.Switch sw) {
            List<Ir.Case> cases = new ArrayList<>();
            int size = 1;
            boolean completes = false;
            for (BlockForm.Group group : sw.groups()) {
                Arr body = doBranch(group.target(), region, k);
                cases.add(new Ir.Case(group.keys(), body.list()));
                size += body.size;
                completes |= body.completes;
            }
            Arr dflt = doBranch(sw.dflt(), region, k);
            out.add(new Ir.Switch(sw.selector(), cases, dflt.list(), sw.line()), size + dflt.size, completes || dflt.completes);
        } else if (!(t instanceof BlockForm.Exit)) {
            throw new StructureFailure(g.id, "block " + b + " has an unknown terminator");
        }
        return out;
    }

    /** {@code doBranch(y, R, ctx, k)}: nothing when {@code y} is what follows; else a jump to {@code y}'s label; else the code of {@code y}. */
    private Arr doBranch(int y, int region, int k) throws StructureFailure {
        Arr out = new Arr();
        if (y == k) {
            return out;
        }
        Entry e = ctx[y];
        if (e != null) {
            if (e.kind() == Kind.LOOP_CONTINUE) {
                out.add(new Ir.Continue(e.sym()), 1, false);
            } else {
                breaks[e.sym()]++;
                out.add(new Ir.Break(e.sym()), 1, false);
            }
            return out;
        }
        int u = r.unitUid(region, y);
        if (r.entry(u) != y) {
            throw new StructureFailure(g.id, "an arm goes to block " + y + ", inside the loop of " + r.entry(u) + ", and not to its header");
        }
        if (r.labeled(u)) {
            throw new StructureFailure(g.id, "an arm goes to block " + y + ", a labeled unit, and no label of it is in scope");
        }
        return gen(u, region, k);
    }

    // ---- 13.5

    /** 13.5: the condition that holds exactly when {@code c} does not: the comparison, or the test of nullness, swapped. */
    private static Ir.Cond negate(Ir.Cond c) {
        return switch (c) {
            case Ir.Cmp cmp -> new Ir.Cmp(cmp.op().negate(), cmp.left(), cmp.right());
            case Ir.NullCmp nc -> new Ir.NullCmp(nc.op().negate(), nc.arg());
        };
    }

    private static void addIf(Arr out, Ir.Cond cond, Arr then, Arr els, Optional<Integer> line) {
        out.add(new Ir.If(cond, then.list(), els.list(), line), 1 + then.size + els.size, then.completes || els.completes);
    }

    /**
     * {@code mkIf(c, A, E, line)}: the first of the seven rules of 13.5 that applies. {@code taken} is the code the JVM jumps to,
     * {@code fall} the code it goes on to; an arm that cannot complete normally lets the other follow the {@code if}.
     */
    private Arr mkIf(Ir.Cond c, Arr taken, Arr fall, Optional<Integer> line) {
        Arr out = new Arr();
        Arr none = new Arr();
        if (taken.isEmpty() && fall.isEmpty()) { // 1
            addIf(out, c, none, none, line);
        } else if (taken.isEmpty()) { // 2
            addIf(out, negate(c), fall, none, line);
        } else if (fall.isEmpty()) { // 3
            addIf(out, c, taken, none, line);
        } else if (!taken.completes && !fall.completes) { // 4: the arm with fewer statements stays in the if
            if (fall.size < taken.size) {
                addIf(out, negate(c), fall, none, line);
                out.addAll(taken);
            } else {
                addIf(out, c, taken, none, line);
                out.addAll(fall);
            }
        } else if (!taken.completes) { // 5
            addIf(out, c, taken, none, line);
            out.addAll(fall);
        } else if (!fall.completes) { // 6
            addIf(out, negate(c), fall, none, line);
            out.addAll(taken);
        } else { // 7
            addIf(out, c, taken, fall, line);
        }
        return out;
    }
}
