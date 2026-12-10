package achates.cli;

import achates.conformance.CaseError;
import achates.conformance.CaseLint;
import achates.conformance.Harness;
import achates.conformance.OpResult;
import achates.conformance.Ops;
import achates.conformance.Rows;
import achates.verify.MemoCache;
import achates.verify.Profile;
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
 * {@code achates conformance}: {@code --check-cases} lints the case files (M1-T5a); the other options run the harness (M1-T5b,
 * PLAN §9.2), which compares the JVM with the Lean definitions of each operation.
 */
@Command(
        name = "conformance",
        mixinStandardHelpOptions = true,
        description = "Conformance cases: the format is docs/conformance-format.md.")
public final class ConformanceCommand implements Callable<Integer> {
    @Option(names = "--mutation-rows", hidden = true)
    boolean mutationRows;
    @Spec CommandSpec spec;

    @Option(names = "--check-cases", description = "Lint case files. With no files, every file of conformance/cases/.")
    boolean checkCases;

    @Option(names = "--ops", split = ",", description = "The operations to run: all, or names separated by commas (docs/conformance-format.md section 3).")
    List<String> ops = new ArrayList<>();

    @Option(names = "--profile", description = "smoke, quick or deep (default: quick). PLAN §10.2.")
    String profile = "quick";

    @Option(names = "--jdk", description = "The JDK home that gives the ground truth (default: the JDK running this command).")
    Path jdk;

    @Option(names = "--seed", description = "The base seed of the random rows (default: ${DEFAULT-VALUE}).")
    long seed = Rows.DEFAULT_SEED;

    @Option(names = "--vectors", description = "Only round-trip the value vectors (tests/values/achates-value-0.1.ndjson); --ops all includes it.")
    boolean vectorsOnly;

    @Option(names = "--affected", description = "Only the operations that `achates affected` lists for the change since --since (and the value vectors when it lists them). With no --ops, all operations are the candidates.")
    boolean affected;

    @Option(names = "--since", defaultValue = "HEAD", description = "With --affected: the git revision to compare the working tree with. Default: ${DEFAULT-VALUE} (the uncommitted change).")
    String since;

    @Option(names = "--cases", description = "The directory of case files (default: <root>/conformance/cases).")
    Path cases;

    @Option(names = "--cache", description = "The memo store (default: $ACHATES_CACHE, else <root>/.achates-cache), under which conformance/ is used.")
    Path cache;

    @Option(names = "--cache-below", description = "Read missing cache entries below; writes remain in --cache (default: ACHATES_CACHE_BELOW).")
    Path cacheBelow;

    @Option(names = "--timeout-ms", description = "The per-call timeout of each side, D13 (default: ${DEFAULT-VALUE}).")
    long timeoutMillis = 2000;

    @Option(names = "--jobs", description = "Operations run at the same time (default: min(4, processors)).")
    Integer jobs;

    @Option(names = "--show", description = "Mismatches to print per operation (default: ${DEFAULT-VALUE}).")
    int show = 5;

    @Option(names = "--root", description = "Repository root (default: the nearest parent directory with versions.toml).")
    Path root;

    @Parameters(paramLabel = "FILE", description = "Case files (with --check-cases).")
    List<Path> files = new ArrayList<>();

    @Override
    public Integer call() throws IOException {
        PrintWriter out = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        if (!checkCases) {
            return harness(out, err);
        }
        List<Path> paths = files;
        boolean listMissing = files.isEmpty();
        if (listMissing) {
            Path dir = (root != null ? root : findRoot(Path.of("").toAbsolutePath())).resolve(CaseLint.DIRECTORY);
            if (Files.isDirectory(dir)) {
                paths = List.of(dir);
            } else {
                out.println(CaseLint.DIRECTORY + ": not present; 0 case files");
                paths = List.of();
            }
        }
        CaseLint.Report r = CaseLint.check(paths);
        for (CaseError e : r.errors()) {
            err.println(e);
        }
        out.println(r.files() + " case file(s), " + r.cases().size() + " valid, " + r.errors().size() + " error(s)");
        if (listMissing && !r.missing().isEmpty()) {
            out.println("no case file yet (" + r.missing().size() + "): " + String.join(" ", r.missing()));
        }
        return r.errors().isEmpty() ? 0 : 1;
    }

    private Integer harness(PrintWriter out, PrintWriter err) throws IOException {
        if (ops.isEmpty() && !vectorsOnly && !affected) {
            err.println("achates conformance: give --ops all|<op>[,<op>...] or --vectors (or --check-cases to lint the case files, or --affected)");
            return 2;
        }
        Profile p;
        try {
            p = Profile.byName(profile);
        } catch (IllegalArgumentException e) {
            err.println("achates conformance: " + e.getMessage());
            return 2;
        }
        Path repo = (root != null ? root : findRoot(Path.of("").toAbsolutePath())).toAbsolutePath().normalize();
        if (!Files.isRegularFile(repo.resolve("lean/lean-toolchain"))) {
            err.println("achates conformance: no lean/lean-toolchain under " + repo + " (--root)");
            return 2;
        }
        Path jdkHome = jdk != null ? jdk : Path.of(System.getProperty("java.home"));
        achates.verify.JdkImage.checked(jdkHome);
        List<String> names = new ArrayList<>();
        boolean vectors = vectorsOnly;
        if (ops.contains("all") || ops.isEmpty() && affected && !vectorsOnly) {
            Ops.all().forEach(o -> names.add(o.name()));
            vectors = true;
            if (ops.size() > 1) {
                err.println("achates conformance: --ops all takes no other name");
                return 2;
            }
        } else {
            for (String o : ops) {
                if (Ops.find(o).isEmpty()) {
                    err.println("achates conformance: no operation '" + o + "' (docs/conformance-format.md section 3)");
                    return 2;
                }
                names.add(o);
            }
        }
        if (affected) {
            achates.affected.Affected change;
            try {
                change = achates.affected.Affected.since(repo, since);
            } catch (achates.affected.Git.GitException e) {
                err.println("achates conformance: --affected: " + e.getMessage());
                return 2;
            }
            int candidates = names.size() + (vectors ? 1 : 0);
            List<String> hit = change.operations(names);
            names.clear();
            names.addAll(hit);
            vectors = vectors && change.vectors();
            out.println("conformance --affected since " + since + ": " + (names.size() + (vectors ? 1 : 0)) + " of " + candidates + " operation(s)" + (names.isEmpty() ? "" : ": " + String.join(",", names)) + (vectors ? " and the value vectors" : ""));
            if (names.isEmpty() && !vectors) {
                return 0;
            }
        }
        try {
            LeanBuild.Result build = LeanBuild.operation(repo.resolve("lean"), err, "build", "conformance");
            if (build.exit() != 0) {
                int exit = LeanBuild.failureKind(build.exit(), build.log()) == LeanBuild.FailureKind.L1 ? 1 : 2;
                if (mutationRows) MutationRows.close(out, "conformance", exit == 1 ? "fail" : "error", exit, 0, 0, 0, 0, "");
                return exit;
            }
        } catch (LeanBuild.Failure failure) {
            err.println(failure.getMessage());
            if (mutationRows) MutationRows.close(out, "conformance", "error", 2, 0, 0, 0, 0, "");
            return 2;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IOException("conformance runner build interrupted", e);
        }
        MemoCache store = CommandStore.create(cache, cacheBelow, repo);
        MutationHits.Trace trace = MutationHits.trace(store, mutationRows ? err : null);
        Harness.Config config = new Harness.Config(repo, cases != null ? cases : repo.resolve(CaseLint.DIRECTORY), jdkHome, p, seed,
                new MemoCache(store.root().resolve("conformance")), timeoutMillis, 10_000,
                jobs != null ? jobs : Math.min(4, Runtime.getRuntime().availableProcessors()), null, List.of());
        Harness harness = new Harness(config);
        List<OpResult> results = runOperations(config.jobs(), names, vectors,
                name -> MutationCalls.operation(harness, name, trace), () -> MutationCalls.vectors(harness, trace),
                mutationRows ? err : null);
        if (trace != null) for (OpResult result : results) if (result.status() != OpResult.Status.NO_CASE) {
            trace.unit("conformance", result.op(), result.status().name().toLowerCase(java.util.Locale.ROOT),
                    java.util.Collections.singletonList(trace.id(result)));
            if (!result.passed()) MutationRows.check(err, "conformance", result.op(), "verdict comparison");
        }
        if (mutationRows) MutationRows.conformance(results, err);
        return report(results, p, out, err);
    }

    /** Same submission, collection and failure rules as Harness.run; progress alone follows completion order. */
    static List<OpResult> runOperations(int jobs, List<String> names, boolean vectors,
            java.util.function.Function<String, OpResult> operation, Callable<OpResult> runVectors, PrintWriter progress) {
        var pool = java.util.concurrent.Executors.newFixedThreadPool(jobs, r -> Thread.ofPlatform().daemon().unstarted(r));
        try {
            List<java.util.concurrent.Future<OpResult>> futures = new ArrayList<>();
            for (String name : names) {
                futures.add(pool.submit(() -> {
                    try {
                        return operation.apply(name);
                    } finally {
                        if (progress != null) MutationRows.progress(progress, name);
                    }
                }));
            }
            if (vectors) futures.add(pool.submit(() -> {
                try {
                    return runVectors.call();
                } finally {
                    if (progress != null) MutationRows.progress(progress, "value-vectors");
                }
            }));
            List<OpResult> results = new ArrayList<>();
            for (var future : futures) {
                try {
                    results.add(future.get());
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                    throw new IllegalStateException(e);
                } catch (java.util.concurrent.ExecutionException e) {
                    throw new IllegalStateException("the harness failed: " + e.getCause(), e.getCause());
                }
            }
            return results;
        } finally {
            pool.shutdownNow();
        }
    }

    int report(List<OpResult> results, Profile p, PrintWriter out, PrintWriter err) {
        out.printf("conformance, profile %s%n", p.name());
        out.printf("%-14s %-8s %9s %9s %8s %8s %9s %10s %10s %s%n", "operation", "result", "rows", "mismatch", "timeouts", "not run", "stop fail", "jvm ms", "model ms", "");
        boolean ok = true;
        List<String> missing = new ArrayList<>();
        for (OpResult r : results) {
            if (r.status() == OpResult.Status.NO_CASE) {
                missing.add(r.op());
                continue;
            }
            ok &= r.passed();
            out.printf("%-14s %-8s %9d %9d %8d %8d %9d %10d %10d %s%n", r.op(), r.status().toString().toLowerCase(java.util.Locale.ROOT),
                    r.rows().total(), r.mismatchCount(), r.jvmTimeouts() + r.modelTimeouts() + r.crashes(),
                    r.jvmNotRun() + r.modelNotRun(), r.jvmStoppedAfterFailures() + r.modelStoppedAfterFailures(), r.jvmMillis(), r.modelMillis(),
                    r.cached() ? "(memoized)" : "");
            if (r.status() == OpResult.Status.ERROR) {
                err.println(r.op() + ": " + r.note());
            }
            int shown = 0;
            for (OpResult.Mismatch m : r.mismatches()) {
                if (shown++ >= show) {
                    break;
                }
                err.printf("  %s row %d %s: %s%n    jvm:   %s%n    model: %s%n", r.op(), m.row(), m.verdict().id(), m.input(), m.jvm(), m.model());
            }
            if (r.jvmTimeouts() + r.modelTimeouts() + r.crashes() > 0) {
                err.printf("  %s: %d JVM timeout(s), %d model timeout(s), %d crash(es): a timeout is never a pass (D13)%n", r.op(),
                        r.jvmTimeouts(), r.modelTimeouts(), r.crashes());
            }
            if (r.jvmNotRun() + r.modelNotRun() > 0) {
                err.printf("  %s: %d JVM row(s) not run, %d model row(s) not run; failures at cap stops: %d JVM, %d model%n",
                        r.op(), r.jvmNotRun(), r.modelNotRun(), r.jvmStoppedAfterFailures(), r.modelStoppedAfterFailures());
            }
        }
        if (!missing.isEmpty()) {
            out.println("no case file yet (" + missing.size() + "): " + String.join(" ", missing));
        }
        long bad = results.stream().filter(r -> r.status() != OpResult.Status.NO_CASE && !r.passed()).count();
        out.printf("%d operation(s) run, %d failed%n", results.size() - missing.size(), bad);
        out.printf("%d JVM timeout(s), %d model timeout(s), %d crash(es); %d JVM row(s) not run, %d model row(s) not run; %d JVM failure(s), %d model failure(s) stopped batches%n",
                results.stream().mapToLong(OpResult::jvmTimeouts).sum(), results.stream().mapToLong(OpResult::modelTimeouts).sum(),
                results.stream().mapToLong(OpResult::crashes).sum(), results.stream().mapToLong(OpResult::jvmNotRun).sum(),
                results.stream().mapToLong(OpResult::modelNotRun).sum(), results.stream().mapToLong(OpResult::jvmStoppedAfterFailures).sum(),
                results.stream().mapToLong(OpResult::modelStoppedAfterFailures).sum());
        int exit = ok ? 0 : 1;
        if (mutationRows) {
            long pass = results.stream().filter(OpResult::passed).count();
            long failed = results.stream().filter(r -> r.status() == OpResult.Status.FAIL).count();
            long errors = results.stream().filter(r -> r.status() == OpResult.Status.ERROR).count();
            MutationRows.close(out, "conformance", errors > 0 || pass + failed == 0 ? "error" : failed > 0 ? "fail" : "pass",
                    exit, pass + failed + errors, pass, failed, errors, "");
        }
        return exit;
    }

    private static Path findRoot(Path from) {
        for (Path p = from; p != null; p = p.getParent()) {
            if (Files.isRegularFile(p.resolve("versions.toml"))) {
                return p;
            }
        }
        return from;
    }
}
