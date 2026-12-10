package achates.lift;

import achates.ir.Ir;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.BitSet;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** KS3.3 on L14 blocks. Incoming edges, including two arms to one block, are met independently. */
final class TreeNarrowings {
    private TreeNarrowings() {}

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
            Meter.current().work((long) groups.length * (1 + (facts.length == 0 ? 0 : facts[0].length() / 64 + 1)));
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
            Meter.current().work(groups.length);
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
            Meter.current().work(groups.length + (facts.length == 0 ? 0 : facts[0].length() / 64 + 1));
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

    static List<Ir.Reason> reasons(Translator.Translation translation, Code code, World world) throws LiftFailure {
        if (translation.narrowings().isEmpty()) return List.of();
        BlockForm.Lifted method = (BlockForm.Lifted) translation.method();
        Map<String, Integer> locals = new HashMap<>();
        Map<String, Ir.Type> types = new HashMap<>();
        method.params().forEach(p -> { types.put(p.name(), p.type()); if (p.type().isReference()) locals.put(p.name(), locals.size()); });
        method.locals().forEach(l -> { types.put(l.name(), l.type()); if (l.type().isReference()) locals.put(l.name(), locals.size()); });
        List<String> classes = new ArrayList<>();
        Map<String, Integer> classNumbers = new HashMap<>();
        for (World.Known known : world.analysedClasses()) {
            String name = known.node().name;
            if (world.trees().sameTree(name, name)) {
                classNumbers.put(World.binary(name), classes.size()); classes.add(name);
            }
        }
        State top = State.initial(locals.size(), classes.size(), true);
        State entry = State.initial(locals.size(), classes.size(), false);
        List<List<Edge>> incoming = new ArrayList<>(), outgoing = new ArrayList<>();
        for (int i = 0; i < method.blocks().size(); i++) { incoming.add(new ArrayList<>()); outgoing.add(new ArrayList<>()); }
        for (BlockForm.Block block : method.blocks()) {
            List<Integer> arms = block.terminator().arms();
            for (int i = 0; i < arms.size(); i++) {
                Proof proof = block.terminator() instanceof BlockForm.Branch branch
                        ? proof(branch.cond(), i == 0, locals, classNumbers) : null;
                Edge edge = new Edge(arms.get(i), proof, top);
                outgoing.get(block.number()).add(edge); incoming.get(edge.target).add(edge);
            }
        }
        State[] before = new State[method.blocks().size()];
        var pending = new ArrayDeque<Integer>();
        BitSet queued = new BitSet(before.length);
        for (int i = 0; i < before.length; i++) { pending.add(i); queued.set(i); }
        while (!pending.isEmpty()) {
            int i = pending.remove(); queued.clear(i);
            State state = i == 0 ? entry : top;
            for (Edge edge : incoming.get(i)) state = state.meet(edge.state);
            before[i] = state;
            for (Ir.Code statement : method.blocks().get(i).statements()) state = transfer(state, statement, locals);
            for (Edge edge : outgoing.get(i)) {
                State result = edge.proof == null ? state : state.prove(edge.proof.local, edge.proof.cls);
                if (!result.same(edge.state)) {
                    edge.state = result;
                    if (!queued.get(edge.target)) { pending.add(edge.target); queued.set(edge.target); }
                }
            }
        }
        List<Ir.Reason> reasons = new ArrayList<>();
        for (BlockForm.Block block : method.blocks()) {
            State state = before[block.number()];
            for (Ir.Code statement : block.statements()) {
                if (statement instanceof Ir.Assign assignment && assignment.narrow()) {
                    Ir.LocalPlace source = (Ir.LocalPlace) ((Ir.Load) assignment.value()).place();
                    String target = World.internal(((Ir.ClassType) types.get(assignment.local())).name());
                    BitSet facts = state.facts[locals.get(source.name())];
                    boolean proved = false;
                    for (int k = facts.nextSetBit(0); k >= 0; k = facts.nextSetBit(k + 1))
                        proved |= world.trees().below(world, classes.get(k), target);
                    if (!proved) reasons.add(Refusal.unsupported(code, code.indexAtOffset(translation.narrowings().get(assignment))));
                }
                state = transfer(state, statement, locals);
            }
        }
        return Refusal.ordered(reasons);
    }

    private static State transfer(State state, Ir.Code statement, Map<String, Integer> locals) {
        Meter.current().work(1);
        if (statement instanceof Ir.Assign assignment && locals.containsKey(assignment.local())) {
            Integer source = assignment.value() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p ? locals.get(p.name()) : null;
            return state.assign(locals.get(assignment.local()), source);
        }
        if (statement instanceof Ir.AssignCall call && locals.containsKey(call.local())) return state.assign(locals.get(call.local()), null);
        return state;
    }

    private static Proof proof(Ir.Cond condition, boolean taken, Map<String, Integer> locals, Map<String, Integer> classes) {
        if (!(condition instanceof Ir.Cmp cmp)) return null;
        Ir.Test test;
        Ir.Const constant;
        boolean left;
        if (cmp.left() instanceof Ir.Test t && cmp.right() instanceof Ir.Const k && k.type() == Ir.Type.I) { test = t; constant = k; left = true; }
        else if (cmp.right() instanceof Ir.Test t && cmp.left() instanceof Ir.Const k && k.type() == Ir.Type.I) { test = t; constant = k; left = false; }
        else return null;
        if (!(test.arg() instanceof Ir.Load load && load.place() instanceof Ir.LocalPlace local)) return null;
        int k = Integer.parseInt(constant.value());
        if (compare(cmp.op(), left ? 1 : k, left ? k : 1) != taken || compare(cmp.op(), left ? 0 : k, left ? k : 0) == taken) return null;
        return new Proof(locals.get(local.name()), classes.get(test.className()));
    }

    private static boolean compare(Ir.CmpOp op, int a, int b) {
        return switch (op) {
            case icmpeq -> a == b;
            case icmpne -> a != b;
            case icmplt -> a < b;
            case icmpge -> a >= b;
            case icmpgt -> a > b;
            case icmple -> a <= b;
        };
    }
}
