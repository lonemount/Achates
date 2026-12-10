package achates.lift;

import achates.ir.Ir;
import achates.ir.IrError;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * The lifter: class files to an {@code achates-ir/0.1} document ({@code docs/ir-spec.md}; PLAN 3.1, 3.3, 6.1).
 *
 * <p>Each entry is a method id ({@code p.A#add(II)I}); the result has one record for each distinct entry, in the order of
 * section 2.1, and so does not depend on the order or repetition of the entries. A method in the M1 subset is lifted by
 * {@link Translator}; any other is a {@link Ir.Refused} record with every reason {@link Refusal} finds, never a partial body
 * and never an error that stops the other methods. The compiler is the caller's word: the lifter does not guess it.
 *
 * <p>{@link #lift} is the entry point of M1: straight-line methods, every branch and call refused. The entry points of M2
 * ({@link #liftBlocks}, {@link #liftDocument}) translate branches, switches and static calls into the block form for the
 * structurer and compute the run of {@code docs/ir-spec.md} 7.1 (the entries, with {@code closure} what they call, and which of
 * those have a model); {@link #liftDocument} is the document of {@code achates extract}.
 *
 * <p>The output is deterministic: equal class files, entries and compiler give equal documents. Before it returns, the
 * document is written in canonical form and read by the validator of {@code achates.ir}; a document that does not pass is
 * a {@link LiftFailure} (a bug of the lifter), not an answer.
 *
 * <p>Each public entry runs its work on an analysis thread of its own ({@link AnalysisThread}, L41's J1), and an entry called on
 * one runs there; a {@link VirtualMachineError} in the work is a {@link LiftFailure#internal} with the method's id (or the run's),
 * never a reason or a retry (J4).
 */
public final class Lifter {
    private Lifter() {}

    /** A method of a class: its id and its access flags ({@code Opcodes.ACC_*}). */
    public record MethodInfo(String id, int access) {
        public boolean isStatic() {
            return (access & Opcodes.ACC_STATIC) != 0;
        }

        /** Synthetic or bridge, which the implicit entry of {@code docs/fixture-format.md} section 4 excludes. */
        public boolean isSyntheticOrBridge() {
            return (access & (Opcodes.ACC_SYNTHETIC | Opcodes.ACC_BRIDGE)) != 0;
        }

        /** True for methods with no Code attribute (abstract, native): they cannot be entries (A2). */
        public boolean hasNoCode() {
            return (access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) != 0;
        }
    }

    /**
     * What the lifter lifts: the subset of {@link #M3} (static methods over arrays and the narrow types, as M2 and M3 define them) or the
     * subset of {@link #M4}, which adds objects (docs/ir-spec.md L30 to L38): class types, fields, constructors, a fresh exception, casts that cannot
     * throw, the comparison of a reference with {@code null}, the reasons for statics and the calls of L19 and L34. Entry points that do not
     * name a dialect use M4 (M4-T2a; decision "M4-plan", item 2: the lifter reaches {@code main} once, with the goldens of what it activates).
     * M3 remains explicit for historical documents and their tests.
     */
    public enum Dialect {
        M3,
        M4
    }

    /**
     * The methods of a class in class-file order. A method whose name does not fit the id grammar of 2.2 (a space in a name,
     * say) is left out, as it could not be an entry.
     */
    public static List<MethodInfo> methods(ClassPath classPath, String className) throws EntryException, LiftFailure, IOException {
        return AnalysisThread.run(className + "#*", () -> {
            byte[] bytes = World.find(classPath, className).orElseThrow(() -> new EntryException("class not found on the class path: " + className));
            ClassNode cn = read(className + "#*", bytes);
            List<MethodInfo> methods = new ArrayList<>();
            for (MethodNode mn : cn.methods) {
                String id = className + "#" + mn.name + mn.desc;
                if (MethodIds.parse(id).isPresent()) {
                    methods.add(new MethodInfo(id, mn.access));
                }
            }
            return methods;
        });
    }

    /**
     * Lifts the methods named by {@code entries}.
     *
     * @throws EntryException an entry is not a method id, or names a class or method that does not exist, or a method with no
     *     code (before any method is lifted)
     * @throws LiftFailure a class that the JVM's verifier rejects or that cannot be linked (before any method of it is given a
     *     body, {@link JvmVerifier}), or a class file on which two readings disagree, or a lifter bug, or a
     *     document that the writer or validator of {@code achates.ir} does not accept (a bug: no statement the translator
     *     writes is deeper than 64, L13, so depth is never the reason), or a {@link VirtualMachineError} of the tool's JVM
     *     (J4: an internal failure with the method's id, or the run's), or an interrupted wait for the analysis thread (J1)
     */
    public static Ir.Document lift(ClassPath classPath, Collection<String> entries, Ir.Compiler compiler) throws EntryException, LiftFailure, IOException {
        return lift(classPath, entries, compiler, List.of());
    }

    /** The historical straight-line API with the document's constants (2.7). Unused or missing records fail validation. */
    public static Ir.Document lift(ClassPath classPath, Collection<String> entries, Ir.Compiler compiler, List<Ir.Constant> constants)
            throws EntryException, LiftFailure, IOException {
        return AnalysisThread.run(AnalysisThread.label(entries), () -> liftM1(classPath, entries, compiler, constants));
    }

    private static Ir.Document liftM1(ClassPath classPath, Collection<String> entries, Ir.Compiler compiler, List<Ir.Constant> constants)
            throws EntryException, LiftFailure, IOException {
        Entries prepared = prepare(classPath, entries, compiler);
        World world = new World(classPath, false);
        for (Map.Entry<String, ClassNode> e : prepared.classes().entrySet()) {
            world.adopt(World.internal(e.getKey()), prepared.bytes().get(e.getKey()), e.getValue());
        }
        world.index(); // CF3 applies to the historical straight-line API too.
        JvmVerifier verifier = new JvmVerifier(world);
        KotlinFlags flags = new KotlinFlags(compiler);
        List<Ir.Method> methods = new ArrayList<>();
        for (Map.Entry<String, List<MethodIds.Parsed>> e : prepared.byClass().entrySet()) {
            for (MethodIds.Parsed p : e.getValue()) {
                Ir.Method method = liftMethod(p.id(), prepared.classes().get(e.getKey()), prepared.bytes().get(e.getKey()), find(prepared.classes().get(e.getKey()), p), compiler, verifier);
                methods.add(method instanceof Ir.Lifted lifted ? flags.apply(world.known(p.internalName()), lifted) : method);
            }
        }
        methods.sort(Comparator.comparing(Ir.Method::id, MethodIds::compareUtf8));
        Ir.Document doc = new Ir.Document(methods, List.of(), constants);
        validate(doc);
        return doc;
    }

    /**
     * Lifts the methods named by {@code entries} into the block form of {@code docs/ir-spec.md} 13.1 (rules L1 to L19), for the
     * structurer: the methods in the order of 2.1, each a {@link BlockForm.Lifted} or a {@link BlockForm.Refused}. Calls are
     * translated (L19), and a method whose callee has no model is refused with {@code UNKNOWN_EXTERNAL} (7.1); the run is the
     * entries alone, so a callee that is not an entry has no model. It is {@link #liftBlocks(ClassPath, Collection, Ir.Compiler,
     * boolean)} without the closure.
     *
     * @throws EntryException as {@link #lift}
     * @throws LiftFailure as {@link #lift}
     */
    public static List<BlockForm.Method> liftBlocks(ClassPath classPath, Collection<String> entries, Ir.Compiler compiler)
            throws EntryException, LiftFailure, IOException {
        return liftBlocks(classPath, entries, compiler, false);
    }

    /**
     * {@link #liftBlocks(ClassPath, Collection, Ir.Compiler)} for the run of 7.1: with {@code closure} the run holds, besides the
     * entries, every static method on the class path that a method of the run calls, transitively (a callee that is not found
     * there, or is not a static method with code of the class the instruction names, has no record). The usage errors, the
     * failures and the order of the checks are those of {@link #lift}: the scan with the reasons of section 7 (step 1 and step 2,
     * now a search over the control flow), the two analyses, the type rows of step 3 ({@link TypeRows}: asked before the JVM's verifier,
     * L12), the JVM's verifier (A6), the translation and then the callees (step 4, {@link Closure}).
     *
     * <p>The result is the lifter's part of the run. The structurer's verdict is part of {@code S0} too (7.1: an irreducible
     * method has no model), so a caller of such a method is lifted here and refused by {@link #liftDocument}, which applies it.
     *
     * @throws EntryException as {@link #lift}
     * @throws LiftFailure as {@link #lift}, and a class that a call names whose class file cannot be read
     */
    public static List<BlockForm.Method> liftBlocks(ClassPath classPath, Collection<String> entries, Ir.Compiler compiler, boolean closure)
            throws EntryException, LiftFailure, IOException {
        return liftBlocks(classPath, entries, compiler, closure, Dialect.M4);
    }

    /** {@link #liftBlocks(ClassPath, Collection, Ir.Compiler, boolean)} for the {@code dialect}. */
    public static List<BlockForm.Method> liftBlocks(ClassPath classPath, Collection<String> entries, Ir.Compiler compiler, boolean closure, Dialect dialect)
            throws EntryException, LiftFailure, IOException {
        return AnalysisThread.run(AnalysisThread.label(entries), () -> {
            List<BlockForm.Method> methods = new ArrayList<>();
            World world = new World(classPath, dialect == Dialect.M4);
            List<Closure.Candidate<BlockForm.Lifted>> checked = new ArrayList<>();
            for (Stage stage : candidates(classPath, entries, compiler, closure, world)) {
                var c = stage.candidate();
                checked.add(new Closure.Candidate<>(c.id(), c.compiler(), c.reasons(), stage.rangeLinks(world), c.body()));
            }
            for (Closure.Resolved<BlockForm.Lifted> r : Closure.resolve(checked)) {
                methods.add(r.modeled() ? r.body() : new BlockForm.Refused(Closure.refused(r)));
            }
            return List.copyOf(methods);
        });
    }

    /**
     * True on the analysis thread of a lift call (J1, L41): the work of an entry runs there, and so does the structurer that
     * {@link #liftDocument} is given. A structurer that would start a thread of its own for a deep method runs in place here instead,
     * so that the one stack J3 measures holds all of the call's work.
     */
    public static boolean onAnalysisThread() {
        return AnalysisThread.onAnalysisThread();
    }

    /**
     * J7 (L41): {@code units} of the work of a pass of the structurer whose work is superlinear in the method's N or L (its dominators
     * and its climbs up the loop forest), counted in A of the method whose structuring {@link #liftDocument} runs on this thread. On
     * any other thread, or outside a lift call, nothing is counted. Past M_A it throws the limit's failure, unchecked, which
     * {@link #liftDocument} gives as the method's {@link LiftFailure} whatever the structurer makes of it.
     */
    public static void countWork(long units) {
        Meter.counted(units);
    }

    /** What turns a method of the block form into a structured one: the structurer (section 13), which the caller supplies. */
    @FunctionalInterface
    public interface Structure<E extends Exception> {
        /** The structured method, or the refusal {@code IRREDUCIBLE_CFG}; the same id and compiler as {@code method}. */
        Ir.Method structure(BlockForm.Lifted method) throws E;
    }

    /**
     * The whole run of 7.1 as a document ({@code achates extract}): {@link #liftBlocks(ClassPath, Collection, Ir.Compiler,
     * boolean)}, each lifted method through {@code structure}, then {@code M*} over the verdicts of both (a method that the
     * structurer refuses is not in {@code S0}), the callers of what is not in {@code M*} refused with {@code UNKNOWN_EXTERNAL}, and
     * the document written and validated (a document that does not pass is a {@link LiftFailure}, as for {@link #lift}). A
     * method's record lists every reason that steps 1 to 4 find. {@code structure} is called once for each method that steps 1 and 2
     * and the type rows of step 3 accept, in the order of the ids: with its block form when the method is translated, and,
     * when it calls a callee that cannot have a model, with the form of {@link Translator#shape} (the statements of which are not
     * a document's: only the structurer's refusal of it, {@code IRREDUCIBLE_CFG}, is used, as the reason of step 3 beside the
     * callee's).
     *
     * @throws E what {@code structure} throws
     */
    public static <E extends Exception> Ir.Document liftDocument(ClassPath classPath, Collection<String> entries, Ir.Compiler compiler, boolean closure,
            Structure<E> structure) throws EntryException, LiftFailure, IOException, E {
        return liftDocument(classPath, entries, compiler, closure, structure, Dialect.M4);
    }

    /**
     * {@link #liftDocument(ClassPath, Collection, Ir.Compiler, boolean, Structure)} for the {@code dialect}. In the dialect of M4 the document also
     * has the member {@code classes}: the records of the class set of the lifted methods ({@link ClassSet}, 2.6).
     */
    public static <E extends Exception> Ir.Document liftDocument(ClassPath classPath, Collection<String> entries, Ir.Compiler compiler, boolean closure,
            Structure<E> structure, Dialect dialect) throws EntryException, LiftFailure, IOException, E {
        return AnalysisThread.<Ir.Document, E>run(AnalysisThread.label(entries), () -> documentOnThread(classPath, entries, compiler, closure, structure, dialect));
    }

    /** {@link #liftDocument(ClassPath, Collection, Ir.Compiler, boolean, Structure, Dialect)} on its analysis thread (J1). */
    private static <E extends Exception> Ir.Document documentOnThread(ClassPath classPath, Collection<String> entries, Ir.Compiler compiler, boolean closure,
            Structure<E> structure, Dialect dialect) throws EntryException, LiftFailure, IOException, E {
        World world = new World(classPath, dialect == Dialect.M4);
        List<Closure.Candidate<Ir.Lifted>> structured = new ArrayList<>();
        for (Stage stage : candidates(classPath, entries, compiler, closure, world)) {
            Closure.Candidate<BlockForm.Lifted> c = stage.candidate();
            BlockForm.Lifted asked = c.body() != null ? c.body() : stage.shape();
            if (asked == null) {
                structured.add(new Closure.Candidate<>(c.id(), c.compiler(), c.reasons(), c.links(), null));
                continue;
            }
            Ir.Method m = structured(stage.meter(), asked, structure);
            if (!m.id().equals(c.id()) || m.compiler() != c.compiler()) {
                throw new LiftFailure(c.id(), "the structurer returned the record of " + m.id() + " (" + m.compiler() + ")");
            }
            switch (m) {
                // A method that is not translated has no body to take from the structurer; its verdict is the reason it gives, if any.
                case Ir.Lifted l -> structured.add(new Closure.Candidate<>(c.id(), c.compiler(), c.reasons(), stage.rangeLinks(world), c.body() != null ? l : null));
                case Ir.Refused r -> {
                    List<Ir.Reason> all = new ArrayList<>(c.reasons());
                    all.addAll(r.reasons());
                    structured.add(new Closure.Candidate<>(c.id(), c.compiler(), Refusal.ordered(all), c.links(), null));
                }
            }
        }
        List<Ir.Method> methods = new ArrayList<>();
        for (Closure.Resolved<Ir.Lifted> r : Closure.resolve(structured)) {
            methods.add(r.modeled() ? r.body() : Closure.refused(r));
        }
        Ir.Document doc = new Ir.Document(methods, world.objects() ? ClassSet.records(world, methods, compiler) : List.of(), world.constants.records(methods));
        validate(doc);
        return doc;
    }

    /**
     * The structurer on {@code asked}, with the method's meter running again (J7): the structurer's superlinear passes count in its A
     * ({@link #countWork}). A count past its limit is the limit's failure, however the structurer reports it.
     */
    private static <E extends Exception> Ir.Method structured(Meter meter, BlockForm.Lifted asked, Structure<E> structure) throws LiftFailure, E {
        meter.resume();
        try {
            return structure.structure(asked);
        } catch (Exception | Error e) {
            LiftFailure limit = Meter.failure(e);
            if (limit != null) {
                throw limit;
            }
            throw e;
        } finally {
            meter.stop();
        }
    }

    /**
     * A method of the run after the lifter's part of steps 1 to 3: its {@link Closure.Candidate} and, for a method with no reason that
     * is not translated (a call whose callee cannot have a model), the {@code shape} that the structurer is asked about; null for
     * every other method. {@code meter} holds the counts of J7 of a method that steps 1 and 2 let through (null for any other), which
     * the structurer's work goes on adding to.
     */
    private record Stage(Closure.Candidate<BlockForm.Lifted> candidate, BlockForm.Lifted shape,
            List<Calls.Site> sites, Map<Integer, Ir.Call> calls, Meter meter) {
        /** L19(d) is asked only after the caller's complete step-3 verdict, on the original translated block form. */
        List<Closure.Link> rangeLinks(World world) throws LiftFailure {
            try {
                BlockForm.Lifted blocks = candidate.body() != null ? candidate.body() : shape;
                if (!world.objects() || blocks == null) {
                    return candidate.links(); // steps 1 to 3 already refused the caller
                }
                CallRanges ranges = new CallRanges(world, blocks, meter);
                Map<Integer, Calls.Site> byOffset = new HashMap<>();
                sites.forEach(s -> byOffset.put(s.at(), s));
                List<Closure.Link> checked = new ArrayList<>();
                for (Closure.Link link : candidate.links()) {
                    boolean linked = link.linked() && ranges.linked(byOffset.get(link.at()), calls.get(link.at()));
                    checked.add(new Closure.Link(link.callee(), link.at(), link.line(), linked, link.external()));
                }
                return List.copyOf(checked);
            } catch (RuntimeException | VirtualMachineError e) {
                LiftFailure limit = Meter.failure(e);
                throw limit != null ? limit : LiftFailure.internal(candidate.id(), "internal error: " + e, e);
            }
        }
    }

    /** A method of the run, scanned: its class, its code, the first scan's step-1 reasons and its calls. */
    private record Scanned(String id, ClassNode cn, MethodNode mn, Code code, List<Ir.Reason> reasons, List<Calls.Site> sites) {}

    /**
     * Steps 1 to 3 for every method of the run, and what step 4 needs of its calls: the candidates of {@link Closure}, in the order of
     * 2.1. The run is the entries and, with {@code closure}, the static methods they call, transitively (7.1); it is read in the
     * order of the ids, so that what fails first does not depend on the order of the entries.
     */
    private static List<Stage> candidates(ClassPath classPath, Collection<String> entries, Ir.Compiler compiler,
            boolean closure, World world) throws EntryException, LiftFailure, IOException {
        return candidates(classPath, entries, compiler, closure, world, Statics::writes);
    }

    /** The static-flow parameter (L38's flow, asked at step 3: J6) is the package-private seam for a crash that verified input cannot cause. */
    static List<Stage> candidates(ClassPath classPath, Collection<String> entries, Ir.Compiler compiler,
            boolean closure, World world, java.util.function.BiFunction<String, MethodNode, Statics.Writes> staticFlow)
            throws EntryException, LiftFailure, IOException {
        Entries prepared = prepare(classPath, entries, compiler);
        Map<String, ClassNode> classes = new HashMap<>(prepared.classes());
        Map<String, byte[]> bytes = new HashMap<>(prepared.bytes());
        for (Map.Entry<String, ClassNode> e : prepared.classes().entrySet()) {
            world.adopt(World.internal(e.getKey()), prepared.bytes().get(e.getKey()), e.getValue()); // every question about it is answered from the bytes that are translated
        }
        world.index(); // Adopted entry bytes are the same bytes the hierarchy and translator read.
        JvmVerifier verifier = new JvmVerifier(world);
        TreeMap<String, Scanned> run = new TreeMap<>(MethodIds::compareUtf8);
        Map<String, List<Ir.Reason>> earlyStores = new HashMap<>();
        TreeSet<String> todo = new TreeSet<>(MethodIds::compareUtf8);
        prepared.byClass().values().forEach(ps -> ps.forEach(p -> todo.add(p.id())));
        while (!todo.isEmpty()) {
            String id = todo.pollFirst();
            MethodIds.Parsed p = MethodIds.parse(id).orElseThrow();
            ClassNode cn = classes.get(p.className());
            MethodNode mn = find(cn, p);
            Scanned scanned;
            try {
                Code code = Code.read(id, bytes.get(p.className()), mn);
                Refusal.Leaders leaders = new Refusal.Leaders(id, code);
                List<Ir.Reason> scan = Refusal.scan(cn, mn, code, Refusal.Subset.BLOCKS, world);
                scanned = new Scanned(id, cn, mn, code, Refusal.classReason(cn, mn, scan, verifier), Calls.sites(code, cn, mn, world, leaders));
            } catch (RuntimeException | VirtualMachineError e) {
                throw LiftFailure.internal(id, "internal error: " + e, e);
            }
            run.put(id, scanned);
            if (closure) {
                for (Calls.Site site : scanned.sites()) {
                    MethodNode callee = site.unresolved() || (site.constructor() && !world.objectClass(site.owner()))
                            ? null : declared(world, classes, bytes, site);
                    if (callee != null && hasCode(callee) && ((callee.access & Opcodes.ACC_STATIC) != 0) != site.instance() && !run.containsKey(site.callee())) {
                        todo.add(site.callee());
                    }
                }
            }
        }

        // The run is fixed. The JVM verifies exactly the bytes that World read.
        List<Stage> out = new ArrayList<>();
        KotlinFlags flags = new KotlinFlags(compiler);
        for (Scanned u : run.values()) {
            Meter meter = null;
            try {
                List<Ir.Reason> reasons = world.objects()
                        ? Refusal.instructionClasses(u.cn(), u.mn(), u.code(), u.reasons(), world, verifier) : u.reasons();
                reasons = Refusal.unreachable(u.cn(), u.mn(), u.code(), Refusal.Subset.BLOCKS, reasons);
                BlockForm.Lifted body = null;
                BlockForm.Lifted shape = null;
                Map<Integer, Ir.Call> translatedCalls = Map.of();
                org.objectweb.asm.tree.analysis.Frame<org.objectweb.asm.tree.analysis.BasicValue>[] frames = null;
                if (reasons.isEmpty()) {
                    // Step 3's type rows read the analysis and are asked before the JVM's verifier is (L12): a method that a row refuses is
                    // refused on a class that HotSpot rejects too. What the analysis throws, and a disagreement with the StackMapTable, is a
                    // failure of the tool whatever the verifier says. L38's flow is asked here too, beside the type rows (J6): no method that
                    // steps 1 and 2 refuse is given it. J7: the method's size before the first analysis, and its two counts during them;
                    // L19(d)'s ranges below and the structurer (liftDocument) add their superlinear work to its A.
                    meter = Meter.start(u.id(), u.mn());
                    try {
                        frames = TypeAnalysis.analyze(u.id(), u.cn(), u.mn(), world);
                        TypeAnalysis.crossCheck(u.id(), u.cn(), u.mn(), frames, world);
                        reasons = TypeRows.reasons(u.id(), u.cn(), u.mn(), u.code(), frames, world);
                        if (world.objects()) {
                            List<Ir.Reason> rows = new ArrayList<>(reasons);
                            rows.addAll(Refusal.staticArrayWrites(u.cn(), u.mn(), u.code(), staticFlow));
                            reasons = Refusal.ordered(rows);
                        }
                    } finally {
                        meter.stop();
                    }
                    if (reasons.isEmpty()) {
                        // Only a method the scan and the type rows let through is given a body, and only if the JVM's verifier accepts its
                        // class (L12, A6).
                        verifier.require(u.id(), u.cn().name.replace('/', '.'), u.mn().name, u.mn().desc, (u.mn().access & Opcodes.ACC_STATIC) != 0);
                        // A call to a callee whose descriptor cannot have a model in this dialect is not translated: the
                        // method is out of M* whatever else is true of it (7.1). Step 3 still looks at its blocks (L19): the structurer is
                        // given their shape, and what it refuses is a reason of the method.
                        boolean translated = true;
                        for (Calls.Site site : u.sites()) {
                            translated &= site.modelable(world) && (!Markers.target(world, site.owner(), site.name(), site.desc())
                                    || Markers.callAllowed(u.id(), u.code(), u.code().indexAtOffset(site.at())));
                        }
                        Translator.Translation translation = Translator.translateBlocks(u.id(), compiler, u.cn(), u.mn(), u.code(), frames, world, !translated);
                        translatedCalls = translation.calls();
                        BlockForm.Method m = translation.method();
                        if (!(m instanceof BlockForm.Lifted l)) {
                            throw new LiftFailure(u.id(), "the translator refused a method whose stack entries the lifter accepted");
                        }
                        if (translated) {
                            body = flags.apply(world.known(u.cn().name), l);
                        } else {
                            shape = flags.apply(world.known(u.cn().name), l);
                        }
                    }
                }
                // L33, step 4: read every constructor in the class file, including those outside the run or already refused.
                // Cache once per class; scan and extraction share this pipeline and this instruction-only predicate.
                if (u.mn().name.equals("<init>") && world.objectClass(u.cn().name)) {
                    List<Ir.Reason> more = new ArrayList<>(reasons);
                    more.addAll(earlyStores.computeIfAbsent(u.cn().name, ignored -> EarlyStores.reasons(u.cn())));
                    reasons = Refusal.ordered(more);
                }
                List<Closure.Link> links = new ArrayList<>();
                for (Calls.Site site : u.sites()) {
                    if (site.unresolved()) {
                        List<Ir.Reason> more = new ArrayList<>(reasons);
                        more.add(new Ir.Reason("UNRESOLVED_DISPATCH", Optional.empty(), Optional.of(site.at()), Closure.line(site.line())));
                        reasons = Refusal.ordered(more);
                    }
                    if (site.suppressExternal()) {
                        continue;
                    }
                    Scanned callee = run.get(site.callee());
                    achates.ir.JdkModels.Row row = world.objects() && callee == null ? achates.ir.JdkModels.lookup(site.callee()) : null;
                    boolean external = row != null && !site.instance() && !site.itf();
                    if (external && row.arraycopy()) {
                        // L12/E2(3): only step 3 supplies analysis types. A caller refused by steps 1 or 2 has none.
                        // Read the frame at the original instruction, never a descriptor's Object.
                        external = false;
                        if (frames != null) {
                            int i = u.code().indexAtOffset(site.at());
                            var frame = frames[u.code().listIndex[i]];
                            if (frame != null && frame.getStackSize() >= 5) {
                                var srcValue = frame.getStack(frame.getStackSize() - 5);
                                var dstValue = frame.getStack(frame.getStackSize() - 3);
                                var src = srcValue == null ? null : srcValue.getType();
                                var dst = dstValue == null ? null : dstValue.getType();
                                boolean sn = src != null && src.equals(TypeAnalysis.NULL_TYPE);
                                boolean dn = dst != null && dst.equals(TypeAnalysis.NULL_TYPE);
                                var type = sn ? dst : src;
                                // Match E2's six descriptors directly, without parsing an unsupported type into the IR.
                                external = type != null && (sn || dn || type.equals(dst)) && switch (type.getDescriptor()) {
                                    case "[I", "[J", "[B", "[S", "[C", "[Z" -> true;
                                    default -> false;
                                };
                            }
                        }
                    }
                    // KU2: a table spelling alone grants no model to an analysed
                    // class, including one outside the run when --closure is off.
                    // CP/P2k establish the pinned bytes of a library platform owner.
                    if (external && !world.platform(site.owner())) {
                        external = false;
                    }
                    boolean linked = callee != null && site.modelable(world)
                            && (site.constructor() ? Linking.linkedConstructor(u.cn(), callee.cn(), callee.mn(), site.itf())
                                    : site.instance() ? Linking.linkedInstance(world, u.cn(), site)
                                    : Linking.linked(u.cn(), callee.cn(), callee.mn(), site.itf()));
                    linked = linked || external;
                    if (linked && site.opcode() == Opcodes.INVOKEINTERFACE && frames != null) {
                        int i = u.code().indexAtOffset(site.at());
                        var frame = frames[u.code().listIndex[i]];
                        var receiver = frame.getStack(frame.getStackSize() - org.objectweb.asm.Type.getArgumentTypes(site.desc()).length - 1).getType();
                        linked = receiver != null && receiver.getSort() == org.objectweb.asm.Type.OBJECT
                                && world.objectClass(receiver.getInternalName()) && !world.mayBeInterface(receiver.getInternalName())
                                && world.assignable(receiver.getInternalName(), site.referenceOwner()) == World.Tri.YES;
                    }
                    if (linked && Markers.target(world, site.owner(), site.name(), site.desc())) {
                        linked = Markers.callAllowed(u.id(), u.code(), u.code().indexAtOffset(site.at()));
                    }
                    links.add(new Closure.Link(site.callee(), site.at(), site.line(), linked, external));
                }
                out.add(new Stage(new Closure.Candidate<>(u.id(), compiler, reasons, links, body), shape, u.sites(), translatedCalls, meter));
            } catch (RuntimeException | VirtualMachineError e) {
                LiftFailure limit = Meter.failure(e);
                throw limit != null ? limit : LiftFailure.internal(u.id(), "internal error: " + e, e);
            }
        }
        return out;
    }

    /**
     * The method that the class named by {@code site} declares with the callee's name and descriptor, or null when the class is not on
     * the class path or declares none (L19: nowhere else; a superclass is not searched). The class is read once, and its file must
     * say that it is the class asked for, as for an entry. In the world of M4 a class that is not an analysed class (a platform class, or one
     * that the IR cannot write) declares no callee of the run, whether or not its class file is on the class path (7.1).
     */
    private static MethodNode declared(World world, Map<String, ClassNode> classes, Map<String, byte[]> bytes, Calls.Site site) throws LiftFailure {
        String className = site.owner().replace('/', '.');
        ClassNode cn = classes.get(className);
        if (cn == null) {
            if (world.objects() && (!world.analysed(site.owner()) || !world.canWrite(site.owner()))) {
                return null;
            }
            World.Known known = world.classFile(site.owner(), site.callee());
            if (known == null) {
                return null;
            }
            cn = known.node();
            classes.put(className, cn);
            bytes.put(className, known.bytes());
        }
        MethodNode match = null;
        for (MethodNode mn : cn.methods) {
            if (mn.name.equals(site.name()) && mn.desc.equals(site.desc())) {
                if (match != null) {
                    throw new LiftFailure(site.callee(), "the class has two methods of this name and descriptor");
                }
                match = mn;
            }
        }
        return match;
    }

    /** A method with a Code attribute: not abstract or native. */
    private static boolean hasCode(MethodNode mn) {
        return (mn.access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) == 0 && mn.instructions.size() > 0;
    }

    /** The entries of a run, grouped by class, with each class read once: {@link #prepare}'s result. */
    private record Entries(Map<String, List<MethodIds.Parsed>> byClass, Map<String, ClassNode> classes, Map<String, byte[]> bytes) {}

    /** The usage errors, for every entry, before any lifting; then the classes of the entries. */
    private static Entries prepare(ClassPath classPath, Collection<String> entries, Ir.Compiler compiler) throws EntryException, LiftFailure, IOException {
        Objects.requireNonNull(compiler, "the compiler is the caller's word; the lifter does not guess it");
        if (entries.isEmpty()) {
            throw new EntryException("no entry: a document has at least one method");
        }
        Set<String> distinct = new LinkedHashSet<>(entries);
        Map<String, List<MethodIds.Parsed>> byClass = new TreeMap<>();
        for (String entry : distinct) {
            MethodIds.Parsed p = MethodIds.parse(entry)
                    .orElseThrow(() -> new EntryException("not a method id: '" + entry + "' (expected <class>#<name><descriptor>, docs/ir-spec.md 2.2)"));
            byClass.computeIfAbsent(p.className(), k -> new ArrayList<>()).add(p);
        }

        // Usage errors first, for every entry, before any lifting.
        Map<String, ClassNode> classes = new TreeMap<>();
        Map<String, byte[]> bytes = new TreeMap<>();
        for (Map.Entry<String, List<MethodIds.Parsed>> e : byClass.entrySet()) {
            String className = e.getKey();
            byte[] classFile = World.find(classPath, className).orElseThrow(() -> new EntryException("class not found on the class path: " + className));
            ClassNode cn = read(e.getValue().get(0).id(), classFile);
            if (!cn.name.equals(e.getValue().get(0).internalName())) {
                throw new LiftFailure(e.getValue().get(0).id(), "the class file says it is " + cn.name.replace('/', '.') + ", not " + className);
            }
            for (MethodIds.Parsed p : e.getValue()) {
                MethodNode mn = find(cn, p);
                if ((mn.access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) != 0 || mn.instructions.size() == 0) {
                    throw new EntryException("the method has no code (abstract or native): " + p.id());
                }
            }
            classes.put(className, cn);
            bytes.put(className, classFile);
        }
        return new Entries(byClass, classes, bytes);
    }

    private static ClassNode read(String id, byte[] classFile) throws LiftFailure {
        return ClassFiles.parse(id, classFile);
    }

    private static MethodNode find(ClassNode cn, MethodIds.Parsed p) throws EntryException, LiftFailure {
        MethodNode found = null;
        for (MethodNode mn : cn.methods) {
            if (mn.name.equals(p.name()) && mn.desc.equals(p.descriptor())) {
                if (found != null) {
                    throw new LiftFailure(p.id(), "the class has two methods of this name and descriptor");
                }
                found = mn;
            }
        }
        if (found == null) {
            throw new EntryException("no such method: " + p.id());
        }
        return found;
    }

    private static Ir.Method liftMethod(String id, ClassNode cn, byte[] classFile, MethodNode mn, Ir.Compiler compiler, JvmVerifier verifier)
            throws LiftFailure {
        try {
            Code code = Code.read(id, classFile, mn);
            List<Ir.Reason> reasons = Refusal.classReason(cn, mn,
                    Refusal.scan(cn, mn, code, Refusal.Subset.M1, World.m3()), verifier);
            reasons = Refusal.unreachable(cn, mn, code, Refusal.Subset.M1, reasons);
            if (!reasons.isEmpty()) {
                return new Ir.Refused(id, compiler, reasons);
            }
            // Only a method the scan lets through is given a body, and only if the JVM's verifier accepts its class (L12, A6).
            // A refused method is refused whether or not its class verifies: a refusal is about what the method contains.
            verifier.require(id, cn.name.replace('/', '.'), mn.name, mn.desc, true); // the subset of M1 has static methods only
            World world = World.m3();
            org.objectweb.asm.tree.analysis.Frame<org.objectweb.asm.tree.analysis.BasicValue>[] frames;
            Meter meter = Meter.start(id, mn); // J7
            try {
                frames = TypeAnalysis.analyze(id, cn, mn, world);
                TypeAnalysis.crossCheck(id, cn, mn, frames, world);
            } finally {
                meter.stop();
            }
            return Translator.lift(id, compiler, mn, code, frames);
        } catch (RuntimeException | VirtualMachineError e) {
            LiftFailure limit = Meter.failure(e);
            throw limit != null ? limit : LiftFailure.internal(id, "internal error: " + e, e);
        }
    }

    /** What writes and validates a document: {@link #validate(Ir.Document)} uses the writer and validator of {@code achates.ir}. */
    interface Check {
        List<IrError> errors(Ir.Document doc);
    }

    /**
     * The document in canonical bytes, through the validator of {@code achates.ir}. The writer and the validator are not the
     * lifter's, and the lifter does not rely on what they do with a document that is not valid: whatever they throw or
     * report, the caller gets a {@link LiftFailure} that names the method (L12) and never another kind of exception. (A
     * tree deeper than 64 is not a reason any more: the translator stores before it builds one, L13.)
     */
    private static void validate(Ir.Document doc) throws LiftFailure {
        validate(doc, d -> IrValidator.validate(IrWriter.write(d)));
    }

    static void validate(Ir.Document doc, Check check) throws LiftFailure {
        List<IrError> errors;
        try {
            errors = check.errors(doc);
        } catch (VirtualMachineError e) {
            // J4: the tool's at once. Nothing more runs to name a culprit (T2-N3), so the id is the document's first.
            throw LiftFailure.internal(doc.methods().get(0).id(), "the lifted document cannot be written and checked: " + e, e);
        } catch (RuntimeException e) {
            throw LiftFailure.internal(culprit(doc, check).id(), "the lifted document cannot be written and checked: " + e, e);
        }
        if (errors.isEmpty()) {
            return;
        }
        IrError first = errors.get(0);
        // an error about the text as a whole ("-" in the method column) names no method: take the first that fails alone
        Culprit culprit = doc.methods().stream().anyMatch(m -> m.id().equals(first.method()))
                ? new Culprit(first.method(), null) : culprit(doc, check);
        String message = "the lifted document is invalid (a bug of the lifter): " + first
                + (errors.size() > 1 ? " (and " + (errors.size() - 1) + " more)" : "");
        throw culprit.failure() == null ? new LiftFailure(culprit.id(), message)
                : LiftFailure.internal(culprit.id(), message, culprit.failure());
    }

    /** The selected id and whether checking it alone crashed. */
    private record Culprit(String id, Throwable failure) {}

    /** Keep precisely the constants the selected record reads; unrelated batches must not change a diagnosis. */
    private static List<Ir.Constant> constantsFor(Ir.Document doc, Ir.Method method) {
        if (!(method instanceof Ir.Lifted l)) return List.of();
        java.util.Set<Ir.FieldKey> used = new java.util.HashSet<>();
        java.util.Deque<Ir.Code> todo = new java.util.ArrayDeque<>(l.code());
        l.outlines().forEach(o -> todo.addAll(o.body()));
        while (!todo.isEmpty()) {
            switch (todo.remove()) {
                case Ir.Assign a -> { if (a.value() instanceof Ir.Load load && load.place() instanceof Ir.StaticPlace p) used.add(p.key()); }
                case Ir.If i -> { todo.addAll(i.then()); todo.addAll(i.els()); }
                case Ir.Switch sw -> { sw.cases().forEach(c -> todo.addAll(c.body())); todo.addAll(sw.dflt()); }
                case Ir.Loop loop -> todo.addAll(loop.body());
                case Ir.Block block -> todo.addAll(block.body());
                default -> { }
            }
        }
        return doc.constants().stream().filter(c -> used.contains(c.key())).toList();
    }

    /** The first method whose record alone is not accepted; the first method if none is. */
    private static Culprit culprit(Ir.Document doc, Check check) {
        for (Ir.Method m : doc.methods()) {
            try {
                if (!check.errors(new Ir.Document(List.of(m), doc.classes(), constantsFor(doc, m))).isEmpty()) {
                    return new Culprit(m.id(), null);
                }
            } catch (RuntimeException | VirtualMachineError e) {
                return new Culprit(m.id(), e);
            }
        }
        return new Culprit(doc.methods().get(0).id(), null);
    }

}
