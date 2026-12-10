package achates.structure;

import achates.lift.BlockForm;
import achates.lift.Lifter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * The graph of a block form after jump threading ({@code docs/ir-spec.md} 13.1) and what 13.2 computes on it: the reverse
 * postorder, the dominators, the retreating edges and whether they are all back edges. Blocks keep the lifter's numbers; a
 * block that no arm reaches after threading is not {@link #live} and has no place in anything below.
 *
 * <p>Everything here is a plain array computation with no recursion, linear in the blocks and arms except the dominator
 * iteration, which on a reducible graph takes a few passes over the reverse postorder (Cooper, Harvey and Kennedy). A pass reads
 * each arm and climbs the tree from it, so its work is not linear in the blocks: each predecessor read and each step up counts in
 * the method's A (M5-T2-f1, J7; {@link Lifter#countWork}).
 */
final class Graph {
    final String id;
    final int n;

    /** The terminator of each block with every target threaded; the switch is regrouped (13.1: threading comes first). */
    final BlockForm.Terminator[] term;
    /** The arms of each block in the order of 13.1, an arm to one block twice listed twice; empty for a dead block. */
    final int[][] arms;
    /** The distinct successors of each live block, ascending. */
    final int[][] succ;
    /** The distinct predecessors of each live block, ascending. */
    final int[][] pred;
    final boolean[] live;
    /** The reverse postorder number of each live block ({@code rpo[0] == 0}), -1 for a dead one. */
    final int[] rpo;
    /** The live blocks by reverse postorder number. */
    final int[] order;
    /** The immediate dominator of each live block ({@code idom[0] == 0}), -1 for a dead one. */
    final int[] idom;
    /** For each block, the sources of the back edges into it, ascending (empty unless it is a header). */
    final int[][] backSources;
    /** The lowest-numbered target of a retreating edge that is not a back edge (13.2), -1 when the graph is reducible. */
    final int irreducibleAt;

    private final int[] tin;
    private final int[] tout;
    /** The steps {@link #intersect} has taken since they were last counted (J7). */
    private long steps;

    Graph(BlockForm.Lifted m) throws StructureFailure {
        this.id = m.id();
        List<BlockForm.Block> blocks = m.blocks();
        this.n = blocks.size();
        if (n == 0) {
            throw new StructureFailure(id, "the block form has no block");
        }
        for (int b = 0; b < n; b++) {
            if (blocks.get(b).number() != b) {
                throw new StructureFailure(id, "block " + b + " is numbered " + blocks.get(b).number());
            }
        }
        int[] thr = thread(blocks);
        this.term = new BlockForm.Terminator[n];
        for (int b = 0; b < n; b++) {
            term[b] = threaded(blocks.get(b).terminator(), thr);
        }

        // the blocks that an arm reaches, from block 0 (a trivial block that no arm reaches is dropped, 13.1)
        this.live = new boolean[n];
        this.arms = new int[n][];
        int[] stack = new int[n];
        int sp = 0;
        live[0] = true;
        stack[sp++] = 0;
        while (sp > 0) {
            int b = stack[--sp];
            arms[b] = armsOf(term[b]);
            for (int y : arms[b]) {
                check(y);
                if (!live[y]) {
                    live[y] = true;
                    stack[sp++] = y;
                }
            }
        }
        this.succ = new int[n][];
        int[] predCount = new int[n];
        for (int b = 0; b < n; b++) {
            if (!live[b]) {
                arms[b] = new int[0];
                succ[b] = new int[0];
                continue;
            }
            succ[b] = Arrays.stream(arms[b]).distinct().sorted().toArray();
            for (int y : succ[b]) {
                predCount[y]++;
            }
        }
        this.pred = new int[n][];
        for (int b = 0; b < n; b++) {
            pred[b] = new int[predCount[b]];
        }
        Arrays.fill(predCount, 0);
        for (int b = 0; b < n; b++) { // ascending, so each list is ascending
            for (int y : succ[b]) {
                pred[y][predCount[y]++] = b;
            }
        }

        // 13.2: a depth-first search from block 0 that visits the successors of a block in ascending order, each block once
        int liveCount = 0;
        for (boolean l : live) {
            liveCount += l ? 1 : 0;
        }
        int[] post = new int[liveCount];
        boolean[] seen = new boolean[n];
        int[] next = new int[n];
        int count = 0;
        sp = 0;
        stack[sp++] = 0;
        seen[0] = true;
        while (sp > 0) {
            int u = stack[sp - 1];
            if (next[u] < succ[u].length) {
                int v = succ[u][next[u]++];
                if (!seen[v]) {
                    seen[v] = true;
                    stack[sp++] = v;
                }
            } else {
                post[count++] = u;
                sp--;
            }
        }
        if (count != liveCount) {
            throw new StructureFailure(id, "the search reached " + count + " of " + liveCount + " live blocks");
        }
        this.order = new int[count];
        this.rpo = new int[n];
        Arrays.fill(rpo, -1);
        for (int i = 0; i < count; i++) {
            order[i] = post[count - 1 - i];
            rpo[order[i]] = i;
        }

        // dominators
        this.idom = new int[n];
        Arrays.fill(idom, -1);
        idom[0] = 0;
        boolean changed = true;
        while (changed) {
            changed = false;
            for (int i = 1; i < count; i++) {
                int b = order[i];
                int candidate = -1;
                for (int p : pred[b]) {
                    if (idom[p] == -1) {
                        continue; // not reached yet in this pass
                    }
                    candidate = candidate == -1 ? p : intersect(candidate, p);
                }
                Lifter.countWork(1 + pred[b].length + steps); // J7: the block, its predecessors and the climbs
                steps = 0;
                if (candidate != idom[b]) {
                    idom[b] = candidate;
                    changed = true;
                }
            }
        }
        // the dominator tree, numbered for constant-time tests of "a dominates b"
        int[] childCount = new int[n + 1];
        for (int b = 1; b < n; b++) {
            if (live[b]) {
                childCount[idom[b]]++;
            }
        }
        int[][] children = new int[n][];
        for (int b = 0; b < n; b++) {
            children[b] = new int[childCount[b]];
        }
        Arrays.fill(childCount, 0);
        for (int b = 1; b < n; b++) {
            if (live[b]) {
                children[idom[b]][childCount[idom[b]]++] = b;
            }
        }
        this.tin = new int[n];
        this.tout = new int[n];
        int clock = 0;
        Arrays.fill(next, 0);
        sp = 0;
        stack[sp++] = 0;
        tin[0] = clock++;
        while (sp > 0) {
            int u = stack[sp - 1];
            if (next[u] < children[u].length) {
                int v = children[u][next[u]++];
                tin[v] = clock++;
                stack[sp++] = v;
            } else {
                tout[u] = clock++;
                sp--;
            }
        }

        // retreating edges (13.2): every one must be a back edge
        int bad = -1;
        List<List<Integer>> sources = new ArrayList<>();
        for (int b = 0; b < n; b++) {
            sources.add(null);
        }
        for (int u = 0; u < n; u++) {
            if (!live[u]) {
                continue;
            }
            for (int v : succ[u]) {
                if (rpo[v] <= rpo[u]) {
                    if (dominates(v, u)) {
                        if (sources.get(v) == null) {
                            sources.set(v, new ArrayList<>());
                        }
                        sources.get(v).add(u);
                    } else if (bad == -1 || v < bad) {
                        bad = v;
                    }
                }
            }
        }
        this.irreducibleAt = bad;
        this.backSources = new int[n][];
        for (int b = 0; b < n; b++) {
            backSources[b] = sources.get(b) == null ? new int[0] : sources.get(b).stream().mapToInt(Integer::intValue).toArray();
        }
    }

    /** Whether {@code a} dominates {@code b} (13.2): every path from block 0 to {@code b} passes {@code a}; a block dominates itself. */
    boolean dominates(int a, int b) {
        return tin[a] <= tin[b] && tout[b] <= tout[a];
    }

    private int intersect(int a, int b) {
        while (a != b) {
            while (rpo[a] > rpo[b]) {
                a = idom[a];
                steps++;
            }
            while (rpo[b] > rpo[a]) {
                b = idom[b];
                steps++;
            }
        }
        return a;
    }

    private void check(int block) throws StructureFailure {
        if (block < 0 || block >= n) {
            throw new StructureFailure(id, "an arm goes to block " + block + " of " + n);
        }
    }

    /** The arms of a terminator in the order of 13.1. */
    private static int[] armsOf(BlockForm.Terminator t) {
        return t.arms().stream().mapToInt(Integer::intValue).toArray();
    }

    // ---- jump threading (13.1)

    private static boolean trivial(List<BlockForm.Block> blocks, int b) {
        return blocks.get(b).statements().isEmpty() && blocks.get(b).terminator() instanceof BlockForm.Goto;
    }

    /**
     * Where an arm to each block goes after threading: from a trivial block follow its {@code goto} as long as the block reached
     * is trivial and has not been passed already; the block where that stops (not trivial, or the first one reached twice, which
     * is in a cycle of trivial blocks) is the answer. Each block is answered once, so a chain is walked once.
     */
    private int[] thread(List<BlockForm.Block> blocks) throws StructureFailure {
        int[] thr = new int[n];
        Arrays.fill(thr, -1);
        boolean[] onPath = new boolean[n];
        int[] path = new int[n];
        for (int b = 0; b < n; b++) {
            if (thr[b] >= 0) {
                continue;
            }
            int len = 0;
            int x = b;
            int result;
            int cycleAt = -1; // the index in path of the block that was reached twice
            while (true) {
                if (thr[x] >= 0) {
                    result = thr[x];
                    break;
                }
                if (!trivial(blocks, x)) {
                    thr[x] = x;
                    result = x;
                    break;
                }
                if (onPath[x]) {
                    result = x;
                    for (int i = 0; i < len; i++) {
                        if (path[i] == x) {
                            cycleAt = i;
                        }
                    }
                    break;
                }
                onPath[x] = true;
                path[len++] = x;
                int t = ((BlockForm.Goto) blocks.get(x).terminator()).target();
                check(t);
                x = t;
            }
            for (int i = 0; i < len; i++) {
                onPath[path[i]] = false;
                thr[path[i]] = cycleAt >= 0 && i >= cycleAt ? path[i] : result;
            }
        }
        return thr;
    }

    private BlockForm.Terminator threaded(BlockForm.Terminator t, int[] thr) throws StructureFailure {
        if (t instanceof BlockForm.Goto g) {
            check(g.target());
            return new BlockForm.Goto(thr[g.target()]);
        } else if (t instanceof BlockForm.Branch b) {
            check(b.taken());
            check(b.fall());
            return new BlockForm.Branch(b.cond(), thr[b.taken()], thr[b.fall()], b.line());
        } else if (t instanceof BlockForm.Switch s) {
            List<BlockForm.Key> keys = new ArrayList<>();
            for (BlockForm.Key k : s.keys()) {
                check(k.target());
                keys.add(new BlockForm.Key(k.key(), thr[k.target()]));
            }
            check(s.dflt());
            return new BlockForm.Switch(s.selector(), keys, thr[s.dflt()], s.line());
        }
        return t; // exit
    }
}
