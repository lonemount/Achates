package achates.structure;

import achates.lift.Lifter;
import java.util.Arrays;

/**
 * The loop-nesting forest of a reducible {@link Graph} (13.2) and, for each region, its units, the dominator tree of its region
 * graph and its labeled children (13.3).
 *
 * <p>A *unit* is named by a number: block {@code b} as an ordinary block (or as the head of its own loop region) is {@code b},
 * and the loop unit whose header is {@code h}, in the region of the loop that contains it, is {@code n + h}. The entry of a unit
 * is {@code uid mod n}.
 *
 * <p>The loops come from the back edges by Tarjan's collapse: the headers are taken from the innermost (the highest reverse
 * postorder number) outward, the blocks of a loop are found backwards from the sources of its back edges, and a loop that is
 * already found stands for all its blocks in the union-find. On a reducible graph the result is 13.2's: the loop of {@code h} is
 * {@code h} and every block from which a source of a back edge into {@code h} is reached without passing {@code h}. Every arm
 * belongs to exactly one region, that of the smallest loop that holds both its ends, so the regions are built in time linear in
 * the arms (and in the depth of the loops, for the climbs). The climbs, up the loop forest and up a region's dominator tree, are
 * not linear in the blocks: each step counts in the method's A, with each edge into a unit (M5-T2-f1, J7; {@link Lifter#countWork}).
 */
final class Regions {
    private static final int[] NONE = new int[0];

    private final Graph g;
    private final String id;
    final int n;

    final boolean[] isHeader;
    /** The smallest other loop that contains the loop of each header, -1 when there is none (header only). */
    final int[] loopParent;
    /** The header of the innermost loop that contains each live block, -1 when it is in none. A header is in its own loop. */
    final int[] innermost;
    private final int[] depth;

    /** The immediate dominator of each unit in the dominator tree of its region graph; the head unit is its own. */
    private final int[] idomU;
    /** Whether each unit is labeled (13.3): its indegree is at least 2, or its immediate dominator is a loop unit. */
    private final boolean[] labeled;
    /** The labeled children of each unit, in descending order of the reverse postorder number of their entries. */
    private final int[][] labeledChildren;
    private final int[] indeg;
    /** The steps {@link #intersect} has taken since they were last counted (J7). */
    private long steps;
    // scratch for build(), indexed by unit and reset after use, so that a region costs what it holds and not n
    private final int[] groupStart;
    private final int[] groupEnd;
    private final int[] childCount;

    // building state: the units and arms of each region, by region index (the header + 1, 0 for the method)
    private final IntList[] direct;
    private final IntList[] childLoops;
    private final IntList[] armFrom;
    private final IntList[] armTo;

    Regions(Graph g) throws StructureFailure {
        this.g = g;
        this.id = g.id;
        this.n = g.n;
        if (g.irreducibleAt >= 0) {
            throw new StructureFailure(id, "the graph is not reducible");
        }
        this.isHeader = new boolean[n];
        this.loopParent = new int[n];
        this.innermost = new int[n];
        this.depth = new int[n];
        Arrays.fill(loopParent, -1);
        Arrays.fill(innermost, -1);
        for (int b = 0; b < n; b++) {
            isHeader[b] = g.backSources[b].length > 0;
        }
        findLoops();

        this.idomU = new int[2 * n];
        this.labeled = new boolean[2 * n];
        this.labeledChildren = new int[2 * n][];
        this.indeg = new int[2 * n];
        this.groupStart = new int[2 * n];
        this.groupEnd = new int[2 * n];
        this.childCount = new int[2 * n];
        this.direct = new IntList[n + 1];
        this.childLoops = new IntList[n + 1];
        this.armFrom = new IntList[n + 1];
        this.armTo = new IntList[n + 1];
        bucket();
        build(-1);
        for (int h = 0; h < n; h++) {
            if (isHeader[h]) {
                build(h);
            }
        }
    }

    // ---- units

    boolean isLoopUnit(int uid) {
        return uid >= n;
    }

    int entry(int uid) {
        return uid >= n ? uid - n : uid;
    }

    boolean labeled(int uid) {
        return labeled[uid];
    }

    int[] labeledChildren(int uid) {
        return labeledChildren[uid] == null ? NONE : labeledChildren[uid];
    }

    /** The unit of block 0 in the method region. */
    int methodUnit() throws StructureFailure {
        return unitUid(-1, 0);
    }

    /**
     * The unit that holds block {@code b} in the region {@code c} (the header of a loop, -1 for the method): {@code b} itself
     * when its innermost loop is {@code c}, else the loop unit of the child loop of {@code c} that holds it.
     */
    int unitUid(int c, int b) throws StructureFailure {
        int l = innermost[b];
        if (l == c) {
            return b;
        }
        int h = l;
        long climbed = 1;
        while (h >= 0 && loopParent[h] != c) {
            h = loopParent[h];
            climbed++;
        }
        Lifter.countWork(climbed); // J7
        if (h < 0) {
            throw new StructureFailure(id, "block " + b + " is not in region " + c);
        }
        return n + h;
    }

    // ---- loops (13.2)

    private void findLoops() throws StructureFailure {
        int[] headers = new int[n];
        int count = 0;
        for (int b = 0; b < n; b++) {
            if (isHeader[b]) {
                headers[count++] = b;
            }
        }
        // from the innermost loop out: descending reverse postorder number (a dominator comes before what it dominates)
        long[] keyed = new long[count];
        for (int i = 0; i < count; i++) {
            keyed[i] = ((long) (g.n - g.rpo[headers[i]]) << 32) | headers[i];
        }
        Arrays.sort(keyed);
        int[] uf = new int[n];
        for (int b = 0; b < n; b++) {
            uf[b] = b;
        }
        int[] work = new int[n];
        for (long key : keyed) {
            int h = (int) key;
            int sp = 0;
            for (int u : g.backSources[h]) {
                int y = find(uf, u);
                if (y != h) {
                    absorb(uf, y, h);
                    work[sp++] = y;
                }
            }
            while (sp > 0) {
                int x = work[--sp];
                for (int p : g.pred[x]) {
                    // a back edge into x (x is the header of a loop already found) comes from inside that loop, whose blocks are
                    // already collapsed into h: find(p) is h, and the block is skipped below
                    if (!g.dominates(h, p)) {
                        throw new StructureFailure(id, "block " + p + " enters the loop of " + h + " other than through its header");
                    }
                    int z = find(uf, p);
                    if (z != h) {
                        absorb(uf, z, h);
                        work[sp++] = z;
                    }
                }
            }
            innermost[h] = h;
        }
        // depths, outermost first
        for (int i = count - 1; i >= 0; i--) {
            int h = (int) keyed[i];
            depth[h] = loopParent[h] < 0 ? 1 : depth[loopParent[h]] + 1;
        }
    }

    private void absorb(int[] uf, int z, int h) {
        uf[z] = h;
        if (isHeader[z]) {
            loopParent[z] = h;
        } else {
            innermost[z] = h;
        }
    }

    private static int find(int[] uf, int x) {
        while (uf[x] != x) {
            uf[x] = uf[uf[x]];
            x = uf[x];
        }
        return x;
    }

    private int depthOf(int h) {
        return h < 0 ? 0 : depth[h];
    }

    /** The smallest loop that contains both (a header, or -1 for the method). */
    private int lca(int a, int b) {
        long climbed = 1;
        while (a != b) {
            if (depthOf(a) >= depthOf(b)) {
                a = loopParent[a];
            } else {
                b = loopParent[b];
            }
            climbed++;
        }
        Lifter.countWork(climbed); // J7
        return a;
    }

    // ---- regions and units (13.3)

    private static void add(IntList[] lists, int at, int x) {
        if (lists[at] == null) {
            lists[at] = new IntList();
        }
        lists[at].add(x);
    }

    /** Gives each live block to its innermost loop's region, each loop to its parent's, and each arm to the region of its smallest loop. */
    private void bucket() {
        for (int b = 0; b < n; b++) {
            if (!g.live[b]) {
                continue;
            }
            add(direct, innermost[b] + 1, b);
            if (isHeader[b]) {
                add(childLoops, loopParent[b] + 1, b);
            }
            for (int y : g.arms[b]) {
                int c = lca(innermost[b], innermost[y]);
                add(armFrom, c + 1, b);
                add(armTo, c + 1, y);
            }
        }
    }

    private int rpoU(int uid) {
        return g.rpo[entry(uid)];
    }

    /**
     * The region {@code c}: its units in order of the reverse postorder number of their entries; the edges of its region graph
     * (an arm to the head is a continue and gives none; the arms of one loop unit to one unit are one edge); the dominator tree
     * and the labeled units.
     */
    private void build(int c) throws StructureFailure {
        IntList plain = direct[c + 1];
        IntList loops = childLoops[c + 1];
        int plainCount = plain == null ? 0 : plain.size();
        int loopCount = loops == null ? 0 : loops.size();
        long[] keyed = new long[plainCount + loopCount];
        for (int i = 0; i < plainCount; i++) {
            int b = plain.get(i);
            keyed[i] = ((long) g.rpo[b] << 32) | b;
        }
        for (int i = 0; i < loopCount; i++) {
            int h = loops.get(i);
            keyed[plainCount + i] = ((long) g.rpo[h] << 32) | (n + h);
        }
        Arrays.sort(keyed);
        int[] units = new int[keyed.length];
        for (int i = 0; i < units.length; i++) {
            units[i] = (int) keyed[i];
        }
        int head = c >= 0 ? c : methodUnit();
        if (units.length == 0 || units[0] != head) {
            throw new StructureFailure(id, "region " + c + ": its head is not its first unit");
        }

        // the edges: an arm of an ordinary block is its own edge, the arms of a loop unit to one unit are one edge
        IntList from = new IntList();
        IntList to = new IntList();
        IntList armsX = armFrom[c + 1];
        IntList armsY = armTo[c + 1];
        int armCount = armsX == null ? 0 : armsX.size();
        long[] fromLoops = new long[armCount];
        int loopEdges = 0;
        for (int i = 0; i < armCount; i++) {
            int x = armsX.get(i);
            int y = armsY.get(i);
            if (c >= 0 && y == c) {
                continue; // a continue
            }
            int ux = unitUid(c, x);
            int uy = unitUid(c, y);
            if (uy >= n && entry(uy) != y) {
                throw new StructureFailure(id, "an arm from block " + x + " enters the loop of " + entry(uy) + " at block " + y);
            }
            if (ux == uy) {
                continue;
            }
            if (isLoopUnit(ux)) {
                fromLoops[loopEdges++] = (long) ux * (2L * n) + uy;
            } else {
                from.add(ux);
                to.add(uy);
            }
        }
        Arrays.sort(fromLoops, 0, loopEdges);
        for (int i = 0; i < loopEdges; i++) {
            if (i == 0 || fromLoops[i] != fromLoops[i - 1]) {
                from.add((int) (fromLoops[i] / (2L * n)));
                to.add((int) (fromLoops[i] % (2L * n)));
            }
        }
        int edges = from.size();
        long[] byTarget = new long[edges];
        for (int i = 0; i < edges; i++) {
            if (rpoU(from.get(i)) >= rpoU(to.get(i))) {
                throw new StructureFailure(id, "region " + c + ": an edge from unit " + from.get(i) + " to unit " + to.get(i) + " does not go forward");
            }
            indeg[to.get(i)]++;
            byTarget[i] = ((long) to.get(i) << 32) | from.get(i);
        }
        Arrays.sort(byTarget);
        for (int i = 0; i < edges; i++) {
            int u = (int) (byTarget[i] >>> 32);
            if (i == 0 || (int) (byTarget[i - 1] >>> 32) != u) {
                groupStart[u] = i;
            }
            groupEnd[u] = i + 1;
        }

        // the dominator tree of the region graph (it has no cycle, and the units are in a topological order)
        idomU[head] = head;
        for (int u : units) {
            if (u == head) {
                continue;
            }
            int candidate = -1;
            for (int i = groupStart[u]; i < groupEnd[u]; i++) {
                int p = (int) byTarget[i];
                candidate = candidate == -1 ? p : intersect(candidate, p);
            }
            Lifter.countWork(1 + groupEnd[u] - groupStart[u] + steps); // J7: the unit, its edges in and the climbs
            steps = 0;
            if (candidate == -1) {
                throw new StructureFailure(id, "region " + c + ": unit " + u + " has no edge in");
            }
            idomU[u] = candidate;
        }

        // the labeled units and each unit's labeled children, in descending order of reverse postorder number
        for (int u : units) {
            if (u != head) {
                labeled[u] = indeg[u] >= 2 || isLoopUnit(idomU[u]);
                if (labeled[u]) {
                    childCount[idomU[u]]++;
                }
            }
        }
        for (int i = units.length - 1; i >= 0; i--) {
            int u = units[i];
            if (u != head && labeled[u]) {
                int parent = idomU[u];
                if (labeledChildren[parent] == null) {
                    labeledChildren[parent] = new int[childCount[parent]];
                    childCount[parent] = 0;
                }
                labeledChildren[parent][childCount[parent]++] = u;
            }
        }
        for (int u : units) {
            childCount[u] = 0;
            groupStart[u] = 0;
            groupEnd[u] = 0;
        }
    }

    private int intersect(int a, int b) {
        while (a != b) {
            while (rpoU(a) > rpoU(b)) {
                a = idomU[a];
                steps++;
            }
            while (rpoU(b) > rpoU(a)) {
                b = idomU[b];
                steps++;
            }
        }
        return a;
    }
}
