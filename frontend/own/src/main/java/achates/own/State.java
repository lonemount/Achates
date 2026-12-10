package achates.own;

import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.TreeSet;
import java.util.function.Predicate;
import java.util.function.UnaryOperator;

/** Immutable KN4 state: one binding per copy group, plus constructor DA and L. */
final class State {
    static final State BOT = new State(null, null, false);

    /** A group survives without locals while it holds a slot (ownership 4, R2-N6). */
    private record Group(Set<String> locals, Set<Path> slots, Binding binding) {
        Group {
            locals = Set.copyOf(locals);
            slots = Set.copyOf(slots);
        }
    }

    private final Set<Group> groups;
    private final Map<String, Group> byLocal;
    private final Map<Path, Group> bySlot;
    private final Set<String> da;
    private final boolean left;

    private State(Set<Group> groups, Set<String> da, boolean left) {
        this.groups = groups == null ? null : Set.copyOf(groups);
        Map<String, Group> locals = new HashMap<>();
        Map<Path, Group> slots = new HashMap<>();
        if (groups != null) {
            for (Group group : groups) {
                for (String local : group.locals) {
                    if (locals.put(local, group) != null) throw new IllegalStateException("local in two copy groups: " + local);
                }
                for (Path slot : group.slots) {
                    if (slots.put(slot, group) != null) throw new IllegalStateException("slot held by two copy groups: " + slot);
                }
            }
        }
        byLocal = Map.copyOf(locals);
        bySlot = Map.copyOf(slots);
        this.da = da;
        this.left = left;
    }

    static State of(Map<String, Binding> bindings) {
        Set<Group> groups = new HashSet<>();
        bindings.forEach((x, b) -> groups.add(new Group(Set.of(x), Set.of(), b)));
        return new State(groups, null, false);
    }

    static State ofConstructor(Map<String, Binding> bindings) {
        return new State(of(bindings).groups, Set.of(), false);
    }

    boolean bot() { return groups == null; }
    Set<String> da() { return da; }
    boolean left() { return left; }

    private Group local(String x) {
        return byLocal.get(x);
    }

    private Group slot(Path p) {
        return bySlot.get(p);
    }

    Binding get(String x) {
        Group g = local(x);
        return g == null ? Binding.UNASSIGNED : g.binding;
    }

    /** TB reads every binding and held slot, including the binding of a group with no locals. */
    Set<Path> paths() {
        Set<Path> paths = new HashSet<>();
        for (Group group : groups) {
            paths.addAll(group.binding.paths());
            paths.addAll(group.slots);
        }
        return Set.copyOf(paths);
    }

    private State replacing(Group old, Group next) {
        Set<Group> out = new HashSet<>(groups);
        out.remove(old);
        if (next != null && (!next.locals.isEmpty() || !next.slots.isEmpty())) out.add(next);
        return new State(out, da, left);
    }

    private State detach(String x) {
        Group g = local(x);
        if (g == null) return this;
        Set<String> rest = new HashSet<>(g.locals);
        rest.remove(x);
        return replacing(g, new Group(rest, g.slots, g.binding));
    }

    /** Other reference assignments split their target off, even if its binding looks equal. */
    State with(String x, Binding b) {
        if (bot()) return this;
        State out = detach(x);
        return out.replacing(null, new Group(Set.of(x), Set.of(), b));
    }

    State copy(String x, String y) {
        if (bot()) return this;
        if (x.equals(y)) return this;
        State out = detach(x);
        Group source = out.local(y);
        if (source == null) return out.with(x, Binding.UNASSIGNED);
        Set<String> locals = new HashSet<>(source.locals);
        locals.add(x);
        return out.replacing(source, new Group(locals, source.slots, source.binding));
    }

    /** A new allocation or parameter holds its root; a heap reread uses a held slot's binding. */
    State read(String x, Binding binding) {
        if (bot()) return this;
        if (binding.stale() || binding.paths().size() != 1) return with(x, binding);
        Path p = binding.paths().iterator().next();
        State out = detach(x);
        Group held = out.slot(p);
        if (held == null) return out.replacing(null, new Group(Set.of(x), Set.of(p), binding));
        Set<String> locals = new HashSet<>(held.locals);
        locals.add(x);
        return out.replacing(held, new Group(locals, held.slots, held.binding));
    }

    /** Refinement changes every copy, and on the non-null path the group holding its path too. */
    State refine(String x, boolean nonnull) {
        if (bot()) return this;
        Group target = local(x);
        Binding b = target.binding;
        if (!b.isMaybe()) return this;
        Path p = b.path();
        Group held = nonnull ? slot(p) : null;
        Binding next = nonnull ? Binding.ref(p) : Binding.NULL;
        State out = replacing(target, new Group(target.locals, target.slots, next));
        if (held != null && !held.equals(target)) {
            out = out.replacing(held, new Group(held.locals, held.slots, next));
        }
        return out;
    }

    /** Events 1/2/3 apply once to each group's binding and end each affected hold. */
    State transform(UnaryOperator<Binding> bindings, UnaryOperator<Path> slots) {
        if (bot()) return this;
        Set<Group> out = new HashSet<>();
        for (Group g : groups) {
            Set<Path> held = new HashSet<>();
            for (Path p : g.slots) {
                Path next = slots.apply(p);
                if (next != null) held.add(next);
            }
            if (!g.locals.isEmpty() || !held.isEmpty()) out.add(new Group(g.locals, held, bindings.apply(g.binding)));
        }
        return new State(out, da, left);
    }

    State invalidate(Predicate<Path> ended) {
        return transform(b -> b.paths().stream().anyMatch(ended) ? b.makeStale() : b,
                p -> ended.test(p) ? null : p);
    }

    /** A conditional move rebinds only its copies; other aliases of the fresh root become stale. */
    State maybeMove(String local, Root moved, Path slot) {
        if (bot()) return this;
        State out = invalidate(p -> p.root().equals(moved));
        Group target = out.local(local);
        return out.replacing(target, new Group(target.locals, Set.of(slot),
                Binding.ref(slot).join(Binding.NULL)));
    }

    State assigned(String field) {
        if (bot()) return this;
        if (da == null) throw new IllegalStateException("DA of a non-constructor");
        Set<String> out = new TreeSet<>(da);
        out.add(field);
        return new State(groups, Set.copyOf(out), left);
    }

    State leaves() { return bot() ? this : new State(groups, da, true); }

    /** Partition intersection: slots must be held on both paths, including groups without locals. */
    State join(State other) {
        if (bot()) return other;
        if (other.bot()) return this;
        record Pair(Group first, Group second) {}
        Map<Pair, Set<String>> locals = new HashMap<>();
        Map<Pair, Set<Path>> slots = new HashMap<>();
        Set<String> names = new HashSet<>();
        groups.forEach(g -> names.addAll(g.locals));
        other.groups.forEach(g -> names.addAll(g.locals));
        for (String name : names) {
            Group a = local(name), b = other.local(name);
            // Missing locals are unassigned singletons, never members of another missing local's group.
            if (a == null) a = new Group(Set.of(name), Set.of(), Binding.UNASSIGNED);
            if (b == null) b = new Group(Set.of(name), Set.of(), Binding.UNASSIGNED);
            locals.computeIfAbsent(new Pair(a, b), k -> new HashSet<>()).add(name);
        }
        for (Group g : groups) {
            for (Path p : g.slots) {
                Group b = other.slot(p);
                if (b != null) slots.computeIfAbsent(new Pair(g, b), k -> new HashSet<>()).add(p);
            }
        }
        Set<Pair> pairs = new HashSet<>(locals.keySet());
        pairs.addAll(slots.keySet());
        Set<Group> out = new HashSet<>();
        for (Pair pair : pairs) out.add(new Group(locals.getOrDefault(pair, Set.of()), slots.getOrDefault(pair, Set.of()),
                pair.first.binding.join(pair.second.binding)));
        Set<String> assigned = null;
        if (da != null && other.da != null) {
            assigned = new HashSet<>(da);
            assigned.retainAll(other.da);
            assigned = Set.copyOf(assigned);
        } else if (da != null || other.da != null) throw new IllegalStateException("constructor/non-constructor join");
        return new State(out, assigned, left || other.left);
    }

    @Override public boolean equals(Object other) {
        return other instanceof State s && Objects.equals(groups, s.groups) && Objects.equals(da, s.da) && left == s.left;
    }
    @Override public int hashCode() { return Objects.hash(groups, da, left); }
    @Override public String toString() { return bot() ? "⊥" : groups + " DA=" + da + " L=" + left; }
}
