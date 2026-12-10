package achates.cli;

import achates.diff.Diff;
import achates.diff.MethodResult;
import achates.diff.Sides;
import achates.diff.Unit;
import achates.evidence.EvidenceFile;
import achates.evidence.EvidenceFile.Check;
import achates.evidence.EvidenceFile.Judged;
import achates.fixture.Compilers;
import achates.fixture.Fixture;
import achates.fixture.FixtureBuild;
import achates.fixture.FixtureError;
import achates.fixture.FixtureSet;
import achates.fixture.Milestone;
import achates.verify.MemoCache;
import achates.verify.Profile;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.concurrent.Callable;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Parameters;
import picocli.CommandLine.Spec;

/**
 * {@code achates evidence <fixture>|--all} (PLAN §6.5, §9.4; docs/fixture-format.md sections 6 and 10): for every judged method of every active fixture,
 * under every wired compiler, the part's verdict and reasons against the checker's manifest and each evidence kind the part declares ({@link EvidenceJudge}).
 * The result of each fixture and compiler is compared with {@code tests/fixtures/expected/evidence/} (or written there, with {@code --update}).
 */
@Command(
        name = "evidence",
        mixinStandardHelpOptions = true,
        description = "Checks the verdict, the reasons and the evidence of the fixtures (docs/fixture-format.md section 6): the verdict and reasons of each judged part must equal the"
                + " manifest's, `diff+monitor` reads the differential's result for the method, `monitor` runs the witness under the heap-shape monitor, `none` runs nothing;"
                + " `static-read` checks SR1/SR2 on class-file bytes without a witness. Supports instance methods and constructors, static-write and shared-vs-copied. Needs `achates fixtures build` first. Exit 0 when every part passes and"
                + " every result equals the one in tests/fixtures/expected/evidence; 1 when a part fails or a result differs; 2 on a usage error.")
public final class EvidenceCommand implements Callable<Integer> {
    DocumentInput.Reader documentReader = DocumentInput::read;
    /** Where the results are, under {@code tests/fixtures/expected}. */
    static final String EVIDENCE = "evidence";

    private static final ExpectedResults.Kind KIND = new ExpectedResults.Kind("evidence result", "`achates evidence --all --update`", ".evidence.json");

    @Spec CommandSpec spec;

    @Option(names = "--all", description = "Every active fixture (the default when no path is given is an error: say which).")
    boolean all;

    @Option(names = "--update", description = "Write passing results to tests/fixtures/expected/evidence, and remove the stale ones unless paths were given.")
    boolean update;

    @Option(names = "--profile", defaultValue = "quick", description = "The profile of the differential results that `diff+monitor` reads: smoke, quick or deep. Default: ${DEFAULT-VALUE}.")
    String profile;

    @Option(names = "--seed", description = "The base seed of the differential's random inputs (default: ${DEFAULT-VALUE}).")
    long seed = achates.conformance.Rows.DEFAULT_SEED;

    @Option(names = "--timeout-ms", defaultValue = "2000", description = "The per-call timeout of the differential. Default: ${DEFAULT-VALUE}.")
    long timeoutMs;

    @Option(names = "--jobs", description = "Differential units that run at the same time (default: min(4, processors)).")
    Integer jobs;

    @Option(names = "--built", description = "Output directory of `fixtures build` (default: build/fixtures under the root).")
    Path built;

    @Option(names = "--milestone", paramLabel = "M<n>", description = "Current milestone (default: STATUS.md).")
    String milestone;

    @Option(names = "--with-waiting", description = "Judge the fixtures that wait for a task of STATUS.md \"Waiting fixtures\" as if every task were done (for the builder of an awaited task, before its Done line).")
    boolean withWaiting;

    @Option(names = "--verbose", description = "Print the details of every check that has some (a witness run's activations and the checks that reported).")
    boolean verbose;

    @Option(names = "--show", defaultValue = "20", description = "Failing methods to print. Default: ${DEFAULT-VALUE}.")
    int show;

    @Option(names = "--cache", description = "The memo store (default: $ACHATES_CACHE, else <root>/.achates-cache), under which diff/ and evidence/ results are kept.")
    Path cache;

    @Option(names = "--cache-below", description = "Read missing cache entries below; writes remain in --cache (default: ACHATES_CACHE_BELOW).")
    Path cacheBelow;

    @Option(names = "--mutation-rows", hidden = true)
    boolean mutationRows;

    @Option(names = "--root", description = "Repository root (default: the nearest parent directory with versions.toml).")
    Path root;

    @Parameters(paramLabel = "FIXTURE", description = "Fixture files or directories (with --all: all of tests/fixtures).")
    List<Path> paths = new ArrayList<>();

    @Override
    public Integer call() throws IOException, InterruptedException {
        PrintWriter out = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        if (all == !paths.isEmpty()) {
            err.println("achates evidence: give --all or the fixtures to check, not both and not neither");
            return 2;
        }
        Profile p;
        try {
            p = Profile.byName(profile);
        } catch (IllegalArgumentException e) {
            err.println("achates evidence: " + e.getMessage());
            return 2;
        }
        if (timeoutMs <= 0) {
            err.println("achates evidence: --timeout-ms must be positive");
            return 2;
        }
        Path repo = (root != null ? root : FixturesCommand.findRoot(Path.of("").toAbsolutePath())).toAbsolutePath().normalize();
        if (!java.nio.file.Files.isRegularFile(repo.resolve("lean").resolve("lean-toolchain"))) {
            err.println("achates evidence: no lean/lean-toolchain under " + repo + " (--root)");
            return 2;
        }
        int ms = milestone == null ? Milestone.current(repo) : Milestone.parse(milestone);
        if (ms < 0) {
            err.println("achates evidence: --milestone is a token on PLAN section 14's road, not '" + milestone + "'");
            return 2;
        }
        achates.diff.Fingerprints.evidenceJdkIdentity(); // stop before fixture extraction writes the store
        MemoCache store = CommandStore.create(cache, cacheBelow, repo);
        Path builtDir = (built != null ? built : repo.resolve("build/fixtures")).toAbsolutePath().normalize();
        FixtureSet set = FixtureSet.load(repo, paths, withWaiting);
        for (FixtureError e : set.errors()) {
            err.println(e);
        }
        if (!set.errors().isEmpty()) {
            err.println("achates evidence: " + set.errors().size() + " header error(s) (run `achates fixtures lint`)");
            return 1;
        }
        GoldenIr.Extraction found = GoldenIr.extract(set, ms, builtDir, Rewrites.NONE, ExtractionMemo.of(store, Rewrites.NONE), documentReader);
        for (FixtureError e : found.errors()) {
            err.println(e);
        }
        if (!found.errors().isEmpty()) {
            err.println("achates evidence: " + found.errors().size() + " error(s) before any run (run `achates fixtures build`)");
            beforeRun(found.errors(), store, out, err);
            return 1;
        }
        // `diff+monitor` is the differential's result for the method under its key (PLAN section 10.3): the same units, the same configuration as `achates diff`, so a
        // result that `achates diff` stored is read, and one that it did not is computed once and stored for it.
        List<Unit> units = new ArrayList<>();
        DiffUnits made = new DiffUnits(repo, ms, builtDir, paths, DiffCommand.DEFAULT_GEN_SEED, 0, 1, store).withWaiting(withWaiting);
        made.fixtures(set, found, units, new ArrayList<>());
        Map<String, MethodResult> diff = new LinkedHashMap<>();
        MutationHits.Trace trace = MutationHits.trace(store, mutationRows ? err : null);
        if (!units.isEmpty()) {
            Diff.Config config = DiffUnits.config(repo, store, p, seed, timeoutMs, jobs);
            try (Sides sides = mutationRows ? new ProgressSides(new Sides.Real(store), err) : new Sides.Real(store)) {
                for (MethodResult r : MutationCalls.differential(new Diff(config, sides), units, trace)) {
                    diff.put(EvidenceJudge.diffKey(r.unit(), r.method()), r);
                }
            }
        }
        EvidenceJudge judge = new EvidenceJudge(store, diff).preparationFailures(made.preparationFailures);
        if (mutationRows) judge.progress(err).trace(trace);
        Map<String, byte[]> files = new TreeMap<>();
        Map<String, Fixture> owners = new LinkedHashMap<>();
        java.util.Set<String> failedMethods = new java.util.LinkedHashSet<>();
        int methods = 0;
        int passed = 0;
        int failed = 0;
        int stops = 0;
        long mutationPass = 0, mutationFail = 0, mutationError = 0;
        boolean mutationDeferred = false;
        long resolverErrors = 0;
        Map<String, Integer> pending = new TreeMap<>();
        List<String> failures = new ArrayList<>();
        for (Fixture f : set.fixtures()) {
            if (!f.active(ms)) {
                continue;
            }
            for (String c : f.compilers()) {
                if (!FixtureBuild.wired(c, ms)) {
                    continue;
                }
                if (f.stop()) {
                    stops++;
                    mutationPass++;
                    if (trace != null) trace.unit("evidence", "stop|" + GoldenIr.packageDir(c, f), "pass", List.of());
                    continue;
                }
                Path classes = FixtureBuild.classDir(builtDir, c, f);
                List<FixtureError> errors = new ArrayList<>();
                List<Judged> judged = judge.judge(f, c, classes, f.document() ? List.of() : Compilers.classPath(c, classes), found.manifests().get(GoldenIr.relativeManifest(c, f)), GoldenIr.packageDir(c, f), ms, errors,
                        found.parsed().get(GoldenIr.relative(c, f)));
                errors.forEach(e -> failures.add(e.toString()));
                if (trace != null) for (int i = 0; i < errors.size(); i++)
                    trace.unit("evidence", "selector|" + GoldenIr.packageDir(c, f) + "|" + i + "|" + errors.get(i), "error", List.of());
                resolverErrors += errors.size();
                boolean fixtureFailed = !errors.isEmpty();
                boolean methodFailed = false;
                for (Judged j : judged) {
                    methods++;
                    var kind = judge.mutationKind(GoldenIr.packageDir(c, f), j);
                    if (trace != null) trace.unit("evidence", EvidenceJudge.diffKey(GoldenIr.packageDir(c, f), j.id()),
                            kind.name().toLowerCase(java.util.Locale.ROOT), judge.resultsUsed(j));
                    switch (kind) {
                        case PASS -> mutationPass++;
                        case FAIL -> mutationFail++;
                        case ERROR -> mutationError++;
                        case DEFERRED -> mutationDeferred = true;
                    }
                    if (verbose) {
                        for (Check k : j.checks()) {
                            if (!k.detail().isEmpty()) {
                                out.println(f.key() + " [" + c + "] " + j.id() + ": " + k.kind() + " " + k.status() + ": " + k.detail());
                            }
                        }
                    }
                    if (j.failed()) {
                        failed++;
                        fixtureFailed = true;
                        methodFailed = true;
                        failures.add(f.key() + " [" + c + "] " + j.id() + ": " + why(j));
                    } else if (j.passed()) {
                        passed++;
                    } else {
                        for (Check k : j.checks()) {
                            if (k.status().equals(Check.PENDING)) {
                                pending.merge(k.kind(), 1, Integer::sum);
                            }
                        }
                    }
                }
                if (f.document() && !all) {
                    Path stale = repo.resolve(FixtureSet.DIRECTORY).resolve(GoldenIr.EXPECTED).resolve(EVIDENCE).resolve(EvidenceJudge.relative(c, f));
                    if (update) java.nio.file.Files.deleteIfExists(stale);
                    else if (java.nio.file.Files.isRegularFile(stale)) {
                        failures.add("STALE evidence result: " + EvidenceJudge.relative(c, f) + " (a document fixture has no evidence result)");
                        if (trace != null) {
                            trace.unit("evidence", "artifact|" + EvidenceJudge.relative(c, f), "error", List.of());
                            MutationRows.check(err, "evidence", "artifact|" + EvidenceJudge.relative(c, f), "golden");
                        }
                        resolverErrors++;
                    }
                }
                if (!fixtureFailed && !f.document()) {
                    String rel = EvidenceJudge.relative(c, f);
                    files.put(rel, EvidenceFile.render(f.key(), c, judged).getBytes(StandardCharsets.UTF_8));
                    owners.put(rel, f);
                } else if (methodFailed && !f.document()) {
                    failedMethods.add(EvidenceJudge.relative(c, f));
                }
            }
        }
        for (int i = 0; i < failures.size() && i < show; i++) {
            err.println(failures.get(i));
        }
        if (failures.size() > show) {
            err.println("... " + (failures.size() - show) + " more");
        }
        pending.forEach((kind, n) -> out.println("evidence pending: " + kind + ", " + n + " method(s)"));
        Path expected = repo.resolve(FixtureSet.DIRECTORY).resolve(GoldenIr.EXPECTED).resolve(EVIDENCE);
        boolean partial = !all;
        int differs = 0;
        if (update) {
            ExpectedResults.update(files, expected, KIND, partial).forEach(out::println);
        } else {
            GoldenIr.Report r = ExpectedResults.compare(files, owners, failedMethods, expected, KIND, ms, partial);
            r.lines().forEach(failures.isEmpty() ? out::println : err::println);
            differs = r.failures();
            if (trace != null && failed == 0) for (String line : r.lines())
                if (line.startsWith("MISSING ") || line.startsWith("DIFFERS ") || line.startsWith("STALE "))
                    {
                        trace.unit("evidence", "artifact|" + line, "error", List.of());
                        MutationRows.check(err, "evidence", "artifact|" + line, "golden");
                    }
            out.println("evidence results: " + r.matched() + " equal to tests/fixtures/expected/evidence, " + r.failures() + " differ or are stale or missing, " + r.missingCurrent()
                    + " missing (a fixture of M" + ms + ", listed)");
        }
        int pendingMethods = methods - passed - failed;
        out.println("evidence: " + methods + " method(s) judged, " + passed + " pass, " + pendingMethods + " pending, " + failed + " fail," + (stops > 0 ? " " + stops + " stop(s)," : "") + " milestone M" + ms
                + ", " + diff.size() + " differential result(s) read");
        int exit = made.preparationFailures.hasL2(diff.values()) ? 2 : failed == 0 && failures.isEmpty() && differs == 0 ? 0 : 1;
        // A selector or an artifact is a harness unit beside the judged methods.
        // Missing current-milestone artifacts are listed by compare, not failures.
        if (mutationRows && !mutationDeferred) {
            long harnessUnits = resolverErrors + (failed == 0 ? differs : 0);
            mutationError += harnessUnits;
            String judgement = mutationError > 0 || methods + stops == 0 ? "error" : mutationFail > 0 ? "fail" : "pass";
            MutationRows.close(out, "evidence", judgement, exit, methods + stops + harnessUnits, mutationPass, mutationFail, mutationError, "");
        }
        return exit;
    }

    void beforeRun(List<FixtureError> errors, MemoCache store, PrintWriter out, PrintWriter err) {
        if (mutationRows) MutationRows.parts("evidence", errors, MutationHits.trace(store, err), out);
    }

    private static String why(Judged j) {
        List<String> parts = new ArrayList<>(j.problems());
        for (Check k : j.checks()) {
            if (k.status().equals(Check.FAIL)) {
                parts.add(k.kind() + ": " + k.detail());
            }
        }
        return String.join("; ", parts);
    }
}
