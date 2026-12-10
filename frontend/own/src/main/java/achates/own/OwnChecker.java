package achates.own;

import achates.ir.Ir;
import achates.ir.IrException;
import achates.ir.IrReader;
import achates.ir.IrWriter;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.SortedMap;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.concurrent.atomic.AtomicReference;

/**
 * The checker of {@code docs/ownership.md}: {@code achates check ir.json --out manifest.json} as a library (PLAN §6.5; the command is M3-T3c's).
 *
 * <p>An IR document goes in and is validated first (section 1: the reader of {@code frontend/ir} runs the validator of {@code docs/ir-spec.md}
 * section 10 and refuses an invalid document with its messages). Each lifted method is judged by {@link MethodAnalysis} (sections 4 to 6); the
 * methods of {@code S}, those with no reason of their own, are cut down to the largest subset {@code S*} that is closed under the callees (section 8,
 * "Callees"); the accepted methods get the Lean name of {@link FunctionNames}; and the manifest and the resolutions are the result.
 *
 * <p>The analysis recurses with the nesting of the statements, so it runs on a thread of its own with a large stack; a method that goes past
 * {@link MethodAnalysis#MAX_DEPTH} levels or {@link MethodAnalysis#MAX_STEPS} judged statements is an {@link OwnException} (section 1, "Limits").
 */
public final class OwnChecker {
    private OwnChecker() {}

    /** The stack of the thread that runs the analysis: {@link MethodAnalysis#MAX_DEPTH} levels need about a fifth of it. */
    private static final long STACK_BYTES = 1L << 29;

    /**
     * A read-only snapshot of the checker's type classes ({@code docs/ownership.md} section 3), without judging any methods or writing a manifest.
     * Pass all the class records of one validated IR document ({@code doc.classes()}), including open classes and subclasses that no method names.
     * The records must describe the same analysed world as the checker's document; this query does not validate a document or establish that its
     * class set is complete ({@code docs/ir-spec.md} 2.6). It uses the same classifier as {@link #check(Ir.Document)}.
     *
     * @throws IllegalArgumentException two records have the same binary class name
     */
    public static TypeClasses classify(List<Ir.ClassRecord> classes) {
        List<Ir.ClassRecord> records = List.copyOf(classes);
        Set<String> names = new HashSet<>();
        for (Ir.ClassRecord c : records) {
            if (!names.add(c.name())) {
                throw new IllegalArgumentException("the class " + c.name() + " has two records");
            }
        }
        return new TypeClasses(records);
    }

    /**
     * Checks the IR document in {@code irBytes}.
     *
     * @throws IrException the document is not valid ({@code docs/ir-spec.md} section 10); no manifest
     * @throws OwnException a name that {@code docs/naming.md} refuses, or a limit of the analysis; no manifest
     */
    public static Checked check(byte[] irBytes) throws IrException, OwnException {
        Ir.Document doc = IrReader.read(irBytes);
        return onBigStack(() -> run(doc, irBytes));
    }

    /**
     * Checks a document that was built in memory, as the bytes {@link IrWriter} writes for it: the checker reads what it judges back through the
     * validator, so a record that no document could have is refused as an invalid document and is never judged.
     */
    public static Checked check(Ir.Document doc) throws IrException, OwnException {
        return check(IrWriter.write(doc));
    }

    // ---- the document ------------------------------------------------------------------------------------------------------

    private static Checked run(Ir.Document doc, byte[] irBytes) throws OwnException {
        TypeClasses classes = new TypeClasses(doc.classes());
        Map<String, Ir.Lifted> lifted = new LinkedHashMap<>();
        Set<String> recorded = new HashSet<>();
        for (Ir.Method m : doc.methods()) {
            recorded.add(m.id());
            if (m instanceof Ir.Lifted l) {
                lifted.put(l.id(), l);
            }
        }
        // Each lifted method: what the IR says without analysis, then its own judgement.
        Map<String, Scan> scans = new HashMap<>();
        Map<String, MethodAnalysis.Judgement> judged = new HashMap<>();
        Map<String, List<Ir.Reason>> own = new HashMap<>();
        Map<String, Summary> summaries = new HashMap<>();
        Map<String, MethodAnalysis.Budget> budgets = new HashMap<>();
        for (Ir.Lifted l : lifted.values()) {
            Map<String, Ir.Type> types = Scan.typesOf(l);
            Scan scan = Scan.of(l, types, classes);
            scans.put(l.id(), scan);
            summaries.put(l.id(), Summary.EMPTY);
            budgets.put(l.id(), new MethodAnalysis.Budget(MethodAnalysis.MAX_STEPS));
            List<Ir.Reason> typeReasons = MethodAnalysis.unsupportedTypes(l, classes, scan.constClasses);
            if (!typeReasons.isEmpty()) {
                // The type of an open class (section 3): the flow analysis would mean nothing over it, so these are the method's reasons.
                own.put(l.id(), typeReasons);
            }
        }
        Map<String, Set<Ir.FieldKey>> staticReads = CallGraph.staticReads(scans);
        staticReads.forEach((id, keys) -> summaries.put(id, new Summary(Set.of(), Set.of(), keys)));
        try {
            for (List<String> component : CallGraph.components(lifted.keySet(), scans)) {
                boolean changed;
                do {
                    changed = false;
                    for (String id : component) {
                        // No flow analysis of an open class, as in M3 and M4-T1d; its callers leave S* below.
                        if (own.containsKey(id)) {
                            continue;
                        }
                        Ir.Lifted l = lifted.get(id);
                        MethodAnalysis.Judgement j = MethodAnalysis.judge(l, Scan.typesOf(l), scans.get(id).allocations, classes,
                                lifted, summaries, budgets.get(id), MethodAnalysis.MAX_DEPTH);
                        Summary before = summaries.get(id);
                        Summary after = before.union(j);
                        changed |= !before.equals(after);
                        summaries.put(id, after);
                        judged.put(id, j);
                    }
                } while (changed);
            }
            // Open types already reject the method, but do not suppress the class-flow reasons of section 3 / 5.1.
            // Use the finite class-flow pass: recursive open fields have no finite ownership paths.
            // No ownership facts or summary of an open method can enter S*.
            for (Ir.Lifted l : lifted.values()) {
                if (judged.containsKey(l.id())) {
                    continue;
                }
                var reasons = new java.util.TreeSet<>(Reasons.ORDER);
                reasons.addAll(own.get(l.id()));
                reasons.addAll(MethodAnalysis.classFlowReasons(l, Scan.typesOf(l), classes, lifted,
                        budgets.get(l.id()), MethodAnalysis.MAX_DEPTH));
                own.put(l.id(), new ArrayList<>(reasons));
            }
        } catch (MethodAnalysis.LimitException e) {
            throw new OwnException(e.getMessage() + " (docs/ownership.md section 1, \"Limits\"): no manifest");
        }
        // Reasons and resolutions come only from the final round; summaries keep everything any round found.
        for (var result : judged.entrySet()) {
            MethodAnalysis.Judgement j = result.getValue();
            Summary s = summaries.get(result.getKey());
            result.setValue(new MethodAnalysis.Judgement(j.reasons(), s.reads(), s.writes(), j.facts()));
            own.put(result.getKey(), new ArrayList<>(j.reasons()));
        }
        for (Ir.Lifted l : lifted.values()) {
            if (objectMethod(l)) {
                own.get(l.id()).add(Reasons.of("OBJECT_METHOD", Optional.empty()));
                own.get(l.id()).sort(Reasons.ORDER);
            }
        }
        Set<String> closedWorld = CallGraph.closedWorld(scans);
        Set<String> terminals = new HashSet<>();
        for (var row : achates.ir.JdkModels.admitted()) {
            if (!recorded.contains(row.id())) terminals.add(row.id());
        }
        Set<String> inS = new HashSet<>();
        for (String id : lifted.keySet()) {
            if (own.get(id).isEmpty()) {
                inS.add(id);
            }
        }
        Set<String> withTerminals = new HashSet<>(inS);
        withTerminals.addAll(terminals);
        Set<String> accepted = closure(withTerminals, scans);
        Map<String, List<String>> externals = externalClosure(scans, terminals);

        // The names of the accepted methods, from the whole document.
        Map<String, String> leanNames = FunctionNames.of(doc, accepted);

        List<Manifest.Entry> entries = new ArrayList<>();
        SortedMap<String, MethodResolution> resolutions = new TreeMap<>();
        SortedMap<String, Checked.Callable> callable = new TreeMap<>();
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Refused r) {
                entries.add(new Manifest.Rejected(r.id(), r.reasons())); // copied as the lifter wrote them
                continue;
            }
            Ir.Lifted l = (Ir.Lifted) m;
            if (accepted.contains(l.id())) {
                MethodAnalysis.Judgement j = judged.get(l.id());
                Manifest.Accepted base = entry(l, leanNames.get(l.id()), scans.get(l.id()), j, classes, closedWorld.contains(l.id()), !staticReads.get(l.id()).isEmpty());
                callable.put(l.id(), new Checked.Callable(base.lean(), base.writes(), base.assumes()));
                resolutions.put(l.id(), new MethodResolution(l.id(), j.facts()));
                if (l.marker().isPresent()) {
                    entries.add(new Manifest.Rejected(l.id(), List.of(Reasons.of("UNSUPPORTED_TYPE", l.marker().orElseThrow().type().descriptor(), Optional.empty()))));
                    continue;
                }
                entries.add(new Manifest.Accepted(base.id(), base.lean(), base.reads(), base.writes(), base.returns(), base.assumes(),
                        externals.get(l.id()), base.callees().stream().filter(id -> !terminals.contains(id)).toList(), base.hazards()));
            } else if (l.marker().isPresent()) {
                Set<Ir.Reason> reasons = new TreeSet<>(Reasons.ORDER);
                reasons.addAll(own.get(l.id()));
                reasons.addAll(closureReasons(scans.get(l.id()), accepted));
                reasons.add(Reasons.of("UNSUPPORTED_TYPE", l.marker().orElseThrow().type().descriptor(), Optional.empty()));
                entries.add(new Manifest.Rejected(l.id(), new ArrayList<>(reasons)));
            } else if (inS.contains(l.id())) {
                entries.add(new Manifest.Rejected(l.id(), closureReasons(scans.get(l.id()), accepted)));
            } else {
                entries.add(new Manifest.Rejected(l.id(), own.get(l.id())));
            }
        }
        SortedMap<String, Checked.ClassKind> typeClasses = new TreeMap<>();
        doc.classes().forEach(c -> typeClasses.put(c.name(), Checked.ClassKind.valueOf(classes.kind(c.name()).name())));
        Checked initial = new Checked(new Manifest(sha256(irBytes), entries), resolutions, typeClasses, callable);
        return fixpointBlocks(doc, initial, accepted, scans, inS, own);
    }

    /** One refusal pass: removing functions cannot enlarge a surviving strongly connected block. */
    private static Checked fixpointBlocks(Ir.Document doc, Checked initial, Set<String> accepted, Map<String, Scan> scans,
                                         Set<String> inS, Map<String, List<Ir.Reason>> own) throws OwnException {
        SortedMap<String, FixpointCheck.Block> blocks = FixpointCheck.counts(doc, initial, scans);
        Map<String, List<Ir.Reason>> oversized = new HashMap<>();
        for (FixpointCheck.Block block : blocks.values()) {
            if (block.within()) continue;
            Ir.Reason reason = Reasons.of("FIXPOINT_BLOCK", block.first() + ": n=" + block.n() + ", R=" + block.references()
                    + ", N=" + block.nodes() + ", Q=" + block.q() + ", P=" + block.p() + ", A=" + block.a(), java.util.Optional.empty());
            for (FixpointCheck.Function f : block.functions()) {
                oversized.computeIfAbsent(f.method(), k -> new ArrayList<>()).add(reason);
            }
        }
        if (oversized.isEmpty()) {
            return new Checked(initial.manifest(), initial.resolutions(), initial.classes(), initial.callable(), blocks);
        }
        Set<String> markers = new HashSet<>();
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Lifted l && l.marker().isPresent()) markers.add(l.id());
        }
        Set<String> survivors = new HashSet<>(accepted);
        survivors.removeAll(oversized.keySet());
        survivors = closure(survivors, scans);
        List<Manifest.Entry> entries = new ArrayList<>();
        for (Manifest.Entry e : initial.manifest().methods()) {
            if (survivors.contains(e.id()) || !accepted.contains(e.id()) && !inS.contains(e.id()) && !markers.contains(e.id())) {
                entries.add(e);
                continue;
            }
            Set<Ir.Reason> reasons = new TreeSet<>(Reasons.ORDER);
            if (oversized.containsKey(e.id())) reasons.addAll(oversized.get(e.id()));
            else reasons.addAll(closureReasons(scans.get(e.id()), survivors));
            if (e instanceof Manifest.Rejected r) reasons.addAll(r.reasons());
            if (!accepted.contains(e.id())) reasons.addAll(own.getOrDefault(e.id(), List.of()));
            entries.add(new Manifest.Rejected(e.id(), new ArrayList<>(reasons)));
        }
        SortedMap<String, MethodResolution> resolutions = new TreeMap<>(initial.resolutions());
        SortedMap<String, Checked.Callable> callable = new TreeMap<>(initial.callable());
        resolutions.keySet().retainAll(survivors);
        callable.keySet().retainAll(survivors);
        Checked filtered = new Checked(new Manifest(initial.manifest().irSha256(), entries), resolutions, initial.classes(), callable);
        SortedMap<String, FixpointCheck.Block> remaining = FixpointCheck.counts(doc, filtered, scans);
        for (FixpointCheck.Block block : remaining.values()) {
            if (!block.within()) {
                throw OwnException.internal("internal: removing a method enlarged fixpoint block " + block.first(), new IllegalStateException());
            }
        }
        return new Checked(filtered.manifest(), resolutions, initial.classes(), callable, remaining);
    }

    /** KD4 is a signature rule, including private instances, with static lookalikes left to ordinary rules. */
    private static boolean objectMethod(Ir.Lifted method) {
        if (!method.hasReceiver()) return false;
        String signature = method.id().substring(method.id().indexOf('#') + 1);
        return signature.equals("equals(Ljava/lang/Object;)Z") || signature.equals("hashCode()I")
                || signature.equals("toString()Ljava/lang/String;");
    }

    /**
     * Section 8, "Callees": the accepted methods are the largest subset {@code S*} of {@code S} such that every callee of each member is in
     * {@code S*}. A method leaves when a callee has left, until nothing does; a cycle of methods that are all in {@code S} stays.
     */
    private static Set<String> closure(Set<String> inS, Map<String, Scan> scans) {
        Set<String> kept = new HashSet<>(inS);
        Map<String, List<String>> callers = new HashMap<>();
        Deque<String> out = new ArrayDeque<>();
        for (String id : inS) {
            if (!scans.containsKey(id)) continue; // fixed JDK terminals have no program-method entry
            for (String callee : scans.get(id).callees()) {
                callers.computeIfAbsent(callee, k -> new ArrayList<>()).add(id);
                if (!inS.contains(callee)) {
                    out.add(id);
                }
            }
        }
        while (!out.isEmpty()) {
            String id = out.poll();
            if (!kept.remove(id)) {
                continue;
            }
            out.addAll(callers.getOrDefault(id, List.of()));
        }
        return kept;
    }

    /** 5.2: fixed body dependencies and transitive lifted calls, dead calls included. Iterative propagation through cycles. */
    private static Map<String, List<String>> externalClosure(Map<String, Scan> scans, Set<String> terminals) {
        Map<String, Set<String>> sets = new HashMap<>();
        Map<String, List<String>> callers = new HashMap<>();
        Deque<String> pending = new ArrayDeque<>();
        for (var entry : scans.entrySet()) {
            Set<String> set = new TreeSet<>(Scan.BYTES);
            for (String target : entry.getValue().callees()) {
                if (terminals.contains(target)) set.addAll(achates.ir.JdkModels.lookup(target).closure());
                else callers.computeIfAbsent(target, k -> new ArrayList<>()).add(entry.getKey());
            }
            sets.put(entry.getKey(), set);
            if (!set.isEmpty()) pending.add(entry.getKey());
        }
        while (!pending.isEmpty()) {
            String id = pending.remove();
            for (String caller : callers.getOrDefault(id, List.of())) {
                if (sets.get(caller).addAll(sets.get(id))) pending.add(caller);
            }
        }
        Map<String, List<String>> out = new HashMap<>();
        sets.forEach((id, set) -> out.put(id, List.copyOf(set)));
        return out;
    }

    /** {@code UNKNOWN_EXTERNAL:<callee id>} at the line of each call whose callee is not accepted, a call in {@code ⊥} included. */
    private static List<Ir.Reason> closureReasons(Scan scan, Set<String> accepted) {
        Set<Ir.Reason> out = new TreeSet<>(Reasons.ORDER);
        for (Scan.Call c : scan.calls) {
            if (!accepted.contains(c.target())) {
                out.add(Reasons.of("UNKNOWN_EXTERNAL", c.target(), c.line()));
            }
        }
        return new ArrayList<>(out);
    }

    // ---- the entry ---------------------------------------------------------------------------------------------------------

    static Manifest.Accepted entry(Ir.Lifted l, String lean, Scan scan, MethodAnalysis.Judgement j, TypeClasses classes) {
        return entry(l, lean, scan, j, classes, false);
    }

    private static Manifest.Accepted entry(Ir.Lifted l, String lean, Scan scan, MethodAnalysis.Judgement j, TypeClasses classes, boolean closedWorld) {
        return entry(l, lean, scan, j, classes, closedWorld, !scan.staticReads.isEmpty());
    }

    private static Manifest.Accepted entry(Ir.Lifted l, String lean, Scan scan, MethodAnalysis.Judgement j, TypeClasses classes, boolean closedWorld, boolean extractedConstants) {
        boolean ctor = MethodAnalysis.isConstructor(l);
        List<String> reads = new ArrayList<>();
        List<String> writes = new ArrayList<>();
        List<String> refs = new ArrayList<>();
        List<String> narrow = new ArrayList<>();
        for (int k = 0; k < l.ordinaryParams().size(); k++) {
            Ir.Param p = l.ordinaryParams().get(k);
            // The receiver of a constructor is the object that it builds: the result, and in no list (section 8).
            boolean receiver = ctor && k == 0;
            if (p.type().isReference() && !receiver) {
                refs.add(p.name());
            }
            if (p.type() instanceof Ir.Prim q && q.isNarrow()) {
                narrow.add(p.name());
            }
            if (!receiver && j.reads().contains(k)) {
                reads.add(p.name());
            }
            if (!receiver && j.writes().contains(k)) {
                if (classes.isValueClass(p.type())) {
                    // An accepted method writes no object of a value class that it did not build (section 4, rule 4): a defect of the checker, never a verdict.
                    throw new IllegalStateException(l.id() + ": the parameter " + p.name() + " of a value class is written (docs/ownership.md section 8)");
                }
                writes.add(p.name());
            }
        }
        // `void` for a method with no result; `fresh` for a constructor (its result is the object that it builds) and for an array or an object of an owned
        // class (the checker accepts only a fresh one); `value` for a scalar and for an object of a value class (a copy of its tree).
        String kind = l.ret().type() == Ir.Type.V ? (ctor ? "fresh" : "void") : classes.isTracked(l.ret().type()) ? "fresh" : "value";
        return new Manifest.Accepted(l.id(), lean, reads, writes, new Manifest.Returns(kind, writes), assumes(refs, narrow, closedWorld, extractedConstants), List.of(),
                new ArrayList<>(scan.callees()), scan.hazardWords());
    }

    /**
     * The words of {@code docs/promise/assumptions.md} section 4, in the order of {@code docs/ownership.md} section 8: {@code nonnull(p)},
     * {@code unshared(p)} for every reference parameter, {@code disjoint(p, q)} for each pair in order, {@code in_range(p)} for every parameter of
     * type {@code Z}, {@code B}, {@code S} or {@code C}, then {@code clinit_ok}, {@code no_stack_overflow}, {@code no_oom}. A reference parameter is an
     * array or an object, {@code this} included and the receiver of a constructor not. {@code extracted_constants} is never listed before M5, and
     * {@code closed_world} precedes {@code no_stack_overflow} when the closure of the IR's callees has a {@code cha} call.
     */
    static List<String> assumes(List<String> refs, List<String> narrow) {
        return assumes(refs, narrow, false, false);
    }

    private static List<String> assumes(List<String> refs, List<String> narrow, boolean closedWorld, boolean extractedConstants) {
        List<String> as = new ArrayList<>();
        refs.forEach(n -> as.add("nonnull(" + n + ")"));
        refs.forEach(n -> as.add("unshared(" + n + ")"));
        for (int i = 0; i < refs.size(); i++) {
            for (int k = i + 1; k < refs.size(); k++) {
                as.add("disjoint(" + refs.get(i) + ", " + refs.get(k) + ")");
            }
        }
        narrow.forEach(n -> as.add("in_range(" + n + ")"));
        as.add("clinit_ok");
        if (extractedConstants) {
            as.add("extracted_constants");
        }
        if (closedWorld) {
            as.add("closed_world");
        }
        as.add("no_stack_overflow");
        as.add("no_oom");
        return as;
    }

    private static String sha256(byte[] bytes) {
        try {
            return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes));
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("SHA-256 is part of every Java runtime", e);
        }
    }

    // ---- the thread --------------------------------------------------------------------------------------------------------

    private interface Job<T> {
        T run() throws OwnException;
    }

    /**
     * Runs {@code job} on a thread with a large stack and gives back what it returns or throws. A stack that is still too small is an
     * {@link OwnException} in its crash form; where no thread of that size can be made (a memory limit), the job runs on the caller's.
     */
    private static <T> T onBigStack(Job<T> job) throws OwnException {
        AtomicReference<T> result = new AtomicReference<>();
        AtomicReference<Throwable> failure = new AtomicReference<>();
        Runnable task = () -> {
            try {
                result.set(job.run());
            } catch (StackOverflowError e) {
                failure.set(OwnException.internal("a method nests statements more deeply than the checker follows: no manifest", e));
            } catch (Throwable e) {
                failure.set(e);
            }
        };
        boolean started = false;
        Thread t = new Thread(null, task, "own-checker", STACK_BYTES);
        try {
            t.start();
            started = true;
        } catch (Throwable e) {
            // no thread of that stack size here: run on this one, with the stack of the caller
        }
        if (!started) {
            task.run();
        } else {
            try {
                t.join();
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                throw OwnException.internal("interrupted while checking", e);
            }
        }
        Throwable f = failure.get();
        if (f instanceof OwnException e) {
            throw e;
        }
        if (f instanceof RuntimeException e) {
            throw e;
        }
        if (f instanceof Error e) {
            throw e;
        }
        if (f != null) {
            throw new IllegalStateException(f);
        }
        return result.get();
    }
}
