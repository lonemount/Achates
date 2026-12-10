package achates.ir;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.BitSet;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** The structured must-analysis of ir-spec 6.1. All shapes, labels and uses have already passed the earlier checks. */
final class NarrowingValidation {
    private NarrowingValidation() {}

    static List<IrError> errors(Ir.Document doc) {
        List<IrError> errors = new ArrayList<>();
        ClassTrees trees = new ClassTrees(doc.classes());
        for (int i = 0; i < doc.methods().size(); i++) {
            if (doc.methods().get(i) instanceof Ir.Lifted m) {
                new Analysis(m, "/methods/" + i, trees, doc.classes()).check(errors);
            }
        }
        return errors;
    }

    /** Canonical partition representatives and immutable per-local sets of proved tree classes. */
    private record State(int[] groups, BitSet[] facts) {
        static State initial(int n, int classes, boolean top) {
            int[] groups = new int[n];
            BitSet[] facts = new BitSet[n];
            BitSet all = new BitSet(classes);
            if (top) all.set(0, classes);
            for (int i = 0; i < n; i++) {
                groups[i] = top ? 0 : i;
                facts[i] = all;
            }
            return new State(groups, facts);
        }

        State meet(State other) {
            int[] result = new int[groups.length];
            BitSet[] sets = new BitSet[groups.length];
            Map<Long, Integer> pairs = new HashMap<>();
            for (int i = 0; i < groups.length; i++) {
                long pair = ((long) groups[i] << 32) | (other.groups[i] & 0xffffffffL);
                Integer representative = pairs.putIfAbsent(pair, i);
                result[i] = representative == null ? i : representative;
                sets[i] = (BitSet) facts[i].clone();
                sets[i].and(other.facts[i]);
            }
            return new State(result, sets);
        }

        State assign(int target, Integer source) {
            if (source != null && source == target) return this;
            int[] result = groups.clone();
            BitSet[] sets = facts.clone();
            int old = groups[target];
            int replacement = -1;
            for (int i = 0; i < groups.length; i++) {
                if (i != target && groups[i] == old) { replacement = i; break; }
            }
            for (int i = 0; i < groups.length; i++) {
                if (i != target && groups[i] == old) result[i] = replacement;
            }
            result[target] = target;
            sets[target] = new BitSet();
            if (source != null) {
                int group = result[source];
                int representative = Math.min(group, target);
                for (int i = 0; i < groups.length; i++) {
                    if (i == target || result[i] == group) {
                        result[i] = representative;
                        sets[i] = facts[source];
                    }
                }
            }
            return new State(result, sets);
        }

        State prove(int local, int cls) {
            BitSet[] sets = facts.clone();
            BitSet proved = (BitSet) facts[local].clone();
            proved.set(cls);
            for (int i = 0; i < groups.length; i++) if (groups[i] == groups[local]) sets[i] = proved;
            return new State(groups, sets);
        }

        boolean same(State other) {
            return Arrays.equals(groups, other.groups) && Arrays.equals(facts, other.facts);
        }
    }

    private record Proof(int local, int cls) {}
    private static final class Edge {
        final int target;
        final Proof proof;
        State state;
        Edge(int target, Proof proof, State top) { this.target = target; this.proof = proof; state = top; }
    }
    private static final class Vertex {
        final Ir.Code code;
        final String pointer;
        final List<Edge> incoming = new ArrayList<>();
        final List<Edge> outgoing = new ArrayList<>();
        State before;
        Vertex(Ir.Code code, String pointer, State top) { this.code = code; this.pointer = pointer; before = top; }
    }
    private record Labels(int id, int after, int header, Labels outer) {
        Labels find(int target) {
            for (Labels l = this; l != null; l = l.outer) if (l.id == target) return l;
            throw new IllegalStateException("validated jump has no enclosing label " + target);
        }
    }
    private record Build(List<Ir.Code> code, int first, int after, Labels labels) {}

    private static final class Analysis {
        final Ir.Lifted method;
        final String pointer;
        final ClassTrees trees;
        final Map<String, Ir.Type> types = new HashMap<>();
        final Map<String, Integer> locals = new HashMap<>();
        final Map<String, Integer> classNumbers = new HashMap<>();
        final List<String> classes = new ArrayList<>();
        final Map<Integer, Ir.Outline> outlines = new HashMap<>();
        final Map<Integer, String> outlinePointers = new HashMap<>();
        final List<Vertex> graph = new ArrayList<>();
        final ArrayDeque<Build> builds = new ArrayDeque<>();
        final State top;
        final State entry;

        Analysis(Ir.Lifted method, String pointer, ClassTrees trees, List<Ir.ClassRecord> records) {
            this.method = method; this.pointer = pointer; this.trees = trees;
            method.params().forEach(p -> types.put(p.name(), p.type()));
            method.locals().forEach(l -> types.put(l.name(), l.type()));
            // Method order, rather than map iteration order, fixes the partition's local numbers.
            method.params().forEach(p -> addLocal(p.name(), p.type()));
            method.locals().forEach(l -> addLocal(l.name(), l.type()));
            for (Ir.ClassRecord c : records) if (trees.root(c.name()).isPresent()) {
                classNumbers.put(c.name(), classes.size()); classes.add(c.name());
            }
            for (int i = 0; i < method.outlines().size(); i++) {
                Ir.Outline o = method.outlines().get(i);
                outlines.put(o.id(), o); outlinePointers.put(o.id(), pointer + "/outlines/" + i + "/body");
            }
            top = State.initial(locals.size(), classes.size(), true);
            entry = State.initial(locals.size(), classes.size(), false);
        }

        void addLocal(String name, Ir.Type type) { if (type.isReference()) locals.put(name, locals.size()); }

        /** Each array/arm has its own edges, even when both arms have the same continuation. No Java recursion through outlines. */
        int schedule(List<Ir.Code> code, int after, Labels labels, String path) {
            if (code.isEmpty()) return after;
            int first = graph.size();
            for (int i = 0; i < code.size(); i++) graph.add(new Vertex(code.get(i), path + "/" + i, top));
            builds.add(new Build(code, first, after, labels));
            return first;
        }

        void edge(Vertex from, int target, Proof proof) {
            if (target < 0) return;
            Edge e = new Edge(target, proof, top);
            from.outgoing.add(e); graph.get(target).incoming.add(e);
        }

        void build() {
            while (!builds.isEmpty()) {
                Build b = builds.remove();
                for (int i = 0; i < b.code.size(); i++) {
                    int index = b.first + i;
                    Vertex v = graph.get(index);
                    int next = i + 1 < b.code.size() ? index + 1 : b.after;
                    switch (v.code) {
                        case Ir.If s -> {
                            edge(v, schedule(s.then(), next, b.labels, v.pointer + "/then"), proof(s.cond(), true));
                            edge(v, schedule(s.els(), next, b.labels, v.pointer + "/else"), proof(s.cond(), false));
                        }
                        case Ir.Switch s -> {
                            for (int k = 0; k < s.cases().size(); k++) edge(v, schedule(s.cases().get(k).body(), next, b.labels, v.pointer + "/cases/" + k + "/body"), null);
                            edge(v, schedule(s.dflt(), next, b.labels, v.pointer + "/default"), null);
                        }
                        case Ir.Block s -> edge(v, schedule(s.body(), next, new Labels(s.id(), next, -1, b.labels), v.pointer + "/body"), null);
                        case Ir.Loop s -> edge(v, schedule(s.body(), index, new Labels(s.id(), next, index, b.labels), v.pointer + "/body"), null);
                        case Ir.Break s -> edge(v, b.labels.find(s.target()).after, null);
                        case Ir.Continue s -> edge(v, b.labels.find(s.target()).header, null);
                        case Ir.Outlined s -> edge(v, schedule(outlines.get(s.outline()).body(), next, b.labels, outlinePointers.get(s.outline())), null);
                        case Ir.Return s -> { }
                        case Ir.ReturnVoid s -> { }
                        case Ir.Throw s -> { }
                        default -> edge(v, next, null);
                    }
                }
            }
        }

        Proof proof(Ir.Cond cond, boolean taken) {
            if (!(cond instanceof Ir.Cmp c)) return null;
            Ir.Test test;
            Ir.Const constant;
            boolean left;
            if (c.left() instanceof Ir.Test t && c.right() instanceof Ir.Const k && k.type() == Ir.Type.I) { test = t; constant = k; left = true; }
            else if (c.right() instanceof Ir.Test t && c.left() instanceof Ir.Const k && k.type() == Ir.Type.I) { test = t; constant = k; left = false; }
            else return null;
            if (!(test.arg() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p)) return null;
            int k = Integer.parseInt(constant.value());
            if (compare(c.op(), left ? 1 : k, left ? k : 1) != taken
                    || compare(c.op(), left ? 0 : k, left ? k : 0) == taken) return null;
            return new Proof(locals.get(p.name()), classNumbers.get(test.className()));
        }

        boolean compare(Ir.CmpOp op, int a, int b) {
            return switch (op) {
                case icmpeq -> a == b;
                case icmpne -> a != b;
                case icmplt -> a < b;
                case icmpge -> a >= b;
                case icmpgt -> a > b;
                case icmple -> a <= b;
            };
        }

        State transfer(Vertex v, State state) {
            if (v.code instanceof Ir.Assign a && locals.containsKey(a.local())) {
                Integer source = a.value() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p ? locals.get(p.name()) : null;
                return state.assign(locals.get(a.local()), source);
            }
            if (v.code instanceof Ir.AssignCall a && locals.containsKey(a.local())) return state.assign(locals.get(a.local()), null);
            return state;
        }

        void check(List<IrError> errors) {
            int start = schedule(method.code(), -1, null, pointer + "/body");
            build();
            var pending = new ArrayDeque<Integer>();
            BitSet queued = new BitSet(graph.size());
            for (int i = 0; i < graph.size(); i++) { pending.add(i); queued.set(i); }
            // Edges start at top. Every update descends the finite partition/fact lattice; no iteration cap drops a proof.
            while (!pending.isEmpty()) {
                int i = pending.remove(); queued.clear(i);
                Vertex v = graph.get(i);
                State before = i == start ? entry : top;
                for (Edge e : v.incoming) before = before.meet(e.state);
                v.before = before;
                State after = transfer(v, before);
                for (Edge e : v.outgoing) {
                    State out = e.proof == null ? after : after.prove(e.proof.local, e.proof.cls);
                    if (!out.same(e.state)) {
                        e.state = out;
                        if (!queued.get(e.target)) { pending.add(e.target); queued.set(e.target); }
                    }
                }
            }
            for (Vertex v : graph) if (v.code instanceof Ir.Assign a && a.narrow()) {
                Ir.LocalPlace source = (Ir.LocalPlace) ((Ir.Load) a.value()).place();
                String target = ((Ir.ClassType) types.get(a.local())).name();
                BitSet facts = v.before.facts[locals.get(source.name())];
                boolean proved = false;
                for (int k = facts.nextSetBit(0); k >= 0; k = facts.nextSetBit(k + 1)) proved |= trees.below(classes.get(k), target);
                if (!proved) errors.add(new IrError("V-NARROW-1", method.id(), v.pointer + "/narrow", "the must-analysis does not prove " + target + " for " + source.name()));
            }
        }
    }
}
