package achates.structure;

import achates.ir.Ir;
import achates.lift.BlockForm;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.BitSet;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;

/**
 * A literal reading of {@code docs/ir-spec.md} section 13, slow and built from other parts than {@code Structurer}: bit sets for
 * the loops, a map for each region, statements as mutable trees that are walked again whenever a rule asks "can it complete
 * normally", "how many statements", "is there a break to it". It is the structurer that M2-T1a wrote to check the spec (a
 * scratch program, {@code docs/notes/ir-spec-check-m2/}), which the M2-T1a reviewer's second reading agreed with on 2,995 random
 * graphs, ported to the block form and the records of {@code achates.ir}; the tests of this module compare the real structurer
 * with it, byte for byte, where the policy is the point: which blocks are labeled, how an {@code if} is written, in which order
 * the blocks and the labels come, where the nest is cut.
 *
 * <p>One change from the scratch driver: {@code locals} follows 2.3 and V-LOC-1, the first assignment in the text with {@code body}
 * first and then each outline in the order of {@code outlines} (the scratch driver put the outlines in place).
 */
final class LiteralStructurer {
    static final int LEVELS = 32;

    /** A symbolic label. */
    static final class Sym {
        Long number;
    }

    static final class Irreducible extends Exception {
        private static final long serialVersionUID = 1L;
        final int at;

        Irreducible(int at) {
            super("IRREDUCIBLE_CFG at " + at);
            this.at = at;
        }
    }

    sealed interface Term permits Exit, Goto, Branch, Switch {}

    record Exit() implements Term {}

    record Goto(int target) implements Term {}

    record Branch(Ir.Cond cond, int taken, int fall, Optional<Integer> line) implements Term {}

    record Switch(Ir.Expr selector, List<Integer> keys, List<Integer> targets, int dflt, Optional<Integer> line) implements Term {}

    /** What the literal structurer made: a method, or the offset of the block that makes the graph irreducible. */
    record Result(Ir.Lifted lifted, Integer irreducibleAt) {}

    /** The method for a block form, or the offset (the {@code at} of the reason) of the irreducible graph's block. */
    static Result structure(BlockForm.Lifted m) {
        LiteralStructurer s;
        try {
            s = new LiteralStructurer(m);
        } catch (Irreducible e) {
            return new Result(null, e.at);
        }
        List<Object> body = s.build();
        List<List<Object>> outlines = outline(body);
        number(body, outlines);
        Set<String> assigned = new LinkedHashSet<>();
        assigned(body, assigned);
        for (List<Object> o : outlines) {
            assigned(o, assigned);
        }
        Map<String, Ir.Local> byName = new LinkedHashMap<>();
        m.locals().forEach(l -> byName.put(l.name(), l));
        List<Ir.Local> locals = new ArrayList<>();
        for (String name : assigned) {
            if (byName.containsKey(name)) {
                locals.add(byName.remove(name));
            }
        }
        if (!byName.isEmpty()) {
            throw new IllegalStateException("locals never assigned in " + m.id() + ": " + byName.keySet());
        }
        List<Ir.Outline> outs = new ArrayList<>();
        for (int i = 0; i < outlines.size(); i++) {
            outs.add(new Ir.Outline(i, toIr(outlines.get(i))));
        }
        return new Result(new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), locals, toIr(body), outs), null);
    }

    private static void assigned(List<Object> array, Set<String> out) {
        for (Object x : array) {
            if (x instanceof Ir.Assign a) {
                out.add(a.local());
            } else if (x instanceof Ir.AssignCall a) {
                out.add(a.local());
            } else {
                for (List<Object> c : childArrays(m(x))) {
                    assigned(c, out);
                }
            }
        }
    }

    @SuppressWarnings("unchecked")
    private static List<Ir.Code> toIr(List<Object> array) {
        List<Ir.Code> out = new ArrayList<>();
        for (Object x : array) {
            if (!(x instanceof Map)) {
                out.add((Ir.Code) x);
                continue;
            }
            Map<String, Object> s = (Map<String, Object>) x;
            switch (k(s)) {
                case "if" -> out.add(new Ir.If((Ir.Cond) s.get("cond"), toIr((List<Object>) s.get("then")), toIr((List<Object>) s.get("else")),
                        (Optional<Integer>) s.get("line")));
                case "switch" -> {
                    List<Ir.Case> cases = new ArrayList<>();
                    for (Object c : (List<Object>) s.get("cases")) {
                        Map<String, Object> cm = (Map<String, Object>) c;
                        cases.add(new Ir.Case((List<Integer>) cm.get("keys"), toIr((List<Object>) cm.get("body"))));
                    }
                    out.add(new Ir.Switch((Ir.Expr) s.get("selector"), cases, toIr((List<Object>) s.get("default")), (Optional<Integer>) s.get("line")));
                }
                case "loop" -> out.add(new Ir.Loop(((Long) s.get("id")).intValue(), toIr((List<Object>) s.get("body"))));
                case "block" -> out.add(new Ir.Block(((Long) s.get("id")).intValue(), toIr((List<Object>) s.get("body"))));
                case "break" -> out.add(new Ir.Break(((Long) s.get("target")).intValue()));
                case "continue" -> out.add(new Ir.Continue(((Long) s.get("target")).intValue()));
                case "outlined" -> out.add(new Ir.Outlined(((Long) s.get("outline")).intValue()));
                default -> throw new IllegalStateException("unknown statement " + s);
            }
        }
        return out;
    }

    // ---- the tree of statements: maps for what the structurer makes, the records of Ir for what a block holds

    private static final Map<String, Object> RETURN = Map.of("k", "return");
    private static final Map<String, Object> LEAF = Map.of("k", "leaf");

    /** A statement as a map: what the structurer made is one already; a statement of a block is a leaf ({@code return} ends). */
    @SuppressWarnings("unchecked")
    static Map<String, Object> m(Object x) {
        if (x instanceof Map) {
            return (Map<String, Object>) x;
        }
        return x instanceof Ir.Return || x instanceof Ir.ReturnVoid ? RETURN : LEAF;
    }

    static String k(Map<String, Object> s) {
        return (String) s.get("k");
    }

    static Map<String, Object> o(Object... kv) {
        Map<String, Object> out = new LinkedHashMap<>();
        for (int i = 0; i < kv.length; i += 2) {
            out.put((String) kv[i], kv[i + 1]);
        }
        return out;
    }

    private final List<BlockForm.Block> blocks;
    private final int n;
    private final Term[] original;
    private final Term[] terms;
    private final int[][] arms;   // structured successors with multiplicity
    private final int[][] succ;   // distinct, ascending
    private final List<Integer>[] pred;
    private int[] rpo;
    private int[] order;
    private int[] idom;
    private final Map<Integer, BitSet> members = new TreeMap<>();   // loop header -> natural loop
    private final Map<Integer, Integer> parentLoop = new HashMap<>();
    private final Map<Integer, Region> regions = new HashMap<>();
    private final Set<Integer> generated = new HashSet<>();

    private int[] threaded;           // resolve(b): where an edge to b really goes (13.1)
    private final BitSet live = new BitSet();

    private static Term term(BlockForm.Terminator t) {
        if (t instanceof BlockForm.Goto g) {
            return new Goto(g.target());
        } else if (t instanceof BlockForm.Branch b) {
            return new Branch(b.cond(), b.taken(), b.fall(), b.line());
        } else if (t instanceof BlockForm.Switch s) {
            List<Integer> keys = new ArrayList<>();
            List<Integer> targets = new ArrayList<>();
            for (BlockForm.Key key : s.keys()) {
                keys.add(key.key());
                targets.add(key.target());
            }
            return new Switch(s.selector(), keys, targets, s.dflt(), s.line());
        }
        return new Exit();
    }

    private boolean trivial(int b) {
        return blocks.get(b).statements().isEmpty() && original[b] instanceof Goto;
    }

    private int resolve(int t) {
        int x = t;
        Set<Integer> seen = new HashSet<>();
        while (trivial(x) && seen.add(x)) {
            x = ((Goto) original[x]).target();
        }
        return x;
    }

    @SuppressWarnings({"unchecked", "rawtypes"})
    LiteralStructurer(BlockForm.Lifted m) throws Irreducible {
        this.blocks = m.blocks();
        this.n = blocks.size();
        this.original = new Term[n];
        this.terms = new Term[n];
        for (int i = 0; i < n; i++) {
            original[i] = term(blocks.get(i).terminator());
        }
        threaded = new int[n];
        for (int i = 0; i < n; i++) {
            threaded[i] = resolve(i);
        }
        arms = new int[n][];
        succ = new int[n][];
        pred = new List[n];
        for (int i = 0; i < n; i++) {
            pred[i] = new ArrayList<>();
        }
        for (int i = 0; i < n; i++) {
            terms[i] = thread(original[i]);
        }
        // live blocks: reachable from block 0 after threading
        ArrayDeque<Integer> work = new ArrayDeque<>();
        work.push(0);
        while (!work.isEmpty()) {
            int x = work.pop();
            if (live.get(x)) {
                continue;
            }
            live.set(x);
            for (int y : armsOf(terms[x])) {
                work.push(y);
            }
        }
        for (int b = 0; b < n; b++) {
            if (!live.get(b)) {
                arms[b] = new int[0];
                succ[b] = new int[0];
                continue;
            }
            arms[b] = armsOf(terms[b]);
            succ[b] = Arrays.stream(arms[b]).distinct().sorted().toArray();
            for (int s : succ[b]) {
                pred[s].add(b);
            }
        }
        analyse();
    }

    private Term thread(Term t) {
        if (t instanceof Goto g) {
            return new Goto(threaded[g.target()]);
        }
        if (t instanceof Branch b) {
            return new Branch(b.cond(), threaded[b.taken()], threaded[b.fall()], b.line());
        }
        if (t instanceof Switch sw) {
            List<Integer> ts = new ArrayList<>();
            for (int x : sw.targets()) {
                ts.add(threaded[x]);
            }
            return new Switch(sw.selector(), sw.keys(), ts, threaded[sw.dflt()], sw.line());
        }
        return t;
    }

    // ---- arms of a terminator (13.1): a case group is one arm

    record Group(List<Integer> keys, int target) {}

    static List<Group> groups(Switch sw) {
        Map<Integer, List<Integer>> byTarget = new HashMap<>();
        for (int i = 0; i < sw.keys().size(); i++) {
            if (sw.targets().get(i) == sw.dflt()) {
                continue; // a key that leads to the default target is covered by the default arm
            }
            byTarget.computeIfAbsent(sw.targets().get(i), t -> new ArrayList<>()).add(sw.keys().get(i));
        }
        List<Group> gs = new ArrayList<>();
        for (var e : byTarget.entrySet()) {
            List<Integer> ks = new ArrayList<>(e.getValue());
            ks.sort(Comparator.naturalOrder());
            gs.add(new Group(ks, e.getKey()));
        }
        gs.sort(Comparator.comparing(g -> g.keys().get(0)));
        return gs;
    }

    private static int[] armsOf(Term t) {
        if (t instanceof Goto g) {
            return new int[] {g.target()};
        }
        if (t instanceof Branch br) {
            return new int[] {br.taken(), br.fall()};
        }
        if (t instanceof Switch sw) {
            List<Group> gs = groups(sw);
            int[] r = new int[gs.size() + 1];
            for (int i = 0; i < gs.size(); i++) {
                r[i] = gs.get(i).target();
            }
            r[gs.size()] = sw.dflt();
            return r;
        }
        return new int[0];
    }

    // ---- 13.2 step 1: depth-first order, dominators, back edges, reducibility, loops

    private void analyse() throws Irreducible {
        // depth-first search from block 0, successors in ascending order of their start offsets (= block ids)
        int[] post = new int[n];
        boolean[] seen = new boolean[n];
        int[] it = new int[n];
        int[] stack = new int[n + 1];
        int sp = 0;
        int count = 0;
        stack[sp++] = 0;
        seen[0] = true;
        while (sp > 0) {
            int u = stack[sp - 1];
            if (it[u] < succ[u].length) {
                int v = succ[u][it[u]++];
                if (!seen[v]) {
                    seen[v] = true;
                    stack[sp++] = v;
                }
            } else {
                post[count++] = u;
                sp--;
            }
        }
        if (count != live.cardinality()) {
            throw new IllegalStateException("unreachable blocks");
        }
        order = new int[count];
        rpo = new int[n];
        java.util.Arrays.fill(rpo, Integer.MAX_VALUE);
        for (int i = 0; i < count; i++) {
            order[i] = post[count - 1 - i];
            rpo[order[i]] = i;
        }
        // dominators (Cooper, Harvey, Kennedy)
        idom = new int[n];
        Arrays.fill(idom, -1);
        idom[0] = 0;
        boolean changed = true;
        while (changed) {
            changed = false;
            for (int i = 1; i < order.length; i++) {
                int b = order[i];
                int ni = -1;
                for (int p : pred[b]) {
                    if (idom[p] == -1) {
                        continue;
                    }
                    ni = ni == -1 ? p : intersect(idom, ni, p);
                }
                if (idom[b] != ni) {
                    idom[b] = ni;
                    changed = true;
                }
            }
        }
        // retreating edges that are not back edges: irreducible
        int bad = Integer.MAX_VALUE;
        Map<Integer, List<Integer>> backSources = new TreeMap<>();
        for (int u = live.nextSetBit(0); u >= 0; u = live.nextSetBit(u + 1)) {
            for (int v : succ[u]) {
                if (rpo[v] <= rpo[u]) {
                    if (dominates(v, u)) {
                        backSources.computeIfAbsent(v, k -> new ArrayList<>()).add(u);
                    } else {
                        bad = Math.min(bad, blocks.get(v).at());
                    }
                }
            }
        }
        if (bad != Integer.MAX_VALUE) {
            throw new Irreducible(bad);
        }
        for (var e : backSources.entrySet()) {
            int h = e.getKey();
            BitSet m = new BitSet(n);
            m.set(h);
            ArrayDeque<Integer> work = new ArrayDeque<>();
            for (int u : e.getValue()) {
                if (!m.get(u)) {
                    m.set(u);
                    work.push(u);
                }
            }
            while (!work.isEmpty()) {
                int x = work.pop();
                for (int p : pred[x]) {
                    if (!m.get(p)) {
                        m.set(p);
                        work.push(p);
                    }
                }
            }
            members.put(h, m);
        }
        for (int h : members.keySet()) {
            int best = -1;
            for (int g : members.keySet()) {
                if (g != h && members.get(g).get(h)) {
                    if (members.get(g).get(h) && (best == -1 || members.get(g).cardinality() < members.get(best).cardinality())) {
                        best = g;
                    }
                }
            }
            parentLoop.put(h, best);
        }
    }

    private int intersect(int[] idom, int a, int b) {
        while (a != b) {
            while (rpo[a] > rpo[b]) {
                a = idom[a];
            }
            while (rpo[b] > rpo[a]) {
                b = idom[b];
            }
        }
        return a;
    }

    private boolean dominates(int a, int b) {
        int x = b;
        while (true) {
            if (x == a) {
                return true;
            }
            if (x == 0) {
                return false;
            }
            x = idom[x];
        }
    }

    // ---- regions

    final class Region {
        final int head; // -1 for the method
        final BitSet nodes;
        final Map<Integer, Integer> unit = new HashMap<>(); // block -> entry block of its unit
        final Set<Integer> supers = new TreeSet<>();
        final Map<Integer, Integer> indeg = new HashMap<>();
        final Map<Integer, Set<Integer>> preds = new HashMap<>();
        final Map<Integer, Integer> idomR = new HashMap<>();
        final Map<Integer, List<Integer>> children = new HashMap<>();

        Region(int head) {
            this.head = head;
            if (head == -1) {
                nodes = (BitSet) live.clone();
            } else {
                nodes = members.get(head);
            }
            for (int h : members.keySet()) {
                if (h != head && parentLoop.get(h) == head) {
                    supers.add(h);
                }
            }
            for (int x = nodes.nextSetBit(0); x >= 0; x = nodes.nextSetBit(x + 1)) {
                int u = x;
                for (int g : supers) {
                    if (members.get(g).get(x)) {
                        u = g;
                    }
                }
                unit.put(x, u);
            }
            // edges between units
            Map<Integer, Set<Integer>> superTargets = new HashMap<>();
            for (int x = nodes.nextSetBit(0); x >= 0; x = nodes.nextSetBit(x + 1)) {
                int ux = unit.get(x);
                if (supers.contains(ux)) {
                    for (int y : arms[x]) {
                        if (y == head && head != -1) {
                            continue;
                        }
                        if (!nodes.get(y)) {
                            continue;
                        }
                        int uy = unit.get(y);
                        if (uy != ux) {
                            superTargets.computeIfAbsent(ux, k -> new TreeSet<>()).add(uy);
                        }
                    }
                } else {
                    for (int y : arms[x]) {
                        if (y == head && head != -1) {
                            continue;
                        }
                        if (!nodes.get(y)) {
                            continue;
                        }
                        int uy = unit.get(y);
                        indeg.merge(uy, 1, Integer::sum);
                        preds.computeIfAbsent(uy, k -> new TreeSet<>()).add(ux);
                    }
                }
            }
            for (var e : superTargets.entrySet()) {
                for (int uy : e.getValue()) {
                    indeg.merge(uy, 1, Integer::sum);
                    preds.computeIfAbsent(uy, k -> new TreeSet<>()).add(e.getKey());
                }
            }
            // dominators on the region graph (a DAG): units in ascending rpo of their entry blocks
            List<Integer> units = new ArrayList<>(new TreeSet<>(unit.values()));
            units.sort(Comparator.comparingInt(u -> rpo[u]));
            int entry = head == -1 ? unit.get(0) : head;
            if (units.get(0) != entry) {
                throw new IllegalStateException("entry is not first in rpo: " + units + " entry " + entry);
            }
            idomR.put(entry, entry);
            for (int u : units) {
                if (u == entry) {
                    continue;
                }
                int ni = -1;
                for (int p : preds.getOrDefault(u, Set.of())) {
                    if (!idomR.containsKey(p)) {
                        throw new IllegalStateException("predecessor " + p + " of " + u + " not before it in rpo");
                    }
                    ni = ni == -1 ? p : intersectR(ni, p);
                }
                idomR.put(u, ni);
            }
            for (int u : units) {
                if (u != entry) {
                    children.computeIfAbsent(idomR.get(u), k -> new ArrayList<>()).add(u);
                }
            }
        }

        private int intersectR(int a, int b) {
            while (a != b) {
                while (rpo[a] > rpo[b]) {
                    a = idomR.get(a);
                }
                while (rpo[b] > rpo[a]) {
                    b = idomR.get(b);
                }
            }
            return a;
        }

        boolean labeled(int u) {
            return indeg.getOrDefault(u, 0) >= 2 || supers.contains(idomR.get(u));
        }

        List<Integer> labeledChildren(int u) {
            List<Integer> cs = new ArrayList<>();
            for (int c : children.getOrDefault(u, List.of())) {
                if (labeled(c)) {
                    cs.add(c);
                }
            }
            cs.sort(Comparator.comparingInt((Integer c) -> rpo[c]).reversed());
            return cs;
        }
    }

    private Region region(int head) {
        return regions.computeIfAbsent(head, Region::new);
    }

    // ---- 13.2 step 2: construction

    private enum Kind { BLOCK_END, LOOP_EXIT, LOOP_CONT }

    private record Ctx(Kind kind, int node, Sym label, Ctx next) {}

    private static Ctx push(Ctx c, Kind k, int node, Sym label) {
        return new Ctx(k, node, label, c);
    }

    private static Ctx lookup(Ctx c, int node) {
        for (Ctx x = c; x != null; x = x.next()) {
            if (x.node() == node) {
                return x;
            }
        }
        return null;
    }

    /** The structured body (symbolic labels, before outlining). */
    List<Object> build() {
        Region r0 = region(-1);
        return genUnit(r0.unit.get(0), r0, null, -1);
    }

    private List<Object> genUnit(int u, Region r, Ctx ctx, int k) {
        return within(u, r.labeledChildren(u), 0, r, ctx, k);
    }

    private List<Object> within(int u, List<Integer> cs, int idx, Region r, Ctx ctx, int k) {
        boolean sup = r.supers.contains(u);
        int rem = cs.size() - idx;
        if (rem >= 2 || (rem == 1 && !sup)) {
            int c = cs.get(idx);
            Sym s = new Sym();
            List<Object> body = within(u, cs, idx + 1, r, push(ctx, Kind.BLOCK_END, c, s), c);
            List<Object> res = new ArrayList<>();
            if (breaksTo(body, s)) {
                res.add(o("k", "block", "id", s, "body", body));
            } else {
                res.addAll(body);
            }
            res.addAll(genUnit(c, r, ctx, k));
            return res;
        }
        if (rem == 1) {
            int c = cs.get(idx);
            Sym l = new Sym();
            List<Object> res = new ArrayList<>();
            res.add(loopOf(u, r, push(ctx, Kind.LOOP_EXIT, c, l), l));
            res.addAll(genUnit(c, r, ctx, k));
            return res;
        }
        if (!sup) {
            return codeOf(u, r, ctx, k);
        }
        Sym l = new Sym();
        List<Object> res = new ArrayList<>();
        res.add(loopOf(u, r, ctx, l));
        return res;
    }

    private Object loopOf(int g, Region outer, Ctx ctx, Sym l) {
        Region rg = region(g);
        List<Object> body = genUnit(g, rg, push(ctx, Kind.LOOP_CONT, g, l), g);
        return o("k", "loop", "id", l, "body", body);
    }

    private List<Object> codeOf(int bid, Region r, Ctx ctx, int k) {
        if (!generated.add(bid)) {
            throw new IllegalStateException("block " + bid + " generated twice");
        }
        Term term = terms[bid];
        List<Object> out = new ArrayList<>(blocks.get(bid).statements());
        if (term instanceof Exit) {
            return out;
        }
        if (term instanceof Goto g) {
            out.addAll(doBranch(g.target(), r, ctx, k));
        } else if (term instanceof Branch br) {
            List<Object> a = doBranch(br.taken(), r, ctx, k);
            List<Object> e = doBranch(br.fall(), r, ctx, k);
            out.addAll(mkIf(br.cond(), a, e, br.line()));
        } else if (term instanceof Switch sw) {
            List<Object> cases = new ArrayList<>();
            for (Group g : groups(sw)) {
                List<Object> keys = new ArrayList<>();
                for (int key : g.keys()) {
                    keys.add(Integer.toString(key));
                }
                cases.add(o("keys", new ArrayList<>(g.keys()), "body", doBranch(g.target(), r, ctx, k)));
            }
            List<Object> dflt = doBranch(sw.dflt(), r, ctx, k);
            out.add(o("k", "switch", "selector", sw.selector(), "cases", cases, "default", dflt, "line", sw.line()));
        }
        return out;
    }

    private List<Object> doBranch(int y, Region r, Ctx ctx, int k) {
        if (y == k) {
            return new ArrayList<>();
        }
        Ctx e = lookup(ctx, y);
        if (e != null) {
            List<Object> l = new ArrayList<>();
            l.add(e.kind() == Kind.LOOP_CONT ? o("k", "continue", "target", e.label()) : o("k", "break", "target", e.label()));
            return l;
        }
        Integer u = r.unit.get(y);
        if (u == null || u != y) {
            throw new IllegalStateException("branch to " + y + " outside any label: unit " + u);
        }
        if (r.labeled(u)) {
            throw new IllegalStateException("branch to labeled " + y + " with no label in scope");
        }
        return genUnit(u, r, ctx, k);
    }

    // ---- 13.3 the if rule

    @SuppressWarnings("unchecked")
    private List<Object> mkIf(Ir.Cond cond, List<Object> a, List<Object> e, Optional<Integer> line) {
        List<Object> res = new ArrayList<>();
        if (a.isEmpty() && e.isEmpty()) {
            res.add(o("k", "if", "cond", cond, "then", a, "else", e, "line", line));
            return res;
        }
        if (a.isEmpty()) {
            res.add(o("k", "if", "cond", negate(cond), "then", e, "else", new ArrayList<>(), "line", line));
            return res;
        }
        if (e.isEmpty()) {
            res.add(o("k", "if", "cond", cond, "then", a, "else", e, "line", line));
            return res;
        }
        boolean ca = completes(a);
        boolean ce = completes(e);
        if (!ca && !ce) {
            // neither arm goes on: the arm with fewer statements stays in the if, the other follows it
            if (size(e) < size(a)) {
                res.add(o("k", "if", "cond", negate(cond), "then", e, "else", new ArrayList<>(), "line", line));
                res.addAll(a);
            } else {
                res.add(o("k", "if", "cond", cond, "then", a, "else", new ArrayList<>(), "line", line));
                res.addAll(e);
            }
            return res;
        }
        if (!ca) {
            res.add(o("k", "if", "cond", cond, "then", a, "else", new ArrayList<>(), "line", line));
            res.addAll(e);
            return res;
        }
        if (!ce) {
            res.add(o("k", "if", "cond", negate(cond), "then", e, "else", new ArrayList<>(), "line", line));
            res.addAll(a);
            return res;
        }
        res.add(o("k", "if", "cond", cond, "then", a, "else", e, "line", line));
        return res;
    }

    /** The number of statements in the array, the statements it holds included. */
    static int size(List<Object> arr) {
        int n = 0;
        for (Object x : arr) {
            n++;
            for (List<Object> c : childArrays(m(x))) {
                n += size(c);
            }
        }
        return n;
    }

    /** 13.5: the negation of a comparison has the opposite operator, and that of a test of nullness the other test. */
    private static Ir.Cond negate(Ir.Cond c) {
        if (c instanceof Ir.NullCmp n) {
            return new Ir.NullCmp(n.op() == Ir.NullOp.isnull ? Ir.NullOp.notnull : Ir.NullOp.isnull, n.arg());
        }
        Ir.Cmp m = (Ir.Cmp) c;
        return new Ir.Cmp(m.op().negate(), m.left(), m.right());
    }

    // ---- completes (3.3), on trees with symbolic or numeric labels, before outlining

    static boolean completes(List<Object> arr) {
        if (arr.isEmpty()) {
            return true;
        }
        return completes(m(arr.get(arr.size() - 1)));
    }

    @SuppressWarnings("unchecked")
    static boolean completes(Map<String, Object> s) {
        switch (k(s)) {
            case "break", "continue", "return" -> {
                return false;
            }
            case "if" -> {
                return completes((List<Object>) s.get("then")) || completes((List<Object>) s.get("else"));
            }
            case "switch" -> {
                for (Object c : (List<Object>) s.get("cases")) {
                    if (completes((List<Object>) m(c).get("body"))) {
                        return true;
                    }
                }
                return completes((List<Object>) s.get("default"));
            }
            case "loop" -> {
                return breaksTo((List<Object>) s.get("body"), s.get("id"));
            }
            case "block" -> {
                return completes((List<Object>) s.get("body")) || breaksTo((List<Object>) s.get("body"), s.get("id"));
            }
            default -> {
                return true;
            }
        }
    }

    /** Does a {@code break} to {@code label} occur anywhere in the statements? */
    @SuppressWarnings("unchecked")
    static boolean breaksTo(List<Object> arr, Object label) {
        for (Object x : arr) {
            Map<String, Object> s = m(x);
            switch (k(s)) {
                case "break" -> {
                    if (s.get("target") == label || (label instanceof Long a && a.equals(s.get("target")))) {
                        return true;
                    }
                }
                case "if" -> {
                    if (breaksTo((List<Object>) s.get("then"), label) || breaksTo((List<Object>) s.get("else"), label)) {
                        return true;
                    }
                }
                case "switch" -> {
                    for (Object c : (List<Object>) s.get("cases")) {
                        if (breaksTo((List<Object>) m(c).get("body"), label)) {
                            return true;
                        }
                    }
                    if (breaksTo((List<Object>) s.get("default"), label)) {
                        return true;
                    }
                }
                case "loop", "block" -> {
                    if (breaksTo((List<Object>) s.get("body"), label)) {
                        return true;
                    }
                }
                default -> { }
            }
        }
        return false;
    }

    // ---- 13.4 outlining, then the numbering of labels (13.5)

    record Outline(Object body) {}

    /** Splits the tree so that no root nests deeper than LEVELS (13.4); returns the outlines in id order. */
    @SuppressWarnings("unchecked")
    static List<List<Object>> outline(List<Object> body) {
        List<List<Object>> roots = new ArrayList<>();
        roots.add(body);
        List<List<Object>> outlines = new ArrayList<>();
        for (int r = 0; r < roots.size(); r++) {
            cut(roots.get(r), 1, outlines, roots);
        }
        return outlines;
    }

    @SuppressWarnings("unchecked")
    private static void cut(List<Object> arr, int level, List<List<Object>> outlines, List<List<Object>> roots) {
        for (Object x : arr) {
            Map<String, Object> s = m(x);
            for (List<Object> child : childArrays(s)) {
                if (level == LEVELS - 1 && !child.isEmpty() && height(child) >= 2) {
                    List<Object> moved = new ArrayList<>(child);
                    child.clear();
                    child.add(o("k", "outlined", "outline", (long) outlines.size()));
                    outlines.add(moved);
                    roots.add(moved);
                } else {
                    cut(child, level + 1, outlines, roots);
                }
            }
        }
    }

    @SuppressWarnings("unchecked")
    static List<List<Object>> childArrays(Map<String, Object> s) {
        List<List<Object>> r = new ArrayList<>();
        switch (k(s)) {
            case "if" -> {
                r.add((List<Object>) s.get("then"));
                r.add((List<Object>) s.get("else"));
            }
            case "loop", "block" -> r.add((List<Object>) s.get("body"));
            case "switch" -> {
                for (Object c : (List<Object>) s.get("cases")) {
                    r.add((List<Object>) m(c).get("body"));
                }
                r.add((List<Object>) s.get("default"));
            }
            default -> { }
        }
        return r;
    }

    /** The number of levels of statements in the array: 1 for statements that hold no statement. */
    static int height(List<Object> arr) {
        int h = 0;
        for (Object x : arr) {
            int hs = 1;
            for (List<Object> c : childArrays(m(x))) {
                if (!c.isEmpty()) {
                    hs = Math.max(hs, 1 + height(c));
                }
            }
            h = Math.max(h, hs);
        }
        return h;
    }

    /** Numbers the labels 0, 1, ... in pre-order of the text: the body, then each outline in id order. */
    @SuppressWarnings("unchecked")
    static void number(List<Object> body, List<List<Object>> outlines) {
        long[] next = {0};
        Map<Sym, Long> map = new IdentityHashMap<>();
        List<List<Object>> roots = new ArrayList<>();
        roots.add(body);
        roots.addAll(outlines);
        for (List<Object> r : roots) {
            assign(r, map, next);
        }
        for (List<Object> r : roots) {
            replace(r, map);
        }
    }

    @SuppressWarnings("unchecked")
    private static void assign(List<Object> arr, Map<Sym, Long> map, long[] next) {
        for (Object x : arr) {
            Map<String, Object> s = m(x);
            String k = k(s);
            if (k.equals("loop") || k.equals("block")) {
                map.put((Sym) s.get("id"), next[0]++);
            }
            for (List<Object> c : childArrays(s)) {
                assign(c, map, next);
            }
        }
    }

    @SuppressWarnings("unchecked")
    private static void replace(List<Object> arr, Map<Sym, Long> map) {
        for (Object x : arr) {
            Map<String, Object> s = m(x);
            String k = k(s);
            if (k.equals("loop") || k.equals("block")) {
                s.put("id", map.get((Sym) s.get("id")));
            } else if (k.equals("break") || k.equals("continue")) {
                Long v = map.get((Sym) s.get("target"));
                if (v == null) {
                    throw new IllegalStateException("label not numbered");
                }
                s.put("target", v);
            }
            for (List<Object> c : childArrays(s)) {
                replace(c, map);
            }
        }
    }
}
