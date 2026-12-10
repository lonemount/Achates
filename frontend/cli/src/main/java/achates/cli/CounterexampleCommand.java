package achates.cli;

import achates.conformance.Rows;
import achates.diff.Fingerprints;
import achates.diff.Pins;
import achates.diff.Sides;
import achates.diff.Unit;
import achates.fixture.Compilers;
import achates.fixture.Milestone;
import achates.jvmrun.JvmRunner;
import achates.verify.MemoCache;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Callable;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Parameters;
import picocli.CommandLine.Spec;

/**
 * {@code achates counterexample}: the model and the JVM on the inputs of one method, and every input on which they disagree (M8-T6; docs/testing.md, "The
 * counterexample helper"). It is {@code achates diff} for one method with the memo, the profile and the cap on the rows it shows taken away: the units are
 * {@link DiffUnits}' (the fixtures) or {@link CorpusUnits}' (a class path), the inputs are {@link Counterexample#generate}'s or a file's, and the comparison is
 * {@link Counterexample#compare}'s. For a proof that is stuck: the goal is first checked against the JVM here (agents/prover.md).
 */
@Command(
        name = "counterexample",
        mixinStandardHelpOptions = true,
        description = "Runs the model and the JVM on the inputs of one method and prints every input on which they disagree, with both outcomes (docs/testing.md,"
                + " \"The counterexample helper\"). The inputs are the first --count of the pinned ones, the edge values and then seeded random rows (the seed is printed),"
                + " or the lines of an --inputs file in the value format. The method is a fixture's (PATH, as `achates diff`; needs `achates fixtures build` first) or a"
                + " class path's (--class-path). Exit 0 when the sides agree on every input (`no disagreement in <n> inputs`); 1 when an input is found;"
                + " 2 on a usage error, a method with no model or a model that does not build.")
public final class CounterexampleCommand implements Callable<Integer> {
    @Spec CommandSpec spec;

    @Option(names = "--method", required = true, paramLabel = "ID", description = "The method id: pkg.Class#name(desc)ret, for example spec.Arith#add(II)I (the form of `achates diff --method`).")
    String method;

    @Option(names = "--count", paramLabel = "N", description = "The inputs to run: the pinned and edge inputs first, then random ones. Default: " + Counterexample.DEFAULT_COUNT + ". Not with --inputs.")
    Integer count;

    @Option(names = "--seed", description = "The seed of the random inputs (printed). Default: ${DEFAULT-VALUE}.")
    long seed = Rows.DEFAULT_SEED;

    @Option(names = "--inputs", paramLabel = "FILE", description = "Run the lines of FILE (docs/value-format.md, the file of `achates run`) instead of generated inputs.")
    Path inputs;

    @Option(names = "--package", paramLabel = "DIR", description = "Use the Lake package in DIR as the model, built there with `lake build`, instead of the one generated for the method:"
            + " a copy of the printed package that you edited (outside the checkout's tracked files). Its registry must list the method.")
    Path packageDir;

    @Option(names = "--class-path", paramLabel = "PATH", description = "A class path (jars and class directories, separated by `:` or repeated) instead of fixtures:"
            + " the method is lifted with its callees from it. Empty elements are refused. For kotlinc the pinned kotlin-stdlib is added.")
    List<String> classPathValues = new ArrayList<>();

    @Option(names = "--compiler", paramLabel = "NAME", description = "With --class-path: the compiler of the class files (javac or kotlinc, default javac). With fixtures: only the units of this compiler.")
    String compiler;

    @Option(names = "--out", description = "With --class-path: where the Lean package is written (default: build/counterexample/<key> under the root); the model is in <out>/c0000.")
    Path out;

    @Option(names = "--built", description = "Output directory of `fixtures build` (default: build/fixtures under the root).")
    Path built;

    @Option(names = "--milestone", paramLabel = "M<n>", description = "Current milestone (default: STATUS.md).")
    String milestone;

    @Option(names = "--with-waiting", description = "Judge the fixtures that wait for a task of STATUS.md \"Waiting fixtures\" as if every task were done.")
    boolean withWaiting;

    @Option(names = "--timeout-ms", defaultValue = "2000", description = "The per-call timeout of each side, D13. Default: ${DEFAULT-VALUE}.")
    long timeoutMs;

    @Option(names = "--cache", description = "The memo store (default: $ACHATES_CACHE, else <root>/.achates-cache); the JVM's outcomes and the lifted documents are kept there.")
    Path cache;

    @Option(names = "--cache-below", description = "Read missing cache entries below; writes remain in --cache (default: ACHATES_CACHE_BELOW).")
    Path cacheBelow;

    @Option(names = "--root", description = "Repository root (default: the nearest parent directory with versions.toml).")
    Path root;

    @Parameters(paramLabel = "PATH", description = "Fixture files or directories (default: all of tests/fixtures).")
    List<Path> paths = new ArrayList<>();

    /** The time a model process has to come up, on top of its first call (the differential's). */
    private static final long STARTUP_MS = 10_000;

    @Override
    public Integer call() {
        PrintWriter out = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        try {
            return run(out, err);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            err.println("achates counterexample: interrupted");
            return 2;
        } catch (Exception e) {
            // exit 1 means that an input was found: whatever else goes wrong is a 2
            err.println("achates counterexample: " + (e.getMessage() == null ? e.toString() : e.getMessage()));
            return 2;
        } finally {
            out.flush();
            err.flush();
        }
    }

    private int run(PrintWriter out, PrintWriter err) throws Exception {
        if (method.isBlank() || method.equals("all") || method.startsWith("gen.")) {
            return usage(err, "--method is the id of one method of a fixture or of a class path (pkg.Class#name(desc)ret), not `" + method + "`");
        }
        if (count != null && count < 1) {
            return usage(err, "--count must be positive");
        }
        if (count != null && inputs != null) {
            return usage(err, "--count and --inputs are two ways to say which inputs run");
        }
        if (timeoutMs <= 0) {
            return usage(err, "--timeout-ms must be positive");
        }
        if (compiler != null && !Compilers.known(compiler) || "assembler".equals(compiler)) {
            return usage(err, "--compiler is javac, ecj or kotlinc, not `" + compiler + "`");
        }
        List<Path> classPath;
        try {
            classPath = ClassPathOption.parse(classPathValues, "--class-path");
        } catch (IllegalArgumentException e) {
            return usage(err, e.getMessage());
        }
        if (!classPath.isEmpty() && (!paths.isEmpty() || built != null)) {
            return usage(err, "--class-path and fixture PATHs (or --built) are two ways to say where the method is");
        }
        if (classPath.isEmpty() && this.out != null) {
            return usage(err, "--out is where --class-path writes its package");
        }
        if (packageDir != null && !Files.isRegularFile(packageDir.resolve("lakefile.toml"))) {
            return usage(err, "--package " + packageDir + " is not a Lake package (no lakefile.toml)");
        }
        if (inputs != null && !Files.isRegularFile(inputs)) {
            return usage(err, "cannot read --inputs " + inputs);
        }
        Path repo = (root != null ? root : FixturesCommand.findRoot(Path.of("").toAbsolutePath())).toAbsolutePath().normalize();
        Path leanDir = repo.resolve("lean");
        if (!Files.isRegularFile(leanDir.resolve("lean-toolchain"))) {
            return usage(err, "no lean/lean-toolchain under " + repo + " (--root)");
        }
        int ms = milestone == null ? Milestone.current(repo) : Milestone.parse(milestone);
        if (ms < 0) {
            return usage(err, "--milestone is a token on PLAN section 14's road, not '" + milestone + "'");
        }
        Fingerprints.evidenceJdkIdentity(); // before any entry is written to the store
        MemoCache store = CommandStore.create(cache, cacheBelow, repo);
        DiffUnits.PreparationFailures failures = new DiffUnits.PreparationFailures();
        List<Unit> units = new ArrayList<>();
        Map<String, Callable<Unit.Prepared>> preparers;
        if (classPath.isEmpty()) {
            DiffUnits made = new DiffUnits(repo, ms, (built != null ? built : repo.resolve("build/fixtures")).toAbsolutePath().normalize(), paths, 1, 0, 1, store)
                    .withWaiting(withWaiting);
            if (made.fixtures(units, new ArrayList<>(), err) != 0) {
                return usage(err, "the fixtures did not load");
            }
            preparers = made.preparers;
            units.removeIf(u -> !u.methods().contains(method) || compiler != null && !u.name().startsWith(compiler + "/"));
            if (units.isEmpty()) {
                return usage(err, "no judged ACCEPT method has the id " + method + (compiler == null ? "" : " under " + compiler));
            }
        } else {
            String c = compiler == null ? "javac" : compiler;
            List<Path> path = new ArrayList<>(classPath.stream().map(p -> p.toAbsolutePath().normalize()).toList());
            if (c.equals("kotlinc") && !path.contains(Compilers.kotlinStdlib())) {
                path.add(Compilers.kotlinStdlib());
            }
            Path where = this.out != null ? this.out.toAbsolutePath().normalize() : repo.resolve("build/counterexample").resolve(key(c, path, method));
            CorpusUnits corpus = new CorpusUnits(leanDir, store, failures);
            CorpusUnits.Built made = corpus.build("counterexample", c, path, List.of(method), where, 1);
            units.addAll(made.units());
            preparers = corpus.preparers;
            if (units.isEmpty()) {
                made.failures().forEach(f -> err.println("achates counterexample: " + f.subject() + ": " + f.kind() + ": " + f.message()));
                return usage(err, "no model for " + method + " on the class path (lifted with " + c + ")");
            }
        }
        if (packageDir != null && units.size() > 1) {
            return usage(err, "--package gives one model and " + units.size() + " units have " + method + " (" + String.join(", ", units.stream().map(Unit::name).toList())
                    + "); pick one with --compiler");
        }
        boolean disagreement = false;
        boolean incomplete = false;
        try (Sides sides = new Sides.Real(store)) {
            for (Unit unit : units) {
                try {
                    int code = unit(unit, preparers.get(unit.name()), repo, leanDir, sides, out, err);
                    disagreement |= code == 1;
                    incomplete |= code == 2;
                } finally {
                    sides.endUnit();
                }
            }
        }
        return incomplete ? 2 : disagreement ? 1 : 0;
    }

    /** One unit: 0 when the sides agree on every input, 1 when an input is found, 2 when it could not be run (said on {@code err}). */
    private int unit(Unit unit, Callable<Unit.Prepared> prepare, Path repo, Path leanDir, Sides sides, PrintWriter out, PrintWriter err) throws Exception {
        String shown = method + " (" + unit.name() + ")";
        Counterexample.Plan plan;
        Unit.Prepared model;
        try {
            plan = Counterexample.Plan.of(unit, method);
            if (packageDir != null) {
                model = LeanBuild.prepare(packageDir.toAbsolutePath().normalize(), leanDir);
            } else if (prepare != null) {
                model = prepare.call();
            } else {
                throw new IllegalStateException("the unit has no model to build");
            }
        } catch (LeanBuild.Failure e) {
            err.println("achates counterexample: " + shown + ": the model does not build: " + e.getMessage());
            return 2;
        } catch (IllegalArgumentException | IllegalStateException e) {
            err.println("achates counterexample: " + shown + ": " + e.getMessage());
            return 2;
        }
        if (!model.registry().contains(method)) {
            err.println("achates counterexample: " + shown + ": no model: the registry of " + model.exe() + " does not list " + method + " (`" + model.exe() + " --list`)");
            return 2;
        }
        String classpathHash = JvmRunner.classpathHash(unit.classpath());
        List<String> lines;
        String source;
        if (inputs != null) {
            lines = Counterexample.read(inputs, plan);
            source = "the " + lines.size() + " line(s) of " + inputs;
        } else {
            int n = count != null ? count : Counterexample.DEFAULT_COUNT;
            lines = Counterexample.generate(unit, plan, classpathHash, n, seed, repo.resolve(Pins.DIRECTORY), sides);
            source = "up to " + n + " generated (pinned, edge, then random; seed " + seed + ")";
        }
        out.println("counterexample: " + shown + ": " + source + "; model package " + packageOf(model.exe()));
        Counterexample.Result r = Counterexample.compare(unit, plan, model, classpathHash, lines, timeoutMs, STARTUP_MS, sides);
        for (Counterexample.Row row : r.disagreements()) {
            out.printf("  row %d %s: %s%n    jvm:   %s%n    model: %s%n", row.row(), row.verdict().id(), row.input(), row.jvm(), row.model());
        }
        if (!r.stderr().isBlank()) {
            out.println("  the model's process: " + r.stderr());
        }
        out.println(r.disagreements().isEmpty() ? "no disagreement in " + r.inputs() + " inputs" : r.disagreements().size() + " disagreement(s) in " + r.inputs() + " inputs");
        return r.disagreements().isEmpty() ? 0 : 1;
    }

    /** The package of {@code .lake/build/bin/main}. */
    static Path packageOf(Path exe) {
        return exe.getParent().getParent().getParent().getParent();
    }

    private static int usage(PrintWriter err, String message) {
        err.println("achates counterexample: " + message);
        return 2;
    }

    /** A directory name for the package of a method on a class path: the same compiler, method and class path write to the same place. */
    static String key(String compiler, List<Path> path, String method) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            md.update(compiler.getBytes(StandardCharsets.UTF_8));
            md.update((byte) 0);
            md.update(method.getBytes(StandardCharsets.UTF_8));
            for (Path p : path) {
                md.update((byte) 0);
                md.update(p.toString().getBytes(StandardCharsets.UTF_8));
            }
            return HexFormat.of().formatHex(md.digest()).substring(0, 12);
        } catch (java.security.NoSuchAlgorithmException e) {
            throw new IllegalStateException(e);
        }
    }
}
