package achates.own.fixpoint;

import achates.ir.Ir;
import achates.own.Checked;
import achates.own.Manifest;
import achates.own.FixpointCheck;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/** Independent construction of the bodies and graph whose mutual-block sizes the checker judges. */
public final class ShapeLayout {
    private ShapeLayout() {}
    enum Recursion { FIXPOINT, FUEL }
    static final String FUEL_NAME = "«#fuel»";
    static final String FUEL_VALUE = "1099511627776";

    public static List<FixpointCheck.Block> count(Ir.Document doc, Checked checked, Set<String> candidates) throws achates.own.OwnException {
        return count(doc, checked, candidates, Recursion.FIXPOINT);
    }

    public static List<FixpointCheck.Block> countFuel(Ir.Document doc, Checked checked) throws achates.own.OwnException {
        return count(doc, checked, checked.callable().keySet(), Recursion.FUEL);
    }

    private static List<FixpointCheck.Block> count(Ir.Document doc, Checked checked, Set<String> candidates, Recursion mode) throws achates.own.OwnException {
        try {
            return layout(doc, checked, candidates, mode);
        } catch (ShapeVerdict e) {
            // The emitter refuses this same checker output before writing Funs. Never retain partial counts.
            return List.of();
        } catch (ShapeException e) {
            // The emitter reports the spelling refusal itself. Keep the verdicts and discard the whole count.
            return List.of();
        }
    }

    private static List<FixpointCheck.Block> layout(Ir.Document read, Checked checked, Set<String> candidates, Recursion mode) throws ShapeException {
        ShapeObjects objects = new ShapeObjects(read, checked);
        Map<String, Ir.Lifted> sourceMethods = new HashMap<>();
        Map<String, List<String>> calleeWrites = new HashMap<>();
        read.methods().forEach(m -> { if (m instanceof Ir.Lifted l) sourceMethods.put(l.id(), l); });
        checked.manifest().methods().forEach(e -> { if (e instanceof Manifest.Accepted a) calleeWrites.put(a.id(), a.writes()); });
        checked.callable().forEach((id, c) -> calleeWrites.put(id, c.writes()));
        Map<String, Manifest.Accepted> entries = new HashMap<>();
        checked.manifest().methods().forEach(e -> { if (e instanceof Manifest.Accepted a) entries.put(a.id(), a); });
        List<Ir.Lifted> lifted = new ArrayList<>();
        List<ShapeHeap> heaps = new ArrayList<>();
        List<ShapeFn> methodFns = new ArrayList<>();
        Map<String, ShapeTranslator.Callee> callees = new HashMap<>();
        for (Ir.Method m : read.methods()) {
            if (!(m instanceof Ir.Lifted l)) continue;
            Checked.Callable helper = l.marker().isPresent() ? checked.callable().get(l.id()) : null;
            Manifest.Accepted accepted = entries.get(l.id());
            if (accepted == null && helper == null) continue;
            String name = helper != null ? helper.lean() : accepted.lean();
            List<String> writes = helper != null ? helper.writes() : accepted.writes();
            int i = lifted.size();
            lifted.add(l);
            heaps.add(new ShapeHeap(l, checked.resolutions().get(l.id()), writes, sourceMethods, calleeWrites, objects));
            ShapeFn fn = new ShapeFn(i, ShapeFn.Kind.METHOD, 0, ShapeCounts.nameParts(name), ShapeNames.comment(l.id()) + " (" + l.compiler().name() + ")");
            fn.unit = ShapeTranslator.takesUnit(l);
            methodFns.add(fn);
            callees.put(l.id(), new ShapeTranslator.Callee(fn, l));
        }
        Program p = program(lifted, heaps, methodFns, callees, mode, objects, new HashSet<>(), candidates);
        List<FixpointCheck.Block> out = new ArrayList<>();
        for (List<ShapeFn> block : p.blocks()) {
            if (block.size() < 2) continue;
            List<String> names = block.stream().map(ShapeFn::name).toList();
            List<FixpointCheck.Function> functions = new ArrayList<>();
            for (ShapeFn f : block) {
                StringBuilder body = new StringBuilder();
                function(body, f, true, p);
                int parameters = f.binders.size() + (f.fuel && !f.unit ? 1 : 0);
                functions.add(ShapeCounts.function(lifted.get(f.method).id(), f.name(), body.toString(), names,
                        parameters, f.resultWidth));
            }
            out.add(new FixpointCheck.Block(functions));
        }
        return List.copyOf(out);
    }

    private record Program(List<List<ShapeFn>> blocks, Map<ShapeFn, Integer> block, Map<Integer, Scope> scopes, Set<ShapeFn> recursive, Recursion mode) {}

    /**
     * Writes the bodies of the functions of every method, then orders the functions. Each function names the functions it
     * calls; the groups of functions that call each other (a loop calls itself, a method calls itself or a method that
     * calls it) are the strongly connected components of that graph, and each is one recursive block ({@code mutual} when
     * it has more than one function), the blocks in dependency order.
     *
     * <p>A function that is part of a cycle names the functions of its block as it is defining them, which Lean resolves
     * from the definition itself and before any variable of the same name would hide it, but {@code _root_} cannot be used
     * (it names only what is already declared). So a variable that is spelled like the first component of such a name
     * (a parameter {@code p} of a class {@code p.A}) would hide the function: the methods that have functions in a cycle
     * are written a second time, with those components reserved, and their variables take the next free spelling.
     */
    private static Program program(List<Ir.Lifted> lifted, List<ShapeHeap> heaps, List<ShapeFn> methodFns, Map<String, ShapeTranslator.Callee> callees,
            Recursion mode, ShapeObjects objects, Set<String> jdkImports, Set<String> candidates) throws ShapeException {
        List<List<ShapeFn>> perMethod = new ArrayList<>();
        Map<Integer, Scope> scopes = new HashMap<>();
        // In fuel mode the body of a function in a cycle is inside {@code | fuel + 1 =>}: no variable may be called fuel.
        Set<String> always = mode == Recursion.FUEL ? Set.of("fuel") : Set.of();
        for (int i = 0; i < lifted.size(); i++) {
            Scope scope = new Scope(lifted.get(i).id(), always);
            if (candidates.contains(lifted.get(i).id())) {
                perMethod.add(new ShapeTranslator(lifted.get(i), heaps.get(i), methodFns.get(i), scope, callees, objects, jdkImports).translate());
            } else {
                // Only the call target/signature is needed. This body cannot belong to any recursive block.
                methodFns.get(i).body = new ShapeDoc.Done(ShapeDoc.Piece.of(".ok ()"), java.util.Optional.empty());
                perMethod.add(new ArrayList<>(List.of(methodFns.get(i))));
            }
            scopes.put(i, scope);
        }
        List<ShapeFn> all = ordered(perMethod);
        Map<ShapeFn, Integer> sccOf = new HashMap<>();
        List<List<ShapeFn>> sccs = components(all, sccOf);
        Set<ShapeFn> recursive = recursiveFns(sccs);
        Map<Integer, Set<String>> reserved = new HashMap<>();
        for (List<ShapeFn> block : sccs) {
            if (recursive.contains(block.get(0))) {
                for (ShapeFn f : block) {
                    for (ShapeFn g : block) {
                        reserved.computeIfAbsent(f.method, k -> new HashSet<>()).add(g.parts.get(0));
                    }
                }
            }
        }
        for (Map.Entry<Integer, Set<String>> e : reserved.entrySet()) {
            int i = e.getKey();
            Set<String> names = new HashSet<>(e.getValue());
            names.addAll(always);
            Scope scope = new Scope(lifted.get(i).id(), names);
            perMethod.set(i, new ShapeTranslator(lifted.get(i), heaps.get(i), methodFns.get(i), scope, callees, objects, jdkImports).translate());
            scopes.put(i, scope);
        }
        if (!reserved.isEmpty()) {
            all = ordered(perMethod);
            sccOf = new HashMap<>();
            sccs = components(all, sccOf);
            recursive = recursiveFns(sccs);
        }
        // The join points of the functions in a cycle become functions of the block (see liftJoins): with partial_fixpoint.
        List<ShapeFn> joins = mode == Recursion.FIXPOINT ? liftJoins(all, recursive, methodFns) : List.of();
        if (!joins.isEmpty()) {
            for (ShapeFn j : joins) {
                perMethod.get(j.method).add(j);
            }
            all = ordered(perMethod);
                sccOf = new HashMap<>();
            sccs = components(all, sccOf);
            recursive = recursiveFns(sccs);
        }
        if (mode == Recursion.FUEL) {
            for (ShapeFn f : recursive) {
                f.fuel = true;
            }
        }
        return new Program(sccs, sccOf, scopes, recursive, mode);
    }

    /**
     * A join point is the code that several paths of a function continue with (docs/naming.md, "Control flow"), written as
     * a local function. In a function that is part of a cycle it is a function of the cycle's block instead.
     *
     * <p>The reason is the proof that Lean makes of a {@code partial_fixpoint} definition, that the function is monotone
     * in its recursive calls (Lean/Elab/Tactic/Monotonicity.lean): a {@code let} whose value holds a recursive call is
     * replaced by its value at each use, so a local join point that holds a recursive call is copied at every jump to it,
     * and a function with <i>k</i> joins in a row takes time and memory exponential in <i>k</i> (twelve in a row took eight
     * seconds, twenty hours, and a block of random methods more than 3 GB). A {@code let} whose value holds none is not
     * copied, and neither is a call: a function that is made of the code makes no copy of it. Where the function is not
     * in a cycle there is no such proof, and the join stays local.
     *
     * <p>Every join of a function in a cycle is made into a function (it is simpler than finding which holds a recursive
     * call, and a join that holds none becomes a definition before the block and no part of it). The function takes every
     * variable that its code reads before it assigns it. The code of a join may hold joins of its own: they are made
     * into functions in turn when the join is in the cycle, that is, when it names a function of it.
     *
     * @return the functions made, in the order they were made; they are numbered from 1 in each method
     */
    private static List<ShapeFn> liftJoins(List<ShapeFn> all, Set<ShapeFn> recursive, List<ShapeFn> methodFns) {
        List<ShapeFn> made = new ArrayList<>();
        Set<ShapeFn> inCycle = new HashSet<>(recursive);
        Map<Integer, Integer> count = new HashMap<>();
        java.util.ArrayDeque<ShapeFn> work = new java.util.ArrayDeque<>();
        for (ShapeFn f : all) {
            if (recursive.contains(f)) {
                work.add(f);
            }
        }
        while (!work.isEmpty()) {
            ShapeFn f = work.poll();
            for (ShapeDoc.Cont c : ShapeDoc.joinPoints(f.body)) {
                int n = count.merge(f.method, 1, Integer::sum);
                List<String> parts = new ArrayList<>(methodFns.get(f.method).parts);
                parts.add("join" + n);
                ShapeFn j = new ShapeFn(f.method, ShapeFn.Kind.JOIN, n, parts, methodFns.get(f.method).comment.replaceFirst(" \\([a-z]+\\)$", "") + " join " + n);
                List<String> binders = new ArrayList<>();
                for (int k = 0; k < c.liveNames.size(); k++) {
                    binders.add("(" + c.liveNames.get(k) + " : " + c.liveTypes.get(k) + ")");
                }
                j.args = List.copyOf(c.liveNames);
                j.unit = binders.isEmpty();
                if (j.unit) {
                    binders.add("(_ : " + ShapeNames.ROOT + "Unit)");
                }
                j.binders = binders;
                j.result = c.result;
                j.resultWidth = c.resultWidth;
                j.body = c.body;
                c.lifted = j;
                made.add(j);
                // the code of the join is part of the cycle when it names a function that is
                for (ShapeFn g : ShapeDoc.named(j.body)) {
                    if (inCycle.contains(g)) {
                        inCycle.add(j);
                        work.add(j);
                        break;
                    }
                }
            }
        }
        return made;
    }

    /** The functions in the order of the document: for each method its own, then its loops by id, then its outlines by id. */
    private static List<ShapeFn> ordered(List<List<ShapeFn>> perMethod) {
        List<ShapeFn> all = new ArrayList<>();
        for (List<ShapeFn> fns : perMethod) {
            List<ShapeFn> sorted = new ArrayList<>(fns);
            sorted.sort((a, b) -> a.kind != b.kind ? a.kind.compareTo(b.kind) : Integer.compare(a.id, b.id));
            all.addAll(sorted);
        }
        return all;
    }

    /** Blocks whose first function calls a function of the block: a cycle (one function calling itself is a block of one). */
    private static Set<ShapeFn> recursiveFns(List<List<ShapeFn>> sccs) {
        Set<ShapeFn> out = new HashSet<>();
        for (List<ShapeFn> block : sccs) {
            boolean cycle = block.size() > 1 || block.get(0).refs.contains(block.get(0));
            if (cycle) {
                out.addAll(block);
            }
        }
        return out;
    }

    /**
     * The strongly connected components of the graph of calls, callees before callers (Tarjan's algorithm, without
     * recursion, visiting the functions in the order given and each function's callees in the order it first names them,
     * so the same document gives the same order). The functions of a component are in the order given.
     */
    private static List<List<ShapeFn>> components(List<ShapeFn> all, Map<ShapeFn, Integer> sccOf) {
        Map<ShapeFn, Integer> position = new HashMap<>();
        for (int i = 0; i < all.size(); i++) {
            position.put(all.get(i), i);
        }
        nameRefs(all);
        int n = all.size();
        int[] index = new int[n];
        int[] low = new int[n];
        boolean[] onStack = new boolean[n];
        java.util.Arrays.fill(index, -1);
        ArrayDeque<Integer> stack = new ArrayDeque<>();
        List<List<ShapeFn>> out = new ArrayList<>();
        int[] counter = {0};
        for (int root = 0; root < n; root++) {
            if (index[root] != -1) {
                continue;
            }
            ArrayDeque<int[]> work = new ArrayDeque<>(); // {node, next successor to look at}
            List<List<Integer>> succs = new ArrayList<>(); // the successors of the nodes on `work`, as positions
            work.push(new int[] {root, 0});
            succs.add(successors(all.get(root), position));
            index[root] = low[root] = counter[0]++;
            stack.push(root);
            onStack[root] = true;
            while (!work.isEmpty()) {
                int[] top = work.peek();
                int v = top[0];
                List<Integer> sv = succs.get(succs.size() - 1);
                if (top[1] < sv.size()) {
                    int w = sv.get(top[1]++);
                    if (index[w] == -1) {
                        index[w] = low[w] = counter[0]++;
                        stack.push(w);
                        onStack[w] = true;
                        work.push(new int[] {w, 0});
                        succs.add(successors(all.get(w), position));
                    } else if (onStack[w]) {
                        low[v] = Math.min(low[v], index[w]);
                    }
                } else {
                    work.pop();
                    succs.remove(succs.size() - 1);
                    if (low[v] == index[v]) {
                        List<Integer> members = new ArrayList<>();
                        int w;
                        do {
                            w = stack.pop();
                            onStack[w] = false;
                            members.add(w);
                        } while (w != v);
                        java.util.Collections.sort(members);
                        List<ShapeFn> block = new ArrayList<>();
                        for (int m : members) {
                            block.add(all.get(m));
                            sccOf.put(all.get(m), out.size());
                        }
                        out.add(block);
                    }
                    if (!work.isEmpty()) {
                        int parent = work.peek()[0];
                        low[parent] = Math.min(low[parent], low[v]);
                    }
                }
            }
        }
        return out;
    }

    private static List<Integer> successors(ShapeFn f, Map<ShapeFn, Integer> position) {
        List<Integer> out = new ArrayList<>();
        for (ShapeFn g : f.refs) {
            out.add(position.get(g));
        }
        return out;
    }

    /** What each function names, from its code. */
    private static void nameRefs(List<ShapeFn> all) {
        for (ShapeFn f : all) {
            f.refs = ShapeDoc.named(f.body);
        }
    }

    private static void function(StringBuilder out, ShapeFn f, boolean recursive, Program program) {
        out.append("-- ").append(f.comment).append('\n');
        out.append("def ").append(f.name());
        if (f.fuel) {
            out.append(" (fuel : ").append(ShapeNames.ROOT).append("Nat)");
        }
        for (String b : f.binders) {
            if (!(f.fuel && f.unit)) { // a function with fuel has a parameter: no unit
                out.append(' ').append(b);
            }
        }
        Scope scope = program.scopes().get(f.method);
        int mine = program.block().get(f);
        // A function of a recursive block names the functions of the block as the definitions that it is making (the
        // root cannot name them yet); every other function is named from the root (see ShapeNames.ROOT).
        ShapeDoc.Resolver names = new ShapeDoc.Resolver() {
            private boolean together(ShapeFn target) {
                return recursive && program.block().get(target) == mine;
            }

            @Override
            public String ref(ShapeFn target) {
                return together(target) ? target.name() : ShapeNames.ROOT + target.name();
            }

            @Override
            public String call(ShapeFn target, String args) {
                String name = ref(target);
                if (target.fuel) {
                    // inside the block the callee gets what is left (`fuel` here is the predecessor), from outside the constant
                    return name + " " + (together(target) ? "fuel" : ShapeNames.ROOT + FUEL_NAME) + args;
                }
                return name + (target.unit ? " ()" : args);
            }
        };
        if (f.fuel) {
            out.append(" : ").append(f.result).append(" :=\n  match fuel with\n  | 0 => ").append(ShapeNames.ROOT)
                    .append("JResult.div\n  | fuel + 1 => do\n");
            ShapeDoc.write(f.body, 4, out, names, scope::has);
        } else {
            out.append(" : ").append(f.result).append(" := do\n");
            ShapeDoc.write(f.body, 2, out, names, scope::has);
            if (recursive) {
                out.append("partial_fixpoint\n");
            }
        }
    }

    static String leanType(Ir.Type t) {
        return switch (t) {
            case Ir.Prim p -> ShapeNames.ROOT + switch (p) {
                case Z -> "Bool";
                case B -> "JByte";
                case S -> "JShort";
                case C -> "JChar";
                case I -> "JInt";
                case J -> "JLong";
                case V -> "Unit";
            };
            case Ir.ArrayType a -> ShapeNames.ROOT + "JArrayRef " + paren(leanType(a.element()));
            case Ir.ClassType c -> ShapeNames.ROOT + "Option " + ShapeNames.ROOT + ShapeObjects.typeName(c.name()) + ".«#T»";
        };
    }

    /** {@code type} as one argument of an application: in parentheses when it is one. */
    static String paren(String type) {
        return type.contains(" ") ? "(" + type + ")" : type;
    }

    static final class Scope {
        private final String method;
        private final Map<String, String> spelling = new HashMap<>();
        private final Set<String> spellings = new HashSet<>();
        private final Map<String, Integer> lastTemp = new HashMap<>();

        Scope(String method) {
            this.method = method;
        }

        /**
         * A scope in which the spellings {@code reserved} are taken before any variable is bound: the first components of
         * the names of the functions of a recursive block, which a variable would hide in the text of the block.
         */
        Scope(String method, Set<String> reserved) {
            this.method = method;
            this.spellings.addAll(reserved);
        }

        /** Whether some variable or temporary of the method has this spelling. */
        boolean has(String spelled) {
            return spellings.contains(spelled);
        }

        /**
         * Gives the IR name its spelling: the name itself unless it would hide a global, is the name of a constructor (docs/naming.md,
         * rule 4a), is a word of Lean, or is taken (then a {@code _} is appended until it is free, the spelling of a constructor's name too).
         */
        String bind(String irName) throws ShapeException {
            String base = ShapeNames.CAPTURED.contains(irName) ? irName + "_"
                    : ShapeNames.CONSTRUCTORS.contains(irName) || irName.matches("#v[0-9]+") ? ShapeNames.constructorSpelling(irName) : irName;
            String s = unique(base);
            spelling.put(irName, s);
            return s;
        }

        /** A new temporary: {@code base} and the smallest number from 1 that gives a free spelling. */
        String fresh(String base) throws ShapeException {
            // A number that was taken stays taken (spellings only grow), so resuming after the last one used gives the
            // smallest free number, without scanning from 1 for each of thousands of divisions.
            for (int n = lastTemp.getOrDefault(base, 0) + 1; ; n++) {
                String s = ShapeNames.component(base + n, method);
                if (spellings.add(s)) {
                    lastTemp.put(base, n);
                    return s;
                }
            }
        }

        String get(String irName) {
            String s = spelling.get(irName);
            if (s == null) {
                throw new IllegalStateException("internal: " + irName + " was not declared in " + method);
            }
            return s;
        }

        private String unique(String base) throws ShapeException {
            String cand = base;
            while (true) {
                String s = ShapeNames.component(cand, method);
                if (spellings.add(s)) {
                    return s;
                }
                cand = cand + "_";
            }
        }
    }
}
