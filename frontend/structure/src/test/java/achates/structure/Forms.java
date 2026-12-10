package achates.structure;

import achates.ir.Ir;
import achates.lift.BlockForm;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;
import java.util.Random;

/**
 * Block forms built by hand and at random, for the structurer's tests. Every block of a built form has a unique marker
 * statement ({@code v := k}, so that every path shows in a trace) unless it is made trivial; branches test {@code s & 15}, which
 * the statement {@code s := s * 5 + b + 1} of each block keeps moving, so the paths a run takes depend on its arguments.
 */
final class Forms {
    private Forms() {}

    static final Ir.Param S = new Ir.Param("s", Ir.Type.I, false, false);
    static final Ir.Param Y = new Ir.Param("y", Ir.Type.I, false, false);
    static final Ir.Ret RET = new Ir.Ret(Ir.Type.I, false, false);

    static Ir.Expr load(String name) {
        return new Ir.Load(new Ir.LocalPlace(name));
    }

    static Ir.Expr k(int v) {
        return new Ir.Const(Ir.Type.I, Integer.toString(v));
    }

    static Ir.Expr bin(Ir.BinOp op, Ir.Expr l, Ir.Expr r) {
        return new Ir.Binop(op, l, r);
    }

    static Ir.Assign assign(String local, Ir.Expr value) {
        return new Ir.Assign(local, value, Optional.empty());
    }

    static Ir.Cmp cmp(Ir.CmpOp op, Ir.Expr l, Ir.Expr r) {
        return new Ir.Cmp(op, l, r);
    }

    /** What a block ends with, by block number (the targets are block numbers). */
    sealed interface Term permits Exit, Go, Br, Sw {}

    record Exit() implements Term {}

    record Go(int target) implements Term {}

    record Br(Ir.CmpOp op, int constant, int taken, int fall) implements Term {}

    record Sw(int[] keys, int[] targets, int dflt) implements Term {}

    /** A block: how many marker statements, whether it divides, and its terminator. {@code trivial}: no statement at all. */
    record Spec(boolean trivial, boolean divides, Term term) {
        Spec(Term term) {
            this(false, false, term);
        }
    }

    /**
     * The block form of {@code specs} (block 0 first). A block that is not trivial runs {@code v := marker; s := s * 5 + b + 1}
     * (and, if it divides, {@code check.divisor(y); w := s / y}); an exit block then returns {@code s}. The offset of block
     * {@code b} is {@code 10 * b} and its line {@code b + 1}.
     */
    static BlockForm.Lifted form(String id, List<Spec> specs) {
        List<BlockForm.Block> blocks = new ArrayList<>();
        boolean[] reached = Oracle.reachable(successors(specs)); // the lifter never writes a block that no path reaches
        boolean usesV = false;
        boolean usesW = false;
        int marker = 1000;
        for (int b = 0; b < specs.size(); b++) {
            Spec spec = specs.get(b);
            List<Ir.Code> statements = new ArrayList<>();
            Optional<Integer> line = Optional.of(b + 1);
            if (!spec.trivial()) {
                statements.add(new Ir.Assign("v", k(marker++), line));
                usesV |= reached[b];
                statements.add(new Ir.Assign("s", bin(Ir.BinOp.iadd, bin(Ir.BinOp.imul, load("s"), k(5)), k(b + 1)), line));
                if (spec.divides()) {
                    statements.add(new Ir.CheckDivisor(load("y"), line));
                    statements.add(new Ir.Assign("w", bin(Ir.BinOp.idiv, load("s"), load("y")), line));
                    usesW |= reached[b];
                }
            }
            BlockForm.Terminator t;
            switch (spec.term()) {
                case Exit e -> {
                    statements.add(new Ir.Return(load("s"), line));
                    t = new BlockForm.Exit();
                }
                case Go g -> t = new BlockForm.Goto(g.target());
                case Br br -> t = new BlockForm.Branch(cmp(br.op(), bin(Ir.BinOp.iand, load("s"), k(15)), k(br.constant())), br.taken(), br.fall(), line);
                case Sw sw -> {
                    List<BlockForm.Key> keys = new ArrayList<>();
                    for (int i = 0; i < sw.keys().length; i++) {
                        keys.add(new BlockForm.Key(sw.keys()[i], sw.targets()[i]));
                    }
                    keys.sort(java.util.Comparator.comparingInt(BlockForm.Key::key));
                    t = new BlockForm.Switch(bin(Ir.BinOp.iand, load("s"), k(7)), keys, sw.dflt(), line);
                }
            }
            blocks.add(new BlockForm.Block(b, 10 * b, line, statements, t));
        }
        List<Ir.Local> locals = new ArrayList<>();
        if (usesV) {
            locals.add(new Ir.Local("v", Ir.Type.I));
        }
        if (usesW) {
            locals.add(new Ir.Local("w", Ir.Type.I));
        }
        return new BlockForm.Lifted(id, Ir.Compiler.assembler, List.of(S, Y), RET, locals, blocks);
    }

    /** The successors of each block, an arm to one block twice listed twice, in the order of 13.1. */
    static int[][] successors(List<Spec> specs) {
        int[][] succ = new int[specs.size()][];
        for (int b = 0; b < succ.length; b++) {
            succ[b] = switch (specs.get(b).term()) {
                case Exit e -> new int[0];
                case Go g -> new int[] {g.target()};
                case Br br -> new int[] {br.taken(), br.fall()};
                case Sw sw -> {
                    // the arms of 13.1 (grouped by target, the default's keys left out) matter to the oracle only as a set
                    int[] all = Arrays.copyOf(sw.targets(), sw.targets().length + 1);
                    all[sw.targets().length] = sw.dflt();
                    yield all;
                }
            };
        }
        return succ;
    }

    // ---- random graphs

    private static final Ir.CmpOp[] OPS = Ir.CmpOp.values();

    /** A terminator for a block whose successors are {@code targets} (0 to 4 of them, duplicates allowed). */
    static Term terminator(Random rnd, int[] targets) {
        return switch (targets.length) {
            case 0 -> new Exit();
            case 1 -> new Go(targets[0]);
            case 2 -> new Br(OPS[rnd.nextInt(OPS.length)], rnd.nextInt(16), targets[0], targets[1]);
            default -> {
                // a switch: the first target is the default, the others get keys from a small range (some keys share a target)
                int[] keys = new int[targets.length - 1 + rnd.nextInt(3)];
                int[] ts = new int[keys.length];
                boolean[] used = new boolean[10];
                for (int i = 0; i < keys.length; i++) {
                    int key;
                    do {
                        key = rnd.nextInt(10) - 1; // -1 .. 8: some keys outside what s & 7 gives
                    } while (used[key + 1]);
                    used[key + 1] = true;
                    keys[i] = key;
                    ts[i] = i + 1 < targets.length ? targets[i + 1] : targets[1 + rnd.nextInt(targets.length - 1)];
                }
                yield new Sw(keys, ts, targets[0]);
            }
        };
    }

    /** Specs for the successor lists, with the options of the generator: trivial blocks and dividing blocks at random. */
    static List<Spec> specs(Random rnd, int[][] succ, boolean allowTrivial) {
        List<Spec> out = new ArrayList<>();
        boolean[] reached = Oracle.reachable(succ);
        for (int b = 0; b < succ.length; b++) {
            if (!reached[b]) {
                // the lifter never writes a block with statements that no path reaches (L14); a trivial one is dropped by threading (13.1)
                out.add(new Spec(true, false, new Go(0)));
                continue;
            }
            boolean trivial = allowTrivial && b != 0 && succ[b].length == 1 && rnd.nextInt(3) == 0;
            out.add(new Spec(trivial, !trivial && rnd.nextInt(5) == 0, terminator(rnd, succ[b])));
        }
        return out;
    }

    /**
     * Successor lists of a reducible graph: a forward graph (every block has a predecessor of lower number, so all are reached),
     * then back edges from a block to one of its dominators (which leave the dominators unchanged, so the graph stays reducible),
     * then the blocks 1.. renamed at random so that the numbers are not a topological order.
     */
    static int[][] reducible(Random rnd, int n) {
        List<List<Integer>> succ = new ArrayList<>();
        for (int b = 0; b < n; b++) {
            succ.add(new ArrayList<>());
        }
        for (int b = 1; b < n; b++) {
            succ.get(rnd.nextInt(b)).add(b);
        }
        for (int b = 0; b < n - 1; b++) {
            int extra = rnd.nextInt(3) == 0 ? 1 + rnd.nextInt(2) : 0;
            for (int i = 0; i < extra; i++) {
                succ.get(b).add(b + 1 + rnd.nextInt(n - 1 - b)); // a forward edge, maybe a join or a second arm to the same block
            }
        }
        // dominators of the forward graph, by their definition on the numbers (a block's predecessors are all lower)
        boolean[][] dom = new boolean[n][n];
        dom[0][0] = true;
        for (int b = 1; b < n; b++) {
            boolean[] all = new boolean[n];
            Arrays.fill(all, true);
            for (int p = 0; p < b; p++) {
                if (succ.get(p).contains(b)) {
                    for (int x = 0; x < n; x++) {
                        all[x] &= dom[p][x];
                    }
                }
            }
            dom[b] = all;
            dom[b][b] = true;
        }
        for (int b = 0; b < n; b++) {
            int back = rnd.nextInt(4) == 0 ? 1 : 0;
            for (int i = 0; i < back; i++) {
                List<Integer> doms = new ArrayList<>();
                for (int x = 0; x < n; x++) {
                    if (dom[b][x]) {
                        doms.add(x);
                    }
                }
                succ.get(b).add(doms.get(rnd.nextInt(doms.size())));
            }
        }
        int[] name = new int[n]; // the new number of each block
        List<Integer> perm = new ArrayList<>();
        for (int b = 1; b < n; b++) {
            perm.add(b);
        }
        java.util.Collections.shuffle(perm, rnd);
        for (int b = 1; b < n; b++) {
            name[b] = perm.get(b - 1);
        }
        int[][] out = new int[n][];
        for (int b = 0; b < n; b++) {
            List<Integer> targets = new ArrayList<>(succ.get(b));
            java.util.Collections.shuffle(targets, rnd);
            if (targets.size() > 4) {
                targets = targets.subList(0, 4);
            }
            out[name[b]] = targets.stream().mapToInt(t -> name[t]).toArray();
        }
        return out;
    }

    /** Arbitrary successor lists: any block to any block, with block 0 as the entry; reducible or not. */
    static int[][] arbitrary(Random rnd, int n) {
        int[][] out = new int[n][];
        for (int b = 0; b < n; b++) {
            int d = rnd.nextInt(10) < 2 ? 0 : 1 + rnd.nextInt(rnd.nextInt(4) == 0 ? 4 : 2);
            out[b] = new int[d];
            for (int i = 0; i < d; i++) {
                out[b][i] = rnd.nextInt(n);
            }
        }
        return out;
    }
}
