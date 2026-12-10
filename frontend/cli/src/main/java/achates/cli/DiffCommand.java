package achates.cli;

import achates.affected.Affected;
import achates.affected.Git;
import achates.conformance.Rows;
import achates.diff.Diff;
import achates.diff.Fingerprints;
import achates.diff.MethodResult;
import achates.diff.Pins;
import achates.diff.Report;
import achates.diff.Sides;
import achates.diff.Unit;
import achates.fixture.Fixture;
import achates.fixture.FixtureSet;
import achates.fixture.Milestone;
import achates.verify.MemoCache;
import achates.verify.Profile;
import achates.verify.RuntimeKey;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Parameters;
import picocli.CommandLine.Spec;

/**
 * {@code achates diff}: the method differential (PLAN §6.5, §9.2, §10.3). The model and the JVM run the same inputs and are
 * compared row by row. The methods are the judged ACCEPT methods of the active fixtures under each built compiler, and a seeded set
 * of generated programs. The engine is {@link Diff}; this class makes its units: the Lean package of each fixture and of each chunk
 * of generated programs, built by {@link LeanBuild} only when a result is not memoized.
 */
@Command(
        name = "diff",
        mixinStandardHelpOptions = true,
        description = "Runs the model and the JVM on the same inputs and compares them (docs/testing.md, check 2). Needs `achates fixtures build` first."
                + " Exit 0 when every method passes with no mismatch; 1 on a mismatch, a timeout, a crash, a method with no model or an error; 2 on a usage error.")
public final class DiffCommand implements Callable<Integer> {
    @Option(names = "--mutation-rows", hidden = true)
    boolean mutationRows;
    /** The seed and the size of the generated seed set that every run of the gate diffs (PLAN M1: about 50 programs, fixed seed). */
    static final long DEFAULT_GEN_SEED = 1;
    static final int DEFAULT_GEN_COUNT = 50;

    @Spec CommandSpec spec;

    @Option(names = "--method", paramLabel = "ID|all", description = "A method id (pkg.Class#name(desc)ret) or all. Required unless --sem is present.")
    String method;

    @Option(names = "--sem", description = "Compare the package's executable IR semantics with the JVM, and classify each mismatch against the generated model.")
    boolean sem;

    @Option(names = "--generated-unit", hidden = true, paramLabel = "DIR", description = "Read one generated package artifact written by an earlier differential (repeatable; with --sem, --no-fixtures and --generated 0).")
    List<Path> generatedUnits = new ArrayList<>();

    @Option(names = "--generated-units-root", hidden = true, paramLabel = "DIR", description = "Read every generated package artifact below DIR (with --sem, --no-fixtures and --generated 0).")
    Path generatedUnitsRoot;

    @Option(names = "--profile", defaultValue = "quick", description = "smoke, quick or deep (PLAN §10.2). Default: ${DEFAULT-VALUE}.")
    String profile;

    @Option(names = "--seed", description = "The base seed of the random inputs (default: ${DEFAULT-VALUE}).")
    long seed = Rows.DEFAULT_SEED;

    @Option(names = "--generated", defaultValue = "50", description = "Generated programs to diff next to the fixtures, from `achates gen` (0 for none). Default: ${DEFAULT-VALUE}.")
    int generated;

    @Option(names = "--gen-seed", defaultValue = "1", description = "The seed of the generated programs. Default: ${DEFAULT-VALUE}.")
    long genSeed;

    @Option(names = "--gen-chunk", defaultValue = "10", description = "Generated programs in one Lean package (and one unit that runs at the same time as the others). Default: ${DEFAULT-VALUE}.")
    int genChunk;

    @Option(names = "--no-fixtures", description = "Do not diff the fixtures (the generated programs only).")
    boolean noFixtures;

    @Option(names = "--built", description = "Output directory of `fixtures build` (default: build/fixtures under the root).")
    Path built;

    @Option(names = "--milestone", paramLabel = "M<n>", description = "Current milestone (default: STATUS.md).")
    String milestone;

    @Option(names = "--with-waiting", description = "Judge the fixtures that wait for a task of STATUS.md \"Waiting fixtures\" as if every task were done (for the builder of an awaited task, before its Done line).")
    boolean withWaiting;

    @Option(names = "--timeout-ms", defaultValue = "2000", description = "The per-call timeout of each side, D13. Default: ${DEFAULT-VALUE}.")
    long timeoutMs;

    @Option(names = "--jobs", description = "Units that run at the same time (default: min(4, processors)).")
    Integer jobs;

    @Option(names = "--show", defaultValue = "5", description = "Mismatches to print per method. Default: ${DEFAULT-VALUE}.")
    int show;

    @Option(names = "--affected", description = "Only the methods that `achates affected` lists for the change since --since (PLAN section 10.3).")
    boolean affected;

    @Option(names = "--since", defaultValue = "HEAD", description = "With --affected: the git revision to compare the working tree with. Default: ${DEFAULT-VALUE} (the uncommitted change).")
    String since;

    @Option(names = "--ir-rewrite", hidden = true, paramLabel = "NAME", description = "The mutation harness (M2-T11): plant the bug NAME in every IR document between the lifter and the emitter (docs/notes/mutation.md).")
    String irRewrite;

    @Option(names = "--lean-rewrite", hidden = true, paramLabel = "NAME", description = "The mutation harness (M2-T11): plant the bug NAME in the generated Lean before it is built.")
    String leanRewrite;

    @Option(names = "--rewrite-report", hidden = true, paramLabel = "FILE", description = "Where to write what the rewrites matched (one line, read by mutation/RunCatalog.java).")
    Path rewriteReport;

    @Option(names = "--stop-at-first-mismatch", description = "End the run at its first mismatch: a method stops after the first batch of rows with one, and no method starts after one failed. For a caller that only asks whether there is a mismatch (the mutation harness, docs/notes/mutation.md); the counts then cover the rows that ran. A run without a mismatch is complete.")
    boolean stopAtFirstMismatch;

    @Option(names = "--cache", description = "The memo store (default: $ACHATES_CACHE, else <root>/.achates-cache), under which diff/ and jvm-run results are kept.")
    Path cache;

    @Option(names = "--cache-below", description = "Read missing cache entries below; writes remain in --cache (default: ACHATES_CACHE_BELOW).")
    Path cacheBelow;

    @Option(names = "--root", description = "Repository root (default: the nearest parent directory with versions.toml).")
    Path root;

    @Parameters(paramLabel = "PATH", description = "Fixture files or directories (default: all of tests/fixtures).")
    List<Path> paths = new ArrayList<>();

    @Override
    public Integer call() throws IOException, InterruptedException {
        PrintWriter out = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        if (method == null) {
            if (!sem) {
                err.println("achates diff: --method is required unless --sem is present");
                return 2;
            }
            method = "all";
        }
        Profile p;
        try {
            p = Profile.byName(profile);
        } catch (IllegalArgumentException e) {
            err.println("achates diff: " + e.getMessage());
            return 2;
        }
        if (generated < 0 || genChunk < 1 || timeoutMs <= 0) {
            err.println("achates diff: --generated must not be negative, --gen-chunk and --timeout-ms must be positive");
            return 2;
        }
        Path repo = (root != null ? root : FixturesCommand.findRoot(Path.of("").toAbsolutePath())).toAbsolutePath().normalize();
        Path leanDir = repo.resolve("lean");
        if (!Files.isRegularFile(leanDir.resolve("lean-toolchain"))) {
            err.println("achates diff: no lean/lean-toolchain under " + repo + " (--root)");
            return 2;
        }
        Rewrites planted;
        try {
            planted = new Rewrites(irRewrite, leanRewrite);
        } catch (IllegalArgumentException e) {
            err.println("achates diff: " + e.getMessage());
            return 2;
        }
        int ms = milestone == null ? Milestone.current(repo) : Milestone.parse(milestone);
        if (ms < 0) {
            err.println("achates diff: --milestone is a token on PLAN section 14's road, not '" + milestone + "'");
            return 2;
        }
        Fingerprints.evidenceJdkIdentity(); // stop before extraction or generated units can write any store entry
        MemoCache store = CommandStore.create(cache, cacheBelow, repo);
        boolean all = method.equals("all");
        Affected change = null;
        if (affected) {
            try {
                change = Affected.since(repo, since);
            } catch (Git.GitException e) {
                err.println("achates diff: --affected: " + e.getMessage());
                return 2;
            }
            if (change.changedPaths().isEmpty()) {
                out.println("diff: nothing affected since " + since + " (no changed file can change a result)");
                return 0;
            }
        }
        // With nothing but a source or a golden changed, `achates fixtures build --affected` built only those fixtures: the others are not read.
        List<Path> fixturePaths = paths;
        boolean withFixtures = !noFixtures && (all || !method.startsWith("gen."));
        if (change != null && withFixtures) {
            FixtureSet loaded = FixtureSet.load(repo, paths, withWaiting);
            if (loaded.errors().isEmpty()) {
                List<Path> hit = FixturesCommand.affectedFixtures(loaded, ms, repo, change);
                if (hit != null) {
                    fixturePaths = hit;
                    withFixtures = !hit.isEmpty();
                }
            }
        }
        DiffUnits made = new DiffUnits(repo, ms, (built != null ? built : repo.resolve("build/fixtures")).toAbsolutePath().normalize(), fixturePaths, genSeed, generated, genChunk, store).withWaiting(withWaiting).withRewrites(planted);
        List<Unit> units = new ArrayList<>();
        List<String> notes = new ArrayList<>();
        if (withFixtures) {
            int code = made.fixtures(units, notes, err);
            if (code != 0) {
                planted.write(rewriteReport);
                beforeRun(made, store, out, err);
                return code;
            }
        }
        if (!generatedUnits.isEmpty() || generatedUnitsRoot != null) {
            if (!sem || !noFixtures || generated != 0 || affected || !all) {
                err.println("achates diff: generated package artifacts require --sem --method all --no-fixtures --generated 0, without --affected");
                return 2;
            }
            List<Path> packages = new ArrayList<>(generatedUnits);
            if (generatedUnitsRoot != null) {
                if (!Files.isDirectory(generatedUnitsRoot)) {
                    err.println("achates diff: generated artifacts root is not a directory: " + generatedUnitsRoot);
                    return 2;
                }
                try (var files = Files.walk(generatedUnitsRoot)) {
                    packages.addAll(files.filter(file -> file.getFileName().toString().equals(DiffUnits.GENERATED_UNIT_FILE))
                            .map(Path::getParent).toList());
                }
            }
            if (packages.isEmpty()) {
                err.println("achates diff: no generated package artifact selected");
                return 2;
            }
            int code = made.generatedArtifacts(units, err, packages.stream().distinct().toList());
            if (code != 0) return code;
        }
        if (!sem && generated > 0 && (all || method.startsWith("gen.")) && (change == null || change.mayAffectGenerated())) {
            int code = made.generated(units, err, all ? null : method);
            if (code != 0) {
                planted.write(rewriteReport);
                beforeRun(made, store, out, err);
                return code;
            }
        }
        planted.write(rewriteReport);
        if (!all) {
            List<Unit> selected = new ArrayList<>();
            for (Unit u : units) {
                if (u.methods().contains(method)) {
                    selected.add(u.withMethods(List.of(method)));
                }
            }
            units = selected;
            if (units.isEmpty()) {
                err.println("achates diff: no judged ACCEPT method or generated method has the id " + method);
                return 2;
            }
        }
        if (change != null) {
            int before = units.stream().mapToInt(u -> u.methods().size()).sum();
            units = AffectedCommand.narrow(change, units);
            notes.add("diff --affected since " + since + ": " + units.stream().mapToInt(u -> u.methods().size()).sum() + " of " + before + " method(s) in " + units.size() + " unit(s)");
        }
        notes.forEach(out::println);
        if (units.isEmpty()) {
            out.println(change != null ? "diff: nothing affected since " + since : "diff: no judged ACCEPT method to compare, and no generated program");
            return 0;
        }
        Diff.Config config = config(repo, store, p, seed, timeoutMs, jobs, Fingerprints.evidenceJdkIdentity(), sem);
        List<MethodResult> results;
        MutationHits.Trace trace = MutationHits.trace(store, mutationRows ? err : null);
        Sides.Real real = sem ? new Sides.Real(store, List.of("--sem", "run"), List.of()) : new Sides.Real(store);
        try (Sides sides = mutationRows ? new ProgressSides(real, err) : real) {
            Diff diff = new Diff(config, sides);
            results = MutationCalls.differential(stopAtFirstMismatch ? diff.stopAtFirstMismatch() : diff, units, trace);
        }
        if (trace != null) for (MethodResult result : results) {
            String status = result.status() == MethodResult.Status.ERROR && made.preparationFailures.kind(result) == LeanBuild.FailureKind.L1
                    ? "fail" : result.status().name().toLowerCase(java.util.Locale.ROOT);
            trace.unit("diff", EvidenceJudge.diffKey(result.unit(), result.method()), status, java.util.Collections.singletonList(trace.id(result)));
            if (!status.equals("pass")) MutationRows.check(err, "diff", EvidenceJudge.diffKey(result.unit(), result.method()), MutationRows.differentialCheck(result));
        }
        return report(results, p, made.preparationFailures, out, err);
    }

    void beforeRun(DiffUnits made, MemoCache store, PrintWriter out, PrintWriter err) {
        if (mutationRows && !made.partErrors.isEmpty()) MutationRows.parts("diff", made.partErrors, MutationHits.trace(store, err), out);
    }

    int report(List<MethodResult> results, Profile p, DiffUnits.PreparationFailures failures, PrintWriter out, PrintWriter err) {
        if (mutationRows) MutationRows.differential(results, err);
        Report.print(results, p.name(), show, out, err);
        int exit = failures.hasL2(results) ? 2 : Report.passed(results) ? 0 : 1;
        if (mutationRows) {
            long pass = results.stream().filter(MethodResult::passed).count();
            long error = results.stream().filter(r -> r.status() == MethodResult.Status.ERROR
                    && failures.kind(r) != LeanBuild.FailureKind.L1).count();
            long fail = results.size() - pass - error;
            MutationRows.close(out, "diff", error > 0 || results.isEmpty() ? "error" : fail > 0 ? "fail" : "pass",
                    exit, results.size(), pass, fail, error, "");
        }
        return exit;
    }

    static Diff.Config config(Path repo, MemoCache store, Profile p, long seed, long timeoutMs, Integer jobs, String jdk) {
        return config(repo, store, p, seed, timeoutMs, jobs, jdk, false);
    }

    static Diff.Config config(Path repo, MemoCache store, Profile p, long seed, long timeoutMs, Integer jobs, String jdk, boolean sem) {
        String runtime;
        try { runtime = RuntimeKey.of(repo.resolve("lean")); }
        catch (RuntimeException e) { runtime = null; }
        return new Diff.Config(p, seed, new MemoCache(store.root().resolve(sem ? "sem-diff" : "diff")), repo.resolve(Pins.DIRECTORY), runtime,
                Fingerprints.leanIdentity(repo), jdk, timeoutMs, 10_000,
                jobs != null ? Math.max(1, jobs) : Math.min(4, Runtime.getRuntime().availableProcessors()));
    }
}
