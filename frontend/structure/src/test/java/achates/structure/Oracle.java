package achates.structure;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * Reducibility of a graph by definitions that share nothing with {@code Graph}: the T1/T2 reduction (Hecht and Ullman), and
 * 13.2's own definitions of the order, the dominators and the retreating edges, written the slow way. {@code succ[b]} lists the
 * successors of block {@code b} (an arm twice is listed twice); block 0 is the entry.
 */
final class Oracle {
    private Oracle() {}

    /** T1 and T2: remove self loops, merge a node that has one predecessor into it; reducible when only the entry is left. */
    static boolean reducible(int[][] succ) {
        int n = succ.length;
        List<Set<Integer>> out = new ArrayList<>();
        List<Set<Integer>> in = new ArrayList<>();
        for (int i = 0; i < n; i++) {
            out.add(new HashSet<>());
            in.add(new HashSet<>());
        }
        boolean[] reach = reachable(succ);
        for (int u = 0; u < n; u++) {
            if (reach[u]) {
                for (int v : succ[u]) {
                    out.get(u).add(v);
                    in.get(v).add(u);
                }
            }
        }
        boolean[] gone = new boolean[n];
        boolean changed = true;
        while (changed) {
            changed = false;
            for (int x = 0; x < n; x++) {
                if (reach[x] && !gone[x] && out.get(x).remove(x)) { // T1
                    in.get(x).remove(x);
                    changed = true;
                }
            }
            for (int y = 1; y < n; y++) {
                if (!reach[y] || gone[y] || in.get(y).size() != 1) {
                    continue;
                }
                int x = in.get(y).iterator().next(); // T2: y has the one predecessor x
                out.get(x).remove(y);
                for (int z : out.get(y)) {
                    in.get(z).remove(y);
                    if (z != y) {
                        out.get(x).add(z);
                        in.get(z).add(x);
                    }
                }
                out.get(y).clear();
                in.get(y).clear();
                gone[y] = true;
                changed = true;
            }
        }
        for (int b = 1; b < n; b++) {
            if (reach[b] && !gone[b]) {
                return false;
            }
        }
        return true;
    }

    static boolean[] reachable(int[][] succ) {
        boolean[] seen = new boolean[succ.length];
        seen[0] = true;
        List<Integer> work = new ArrayList<>(List.of(0));
        while (!work.isEmpty()) {
            int u = work.remove(work.size() - 1);
            for (int v : succ[u]) {
                if (!seen[v]) {
                    seen[v] = true;
                    work.add(v);
                }
            }
        }
        return seen;
    }

    /** 13.2: the lowest-numbered target of a retreating edge that is not a back edge, -1 when there is none. */
    static int irreducibleAt(int[][] succ) {
        int n = succ.length;
        boolean[] reach = reachable(succ);
        // reverse postorder of the depth-first search that visits successors in ascending order
        int[] rpo = new int[n];
        Arrays.fill(rpo, -1);
        List<Integer> post = new ArrayList<>();
        dfs(0, succ, new boolean[n], post);
        for (int i = 0; i < post.size(); i++) {
            rpo[post.get(post.size() - 1 - i)] = i;
        }
        int bad = -1;
        for (int u = 0; u < n; u++) {
            if (!reach[u]) {
                continue;
            }
            for (int v : succ[u]) {
                if (rpo[v] <= rpo[u] && !dominates(v, u, succ, reach) && (bad == -1 || v < bad)) {
                    bad = v;
                }
            }
        }
        return bad;
    }

    private static void dfs(int u, int[][] succ, boolean[] seen, List<Integer> post) {
        seen[u] = true;
        int[] next = Arrays.stream(succ[u]).distinct().sorted().toArray();
        for (int v : next) {
            if (!seen[v]) {
                dfs(v, succ, seen, post);
            }
        }
        post.add(u);
    }

    /** a dominates b: every path from 0 to b passes a, that is, b is not reached when a is removed (and a == b dominates). */
    static boolean dominates(int a, int b, int[][] succ, boolean[] reach) {
        if (a == b) {
            return true;
        }
        if (a == 0) {
            return true;
        }
        boolean[] seen = new boolean[succ.length];
        seen[0] = true;
        List<Integer> work = new ArrayList<>(List.of(0));
        while (!work.isEmpty()) {
            int u = work.remove(work.size() - 1);
            for (int v : succ[u]) {
                if (v != a && !seen[v]) {
                    seen[v] = true;
                    work.add(v);
                }
            }
        }
        return !seen[b];
    }
}
