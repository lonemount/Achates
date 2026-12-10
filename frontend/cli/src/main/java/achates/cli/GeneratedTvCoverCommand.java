package achates.cli;

import achates.fixture.Compilers;

import java.io.IOException;
import java.io.PrintWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Callable;

import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Spec;

import static achates.cli.GeneratedTvCoverPlan.CAP;
import static achates.cli.GeneratedTvCoverPlan.COMPILERS;
import static achates.cli.GeneratedTvCoverPlan.COPIES;
import static achates.cli.GeneratedTvCoverPlan.Document;
import static achates.cli.GeneratedTvCoverPlan.Input;
import static achates.cli.GeneratedTvCoverPlan.Plan;
import static achates.cli.GeneratedTvCoverPlan.PlannedPackage;
import static achates.cli.GeneratedTvCoverPlan.input;
import static achates.cli.GeneratedTvCoverPlan.numbered;
import static achates.cli.GeneratedTvCoverPlan.onlyShapes;
import static achates.cli.GeneratedTvCoverPlan.read;
import static achates.cli.GeneratedTvCoverWorkers.Classes;

@Command(name = "generated-tv-cover", mixinStandardHelpOptions = true,
        description = "Runs the generated TV covering set over the saved generator step.")
public final class GeneratedTvCoverCommand implements Callable<Integer> {
    @Spec CommandSpec spec;

    @Option(names = "--root", defaultValue = ".", description = "Achates checkout containing the saved generator step.")
    Path root;

    @Option(names = "--whole-units", defaultValue = "100", description = "Whole stock units per compiler (default: 100).")
    int wholeUnits;

    @Option(names = "--jobs", description = "Concurrent stock workers (default: JOBS, or 1).")
    Integer jobs;

    @Option(names = "--self-test", paramLabel = "STOCK_LEAN_DIR",
            description = "Check the measured shapes and document plans on the first 200 units per compiler of seed 20261116.")
    Path selfTest;

    private record State(long seed, int count, int chunk, Path run) {
        int units() { return Math.ceilDiv(count, chunk); }

        static State read(Path root) throws IOException {
            Path state = root.resolve("build/gen-step");
            long seed = Long.parseLong(Files.readString(state.resolve("seed")).strip());
            int count = Integer.parseInt(Files.readString(state.resolve("count")).strip());
            int chunk = Integer.parseInt(Files.readString(state.resolve("chunk")).strip());
            if (seed < 0 || count <= 0 || chunk <= 0) throw new IOException("invalid generator state in " + state);
            Path run = root.resolve("build/gen").resolve("s" + seed + "-n" + count);
            if (!Files.isDirectory(run)) throw new IOException("missing generator run: " + run);
            return new State(seed, count, chunk, run);
        }
    }

    private record CompilerRun(Plan plan, List<PlannedPackage> covering) {}

    @Override
    public Integer call() {
        PrintWriter out = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        try {
            if (selfTest != null) return selfTest(selfTest, out);
            if (wholeUnits < 0) throw new IllegalArgumentException("--whole-units must be nonnegative");
            String environmentJobs = System.getenv("JOBS");
            int workers = jobs != null ? jobs : environmentJobs == null || environmentJobs.isEmpty()
                    ? 1 : Integer.parseInt(environmentJobs);
            if (workers <= 0) throw new IllegalArgumentException("worker count must be positive");
            return run(root.toRealPath(), wholeUnits, workers, out);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            err.println("generated-tv-cover: interrupted");
            return 130;
        } catch (Exception e) {
            err.println("generated-tv-cover: " + e.getMessage());
            return 2;
        }
    }

    private static int run(Path root, int requestedWholeUnits, int jobs, PrintWriter out) throws Exception {
        State state = State.read(root);
        int wholeUnits = Math.min(requestedWholeUnits, state.units());
        Path work = Files.createTempDirectory(Files.createDirectories(root.resolve("build/generated-tv-cover")), "run-");
        Path reports = Files.createDirectories(work.resolve("reports"));
        out.printf("generated programs: tv, covering set (every shape twice, the first %d units of each compiler whole)%n", wholeUnits);
        out.println("Reports and covering packages under " + work);
        out.flush();

        var inventory = GeneratedTvCoverInventory.read(state.run(), state.seed(), state.count(), state.chunk());
        Path library = root.resolve("lean").toRealPath();
        var plans = new LinkedHashMap<String, Plan>();
        boolean ready = true;
        for (String compiler : COMPILERS) {
            Plan plan = GeneratedTvCoverPlan.readActive(state.run().resolve("lean"), state.seed(), state.units(), wholeUnits, compiler,
                    inventory.units().get(compiler), library);
            plans.put(compiler, plan);
            ready &= checkPlan(plan, out);
        }
        if (!ready) return 1;

        var runs = new ArrayList<CompilerRun>();
        var classInputs = new HashMap<String, Classes>();
        List<PlannedPackage> packages = new ArrayList<>();
        for (Plan plan : plans.values()) {
            String compiler = plan.compiler();
            var classes = Classes.read(Compilers.classPath(compiler, state.run().resolve("classes").resolve(compiler)));
            classInputs.put(compiler, classes);
            Files.writeString(reports.resolve("classes-" + compiler + ".sha256"), classes.hash() + "\n");
            List<PlannedPackage> covering = emit(root, library, state, work, plan, classes.paths(), classes.hash());
            runs.add(new CompilerRun(plan, covering));
            packages.addAll(plan.whole());
            packages.addAll(covering);
            out.printf("%s: %d stock theorems in %d shapes, %d whole units and %d covering documents planned%n",
                    compiler, plan.stockTheorems(), plan.shapes().size(), plan.whole().size(), covering.size());
            out.flush();
        }

        var workers = new GeneratedTvCoverWorkers(root, library, reports, out);
        String base = workers.prepareLibrary();
        out.println("unit\tresult\twall seconds\tCPU seconds\tpeak RSS KiB");
        out.flush();
        var results = workers.validate(packages, state.run(), base, jobs, plans, classInputs);
        var byPackage = new HashMap<Path, GeneratedTvCoverWorkers.Result>();
        for (var result : results) byPackage.put(result.pkg().input().path(), result);

        for (CompilerRun run : runs) {
            classInputs.get(run.plan().compiler()).requireCurrent();
            for (Input input : run.plan().stock()) {
                var result = byPackage.get(input.path());
                if (result == null || !result.passed()) {
                    input.requireUnchanged();
                } else {
                    var files = GeneratedTvCoverPlan.packageFiles(input.path());
                    byPackage.put(input.path(), result.recheckLiveInputs(input, files));
                }
            }
        }
        if (!state.equals(State.read(root)) || !inventory.equals(GeneratedTvCoverInventory.read(state.run(),
                state.seed(), state.count(), state.chunk()))) {
            throw new IOException("generator state or active inventory changed during validation");
        }
        boolean passed = true;
        for (CompilerRun run : runs) passed &= check(run.plan(), run.covering(), byPackage, out);
        workers.requireLibrary(base);
        if (!passed) return 1;
        out.println("The unbuilt theorems each have the records of a validated theorem, byte for byte but for its program's name.");
        if (wholeUnits < state.units()) {
            out.printf("Outside the first %d units of each compiler, the covering set validates selected theorem occurrences "
                    + "without exercising every original stock document context.%n", wholeUnits);
        }
        return 0;
    }

    private static List<PlannedPackage> emit(Path root, Path library, State state, Path work, Plan plan,
                                      List<Path> classes, String classHash) throws Exception {
        if (plan.documents().isEmpty()) return List.of();
        var result = new ArrayList<PlannedPackage>();
        var paths = new GoldenIr.GeneratedClassPaths(classes);
        var memo = ExtractionMemo.of(CommandStore.create(null, null, root), Rewrites.NONE);
        for (int i = 0; i < plan.documents().size(); i++) {
            Document doc = plan.documents().get(i);
            List<String> programs = doc.programs().stream().map(program -> program.substring(program.indexOf(':') + 1)).toList();
            String document = numbered("d", i);
            String unit = "cover/" + plan.compiler() + "/" + state.run().getFileName() + "/" + document;
            Path pkg = work.resolve("packages").resolve(plan.compiler()).resolve(document);
            var made = GoldenIr.generated(memo, Rewrites.NONE, plan.compiler(), paths.chunk(programs), classHash, doc.entries(), true);
            LeanPackage.write(pkg, made.files(), library);
            DiffUnits.writeGeneratedArtifact(pkg, unit, plan.compiler(), made.document(), made.manifest(), doc.entries(), Map.of());
            var files = GeneratedTvCoverPlan.packageFiles(pkg);
            var saved = GeneratedTvShapes.read(pkg, plan.compiler(), files, true);
            Map<String, String> emitted = onlyShapes(saved.theorems());
            if (emitted.size() > CAP) throw new IOException(unit + " exceeds " + CAP + " theorems");
            requireShapes(unit, doc.theorems(), emitted);
            requireProofInputs(plan, unit, saved);
            result.add(new PlannedPackage(input(pkg, unit, plan.compiler(), files), doc.theorems()));
        }
        return result;
    }

    static boolean checkPlan(Plan plan, PrintWriter out) {
        var coverage = new Coverage();
        for (var whole : plan.whole()) coverage.add(whole.input().unit(), whole.theorems());
        for (int i = 0; i < plan.documents().size(); i++) {
            coverage.add(numbered("d", i), plan.documents().get(i).theorems());
        }
        var shortfalls = coverage.shortfalls(plan);
        if (shortfalls.empty()) return true;
        out.printf("%s: FAIL: %d shapes held fewer than required in the plan, "
                        + "%d repeated shapes occurring outside the whole units have fewer than two planned package identities%n",
                plan.compiler(), shortfalls.theorems(), shortfalls.identities());
        return false;
    }

    static boolean check(Plan plan, List<PlannedPackage> covering, Map<Path, GeneratedTvCoverWorkers.Result> results, PrintWriter out)
            throws IOException {
        var coverage = new Coverage();
        int built = 0;
        int failed = 0;
        int passedWhole = 0;
        int passedCovering = 0;
        var packages = new ArrayList<>(plan.whole());
        packages.addAll(covering);
        for (PlannedPackage pkg : packages) {
            var result = results.get(pkg.input().path());
            if (result == null || !result.passed()) {
                if (result == null) out.println("generated-tv-cover: FAIL: missing result for " + pkg.input().unit());
                failed++;
                continue;
            }
            var files = GeneratedTvCoverPlan.packageFiles(pkg.input().path());
            result.recheckLiveInputs(pkg.input(), files);
            var saved = GeneratedTvShapes.read(pkg.input().path(), plan.compiler(), files, false);
            requirePassing(plan, pkg, result, saved);
            var theorems = onlyShapes(saved.theorems());
            coverage.add(pkg.input().unit(), theorems);
            built += theorems.size();
            if (pkg.input().unit().startsWith("gen/")) {
                passedWhole++;
            } else {
                passedCovering++;
            }
        }
        var shortfalls = coverage.shortfalls(plan);
        out.printf("%s: stock theorems %d, distinct shapes %d, validated theorems %d (%d whole units, %d covering documents)%n",
                plan.compiler(), plan.stockTheorems(), plan.shapes().size(), built, passedWhole, passedCovering);
        if (failed != 0 || !shortfalls.empty()) {
            out.printf("%s: FAIL: %d failed units or documents, %d shapes held fewer than required, "
                            + "%d repeated shapes occurring outside the whole units have fewer than two passing package identities%n",
                    plan.compiler(), failed, shortfalls.theorems(), shortfalls.identities());
            return false;
        }
        out.printf("%s: coverage check passed, 0 theorem shortfalls and 0 package identity shortfalls%n", plan.compiler());
        out.printf("%s: not built %d (validated %d distinct stock method IDs)%n",
                plan.compiler(), plan.stockTheorems() - coverage.stockIds.size(), coverage.stockIds.size());
        return true;
    }

    private record Shortfalls(int theorems, int identities) {
        boolean empty() {
            return theorems == 0 && identities == 0;
        }
    }

    private static final class Coverage {
        private final Set<String> stockIds = new HashSet<>();
        private final Map<String, Integer> occurrences = new HashMap<>();
        private final Map<String, String> first = new HashMap<>();
        private final Set<String> repeated = new HashSet<>();

        void add(String unit, Map<String, String> theorems) {
            stockIds.addAll(theorems.keySet());
            for (String shape : theorems.values()) {
                occurrences.merge(shape, 1, Integer::sum);
                String prior = first.putIfAbsent(shape, unit);
                if (prior != null && !prior.equals(unit)) repeated.add(shape);
            }
        }

        Shortfalls shortfalls(Plan plan) {
            int fewerTheorems = 0;
            int fewerIdentities = 0;
            for (var shape : plan.shapes().entrySet()) {
                int required = Math.min(COPIES, shape.getValue());
                if (occurrences.getOrDefault(shape.getKey(), 0) < required) fewerTheorems++;
                if (required == COPIES && plan.outsideWhole().contains(shape.getKey())
                        && !repeated.contains(shape.getKey())) fewerIdentities++;
            }
            return new Shortfalls(fewerTheorems, fewerIdentities);
        }
    }

    static void requirePassing(Plan plan, PlannedPackage pkg, GeneratedTvCoverWorkers.Result result, GeneratedTvShapes.Package saved)
            throws IOException {
        String unit = pkg.input().unit();
        if (saved.theorems().size() != result.theoremCount()) {
            throw new IOException(unit + ": worker counted " + result.theoremCount()
                    + " theorems, read " + saved.theorems().size() + " from the passing package");
        }
        requireShapes(unit, pkg.theorems(), onlyShapes(saved.theorems()));
        requireProofInputs(plan, unit, saved);
    }

    private static void requireProofInputs(Plan plan, String unit, GeneratedTvShapes.Package saved) throws IOException {
        for (var method : saved.theorems().entrySet()) {
            String expected = plan.proofInputs().get(method.getValue().shape());
            if (!plan.proofInputs().isEmpty() && !method.getValue().proofInputs().equals(expected)) {
                throw new IOException(unit + ": R1 shape has different proof inputs for " + method.getKey());
            }
        }
    }

    static void requireShapes(String unit, Map<String, String> expected, Map<String, String> actual) throws IOException {
        if (expected.equals(actual)) return;
        List<String> differences = expected.keySet().stream()
                .filter(id -> !expected.get(id).equals(actual.get(id))).sorted().limit(5).toList();
        List<String> extras = actual.keySet().stream().filter(id -> !expected.containsKey(id)).sorted().limit(5).toList();
        throw new IOException(unit + ": emitted shape mismatch (missing or changed: " + differences + ", extra: " + extras + ")");
    }

    private record Reference(int shapes, String partition, String documents) {}

    private static final List<Reference> REFERENCE = List.of(
            new Reference(12706, "c7e41399967c0f83b064ea7530bac0a825ec9b63fd15ee4aa47a5a8d080e0c50",
                    "ccf5654ddde7a3105b3af92d845fe4eea0c698500c2319b6128647392e93883b"),
            new Reference(12712, "f155e7a247859587664f3a1494f3dd036c11d3ab4303c9ff5d66f11a6f41255c",
                    "ca704c754698a2365d4f0b6396c54a8022d804a5da43bf92f52e9783a6a173b3"),
            new Reference(12681, "bc2a4c015a343c5db984ac1173dc36bacbf524d61983756aaec95350326ebc25",
                    "452208359a2c1abfc7ff597dd8053176cc49765023f2988fe984d89ad64d633f"));

    static int selfTest(Path stockLean, PrintWriter out) throws IOException {
        for (int i = 0; i < COMPILERS.size(); i++) {
            String compiler = COMPILERS.get(i);
            // The reference census was emitted by the archived C2-T1n writer.
            Plan plan = read(stockLean, 20261116, 200, 100, compiler);
            Reference expected = REFERENCE.get(i);
            String documents = plan.documentsDigest();
            if (plan.shapes().size() != expected.shapes() || plan.documents().size() != 53
                    || !plan.partition().equals(expected.partition()) || !documents.equals(expected.documents())) {
                throw new IOException("self-test differs for " + compiler + ": " + plan.shapes().size() + " shapes; "
                        + plan.documents().size() + " documents; partition " + plan.partition() + "; document plans " + documents);
            }
            if (!checkPlan(plan, out)) return 1;
            out.printf(Locale.ROOT, "%s: %,d shapes, %d documents, partition and document plans match%n",
                    compiler, plan.shapes().size(), plan.documents().size());
        }
        return 0;
    }
}
