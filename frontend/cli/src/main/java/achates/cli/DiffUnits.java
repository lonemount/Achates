package achates.cli;

import achates.diff.DiffInputs;
import achates.diff.Fingerprints;
import achates.diff.Unit;
import achates.emit.EmitException;
import achates.fixture.Compilers;
import achates.fixture.Fixture;
import achates.fixture.FixtureBuild;
import achates.fixture.FixtureError;
import achates.fixture.FixtureSet;
import achates.fixture.HeaderParser;
import achates.fixture.Milestone;
import achates.fixture.Part;
import achates.fixture.Resolver;
import achates.fixture.SourceSet;
import achates.gen.GenRun;
import achates.gen.Generator;
import achates.ir.Ir;
import achates.ir.IrException;
import achates.ir.IrReader;
import achates.ir.IrWriter;
import achates.ir.JsonTree;
import achates.lift.ClassPath;
import achates.lift.EntryException;
import achates.lift.LiftFailure;
import achates.lift.Lifter;
import achates.own.OwnException;
import achates.structure.StructureFailure;
import achates.verify.MemoCache;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.stream.Stream;

/**
 * The units of the method differential: the Lean package of each active fixture under each built compiler, and of each chunk of generated programs.
 * {@code achates diff} compares them and {@code achates affected} selects among them. A unit builds its package only when asked ({@link Unit}).
 */
final class DiffUnits {
    static final String GENERATED_UNIT_FILE = ".achates-generated-unit";
    static final String GENERATED_IR_FILE = ".achates-ir.json";
    static final String GENERATED_MANIFEST_FILE = ".achates-manifest.json";
    private static final String GENERATED_UNIT_SCHEMA = "achates-generated-unit/1";
    /**
     * M6-T6's Kotlin surface (nullable values, unsigned arithmetic, data classes, default arguments, companions, a closed hierarchy) on M5's bounded
     * constant tables, JDK calls and M4's objects (docs/generator.md sections 12 and 14). The entries of a program are the ones the generator's manifest
     * lists for the compiler's language ({@link GeneratedEntries}). The gen command's default remains m2. {@code SeedSetTest} pins this independent
     * differential selection.
     */
    static final String SEED_SET_FEATURES = Generator.FEATURES_M6;

    private final Path repo;
    private final Path leanDir;
    private final int ms;
    private final Path builtDir;
    private final List<Path> paths;
    private final long genSeed;
    private final int generated;
    private final int genChunk;
    private final MemoCache store;
    private boolean withWaiting;
    private Rewrites rewrites = Rewrites.NONE;
    final PreparationFailures preparationFailures = new PreparationFailures();
    /** The builder of the model of each fixture unit made so far, by unit name: {@code achates counterexample} builds one model without running {@link achates.diff.Diff}. */
    final Map<String, Callable<Unit.Prepared>> preparers = new java.util.concurrent.ConcurrentHashMap<>();
    final List<FixtureError> partErrors = new ArrayList<>();

    /** Per-command provenance only; Diff keeps the original exception's message object as its ERROR note. */
    static final class PreparationFailures {
        private final Map<String, LeanBuild.FailureKind> messages = new java.util.IdentityHashMap<>();

        Callable<Unit.Prepared> record(Callable<Unit.Prepared> prepare) {
            return () -> {
                try {
                    return prepare.call();
                } catch (LeanBuild.Failure failure) {
                    synchronized (messages) {
                        messages.put(failure.getMessage(), failure.kind);
                    }
                    throw failure;
                }
            };
        }

        LeanBuild.FailureKind kind(achates.diff.MethodResult result) {
            if (result.status() != achates.diff.MethodResult.Status.ERROR) return null;
            synchronized (messages) {
                return messages.get(result.note());
            }
        }

        boolean hasL2(java.util.Collection<achates.diff.MethodResult> results) {
            return results.stream().anyMatch(result -> kind(result) == LeanBuild.FailureKind.L2);
        }
    }

    DiffUnits(Path repo, int ms, Path builtDir, List<Path> paths, long genSeed, int generated, int genChunk, MemoCache store) {
        this.repo = repo;
        this.leanDir = repo.resolve("lean");
        this.ms = ms;
        this.builtDir = builtDir;
        this.paths = paths;
        this.genSeed = genSeed;
        this.generated = generated;
        this.genChunk = genChunk;
        this.store = store;
    }

    /** With {@code true}, a fixture that waits for a task is judged as if the task were done (docs/fixture-format.md section 3.1). */
    DiffUnits withWaiting(boolean with) {
        this.withWaiting = with;
        return this;
    }

    /** The planted bugs of the mutation harness (M2-T11): applied to each document and to the Lean of each fixture and chunk of generated programs. */
    DiffUnits withRewrites(Rewrites planted) {
        this.rewrites = planted;
        return this;
    }

    /**
     * The configuration of a differential run over fixtures, whose results are memoized under {@code store}/diff: the one {@code achates diff} builds in
     * {@code DiffCommand.call}, so that the result {@code achates evidence} asks for is the one {@code achates diff} stored under the same key (PLAN section 10.3).
     * It is written out again here, not shared, because a change to {@code DiffCommand} makes every fixture "affected" and puts t0 over its budget; when that
     * is next worth paying, {@code DiffCommand} should call this.
     */
    static achates.diff.Diff.Config config(Path repo, MemoCache store, achates.verify.Profile p, long seed, long timeoutMs, Integer jobs) {
        return config(repo, store, p, seed, timeoutMs, jobs, Fingerprints.evidenceJdkIdentity());
    }

    static achates.diff.Diff.Config config(Path repo, MemoCache store, achates.verify.Profile p, long seed, long timeoutMs, Integer jobs, String jdk) {
        String runtime;
        try {
            runtime = achates.verify.RuntimeKey.of(repo.resolve("lean"));
        } catch (RuntimeException e) {
            runtime = null;   // the key cannot be computed: every result is a miss and none is stored
        }
        String lean;
        try {
            lean = Fingerprints.leanIdentity(repo);
        } catch (java.io.UncheckedIOException e) {
            // The Lake route refused the root or Lake could not say its version (a root with no checkout around its lean/): the key cannot be computed, so every result is
            // a miss and none is stored; each unit then fails at its library build, which the same route refuses, as an L2 that names the refusal.
            runtime = null;
            lean = "unavailable";
        }
        return new achates.diff.Diff.Config(p, seed, new MemoCache(store.root().resolve("diff")), repo.resolve(achates.diff.Pins.DIRECTORY), runtime,
                lean, jdk, timeoutMs, 10_000,
                jobs != null ? Math.max(1, jobs) : Math.min(4, Runtime.getRuntime().availableProcessors()));
    }

    // ---- fixtures ---------------------------------------------------------------------------------------------------

    /** Adds the unit of each active fixture and compiler to {@code units}; returns 0, or the exit code of a failure after printing it to {@code err}. */
    int fixtures(List<Unit> units, List<String> notes, PrintWriter err) {
        FixtureSet set = FixtureSet.load(repo, paths, withWaiting);
        for (FixtureError e : set.errors()) {
            err.println(e);
        }
        if (!set.errors().isEmpty()) {
            err.println("achates diff: " + set.errors().size() + " header error(s) (run `achates fixtures lint`)");
            return 1;
        }
        GoldenIr.Extraction found = GoldenIr.extract(Fixture.withoutDocuments(set), ms, builtDir, rewrites, store);
        for (FixtureError e : found.errors()) {
            err.println(e);
        }
        if (!found.errors().isEmpty()) {
            partErrors.addAll(found.errors());
            err.println("achates diff: " + found.errors().size() + " error(s) before any run (run `achates fixtures build`)");
            return 1;
        }
        return fixtures(set, found, units, notes);
    }

    /**
     * As above for fixtures that are loaded and extracted already ({@code achates evidence} has done both for its own checks and does not do them twice).
     * {@code found} must be the extraction of {@code set} at this milestone, from the same build directory.
     */
    int fixtures(FixtureSet set, GoldenIr.Extraction found, List<Unit> units, List<String> notes) {
        Path leanOut = repo.resolve("build/fixtures-lean");
        // The packages that are built are packs of several fixtures (PackagePlan); a unit stays one fixture's, with the hash of its own golden Lean, so a
        // change to a neighbour in the pack does not make this fixture's results stale (decision M2-T9). The pack is written and built once, by whichever
        // of its units asks first.
        Map<String, PackagePlan.Pack> packOf = new LinkedHashMap<>();
        Map<String, Callable<Unit.Prepared>> prepareOf = new LinkedHashMap<>();
        for (PackagePlan.Pack pack : PackagePlan.plan(found, rewrites)) {
            Path pkg = leanOut.resolve(pack.dir());
            Callable<Unit.Prepared> once = new Once(preparationFailures.record(() -> {
                LeanPackage.write(pkg, pack.modules(), leanDir);
                return LeanBuild.prepare(pkg, leanDir);
            }));
            for (PackagePlan.Member m : pack.members()) {
                packOf.put(m.dirKey(), pack);
                prepareOf.put(m.dirKey(), once);
            }
        }
        Map<String, Map<String, String>> modulesOf = fixtureModules(found.lean(), packOf.keySet());
        List<Callable<Unit>> builders = new ArrayList<>();
        for (Fixture f : set.fixtures()) {
            if (!f.executable() || !f.active(ms)) {
                continue;
            }
            for (String c : f.compilers()) {
                if (!FixtureBuild.wired(c, ms) || !found.documents().containsKey(GoldenIr.relative(c, f))) {
                    continue;
                }
                builders.add(() -> fixtureUnit(f, c, found, modulesOf, prepareOf));
            }
        }
        for (Unit unit : parallelValues(builders, Math.min(4, Runtime.getRuntime().availableProcessors()))) {
            if (unit != null) {
                units.add(unit);
            }
        }
        return 0;
    }

    private Unit fixtureUnit(Fixture f, String c, GoldenIr.Extraction found,
                     Map<String, Map<String, String>> modulesOf, Map<String, Callable<Unit.Prepared>> prepareOf) {
        String shown = FixtureSet.DIRECTORY + "/" + f.key();
        Path classes = FixtureBuild.classDir(builtDir, c, f);
        Set<String> ids = new LinkedHashSet<>();
        Map<String, List<DiffInputs.Range>> ranges = new LinkedHashMap<>();
        Map<String, List<DiffInputs.Range>> lengths = new LinkedHashMap<>();
        for (Resolver.Resolved r : new Resolver(f, classes).resolve(shown, ms, new ArrayList<>())) {
            if (!r.part().accept() || Milestone.isAfter(r.part().milestone(), ms)) {
                continue;
            }
            for (Resolver.Entry e : r.entries()) {
                ids.add(e.id());
                addRanges(ranges, lengths, e, r.part().bounds());
            }
        }
        if (ids.isEmpty()) {
            return null;
        }
        String dirKey = GoldenIr.packageDir(c, f);
        Map<String, String> modules = modulesOf.getOrDefault(dirKey, Map.of());
        String source = repo.relativize(f.file().toAbsolutePath().normalize()).toString().replace('\\', '/');
        // the manifest is an input of the result as much as the Lean is: it is part of the unit's hash (and of no package file)
        String manifest = new String(found.manifests().get(GoldenIr.relativeManifest(c, f)), StandardCharsets.UTF_8);
        return new Unit(dirKey, Compilers.classPath(c, classes), hash(withManifest(modules, manifest)), new ArrayList<>(ids), remember(dirKey, prepareOf.get(dirKey)), modules, source, dirKey, Lifting.calls(found.parsed().get(GoldenIr.relative(c, f))), ranges, shapes(manifest, found.parsed().get(GoldenIr.relative(c, f)), ids, lengths));
    }

    private Callable<Unit.Prepared> remember(String unit, Callable<Unit.Prepared> prepare) {
        if (prepare != null) {
            preparers.put(unit, prepare);
        }
        return prepare;
    }

    /** Independent metadata work runs together; values and failures are observed in the original order. */
    static <T> List<T> parallelValues(List<? extends Callable<T>> builders, int jobs) {
        if (builders.isEmpty()) {
            return List.of();
        }
        var pool = Executors.newFixedThreadPool(Math.max(1, Math.min(jobs, builders.size())));
        try {
            List<Future<T>> futures = new ArrayList<>();
            for (Callable<T> builder : builders) {
                futures.add(pool.submit(builder));
            }
            List<T> values = new ArrayList<>();
            for (Future<T> future : futures) {
                try {
                    values.add(future.get());
                } catch (ExecutionException e) {
                    if (e.getCause() instanceof RuntimeException cause) {
                        throw cause;
                    }
                    if (e.getCause() instanceof Error cause) {
                        throw cause;
                    }
                    throw new IllegalStateException(e.getCause());
                }
            }
            return values;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IllegalStateException("fixture metadata interrupted", e);
        } finally {
            pool.shutdownNow();
        }
    }

    /** The same ordered prefix selections as scanning all modules per unit, indexed in one pass. */
    static Map<String, Map<String, String>> fixtureModules(Map<String, byte[]> lean, java.util.Collection<String> dirs) {
        Map<String, Map<String, String>> out = new LinkedHashMap<>();
        for (String dir : dirs) {
            out.put(dir, new LinkedHashMap<>());
        }
        for (Map.Entry<String, byte[]> module : lean.entrySet()) {
            String path = module.getKey();
            String text = null;
            // Keep every matching ancestor, including nested fixture stems: no dependency is narrowed.
            for (int slash = path.indexOf('/'); slash >= 0; slash = path.indexOf('/', slash + 1)) {
                Map<String, String> selected = out.get(path.substring(0, slash));
                if (selected != null) {
                    if (text == null) {
                        text = new String(module.getValue(), StandardCharsets.UTF_8);
                    }
                    selected.put(path.substring(slash + 1), text);
                }
            }
        }
        return out;
    }

    /**
     * The shapes of the methods of a fixture unit that have an array parameter ({@code docs/value-format.md} section 6, {@code Diff.runMethod}): the
     * parameters that the manifest's {@code writes} lists, as positions, in ascending order. The manifest is the checker's; its {@code writes} are the
     * names of the IR's parameters. Without length bounds, the array inputs keep the defaults ({@code ArrayOptions.NONE}: no {@code null}, the
     * assumption {@code nonnull}).
     * Rejected methods have no model inputs; leave their verdict disagreement to the evidence judge rather than preparing unsupported types.
     */
    static Map<String, Unit.Shape> shapes(String manifest, achates.ir.Ir.Document doc, java.util.Collection<String> ids) {
        return shapes(manifest, doc, ids, Map.of());
    }

    /** As above, with the header's innermost length bounds, indexed by input parameter (constructors omit their new receiver). */
    static Map<String, Unit.Shape> shapes(String manifest, achates.ir.Ir.Document doc, java.util.Collection<String> ids,
                                          Map<String, List<DiffInputs.Range>> lengths) {
        Map<String, Unit.Shape> out = new LinkedHashMap<>();
        // Keep equal shapes once instead of a copy of every class layout for every method in every retained Unit.
        // Equality includes the receiver, parameter flags, field flags and every other wire field.
        Map<achates.jvmrun.RunShape, achates.jvmrun.RunShape> shared = new java.util.HashMap<>();
        try {
            achates.ir.JsonTree.Obj top = (achates.ir.JsonTree.Obj) achates.ir.JsonTree.parse(manifest.getBytes(StandardCharsets.UTF_8));
            achates.ir.JsonTree.Arr methods = (achates.ir.JsonTree.Arr) top.members().get("methods");
            Map<String, Set<String>> writes = new LinkedHashMap<>();
            Set<String> rejected = new LinkedHashSet<>();
            for (achates.ir.JsonTree.Node n : methods.items()) {
                achates.ir.JsonTree.Obj o = (achates.ir.JsonTree.Obj) n;
                String id = ((achates.ir.JsonTree.Str) o.members().get("id")).value();
                if (o.members().get("status") instanceof achates.ir.JsonTree.Str status && status.value().equals("REJECTED")) {
                    rejected.add(id);
                }
                if (o.members().get("writes") instanceof achates.ir.JsonTree.Arr w) {
                    Set<String> names = new java.util.LinkedHashSet<>();
                    for (achates.ir.JsonTree.Node x : w.items()) {
                        names.add(((achates.ir.JsonTree.Str) x).value());
                    }
                    writes.put(id, names);
                }
            }
            for (achates.ir.Ir.Method m : doc.methods()) {
                if (m instanceof achates.ir.Ir.Lifted l && ids.contains(l.id()) && !rejected.contains(l.id())) {
                    boolean references = l.params().stream().anyMatch(p -> p.type().isReference()) || l.ret().type().isReference();
                    boolean flagged = l.params().stream().anyMatch(p -> p.nullable() || p.unsigned());
                    if (!references && !flagged && !l.id().contains("#<init>")) continue;
                    var run = HarnessShapes.of(doc, l);
                    run = shared.computeIfAbsent(run, key -> key);
                    Set<String> names = writes.getOrDefault(l.id(), Set.of());
                    List<Integer> idx = new ArrayList<>();
                    for (int i = 0; i < l.params().size(); i++) {
                        if (names.contains(l.params().get(i).name())) {
                            if (l.id().contains("#<init>")) {
                                if (i > 0) idx.add(i - 1);
                            } else idx.add(i);
                        }
                    }
                    List<DiffInputs.Range> lens = lengths.getOrDefault(l.id(), List.of());
                    DiffInputs.ArrayOptions arrays = lens.stream().allMatch(java.util.Objects::isNull)
                            ? DiffInputs.ArrayOptions.NONE : new DiffInputs.ArrayOptions(lens, Set.of());
                    out.put(l.id(), new Unit.Shape(idx, arrays, run));
                }
            }
        } catch (Exception e) {
            throw new IllegalStateException(e);
        }
        return out;
    }

    /**
     * Adds the ranges that the bounds of a part put on the parameters of {@code e} (docs/fixture-format.md section 9.2). A method that two parts select
     * gets the hull of their ranges, and none for a parameter that one of them leaves unbounded. An {@code elem(...)} bound uses the array parameter's
     * position, where {@code DiffInputs} reads an element range. Length bounds are merged separately into array options by the overload below.
     */
    static void addRanges(Map<String, List<DiffInputs.Range>> ranges, Resolver.Entry e, List<Part.Bound> bounds) {
        addBoundRanges(ranges, e, bounds, false);
    }

    /** Merges scalar/element and innermost length bounds independently, each by hull or none across the selected parts. */
    static void addRanges(Map<String, List<DiffInputs.Range>> ranges, Map<String, List<DiffInputs.Range>> lengths,
                          Resolver.Entry e, List<Part.Bound> bounds) {
        addRanges(ranges, e, bounds);
        addBoundRanges(lengths, e, bounds, true);
    }

    private static void addBoundRanges(Map<String, List<DiffInputs.Range>> ranges, Resolver.Entry e, List<Part.Bound> bounds, boolean lengths) {
        int receiver = !e.method().isStatic() && !e.method().name().equals("<init>") ? 1 : 0;
        List<DiffInputs.Range> mine = new ArrayList<>(java.util.Collections.nCopies(e.method().paramTypes().size() + receiver, (DiffInputs.Range) null));
        for (Part.Bound b : bounds) {
            String target = b.target();
            boolean len = target.startsWith("len(");
            if (len != lengths) continue;
            String name = len ? target.substring(4, target.length() - 1)
                    : target.startsWith("elem(") ? target.substring(5, target.length() - 1) : target;
            int k = Resolver.paramIndex(e.method(), name);
            if (k >= 0) {
                mine.set(k + receiver, new DiffInputs.Range(b.lo(), b.hi()));
            }
        }
        List<DiffInputs.Range> before = ranges.get(e.id());
        if (before != null) {
            for (int k = 0; k < mine.size(); k++) {
                DiffInputs.Range a = before.get(k);
                DiffInputs.Range c = mine.get(k);
                mine.set(k, a == null || c == null ? null : a.hull(c));
            }
        }
        ranges.put(e.id(), mine);
    }

    // ---- generated programs -----------------------------------------------------------------------------------------

    /**
     * The compilers the generated seed set is built with, and the language of the source each one reads: the programs are written twice
     * ({@code --lang both}), the Java twin for {@code javac} and {@code ecj}, the Kotlin twin for {@code kotlinc} (M2-T5b).
     */
    static final Map<String, String> SEED_SET_COMPILERS = Map.of("javac", ".java", "ecj", ".java", "kotlinc", ".kt");

    /**
     * Whether the seed set is built with {@code kotlinc} too. It is {@code true} since the lifter translates {@code nop} (M2-T2b): {@code kotlinc} writes a
     * {@code nop} after every inline expansion ({@code run { }}, {@code repeat}), the lifter of M1 refused a method that has one, and a method the pipeline
     * cannot model fails the differential. {@code SeedSetTest} fails the build when the lifter translates {@code nop} and this is {@code false} (STATUS "M2-T5b").
     */
    static final boolean KOTLIN_SEED_SET = true;

    /** The compilers of the seed set, in the order of the report. */
    static List<String> seedSetCompilers() {
        return KOTLIN_SEED_SET ? List.of("javac", "ecj", "kotlinc") : List.of("javac", "ecj");
    }

    /**
     * Generates the seeded programs, builds them under {@link #SEED_SET_COMPILERS} and adds a unit for each compiler and chunk of them to
     * {@code units}; returns 0 or an exit code as {@link #fixtures}.
     */
    int generated(List<Unit> units, PrintWriter err) throws IOException {
        return generated(units, err, null);
    }

    /** A method selection is applied before generation, compilation and extraction. */
    int generated(List<Unit> units, PrintWriter err, String method) throws IOException {
        int index = method == null ? -1 : generatedIndex(method, generated);
        if (method != null && index < 0) return 0;
        Path dir = repo.resolve("build/gen").resolve("s" + genSeed + "-n" + generated);
        if (index >= 0) dir = dir.resolve("only-G%04d".formatted(index));
        try {
            GenRun.run(new Generator.Options(genSeed, generated, KOTLIN_SEED_SET ? "both" : "java", SEED_SET_FEATURES, false), dir, store, index);
        } catch (Generator.GenException e) {
            err.println("achates diff: achates gen: " + e.getMessage());
            return 2;
        }
        GeneratedEntries entries = GeneratedEntries.read(dir.resolve(Generator.MANIFEST));
        // One compiler and one chunk at a time. Neither a compiler's working heap nor its lifted world overlaps the next compiler's.
        for (String compiler : seedSetCompilers()) {
            List<Unit> mine = new ArrayList<>();
            int code = generated(mine, err, dir, compiler, entries);
            if (code != 0) return code;
            units.addAll(mine);
        }
        return 0;
    }

    static int generatedIndex(String method, int count) {
        var match = GeneratedEntries.ID.matcher(method);
        if (!match.matches()) return -1;
        int index = Integer.parseInt(match.group(1).substring(1));
        return index < count ? index : -1;
    }

    /** Compile and lift just the reducer's selected entry and its closure; an invalid candidate has no unit. */
    Unit reduced(Path dir, String compiler, String method, Path source) throws IOException {
        Path classes = dir.resolve("classes");
        Files.createDirectories(classes);
        SourceSet.Outcome built = SourceSet.compile(compiler, List.of(source), classes, store.root());
        if (!built.errors().isEmpty()) return null;
        List<Path> path = Compilers.classPath(compiler, classes);
        ExtractionMemo memo = ExtractionMemo.of(store, rewrites);
        try {
            return generatedChunk(memo, compiler, ClassPath.of(path), ExtractionMemo.classPathHash(path), path,
                    List.of(method), dir.resolve("lean"), 0, generatedRanges(source, classes));
        } catch (EntryException | LiftFailure | StructureFailure | EmitException | IrException | OwnException e) {
            PipelineFailures.root(e);
            PipelineFailures.rethrowInternal(e);
            return null;
        }
    }

    private int generated(List<Unit> units, PrintWriter err, Path dir, String compiler, GeneratedEntries entries) throws IOException {
        String extension = SEED_SET_COMPILERS.get(compiler);
        Path classes = dir.resolve("classes").resolve(compiler);
        if (Files.exists(classes)) {
            try (Stream<Path> s = Files.walk(classes)) {
                for (Path p : s.sorted(java.util.Comparator.reverseOrder()).toList()) {
                    Files.delete(p);
                }
            }
        }
        Files.createDirectories(classes);
        List<Path> sources;
        try (Stream<Path> s = Files.list(dir.resolve("src/gen"))) {
            sources = s.filter(x -> x.toString().endsWith(extension)).sorted().toList();
        }
        SourceSet.Outcome built = SourceSet.compile(compiler, sources, classes, store.root());
        if (!built.errors().isEmpty()) {
            err.println("achates diff: the generated programs do not compile with " + compiler + ": "
                    + built.errors().stream().limit(5).reduce((a, b) -> a + "; " + b).orElse("failed"));
            return 1;
        }
        // Part of both the extraction/differential classpath hash and the JVM-ground-truth key. Version 1 invalidates
        // results made before an ordinary bare `diff` was again stopped before it could rebuild this shared directory.
        Files.writeString(classes.resolve(".achates-generated-classpath"), "generated-classpath/1\n", StandardCharsets.UTF_8);
        List<Path> path = Compilers.classPath(compiler, classes);
        List<String> classNames = new ArrayList<>();
        for (Path source : sources) {
            String n = source.getFileName().toString();
            classNames.add("gen." + n.substring(0, n.length() - extension.length()));
        }
        Map<String, List<DiffInputs.Range>> ranges = new LinkedHashMap<>();
        for (Path source : sources) ranges.putAll(generatedRanges(source, classes));
        return generatedChunks(units, err, dir.resolve("lean").resolve(compiler), compiler, path, classNames, ranges, entries);
    }

    /** Generated source uses the same checked header bounds as fixtures (section 9.2). */
    static Map<String, List<DiffInputs.Range>> generatedRanges(Path source, Path classes) throws IOException {
        String text = Files.readString(source, StandardCharsets.UTF_8);
        if (!text.startsWith(HeaderParser.MARKER)) return Map.of(); // Earlier feature sets have no header.
        String name = source.getFileName().toString();
        String ext = name.substring(name.lastIndexOf('.') + 1);
        var parsed = HeaderParser.parse(source.toString(), text, ext);
        List<FixtureError> errors = new ArrayList<>(parsed.errors());
        if (!errors.isEmpty()) throw new IOException("generated header: " + errors);
        Fixture fixture = new Fixture(name, source, ext, "gen", "gen/" + name.substring(0, name.lastIndexOf('.')),
                parsed.header().orElseThrow(), List.of());
        Map<String, List<DiffInputs.Range>> ranges = new LinkedHashMap<>();
        // Every part of the generator's own header: its milestone is the feature set's (m5's header says M5, m6's M6), not the tool's, and a part of a
        // later milestone than the one passed is not resolved, which dropped jdkCopy's length bound when the seed set became m6.
        for (var resolved : new Resolver(fixture, classes).resolve(source.toString(), Milestone.last(), errors)) {
            for (var entry : resolved.entries()) addRanges(ranges, entry, resolved.part().bounds());
        }
        if (!errors.isEmpty()) throw new IOException("generated bounds: " + errors);
        return ranges;
    }

    /**
     * Lift already compiled programs; also used to replay a copied scale run without generating, compiling or running models. It has no manifest, so
     * each program's entries are the class files' ({@link #generatedIds(ClassPath, String)}): the replay of programs of {@code m5} and before.
     */
    int generatedChunks(List<Unit> units, PrintWriter err, Path leanOut, String compiler, List<Path> path, List<String> classNames) throws IOException {
        return generatedChunks(units, err, leanOut, compiler, path, classNames, Map.of(), null);
    }

    private int generatedChunks(List<Unit> units, PrintWriter err, Path leanOut, String compiler, List<Path> path, List<String> classNames,
            Map<String, List<DiffInputs.Range>> ranges, GeneratedEntries entries) throws IOException {
        GoldenIr.GeneratedClassPaths paths = new GoldenIr.GeneratedClassPaths(path);
        ExtractionMemo memo = ExtractionMemo.of(store, rewrites);
        String classPathHash = memo == null ? null : ExtractionMemo.classPathHash(path);   // the seed set's classes, once for all its chunks
        List<String> errors = new ArrayList<>();
        for (int from = 0, chunk = 0; from < classNames.size(); from += genChunk, chunk++) {
            Path pkg = leanOut.resolve(String.format("c%04d", chunk));
            try {
                ClassPath classPath = paths.chunk(classNames.subList(from, Math.min(classNames.size(), from + genChunk)));
                List<String> ids = generatedIds(classPath, classNames.subList(from, Math.min(classNames.size(), from + genChunk)), compiler, entries);
                if (ids.isEmpty()) {
                    continue;
                }
                Map<String, List<DiffInputs.Range>> chunkRanges = new LinkedHashMap<>();
                for (String id : ids) if (ranges.containsKey(id)) chunkRanges.put(id, ranges.get(id));
                units.add(generatedChunk(memo, compiler, classPath, classPathHash, path, ids, pkg, chunk, chunkRanges));
            } catch (EntryException | LiftFailure | StructureFailure | EmitException | IrException | OwnException e) {
                PipelineFailures.root(e);
                String code = e instanceof EmitException ? "lean-emit-failed" : e instanceof IrException || e instanceof OwnException ? "manifest-failed" : "ir-extract-failed";
                errors.add(pkg + ":1: " + (PipelineFailures.isInternal(e) ? "internal-failure" : code) + ": " + compiler + ": " + e.getMessage());
                partErrors.add(new FixtureError(pkg.toString(), 1, PipelineFailures.isInternal(e) ? "internal-failure" : code, compiler + ": " + e.getMessage()));
            } catch (RuntimeException e) {
                String payload = compiler + ": " + PipelineFailures.internal(e);
                errors.add(pkg + ":1: internal-error: " + payload);
                partErrors.add(new FixtureError(pkg.toString(), 1, "internal-error", payload));
            }
        }
        // As for fixture extraction, a later fatal machine failure must not leave an earlier part line looking like a catch.
        errors.forEach(err::println);
        return errors.isEmpty() ? 0 : 1;
    }

    /** No document, manifest or emitted text escapes this call; the next chunk starts after its frame has returned. */
    private Unit generatedChunk(ExtractionMemo memo, String compiler, ClassPath classPath, String classPathHash, List<Path> path,
            List<String> ids, Path pkg, int chunk, Map<String, List<DiffInputs.Range>> ranges)
            throws EntryException, LiftFailure, StructureFailure, EmitException, IrException, OwnException, IOException {
        GoldenIr.Generated made = GoldenIr.generated(memo, rewrites, compiler, classPath, classPathHash, ids, true);
        Ir.Document doc = made.document();
        String manifest = made.manifest();
        Map<String, String> files = made.files();
        LeanPackage.write(pkg, files, leanDir);
        String unitName = "gen/" + compiler + "/s" + genSeed + "/c" + String.format("%04d", chunk);
        writeGeneratedArtifact(pkg, unitName, compiler, doc, manifest, ids, ranges);
        // Only package paths, module names, hashes, ids and harness layouts survive; affected reads the text back on demand.
        List<String> names = List.copyOf(files.keySet());
        return new Unit(unitName, path, hash(withManifest(files, manifest)), ids,
                preparationFailures.record(() -> LeanBuild.prepare(pkg, leanDir)), () -> readModules(pkg, names), null, null, Map.of(), ranges, shapes(manifest, doc, ids));
    }

    /**
     * Adds packages written by an earlier generated differential without generating, compiling or lifting again. The artifact is deliberately beside the
     * exact package it describes: C2's generated-program row validates that package and runs the semantics differential with the same methods, bounds and
     * input profile as the generator step.
     */
    int generatedArtifacts(List<Unit> units, PrintWriter err, List<Path> packages) {
        for (Path packagePath : packages.stream().map(Path::toAbsolutePath).map(Path::normalize).sorted().toList()) {
            try {
                GeneratedArtifact artifact = readGeneratedArtifact(packagePath);
                Path compilerDir = packagePath.getParent();
                Path lean = compilerDir == null ? null : compilerDir.getParent();
                Path run = lean == null ? null : lean.getParent();
                if (run == null || !compilerDir.getFileName().toString().equals(artifact.compiler()) || !lean.getFileName().toString().equals("lean")) {
                    throw new IOException("the package is not build/gen/<run>/lean/<compiler>/<chunk>");
                }
                Path classes = run.resolve("classes").resolve(artifact.compiler());
                if (!Files.isDirectory(classes)) throw new IOException("missing generated classes " + classes);
                byte[] irBytes = Files.readAllBytes(packagePath.resolve(GENERATED_IR_FILE));
                byte[] manifestBytes = Files.readAllBytes(packagePath.resolve(GENERATED_MANIFEST_FILE));
                Ir.Document doc = IrReader.read(irBytes);
                Manifests.require(manifestBytes, irBytes, doc);
                List<String> expected = generatedArtifactIds(doc, GeneratedEntries.read(run.resolve(Generator.MANIFEST)), artifact.compiler());
                if (!artifact.methods().equals(expected)) {
                    throw new IOException("the artifact methods are not the run manifest's exact compiler entries");
                }
                List<String> accepted = acceptedIds(manifestBytes);
                if (!accepted.containsAll(artifact.methods())) {
                    throw new IOException("an artifact method is not accepted by the manifest");
                }
                if (artifact.methodsInDocument() != doc.methods().size()) {
                    throw new IOException("the artifact's document method count does not match its IR");
                }
                if (artifact.longestCallCycle() != longestCallCycle(doc)) {
                    throw new IOException("the artifact's longest call cycle does not match its IR");
                }
                List<String> names;
                try (Stream<Path> files = Files.list(packagePath)) {
                    names = files.filter(p -> Files.isRegularFile(p) && p.getFileName().toString().endsWith(".lean"))
                            .map(p -> p.getFileName().toString()).sorted().toList();
                }
                if (!names.contains("Ir.lean") || !names.contains("Tv.lean")) throw new IOException("artifact package has no Ir.lean or Tv.lean");
                String manifest = new String(manifestBytes, StandardCharsets.UTF_8);
                Map<String, String> modules = readModules(packagePath, names);
                List<Path> classPath = Compilers.classPath(artifact.compiler(), classes);
                units.add(new Unit(artifact.unit(), classPath, hash(withManifest(modules, manifest)), artifact.methods(),
                        preparationFailures.record(() -> LeanBuild.prepare(packagePath, leanDir)), () -> readModules(packagePath, names), null, null,
                        Map.of(), artifact.ranges(), shapes(manifest, doc, artifact.methods())));
            } catch (IOException | IrException | Manifests.Refused e) {
                err.println("achates diff: generated artifact " + packagePath + ": " + e.getMessage());
                return 1;
            }
        }
        return 0;
    }

    private static List<String> generatedArtifactIds(Ir.Document doc, GeneratedEntries entries, String compiler) throws IOException {
        Set<String> programs = new LinkedHashSet<>();
        for (Ir.Method method : doc.methods()) {
            var match = GeneratedEntries.ID.matcher(method.id());
            if (match.matches()) programs.add("gen." + match.group(1));
        }
        if (programs.isEmpty()) throw new IOException("the generated IR has no seed-set program");
        List<String> ids = new ArrayList<>();
        for (String program : programs.stream().sorted().toList()) ids.addAll(entries.ids(program, compiler));
        return ids;
    }

    record GeneratedArtifact(String unit, String compiler, List<String> methods,
            Map<String, List<DiffInputs.Range>> ranges, int methodsInDocument, int longestCallCycle) {}

    static void writeGeneratedArtifact(Path pkg, String unit, String compiler, Ir.Document doc, String manifest, List<String> ids,
            Map<String, List<DiffInputs.Range>> ranges) throws IOException {
        StringBuilder metadata = new StringBuilder(GENERATED_UNIT_SCHEMA).append('\n')
                .append("unit\t").append(unit).append('\n')
                .append("compiler\t").append(compiler).append('\n')
                .append("methods-in-document\t").append(doc.methods().size()).append('\n')
                .append("longest-call-cycle\t").append(longestCallCycle(doc)).append('\n');
        for (String id : ids) {
            if (id.indexOf('\t') >= 0 || id.indexOf('\n') >= 0 || id.indexOf('\r') >= 0) {
                throw new IOException("generated method id is not one metadata field: " + id);
            }
            metadata.append("method\t").append(id).append('\t').append(encodeRanges(ranges.getOrDefault(id, List.of()))).append('\n');
        }
        Files.writeString(pkg.resolve(GENERATED_UNIT_FILE), metadata, StandardCharsets.UTF_8);
        Files.write(pkg.resolve(GENERATED_IR_FILE), IrWriter.write(doc));
        Files.writeString(pkg.resolve(GENERATED_MANIFEST_FILE), manifest, StandardCharsets.UTF_8);
    }

    static GeneratedArtifact readGeneratedArtifact(Path pkg) throws IOException {
        return readGeneratedArtifact(Files.readAllLines(pkg.resolve(GENERATED_UNIT_FILE), StandardCharsets.UTF_8));
    }

    static GeneratedArtifact readGeneratedArtifact(List<String> lines) throws IOException {
        if (lines.isEmpty() || !lines.getFirst().equals(GENERATED_UNIT_SCHEMA)) throw new IOException("missing " + GENERATED_UNIT_SCHEMA);
        String unit = null, compiler = null;
        int methodsInDocument = -1, longestCallCycle = -1;
        List<String> methods = new ArrayList<>();
        Map<String, List<DiffInputs.Range>> ranges = new LinkedHashMap<>();
        for (int i = 1; i < lines.size(); i++) {
            String[] fields = lines.get(i).split("\\t", -1);
            switch (fields[0]) {
                case "unit" -> { if (fields.length != 2 || unit != null) throw new IOException("bad unit field"); unit = fields[1]; }
                case "compiler" -> { if (fields.length != 2 || compiler != null || !Compilers.known(fields[1])) throw new IOException("bad compiler field"); compiler = fields[1]; }
                case "methods-in-document" -> { if (fields.length != 2 || methodsInDocument >= 0) throw new IOException("bad methods-in-document field"); methodsInDocument = nonnegative(fields[1], fields[0]); }
                case "longest-call-cycle" -> { if (fields.length != 2 || longestCallCycle >= 0) throw new IOException("bad longest-call-cycle field"); longestCallCycle = nonnegative(fields[1], fields[0]); }
                case "method" -> {
                    if (fields.length != 3 || fields[1].isEmpty() || ranges.containsKey(fields[1])) throw new IOException("bad or duplicate method field");
                    methods.add(fields[1]);
                    ranges.put(fields[1], decodeRanges(fields[2]));
                }
                default -> throw new IOException("unknown generated artifact field " + fields[0]);
            }
        }
        if (unit == null || compiler == null || methodsInDocument < 0 || longestCallCycle < 0 || methods.isEmpty()) {
            throw new IOException("incomplete generated artifact");
        }
        return new GeneratedArtifact(unit, compiler, List.copyOf(methods), Map.copyOf(ranges), methodsInDocument, longestCallCycle);
    }

    private static int nonnegative(String text, String field) throws IOException {
        try {
            int n = Integer.parseInt(text);
            if (n < 0) throw new NumberFormatException();
            return n;
        } catch (NumberFormatException e) {
            throw new IOException("bad " + field + " field");
        }
    }

    private static String encodeRanges(List<DiffInputs.Range> ranges) {
        return ranges.stream().map(r -> r == null ? "-" : r.lo() + ":" + r.hi()).collect(java.util.stream.Collectors.joining(","));
    }

    private static List<DiffInputs.Range> decodeRanges(String text) throws IOException {
        if (text.isEmpty()) return List.of();
        List<DiffInputs.Range> out = new ArrayList<>();
        for (String field : text.split(",", -1)) {
            if (field.equals("-")) { out.add(null); continue; }
            int colon = field.indexOf(':');
            if (colon <= 0 || colon == field.length() - 1 || field.indexOf(':', colon + 1) >= 0) throw new IOException("bad method range");
            try { out.add(new DiffInputs.Range(Long.parseLong(field.substring(0, colon)), Long.parseLong(field.substring(colon + 1)))); }
            catch (IllegalArgumentException e) { throw new IOException("bad method range"); }
        }
        return java.util.Collections.unmodifiableList(out);
    }

    private static List<String> acceptedIds(byte[] manifest) throws IOException {
        try {
            JsonTree.Obj root = (JsonTree.Obj) JsonTree.parse(manifest);
            List<String> ids = new ArrayList<>();
            for (JsonTree.Node node : ((JsonTree.Arr) root.members().get("methods")).items()) {
                JsonTree.Obj method = (JsonTree.Obj) node;
                if (method.members().get("status") instanceof JsonTree.Str status && status.value().equals("ACCEPTED")) {
                    ids.add(((JsonTree.Str) method.members().get("id")).value());
                }
            }
            return ids;
        } catch (JsonTree.SyntaxException | ClassCastException | NullPointerException e) {
            throw new IOException("cannot read accepted methods from manifest: " + e.getMessage());
        }
    }

    /** Size of the largest recursive strongly connected component; zero when the document has no call cycle. */
    private static int longestCallCycle(Ir.Document doc) {
        Map<String, Set<String>> calls = Lifting.calls(doc);
        Set<String> methods = new LinkedHashSet<>();
        doc.methods().forEach(m -> methods.add(m.id()));
        Map<String, Integer> index = new LinkedHashMap<>(), low = new LinkedHashMap<>();
        List<String> stack = new ArrayList<>();
        Set<String> onStack = new LinkedHashSet<>();
        int[] next = {0}, longest = {0};
        for (String method : methods) if (!index.containsKey(method)) {
            strongConnect(method, methods, calls, index, low, stack, onStack, next, longest);
        }
        return longest[0];
    }

    private static void strongConnect(String method, Set<String> methods, Map<String, Set<String>> calls, Map<String, Integer> index,
            Map<String, Integer> low, List<String> stack, Set<String> onStack, int[] next, int[] longest) {
        index.put(method, next[0]); low.put(method, next[0]++); stack.add(method); onStack.add(method);
        for (String callee : calls.getOrDefault(method, Set.of())) {
            if (!methods.contains(callee)) continue;
            if (!index.containsKey(callee)) {
                strongConnect(callee, methods, calls, index, low, stack, onStack, next, longest);
                low.put(method, Math.min(low.get(method), low.get(callee)));
            } else if (onStack.contains(callee)) {
                low.put(method, Math.min(low.get(method), index.get(callee)));
            }
        }
        if (!low.get(method).equals(index.get(method))) return;
        int size = 0; String member;
        do { member = stack.removeLast(); onStack.remove(member); size++; } while (!member.equals(method));
        if (size > 1 || calls.getOrDefault(method, Set.of()).contains(method)) longest[0] = Math.max(longest[0], size);
    }

    /**
     * The entries of the seed set's programs {@code names} that {@code compiler} reads: those the generator's manifest lists for its language, in the
     * manifest's order (docs/generator.md section 14). Without a manifest (a replay of programs of {@code m5} and before) they are the class files'.
     * The same selection serves the differential and the dump of the extraction goldens.
     */
    static List<String> generatedIds(ClassPath classPath, List<String> names, String compiler, GeneratedEntries entries)
            throws IOException, EntryException, LiftFailure {
        List<String> ids = new ArrayList<>();
        for (String cls : names) {
            ids.addAll(entries == null ? generatedIds(classPath, cls) : entries.ids(cls, compiler));
        }
        return ids;
    }

    /**
     * Every static method of a program of {@code m5} or before, and its object class's constructor and instance methods, from the class files. The
     * seed set does not select this way since {@code m6}: a class file also holds what a compiler adds, such as a {@code $default} function.
     */
    static List<String> generatedIds(ClassPath classPath, String cls) throws IOException, EntryException, LiftFailure {
        List<String> ids = new ArrayList<>();
        for (Lifter.MethodInfo m : Lifter.methods(classPath, cls)) {
            if (m.isStatic() && !m.hasNoCode() && !m.id().contains("#<")) ids.add(m.id());
        }
        if (!List.of(Generator.FEATURES_M1, Generator.FEATURES_M2, Generator.FEATURES_M3).contains(SEED_SET_FEATURES)) {
            for (Lifter.MethodInfo m : Lifter.methods(classPath, cls + "Obj")) {
                if (!m.hasNoCode() && !m.id().contains("#<clinit>")) ids.add(m.id());
            }
        }
        return ids;
    }

    /** The modules {@code names} of the package at {@code pkg}, as {@link LeanPackage#write} wrote them. */
    private static Map<String, String> readModules(Path pkg, List<String> names) {
        Map<String, String> modules = new LinkedHashMap<>();
        try {
            for (String n : names) {
                modules.put(n, Files.readString(pkg.resolve(n), StandardCharsets.UTF_8));
            }
        } catch (IOException e) {
            throw new java.io.UncheckedIOException(e);
        }
        return modules;
    }

    /**
     * The modules of a package with the manifest of its document and the build settings of its lakefile, for a hash that is the unit's input: a result
     * built with other settings is not read as one built with these (M4-T11d). The lakefile's other text, the path of {@code lean/}, is no input.
     */
    static Map<String, String> withManifest(Map<String, String> files, String manifest) {
        return withManifest(files, manifest, LeanPackage.BUILD_SETTINGS);
    }

    static Map<String, String> withManifest(Map<String, String> files, String manifest, String buildSettings) {
        Map<String, String> keyed = new LinkedHashMap<>(files);
        keyed.put("manifest.json", manifest);
        keyed.put("lakefile.settings", buildSettings);
        return keyed;
    }

    static String hash(Map<String, String> modules) {
        List<String> parts = new ArrayList<>();
        new java.util.TreeMap<>(modules).forEach((k, v) -> {
            parts.add(k);
            parts.add(v);
        });
        return Fingerprints.hashOf(parts);
    }

    /** A computation that runs once, on the first call, whichever thread makes it; a failure is the failure of every call. */
    private static final class Once implements Callable<Unit.Prepared> {
        private final Callable<Unit.Prepared> body;
        private Unit.Prepared value;
        private Exception failure;
        private boolean done;

        Once(Callable<Unit.Prepared> body) {
            this.body = body;
        }

        @Override
        public synchronized Unit.Prepared call() throws Exception {
            if (!done) {
                try {
                    value = body.call();
                } catch (Exception e) {
                    failure = e;
                }
                done = true;
            }
            if (failure != null) {
                throw failure;
            }
            return value;
        }
    }
}
