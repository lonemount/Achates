package achates.emit;

import achates.ir.Ir;
import achates.ir.IrError;
import achates.ir.IrException;
import achates.ir.IrReader;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import achates.ir.IrLeanWriter;
import achates.own.Checked;
import achates.own.Manifest;
import achates.own.OwnChecker;
import achates.own.OwnException;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Callable;

/**
 * The Lean emitter (PLAN §6.3; {@code docs/ir-spec.md}; {@code docs/naming.md}, "Generated code").
 *
 * <p>From a valid document it writes the modules of a Lake package: {@code Types} (structures) and {@code Consts} (extracted literal values), {@code Funs} (one function for each lifted method, and for each loop and each outlined block of it), {@code Bridge}
 * (one entry for each method, in the terms of the value format) and {@code Main} (the registry). The control flow of M2
 * (branches, switches, loops, calls and recursion) is written by {@link Translator}; the functions are ordered and
 * grouped into recursive blocks here. The rules that make the model the method:
 *
 * <ul>
 *   <li>The statements are emitted in array order, each as one or more steps, and nothing is reordered, merged or
 *       dropped (ir-spec section 5, rule 4).
 *   <li>A {@code check.divisor} is the step {@code Java.checkDivisor d}. A division inside an expression is a step of
 *       its own, {@code let q ← Java.idiv l r}, placed just before the statement that holds the expression, in the
 *       order in which the JVM evaluates it (operands left to right, then the division). It cannot throw, because
 *       V-DIV-1 puts the check of its divisor earlier; and {@code Java.idiv} tests the divisor itself anyway.
 *   <li>{@code let} for a step that cannot throw, {@code ←} for one that can, never {@code ← pure} (PLAN §6.3).
 *   <li>Every function's type is written {@code JResult (...)} (D2, {@code Fallback.lean}).
 *   <li>A local is assigned by a new {@code let} of the same name; the parameters and locals of the IR are immutable
 *       Lean variables, so each read sees the value the IR's state holds at that statement.
 *   <li>Every global that the text names, the runtime's, Lean's and the package's own functions, is written with
 *       {@code _root_.} ({@link LeanNames#ROOT}): Lean reads the name in the namespaces that {@code def p.A.f} opens
 *       before it reads it at the root, so {@code Java.idiv} in {@code def a.Java.z} would be {@code a.Java.idiv}, and
 *       {@code p.A.add} in {@code def p.A.add.«#call»} would be {@code p.p.A.add}.
 * </ul>
 *
 * <p>From M3-T4b the emitter writes a function for each method that the checker ({@code frontend/own}, {@code docs/ownership.md})
 * accepts, and for no other: it runs the checker on the document, reads its resolution (section 9) and writes arrays as values
 * ({@link Heap}, {@code docs/naming.md} "Arrays, narrow types and the checker (M3)"). The methods that the lifter refused and those
 * that the checker rejects are listed in {@code Funs.lean} with their reasons.
 *
 * <p>The output is a function of the document alone. The document is validated first: the emitter relies on the rules
 * of section 10 (types, definite assignment, V-DIV-1, V-BOOL-1) and never writes Lean for a document that breaks one.
 */
public final class LeanEmitter {
    private LeanEmitter() {}

    /** How a loop and a recursion are written (docs/decisions.md, D2). */
    public enum Recursion {
        /** {@code partial_fixpoint}, with {@code div} as the bottom: the default. */
        FIXPOINT,
        /** The fallback of D2: a function in a cycle takes {@code fuel : Nat} and gives {@code div} when it has run out. */
        FUEL
    }

    /** Options of one emission. */
    public record Options(boolean splitFiles, Recursion recursion) {
        public Options(boolean splitFiles) {
            this(splitFiles, Recursion.FIXPOINT);
        }

        public static Options defaults() {
            return new Options(false, Recursion.FIXPOINT);
        }
    }

    /** The fuel that a call from outside a cycle gives (a constant of {@code Funs} in fuel mode): more steps than any run reaches. */
    static final String FUEL_NAME = LeanNames.OPEN + "#fuel" + LeanNames.CLOSE;

    /** 2^40: at the 370 ns a step that D2 measured it is four days of one loop, two thousand times the 2 s of D13. */
    static final String FUEL_VALUE = "1099511627776";

    /** {@code set_option maxRecDepth} of a generated {@code Funs}: long statement lists and deep expressions nest binds. */
    static final int MAX_REC_DEPTH = 16384;

    private static final String PACKAGE_MODULES = "Types Consts Funs Ir Tv Bridge Main";

    /** Emits {@code doc} with the default options. */
    public static Emitted emit(Ir.Document doc) throws EmitException {
        return emit(doc, Options.defaults());
    }

    /**
     * Emits {@code doc}.
     *
     * @throws EmitException if the document is invalid, if the checker gives it no manifest (a name that docs/naming.md refuses, a
     *     limit of its analysis), if {@code --split-files} is asked for (M2), if a name in it
     *     cannot be written as a Lean name, or if two functions would meet under one name or one under the other,
     *     the emitter's own {@code registry} and {@code main} included ({@link #refuseFunctionsUnderFunctions})
     */
    public static Emitted emit(Ir.Document doc, Options options) throws EmitException {
        return emit(doc, options, IrLeanWriter.canonicalSha256(doc));
    }

    /** Compatibility entry for clients of M12-T4's staged API; identical to the default emission. */
    public static Emitted emitWithSemProducts(Ir.Document doc) throws EmitException {
        return emit(doc, Options.defaults());
    }

    /** Emits with the SHA-256 of the input file bytes already matched to the manifest by the caller. */
    public static Emitted emit(Ir.Document doc, Options options, String irSha256) throws EmitException {
        if (options.splitFiles()) {
            throw new EmitException("--split-files comes with M2: M1 writes one module of each kind (docs/naming.md)");
        }
        byte[] bytes = IrWriter.write(doc);
        List<IrError> errors = IrValidator.validate(bytes);
        if (!errors.isEmpty()) {
            StringBuilder sb = new StringBuilder("the document is not valid, nothing is emitted:");
            for (int i = 0; i < Math.min(errors.size(), 5); i++) {
                sb.append("\n  ").append(errors.get(i));
            }
            if (errors.size() > 5) {
                sb.append("\n  ... and ").append(errors.size() - 5).append(" more");
            }
            throw new EmitException(sb.toString());
        }
        // The document is read again, so that no node of the tree stands at two places (the resolution is found by node, Heap), and the checker
        // judges these bytes: the model is written for the methods it accepts, from its resolution (docs/ownership.md section 9), and for no other.
        Checked checked;
        Ir.Document read;
        try {
            read = IrReader.read(bytes);
            checked = OwnChecker.check(bytes);
        } catch (IrException e) {
            throw new EmitException("the document is not valid, nothing is emitted: " + e.getMessage());
        } catch (OwnException e) {
            throw checkerFailure(e);
        }
        return emitChecked(read, checked, options, true, irSha256);
    }

    /** E2's conversion, also used by the module test to pin both checked failure forms. */
    static EmitException checkerFailure(OwnException failure) {
        String message = "the checker gives the document no manifest, nothing is emitted: " + failure.getMessage();
        return failure.internal() ? EmitException.internal(message, failure) : new EmitException(message);
    }

    /** Internal writer of a checked document; the public entry validates and invokes the checker. */
    static Emitted emitChecked(Ir.Document read, Checked checked, Options options) throws EmitException {
        return emitChecked(read, checked, options, true, IrLeanWriter.canonicalSha256(read));
    }

    private static Emitted emitChecked(Ir.Document read, Checked checked, Options options, boolean semProducts, String irSha256) throws EmitException {
        ObjectTypes objects = new ObjectTypes(read, checked);
        if (semProducts) for (Ir.ClassRecord c : objects.ordered) refuseIrName(ObjectTypes.name(c.name()), c.name());
        Map<String, Ir.Lifted> sourceMethods = new HashMap<>();
        Map<String, List<String>> calleeWrites = new HashMap<>();
        read.methods().forEach(m -> { if (m instanceof Ir.Lifted l) sourceMethods.put(l.id(), l); });
        checked.manifest().methods().forEach(e -> { if (e instanceof Manifest.Accepted a) calleeWrites.put(a.id(), a.writes()); });
        checked.callable().forEach((id, c) -> calleeWrites.put(id, c.writes()));
        Map<String, Manifest.Entry> entries = new HashMap<>();
        checked.manifest().methods().forEach(e -> entries.put(e.id(), e));

        // Which (class, name) pairs have more than one method in the document: their functions get the suffix.
        Map<String, Integer> overloads = new HashMap<>();
        for (Ir.Method m : read.methods()) {
            LeanNames.IdParts p = LeanNames.split(m.id());
            overloads.merge(p.cls() + "#" + (p.name().equals("<init>") ? "new" : p.name()), 1, Integer::sum);
        }

        List<Emitted.Method> methods = new ArrayList<>();
        List<Emitted.NotEmitted> notEmitted = new ArrayList<>();
        List<Ir.Lifted> lifted = new ArrayList<>();
        List<Heap> heaps = new ArrayList<>();
        List<List<String>> components = new ArrayList<>(); // of each lifted method's Lean name, for the prefix check
        Map<String, String> taken = new HashMap<>(); // Lean name -> id
        for (Ir.Method m : read.methods()) {
            if (m instanceof Ir.Refused r) {
                notEmitted.add(new Emitted.NotEmitted(r.id(), r.reasons(), Emitted.Source.LIFTER));
                continue;
            }
            Ir.Lifted l = (Ir.Lifted) m;
            Manifest.Entry entry = entries.get(l.id());
            Checked.Callable helper = l.marker().isPresent() ? checked.callable().get(l.id()) : null;
            if (entry instanceof Manifest.Rejected rejected && helper == null) {
                notEmitted.add(new Emitted.NotEmitted(l.id(), rejected.reasons(), Emitted.Source.CHECKER));
                continue;
            }
            Manifest.Accepted accepted = entry instanceof Manifest.Accepted a ? a : null;
            if (accepted == null && helper == null) throw new EmitException("internal: the checker has no callable entry for " + l.id());
            String expectedName = helper != null ? helper.lean() : accepted.lean();
            List<String> writes = helper != null ? helper.writes() : accepted.writes();
            LeanNames.IdParts p = LeanNames.split(l.id());
            String suffix = overloads.get(p.cls() + "#" + (p.name().equals("<init>") ? "new" : p.name())) > 1 ? LeanNames.overloadSuffix(p.descriptor()) : "";
            List<String> parts = LeanNames.functionComponents(p, suffix, l.id());
            String name = String.join(".", parts);
            if (!name.equals(expectedName)) {
                throw new EmitException("internal: the emitter names " + l.id() + " " + name + " and the checker " + expectedName + " (docs/naming.md, \"Names\")");
            }
            String other = taken.put(name, l.id());
            if (other != null) {
                throw new EmitException(l.id() + " and " + other + " would both be " + name
                        + ": their names differ only in what the emitter changes (docs/naming.md)");
            }
            methods.add(new Emitted.Method(l.id(), name));
            components.add(parts);
            lifted.add(l);
            heaps.add(new Heap(l, checked.resolutions().get(l.id()), writes, sourceMethods, calleeWrites, objects));
        }
        refuseFunctionsUnderFunctions(methods, components, taken);
        if (semProducts) for (Emitted.Method m : methods) refuseIrName(m.leanName(), m.id());

        // The function of each lifted method exists before any body is written: a call names the function of its callee.
        List<Fn> methodFns = new ArrayList<>();
        Map<String, Translator.Callee> callees = new HashMap<>();
        for (int i = 0; i < lifted.size(); i++) {
            Ir.Lifted l = lifted.get(i);
            Fn fn = new Fn(i, Fn.Kind.METHOD, 0, components.get(i), LeanNames.comment(l.id()) + " (" + l.compiler().name() + ")");
            fn.unit = Translator.takesUnit(l);
            methodFns.add(fn);
            callees.put(l.id(), new Translator.Callee(fn, l));
        }
        Set<String> jdkImports = new java.util.TreeSet<>();
        Program program = onBigStack(() -> program(lifted, heaps, methodFns, callees, options.recursion(), objects, jdkImports));

        Map<String, String> files = new LinkedHashMap<>();
        files.put("Types.lean", objects.structures("import AchatesExec\n\n" + GENERATED + "\n", emptyModule("Types", "the structure of each accepted class (M3 and M4)")));
        files.put("Consts.lean", read.constants().isEmpty()
                ? emptyModule("Consts", "the constants read from class initialization (M5)")
                : ConstantEmitter.module(read.constants(), "import AchatesExec\n\n" + GENERATED + "\n"));
        Map<String, achates.own.FixpointCheck.Block> blockCounts = checked.fixpointBlocks();
        if (options.recursion() == Recursion.FUEL) {
            blockCounts = onBigStack(() -> {
                try {
                    return achates.own.FixpointCheck.fuelCounts(read, checked);
                } catch (OwnException e) {
                    throw checkerFailure(e);
                }
            });
        }
        Map<String, achates.own.FixpointCheck.Block> allowances = blockCounts;
        files.put("Funs.lean", onBigStack(() -> funs(program, notEmitted, jdkImports, allowances)));
        if (semProducts) {
            files.put("Ir.lean", onBigStack(() -> IrLeanWriter.text(read, irSha256)
                    .replace("\nend Ir\n", TvEmitter.entries(read, checked) + TvEmitter.helpers(read, checked) + "\nend Ir\n")));
            files.put("Tv.lean", onBigStack(() -> TvEmitter.module(read, checked)));
        }
        files.put("Bridge.lean", bridge(lifted, methods, methodFns, heaps, objects));
        List<Emitted.Method> entryMethods = methods.stream().filter(m -> checked.accepted(m.id()).isPresent()).toList();
        files.put("Main.lean", main(entryMethods));
        String template = ExternalTemplate.render(read, checked.manifest());
        if (template != null) files.put(ExternalTemplate.FILE, template);
        check(files);
        return new Emitted(files, entryMethods, notEmitted);
    }

    /**
     * Runs {@code job} on a thread with a large stack. The walks over a method recurse with the nesting of its statements,
     * along a chain of outlined blocks (which no rule bounds) and along a long run of compound statements, so the
     * depth of the calls follows the size of the method, and a method of 64 KB of bytecode has tens of thousands of
     * statements. A stack that is still too small is an {@link EmitException} in its crash form.
     */
    private static <T> T onBigStack(Callable<T> job) throws EmitException {
        java.util.concurrent.atomic.AtomicReference<T> result = new java.util.concurrent.atomic.AtomicReference<>();
        java.util.concurrent.atomic.AtomicReference<Throwable> failure = new java.util.concurrent.atomic.AtomicReference<>();
        Runnable task = () -> {
            try {
                result.set(job.call());
            } catch (StackOverflowError e) {
                failure.set(EmitException.internal("a method nests or chains more deeply than the emitter follows", e));
            } catch (Throwable e) {
                failure.set(e);
            }
        };
        Thread t = new Thread(null, task, "achates-emit", STACK_BYTES);
        boolean started = false;
        try {
            t.start();
            started = true;
        } catch (Throwable e) {
            // no thread of that stack size here (a memory limit): run on this one, with the stack of the caller
        }
        if (!started) {
            task.run();
        } else {
            try {
                t.join();
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                throw new IllegalStateException(e);
            }
        }
        Throwable f = failure.get();
        if (f instanceof EmitException e) {
            throw e;
        } else if (f instanceof RuntimeException e) {
            throw e;
        } else if (f instanceof Error e) {
            throw e;
        } else if (f != null) {
            throw new IllegalStateException(f);
        }
        return result.get();
    }

    private static final long STACK_BYTES = 256L << 20;

    /** Every function of a document, in the order they are written, and which are in a recursive block together. */
    private record Program(List<List<Fn>> blocks, Map<Fn, Integer> block, Map<Integer, Scope> scopes, Set<Fn> recursive, Recursion mode) {}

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
    private static Program program(List<Ir.Lifted> lifted, List<Heap> heaps, List<Fn> methodFns, Map<String, Translator.Callee> callees,
            Recursion mode, ObjectTypes objects, Set<String> jdkImports) throws EmitException {
        List<List<Fn>> perMethod = new ArrayList<>();
        Map<Integer, Scope> scopes = new HashMap<>();
        // In fuel mode the body of a function in a cycle is inside {@code | fuel + 1 =>}: no variable may be called fuel.
        Set<String> always = mode == Recursion.FUEL ? Set.of("fuel") : Set.of();
        for (int i = 0; i < lifted.size(); i++) {
            Scope scope = new Scope(lifted.get(i).id(), always);
            perMethod.add(new Translator(lifted.get(i), heaps.get(i), methodFns.get(i), scope, callees, objects, jdkImports).translate());
            scopes.put(i, scope);
        }
        List<Fn> all = ordered(perMethod);
        Map<Fn, Integer> sccOf = new HashMap<>();
        List<List<Fn>> sccs = components(all, sccOf);
        Set<Fn> recursive = recursiveFns(sccs);
        Map<Integer, Set<String>> reserved = new HashMap<>();
        for (List<Fn> block : sccs) {
            if (recursive.contains(block.get(0))) {
                for (Fn f : block) {
                    for (Fn g : block) {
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
            perMethod.set(i, new Translator(lifted.get(i), heaps.get(i), methodFns.get(i), scope, callees, objects, jdkImports).translate());
            scopes.put(i, scope);
        }
        if (!reserved.isEmpty()) {
            all = ordered(perMethod);
            sccOf = new HashMap<>();
            sccs = components(all, sccOf);
            recursive = recursiveFns(sccs);
        }
        // The join points of the functions in a cycle become functions of the block (see liftJoins): with partial_fixpoint.
        List<Fn> joins = mode == Recursion.FIXPOINT ? liftJoins(all, recursive, methodFns) : List.of();
        if (!joins.isEmpty()) {
            for (Fn j : joins) {
                perMethod.get(j.method).add(j);
            }
            all = ordered(perMethod);
                sccOf = new HashMap<>();
            sccs = components(all, sccOf);
            recursive = recursiveFns(sccs);
        }
        if (mode == Recursion.FUEL) {
            for (Fn f : recursive) {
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
    private static List<Fn> liftJoins(List<Fn> all, Set<Fn> recursive, List<Fn> methodFns) {
        List<Fn> made = new ArrayList<>();
        Set<Fn> inCycle = new HashSet<>(recursive);
        Map<Integer, Integer> count = new HashMap<>();
        java.util.ArrayDeque<Fn> work = new java.util.ArrayDeque<>();
        for (Fn f : all) {
            if (recursive.contains(f)) {
                work.add(f);
            }
        }
        while (!work.isEmpty()) {
            Fn f = work.poll();
            for (Doc.Cont c : Doc.joinPoints(f.body)) {
                int n = count.merge(f.method, 1, Integer::sum);
                List<String> parts = new ArrayList<>(methodFns.get(f.method).parts);
                parts.add("join" + n);
                Fn j = new Fn(f.method, Fn.Kind.JOIN, n, parts, methodFns.get(f.method).comment.replaceFirst(" \\([a-z]+\\)$", "") + " join " + n);
                List<String> binders = new ArrayList<>();
                for (int k = 0; k < c.liveNames.size(); k++) {
                    binders.add("(" + c.liveNames.get(k) + " : " + c.liveTypes.get(k) + ")");
                }
                j.args = List.copyOf(c.liveNames);
                j.unit = binders.isEmpty();
                if (j.unit) {
                    binders.add("(_ : " + LeanNames.ROOT + "Unit)");
                }
                j.binders = binders;
                j.result = c.result;
                j.body = c.body;
                c.lifted = j;
                made.add(j);
                // the code of the join is part of the cycle when it names a function that is
                for (Fn g : Doc.named(j.body)) {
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
    private static List<Fn> ordered(List<List<Fn>> perMethod) {
        List<Fn> all = new ArrayList<>();
        for (List<Fn> fns : perMethod) {
            List<Fn> sorted = new ArrayList<>(fns);
            sorted.sort((a, b) -> a.kind != b.kind ? a.kind.compareTo(b.kind) : Integer.compare(a.id, b.id));
            all.addAll(sorted);
        }
        return all;
    }

    /** Blocks whose first function calls a function of the block: a cycle (one function calling itself is a block of one). */
    private static Set<Fn> recursiveFns(List<List<Fn>> sccs) {
        Set<Fn> out = new HashSet<>();
        for (List<Fn> block : sccs) {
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
    private static List<List<Fn>> components(List<Fn> all, Map<Fn, Integer> sccOf) {
        Map<Fn, Integer> position = new HashMap<>();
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
        List<List<Fn>> out = new ArrayList<>();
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
                        List<Fn> block = new ArrayList<>();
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

    private static List<Integer> successors(Fn f, Map<Fn, Integer> position) {
        List<Integer> out = new ArrayList<>();
        for (Fn g : f.refs) {
            out.add(position.get(g));
        }
        return out;
    }

    /** What each function names, from its code. */
    private static void nameRefs(List<Fn> all) {
        for (Fn f : all) {
            f.refs = Doc.named(f.body);
        }
    }

    /**
     * The two functions that the emitter writes under names of its own, in {@code Main}: {@code registry}, and
     * {@code main}, which {@code lean_exe} fixes. They are functions of the package like the methods', and the same rule
     * holds for the names under them ({@link #refuseFunctionsUnderFunctions}); a function of the document has two
     * components or more, so it can be under them and never equal to them. Neither name has a constant under it in
     * Lean's library or in the runtime (probed over the 208,673 constants of {@code import Lean} and {@code AchatesExec}).
     */
    static final List<String> OWN_FUNCTIONS = List.of("registry", "main");

    /** The new data constants and their Lean-generated auxiliary namespaces must stay free. */
    private static void refuseIrName(String name, String source) throws EmitException {
        for (String own : List.of("Ir.doc", "Ir.sha256", "Ir.entries", "Ir.helpers")) {
            if (name.equals(own) || name.startsWith(own + ".")) {
                throw new EmitException(source + " would be " + name + ", a name reserved by " + own
                        + " in Ir.lean (design m12-t1 section 7)");
            }
        }
    }

    /**
     * A function whose name is a proper prefix of another function's name (a class {@code n.f} with a method {@code eq_1},
     * next to a class {@code n} with a method {@code f}) is refused. Lean keeps the names under a function {@code f} for
     * what it derives from it: {@code f.eq_1}, {@code f.eq_def}, {@code f.induct}, {@code f.congr_simp}, ... are reserved,
     * and the compiler's {@code f._cstage1}, {@code f._spec_1}, {@code f._closed_1}, ... are its own. Another function of
     * the package there is a clash that the build reports as {@code is a reserved name}, as a panic, or not at all.
     * The functions are those of this document and the two that the emitter adds ({@link #OWN_FUNCTIONS}: a class
     * {@code registry} with a method {@code eq_1} makes {@code Main} fail at {@code def registry}). The prefixes in the
     * library cannot be seen here; {@link LeanNames#functionComponents} closes the auxiliary names of the compiler, and
     * the library's own names are left to the build (docs/naming.md).
     */
    private static void refuseFunctionsUnderFunctions(List<Emitted.Method> methods, List<List<String>> components,
            Map<String, String> taken) throws EmitException {
        for (int i = 0; i < methods.size(); i++) {
            List<String> parts = components.get(i);
            if (OWN_FUNCTIONS.contains(parts.get(0))) {
                throw new EmitException(methods.get(i).id() + " would be " + methods.get(i).leanName() + ", a name under "
                        + parts.get(0) + ", the function that the emitter writes in Main.lean: Lean keeps the names under a"
                        + " function for what it derives from it (`eq_1`, `induct`, `_closed_1`, ...), and the emitter does"
                        + " not guess another spelling (docs/naming.md)");
            }
            for (int k = 1; k < parts.size(); k++) {
                String prefix = String.join(".", parts.subList(0, k));
                String above = taken.get(prefix);
                if (above != null) {
                    throw new EmitException(methods.get(i).id() + " would be " + methods.get(i).leanName() + ", a name under "
                            + prefix + ", the function of " + above + ": Lean keeps the names under a function for what it"
                            + " derives from it (`eq_1`, `induct`, `_closed_1`, ...), and the emitter does not guess"
                            + " another spelling (docs/naming.md)");
                }
            }
        }
    }

    // ---- the modules -------------------------------------------------------------------------------------------------

    private static final String GENERATED = "-- Generated by `achates lean` from IR achates-ir/0.1 (docs/naming.md). Do not edit.";

    private static String emptyModule(String name, String later) {
        return "import AchatesExec\n\n" + GENERATED + "\n-- " + name + " is empty in M1; it will hold " + later + ".\n";
    }

    private static String funs(Program program, List<Emitted.NotEmitted> notEmitted, Set<String> jdkImports,
                               Map<String, achates.own.FixpointCheck.Block> counts) throws EmitException {
        StringBuilder out = new StringBuilder();
        out.append("import AchatesExec\n");
        for (String module : jdkImports) out.append("import ").append(module).append('\n');
        out.append("import Types\nimport Consts\n\n").append(GENERATED).append('\n');
        listNotEmitted(out, notEmitted, Emitted.Source.LIFTER, "No model, refused by the lifter (docs/ir-spec.md section 7):");
        listNotEmitted(out, notEmitted, Emitted.Source.CHECKER, "No model, rejected by the checker (docs/ownership.md section 7):");
        // A method may ignore a parameter or a local: the model has them all, as the method does.
        out.append("\nset_option linter.unusedVariables false\nset_option maxRecDepth ").append(MAX_REC_DEPTH).append('\n');
        if (program.mode() == Recursion.FUEL && !program.recursive().isEmpty()) {
            out.append("\n-- The fuel that a call from outside a cycle gives (docs/naming.md, \"Control flow\").\ndef ").append(FUEL_NAME)
                    .append(" : ").append(LeanNames.ROOT).append("Nat := ").append(FUEL_VALUE).append('\n');
        }
        for (List<Fn> block : program.blocks()) {
            boolean recursive = program.recursive().contains(block.get(0));
            List<String> bodies = new ArrayList<>();
            for (Fn f : block) {
                StringBuilder body = new StringBuilder();
                function(body, f, recursive, program);
                bodies.add(body.toString());
            }
            if (block.size() > 1) {
                BlockCounts.verify(block.stream().map(Fn::name).toList(), bodies, counts, program.mode() == Recursion.FIXPOINT);
            }
            out.append('\n');
            if (block.size() > 1) {
                out.append("mutual\n");
            }
            for (int j = 0; j < block.size(); j++) {
                if (j > 0) {
                    out.append('\n');
                }
                out.append(bodies.get(j));
            }
            if (block.size() > 1) {
                out.append("end\n");
            }
        }
        return out.toString();
    }

    /** The methods with no model that {@code source} gave up on, with their reasons, as comments. */
    private static void listNotEmitted(StringBuilder out, List<Emitted.NotEmitted> notEmitted, Emitted.Source source, String heading) {
        if (notEmitted.stream().noneMatch(n -> n.source() == source)) {
            return;
        }
        out.append("-- ").append(heading).append('\n');
        for (Emitted.NotEmitted n : notEmitted) {
            if (n.source() != source) {
                continue;
            }
            out.append("--   ").append(LeanNames.comment(n.id())).append(':');
            for (Ir.Reason r : n.reasons()) {
                out.append(' ').append(LeanNames.comment(r.code()));
                r.detail().ifPresent(d -> out.append(':').append(LeanNames.comment(d)));
                r.at().ifPresent(a -> out.append(" at ").append(a));
                r.line().ifPresent(l -> out.append(" line ").append(l));
                out.append(';');
            }
            out.append('\n');
        }
    }

    /** One definition: the comment, the signature, the body, and {@code partial_fixpoint} when the function is in a cycle. */
    private static void function(StringBuilder out, Fn f, boolean recursive, Program program) {
        out.append("-- ").append(f.comment).append('\n');
        out.append("def ").append(f.name());
        if (f.fuel) {
            out.append(" (fuel : ").append(LeanNames.ROOT).append("Nat)");
        }
        for (String b : f.binders) {
            if (!(f.fuel && f.unit)) { // a function with fuel has a parameter: no unit
                out.append(' ').append(b);
            }
        }
        Scope scope = program.scopes().get(f.method);
        int mine = program.block().get(f);
        // A function of a recursive block names the functions of the block as the definitions that it is making (the
        // root cannot name them yet); every other function is named from the root (see LeanNames.ROOT).
        Doc.Resolver names = new Doc.Resolver() {
            private boolean together(Fn target) {
                return recursive && program.block().get(target) == mine;
            }

            @Override
            public String ref(Fn target) {
                return together(target) ? target.name() : LeanNames.ROOT + target.name();
            }

            @Override
            public String call(Fn target, String args) {
                String name = ref(target);
                if (target.fuel) {
                    // inside the block the callee gets what is left (`fuel` here is the predecessor), from outside the constant
                    return name + " " + (together(target) ? "fuel" : LeanNames.ROOT + FUEL_NAME) + args;
                }
                return name + (target.unit ? " ()" : args);
            }
        };
        if (f.fuel) {
            out.append(" : ").append(f.result).append(" :=\n  match fuel with\n  | 0 => ").append(LeanNames.ROOT)
                    .append("JResult.div\n  | fuel + 1 => do\n");
            Doc.write(f.body, 4, out, names, scope::has);
        } else {
            out.append(" : ").append(f.result).append(" := do\n");
            Doc.write(f.body, 2, out, names, scope::has);
            if (recursive) {
                out.append("partial_fixpoint\n");
            }
        }
    }

    private static String bridge(List<Ir.Lifted> lifted, List<Emitted.Method> methods, List<Fn> fns, List<Heap> heaps, ObjectTypes objects) throws EmitException {
        StringBuilder out = new StringBuilder();
        out.append("import AchatesExec\nimport Funs\n\n").append(GENERATED).append('\n');
        for (Ir.ClassRecord c : objects.ordered) {
            String cls = ObjectTypes.name(c.name());
            if (c.isSealed()) {
                out.append("\n-- ").append(LeanNames.comment(c.name())).append("\ndef ").append(cls).append(".«#fmt» : _root_.Bridge.Fmt :=\n")
                        .append("  _root_.Bridge.Fmt.node ").append(LeanNames.literal(c.name())).append('\n');
                List<String> variants = objects.trees.variants(c.name());
                for (int k = 0; k < variants.size(); k++) {
                    String variant = variants.get(k);
                    String tag = "_root_." + cls + ".«#T».«#v" + k + "»";
                    out.append(k == 0 ? "    [ ⟨" : "    , ⟨").append(LeanNames.literal(variant)).append(", _root_.").append(ObjectTypes.name(variant)).append(".«#fmt», ")
                            .append("(fun v => match v with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (").append(tag).append(" value)), ")
                            .append("(fun v => match v with");
                    for (int j = 0; j < variants.size(); j++) {
                        out.append(" | _root_.").append(cls).append(".«#T».«#v").append(j).append("» ").append(j == k ? "value" : "_")
                                .append(" => ").append(j == k ? "_root_.Option.some (_root_.Option.some value)" : "_root_.Option.none");
                    }
                    out.append(")⟩\n");
                }
                out.append("    ]\n");
                continue;
            }
            out.append("\n-- ").append(LeanNames.comment(c.name())).append("\ndef ").append(cls).append(".«#fmt» : _root_.Bridge.Fmt :=\n")
                    .append("  _root_.Bridge.Fmt.obj ").append(LeanNames.literal(c.name())).append(" _root_.").append(cls).append(".«#zero»");
            if (c.fields().isEmpty()) {
                out.append(" []\n");
            } else {
                out.append('\n');
                for (int k = 0; k < c.fields().size(); k++) {
                    Ir.FieldRecord f = c.fields().get(k);
                    String field = ObjectTypes.field(f.name());
                    out.append(k == 0 ? "    [ ⟨" : "    , ⟨").append(LeanNames.literal(f.name())).append(", ")
                            .append(format(Ir.Type.valueOf(f.type()))).append(", fun c => c.").append(field)
                            .append(", fun c v => { c with ").append(field).append(" := v }⟩\n");
                }
                out.append("    ]\n");
            }
        }
        for (int i = 0; i < lifted.size(); i++) {
            Ir.Lifted m = lifted.get(i);
            if (m.marker().isPresent()) continue; // callable helper, no bridge or harness input
            String fn = methods.get(i).leanName();
            StringBuilder call = new StringBuilder(LeanNames.ROOT).append(fn);
            if (fns.get(i).fuel) {
                call.append(' ').append(LeanNames.ROOT).append(FUEL_NAME);
            } else if (fns.get(i).unit) {
                call.append(" ()");
            }
            boolean ctor = ObjectTypes.constructor(m);
            int first = ctor ? 1 : 0;
            if (ctor) {
                call.append(" (_root_.Option.some _root_.").append(ObjectTypes.name(LeanNames.split(m.id()).cls())).append(".«#zero»)");
            }
            String proj = "";
            for (int k = first; k < m.ordinaryParams().size(); k++) {
                call.append(' ').append(ARGS).append(proj).append(".1");
                proj += ".2";
            }
            out.append("\n-- ").append(LeanNames.comment(m.id())).append(": one input line to one output line.\n");
            out.append("def ").append(fn).append('.').append(ENTRY).append(" : ").append(LeanNames.ROOT).append("Bridge.Entry :=\n");
            String binder = m.ordinaryParams().size() == first ? "_" : ARGS; // a method without parameters does not read the product
            List<Heap.RootVar> written = heaps.get(i).written;
            boolean object = ctor || m.ret().type() instanceof Ir.ClassType
                    || m.ordinaryParams().stream().anyMatch(p -> p.type() instanceof Ir.ClassType);
            if (object) {
                List<String> params = new ArrayList<>();
                for (int k = first; k < m.ordinaryParams().size(); k++) params.add(format(m.ordinaryParams().get(k).type()));
                List<String> writes = new ArrayList<>();
                for (Heap.RootVar w : written) writes.add(format(w.type()));
                String args = "_root_.Bridge.ArgsF [" + String.join(", ", params) + "]";
                String result = ctor ? "_root_." + ObjectTypes.name(LeanNames.split(m.id()).cls()) + ".«#fmt»" : m.ret().type() == Ir.Type.V ? null : format(m.ret().type());
                String ret = result == null ? "_root_.Option.none" : "(_root_.Option.some " + result + ")";
                out.append("  fun ").append(LINE).append(" => _root_.Bridge.respondF [").append(String.join(", ", params))
                        .append("] ").append(ret).append(" [").append(String.join(", ", writes)).append("] (fun (").append(binder)
                        .append(" : ").append(args).append(") => ").append(call).append(") ").append(LINE).append('\n');
                continue;
            }
            if (written.isEmpty() && plain(m)) {
                // `int`, `long` and `boolean` parameters, a result of one of those or none: the layer that is chosen by the Lean type (M1)
                StringBuilder product = new StringBuilder();
                for (Ir.Param p : m.ordinaryParams()) {
                    product.append(leanType(p.type())).append(" × ");
                }
                product.append(LeanNames.ROOT).append("Unit");
                out.append("  fun ").append(LINE).append(" => ").append(LeanNames.ROOT).append("Bridge.respond (fun (")
                        .append(binder).append(" : ").append(product).append(") => ").append(call).append(") ").append(LINE)
                        .append('\n');
                continue;
            }
            // Anything else: the layer that is chosen by the format types (`Bridge.respondOn`), which tells a `short` from a `char` and has arrays.
            List<String> params = new ArrayList<>();
            for (Ir.Param p : m.ordinaryParams()) {
                params.add(formatType(p.type()));
            }
            List<String> writes = new ArrayList<>();
            for (Heap.RootVar w : written) {
                writes.add(formatType(w.type()));
            }
            String args = LeanNames.ROOT + "Bridge.Args [" + String.join(", ", params) + "]";
            String ret = m.ret().type() == Ir.Type.V ? LeanNames.ROOT + "Option.none" : "(" + LeanNames.ROOT + "Option.some " + formatType(m.ret().type()) + ")";
            out.append("  fun ").append(LINE).append(" => ").append(LeanNames.ROOT).append("Bridge.respondOn [").append(String.join(", ", params))
                    .append("] ").append(ret).append(" [").append(String.join(", ", writes)).append("] (fun (").append(binder).append(" : ")
                    .append(args).append(") => ").append(call).append(") ").append(LINE).append('\n');
        }
        return out.toString();
    }

    /** Whether the method crosses the boundary through {@code Bridge.respond}: parameters and result among {@code Z}, {@code I}, {@code J} (and {@code V}). */
    private static boolean plain(Ir.Lifted m) {
        for (Ir.Param p : m.ordinaryParams()) {
            if (p.type() != Ir.Type.Z && p.type() != Ir.Type.I && p.type() != Ir.Type.J) {
                return false;
            }
        }
        Ir.Type r = m.ret().type();
        return r == Ir.Type.Z || r == Ir.Type.I || r == Ir.Type.J || r == Ir.Type.V;
    }

    /** A generated object format or a format of M3 lifted to the compiled layer. */
    private static String format(Ir.Type t) throws EmitException {
        if (t instanceof Ir.ClassType c) return "_root_." + ObjectTypes.name(c.name()) + ".«#fmt»";
        return "(_root_.Bridge.Ty.fmt " + formatType(t) + ")";
    }

    /** The type of the value format ({@code Bridge.Ty}, docs/value-format.md) that stands for an IR type. */
    private static String formatType(Ir.Type t) {
        return switch (t) {
            case Ir.Prim p -> LeanNames.ROOT + "Bridge.Ty." + switch (p) {
                case Z -> "bool";
                case B -> "byte";
                case S -> "short";
                case C -> "char";
                case I -> "int";
                case J -> "long";
                case V -> throw new IllegalStateException("internal: V is no type of a value");
            };
            case Ir.ArrayType a -> "(" + LeanNames.ROOT + "Bridge.Ty.arr " + formatType(a.element()) + ")";
            case Ir.ClassType c -> throw new IllegalStateException("internal: an object format must use Bridge.Fmt, " + c.descriptor());
        };
    }

    /** The binder of the argument product, the binder of the line, and the component of the entry's name: each holds
     * a {@code #}, which no component of a name from the IR can (ir-spec 2.2), so no name of the program can equal or
     * hide them. */
    private static final String ARGS = LeanNames.OPEN + "#a" + LeanNames.CLOSE;

    private static final String LINE = LeanNames.OPEN + "#l" + LeanNames.CLOSE;
    private static final String ENTRY = LeanNames.OPEN + "#call" + LeanNames.CLOSE;

    private static String main(List<Emitted.Method> methods) {
        StringBuilder out = new StringBuilder();
        out.append("import AchatesExec\nimport Bridge\nimport Ir\n\n").append(GENERATED).append('\n');
        String r = LeanNames.ROOT;
        out.append("\ndef registry : ").append(r).append("List (").append(r).append("String × ").append(r)
                .append("Bridge.Entry) :=\n");
        if (methods.isEmpty()) {
            out.append("  []\n");
        } else {
            for (int i = 0; i < methods.size(); i++) {
                Emitted.Method m = methods.get(i);
                out.append(i == 0 ? "  [ (" : "  , (").append(LeanNames.literal(m.id())).append(", ").append(r)
                        .append(m.leanName()).append('.').append(ENTRY).append(")\n");
            }
            out.append("  ]\n");
        }
        out.append("\ndef main (args : ").append(r).append("List ").append(r).append("String) : ").append(r).append("IO ")
                .append(r).append("UInt32 :=\n  match args with\n")
                .append("  | [\"--sem\", \"print\"] => do\n")
                .append("    let out ← ").append(r).append("IO.getStdout\n")
                .append("    out.putStr (").append(r).append("Sem.Ir.canonical ").append(r).append("Ir.doc)\n")
                .append("    return 0\n")
                .append("  | \"--sem\" :: \"run\" :: rest =>\n")
                .append("    ").append(r).append("Bridge.serve (").append(r).append("Ir.entries.map fun e =>\n")
                .append("      (e.1, ").append(r).append("Sem.entry ").append(r).append("Ir.doc e.1 e.2.1)) rest\n")
                .append("  | _ => ").append(r).append("Bridge.serve ").append(r).append("registry args\n");
        return out.toString();
    }

    /** Backstops: what D7 and the naming rules promise about the text, checked on the text. */
    static void check(Map<String, String> files) throws EmitException {
        Set<String> allowed = new HashSet<>(Set.of(("AchatesExec " + PACKAGE_MODULES).split(" ")));
        achates.ir.JdkModels.admitted().forEach(row -> allowed.add(row.module()));
        for (Map.Entry<String, String> f : files.entrySet()) {
            String text = f.getValue();
            if (!text.endsWith("\n") || text.endsWith("\n\n") || text.indexOf('\r') >= 0) {
                throw new EmitException("internal: " + f.getKey() + " does not end with exactly one newline");
            }
            if (f.getKey().equals(ExternalTemplate.FILE)) {
                for (String line : text.split("\n")) {
                    if (!line.isBlank() && !line.startsWith("--")) throw new EmitException("internal: external template is not comment-only");
                }
                continue;
            }
            if (LeanNames.holdsForbidden(text)) {
                throw new EmitException("internal: " + f.getKey() + " holds a word that generated code must not hold"
                        + " (docs/decisions.md D7)");
            }
            if (LeanNames.holdsFoldingLetter(text)) {
                throw new EmitException("internal: " + f.getKey() + " holds a letter that a case-insensitive grep may take"
                        + " for an ASCII one (docs/decisions.md M1-T6 item 5)");
            }
            for (String line : text.split("\n", -1)) {
                if (!line.startsWith("import ")) continue;
                boolean importAllowed = f.getKey().equals("Tv.lean")
                        ? Set.of("import AchatesProof", "import Ir", "import Funs").contains(line)
                        : allowed.contains(line.substring("import ".length()))
                            || f.getKey().equals("Ir.lean") && line.equals("import AchatesExec.Sem");
                if (!importAllowed) {
                    throw new EmitException("internal: " + f.getKey() + " has the import '" + line + "'");
                }
            }
        }
    }

    // ---- one method ------------------------------------------------------------------------------------------------

    /** The Lean type of a value of IR type {@code t} (docs/naming.md, "Arrays (M3)"): an array local is a reference, which can be `none`. */
    static String leanType(Ir.Type t) {
        return switch (t) {
            case Ir.Prim p -> LeanNames.ROOT + switch (p) {
                case Z -> "Bool";
                case B -> "JByte";
                case S -> "JShort";
                case C -> "JChar";
                case I -> "JInt";
                case J -> "JLong";
                case V -> "Unit";
            };
            case Ir.ArrayType a -> LeanNames.ROOT + "JArrayRef " + paren(leanType(a.element()));
            case Ir.ClassType c -> LeanNames.ROOT + "Option " + LeanNames.ROOT + ObjectTypes.typeName(c.name()) + ".«#T»";
        };
    }

    /** {@code type} as one argument of an application: in parentheses when it is one. */
    static String paren(String type) {
        return type.contains(" ") ? "(" + type + ")" : type;
    }

    /** The Lean spellings of the variables of one method: the parameters, the locals, the temporaries of divisions. */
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
        String bind(String irName) throws EmitException {
            String base = LeanNames.CAPTURED.contains(irName) ? irName + "_"
                    : LeanNames.CONSTRUCTORS.contains(irName) || irName.matches("#v[0-9]+") ? LeanNames.constructorSpelling(irName) : irName;
            String s = unique(base);
            spelling.put(irName, s);
            return s;
        }

        /** A new temporary: {@code base} and the smallest number from 1 that gives a free spelling. */
        String fresh(String base) throws EmitException {
            // A number that was taken stays taken (spellings only grow), so resuming after the last one used gives the
            // smallest free number, without scanning from 1 for each of thousands of divisions.
            for (int n = lastTemp.getOrDefault(base, 0) + 1; ; n++) {
                String s = LeanNames.component(base + n, method);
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

        private String unique(String base) throws EmitException {
            String cand = base;
            while (true) {
                String s = LeanNames.component(cand, method);
                if (spellings.add(s)) {
                    return s;
                }
                cand = cand + "_";
            }
        }
    }
}
