package achates.cli;

import achates.conformance.Hashes;
import achates.conformance.Verdict;
import achates.diff.Diff;
import achates.diff.Fingerprints;
import achates.diff.MethodResult;
import achates.diff.Pins;
import achates.diff.Sides;
import achates.diff.Unit;
import achates.fixture.Compilers;
import achates.ir.Ir;
import achates.lift.ClassPath;
import achates.scan.ScanException;
import achates.scan.ScanReport;
import achates.verify.CacheKey;
import achates.verify.MemoCache;
import achates.verify.Profile;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.concurrent.Callable;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Spec;

/**
 * {@code achates eval-corpus} (PLAN M7 task 2, {@code docs/scan.md} section 8): the libraries of {@code realworld/libs.toml}, each scanned, counted and run through
 * the differential and the heap-shape monitor, in one report. For each library: the hashes of its jars are checked ({@link CorpusLibs#verify}); {@link Scanner} scans
 * every class of its jar on the class path of the jar and its dependencies, and the report of the library's own classes is written under {@code docs/runs/M7-scan/};
 * {@link CorpusCounts} adds the three counts; {@link CorpusUnits} makes a Lean package for each chunk of the accepted methods and {@link Diff} runs them at the
 * profile, each result memoized as {@code achates diff}'s are. A method or a unit that the pipeline stops on is a failure line and the run goes on.
 */
@Command(
        name = "eval-corpus",
        mixinStandardHelpOptions = true,
        description = "Evaluates the libraries of realworld/libs.toml: scan report, counts and the differential with the monitor over every accepted method (docs/scan.md section 8)."
                + " Downloads nothing: the jars are in --jars, by scripts/fetch-corpus-jars.sh; a missing jar or a hash that differs stops the run. Exit 0 when the reports are"
                + " written and no accepted method has a mismatch, a monitor violation or a timeout; 1 when one has (the reports are written); 2 when the request cannot be answered"
                + " as given (an unreadable libs file, a jar that is missing or differs, an unknown library) and nothing is written.")
public final class EvalCorpusCommand implements Callable<Integer> {
    @Spec CommandSpec spec;

    @Option(names = "--libs", required = true, paramLabel = "FILE", description = "realworld/libs.toml.")
    Path libs;

    @Option(names = "--profile", defaultValue = "quick", description = "smoke, quick or deep (PLAN §10.2). Default: ${DEFAULT-VALUE}.")
    String profile;

    @Option(names = "--report", required = true, paramLabel = "FILE.MD", description = "The Markdown report; the JSON (schema achates-eval-corpus/0.1) is written beside it with .json for .md.")
    Path report;

    @Option(names = "--only", paramLabel = "NAME", description = "Only this library (repeat the option); a library that is a dependency of it is on its class path, not evaluated.")
    List<String> only = new ArrayList<>();

    @Option(names = "--jars", paramLabel = "DIR", description = "The directory of the jars (default: jars/ beside --libs).")
    Path jars;

    @Option(names = "--scan-dir", paramLabel = "DIR", description = "Where the scan reports and the intrinsics censuses go (default: docs/runs/M7-scan under the root).")
    Path scanDir;

    @Option(names = "--out", paramLabel = "DIR", description = "Where the Lean packages and the case files go, one directory for each library (default: build/eval-corpus under the root;"
            + " never build/fixtures-lean).")
    Path outDir;

    @Option(names = "--chunk", defaultValue = "25", description = "Accepted methods in one Lean package, and one memo key. Default: ${DEFAULT-VALUE}.")
    int chunk;

    @Option(names = "--no-diff", description = "Scan and count only; the differential is not run.")
    boolean noDiff;

    @Option(names = "--seed", description = "The base seed of the random inputs (default: ${DEFAULT-VALUE}).")
    long seed = achates.conformance.Rows.DEFAULT_SEED;

    @Option(names = "--timeout-ms", defaultValue = "2000", description = "The per-call timeout of each side, D13. Default: ${DEFAULT-VALUE}.")
    long timeoutMs;

    @Option(names = "--jobs", description = "Units that run at the same time (default: min(4, processors)).")
    Integer jobs;

    @Option(names = "--cache", description = "The memo store (default: $ACHATES_CACHE, else <root>/.achates-cache).")
    Path cache;

    @Option(names = "--cache-below", description = "Read missing cache entries below; writes remain in --cache (default: ACHATES_CACHE_BELOW).")
    Path cacheBelow;

    @Option(names = "--root", description = "Repository root (default: the nearest parent directory with versions.toml).")
    Path root;

    @Override
    public Integer call() throws Exception {
        PrintWriter out = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        Profile p;
        try {
            p = Profile.byName(profile);
        } catch (IllegalArgumentException e) {
            err.println("achates eval-corpus: " + e.getMessage());
            return 2;
        }
        if (chunk < 1 || timeoutMs <= 0) {
            err.println("achates eval-corpus: --chunk and --timeout-ms must be positive");
            return 2;
        }
        Path repo = (root != null ? root : FixturesCommand.findRoot(Path.of("").toAbsolutePath())).toAbsolutePath().normalize();
        Path leanDir = repo.resolve("lean");
        if (!noDiff && !Files.isRegularFile(leanDir.resolve("lean-toolchain"))) {
            err.println("achates eval-corpus: no lean/lean-toolchain under " + repo + " (--root)");
            return 2;
        }
        List<CorpusLibs.Library> all;
        try {
            all = CorpusLibs.read(libs);
        } catch (IOException | CorpusLibs.LibsException e) {
            err.println("achates eval-corpus: " + e.getMessage());
            return 2;
        }
        List<CorpusLibs.Library> chosen = new ArrayList<>();
        for (String name : only.stream().distinct().toList()) {
            CorpusLibs.Library found = all.stream().filter(l -> l.name().equals(name)).findFirst().orElse(null);
            if (found == null) {
                err.println("achates eval-corpus: --only " + name + ": libraries are " + all.stream().map(CorpusLibs.Library::name).toList());
                return 2;
            }
            chosen.add(found);
        }
        if (only.isEmpty()) {
            chosen = all;
        }
        Path jarDir = jars != null ? jars : (libs.getParent() == null ? Path.of("jars") : libs.getParent().resolve("jars"));
        Map<String, CorpusBounds.Resolved> bounds = new LinkedHashMap<>();
        try {
            for (CorpusLibs.Library l : chosen) {
                CorpusLibs.verify(jarDir, l);
            }
            // a bound that names a method, a target or a range the jar does not have stops the run here, with the line of the libs file, before anything is written
            for (CorpusLibs.Library l : chosen) {
                bounds.put(l.name(), CorpusBounds.resolve(libs.toString(), l, CorpusLibs.path(jarDir, l.jar())));
            }
        } catch (IOException | CorpusLibs.LibsException e) {
            err.println("achates eval-corpus: " + e.getMessage());
            return 2;
        }
        Path scans = (scanDir != null ? scanDir : repo.resolve("docs/runs/M7-scan")).toAbsolutePath().normalize();
        Path packages = (outDir != null ? outDir : repo.resolve("build/eval-corpus")).toAbsolutePath().normalize();
        if (!noDiff) {
            Fingerprints.evidenceJdkIdentity(); // stop before any unit can write a store entry
        }
        MemoCache store = CommandStore.create(cache, cacheBelow, repo);
        Evaluation run = new Evaluation(repo, leanDir, store, p, jarDir, scans, packages, out, err, libs.toString(), bounds);
        List<CorpusReport.Library> results = new ArrayList<>();
        boolean finding = false;
        for (CorpusLibs.Library l : chosen) {
            CorpusReport.Library r;
            try {
                r = run.library(l);
            } catch (CorpusLibs.LibsException e) {
                err.println("achates eval-corpus: " + e.getMessage());
                return 2;
            }
            results.add(r);
            if (r.differential()) {
                finding |= r.totals().count("mismatch") + r.totals().count("violation") + r.totals().count("timeout") > 0;
            }
        }
        String shownLibs = libs.toString();
        write(report, CorpusReport.markdown(p.name(), seed, timeoutMs, shownLibs, results));
        write(jsonOf(report), CorpusReport.json(p.name(), seed, timeoutMs, shownLibs, results));
        out.println("eval-corpus: " + results.size() + " librar" + (results.size() == 1 ? "y" : "ies") + ", report " + report);
        return finding ? 1 : 0;
    }

    static Path jsonOf(Path markdown) {
        String n = markdown.getFileName().toString();
        String json = n.endsWith(".md") ? n.substring(0, n.length() - 3) + ".json" : n + ".json";
        return markdown.resolveSibling(json);
    }

    static void write(Path file, byte[] bytes) throws IOException {
        Path parent = file.toAbsolutePath().getParent();
        if (parent != null) {
            Files.createDirectories(parent);
        }
        Files.write(file, bytes);
    }

    /** The work on the libraries of one run. */
    private final class Evaluation {
        private final Path repo;
        private final Path leanDir;
        private final MemoCache store;
        private final Profile profile;
        private final Path jarDir;
        private final Path scans;
        private final Path packages;
        private final PrintWriter out;
        private final PrintWriter err;
        private final String libsFile;
        private final Map<String, CorpusBounds.Resolved> bounds;

        Evaluation(Path repo, Path leanDir, MemoCache store, Profile profile, Path jarDir, Path scans, Path packages, PrintWriter out, PrintWriter err, String libsFile,
                Map<String, CorpusBounds.Resolved> bounds) {
            this.libsFile = libsFile;
            this.bounds = bounds;
            this.repo = repo;
            this.leanDir = leanDir;
            this.store = store;
            this.profile = profile;
            this.jarDir = jarDir;
            this.scans = scans;
            this.packages = packages;
            this.out = out;
            this.err = err;
        }

        String shown(Path p) {
            Path abs = p.toAbsolutePath().normalize();
            return abs.startsWith(repo) ? repo.relativize(abs).toString().replace('\\', '/') : abs.toString();
        }

        CorpusReport.Library library(CorpusLibs.Library lib) throws Exception {
            String compiler = lib.jar().language().equals("kotlin") ? "kotlinc" : "javac";
            List<Path> jarPaths = lib.classPath().stream().map(j -> CorpusLibs.path(jarDir, j)).toList();
            List<Path> liftPath = new ArrayList<>(jarPaths);
            if (lib.usesKotlinStdlib()) {
                liftPath.add(Compilers.kotlinStdlib());
            }
            Path own = jarPaths.get(0);
            out.println("eval-corpus: " + lib.name() + ": scanning " + shown(own) + (lib.dependencies().isEmpty() ? "" : " with " + lib.dependencies().size() + " dependency jar(s)"));
            out.flush();

            long t0 = System.nanoTime();
            ScanReport whole = scan(compiler, jarPaths, liftPath);
            Set<String> ownClasses = ClassPath.of(List.of(own)).classes();
            ScanReport scan = lib.dependencies().isEmpty() ? whole : restrict(whole, ownClasses);
            long scanMillis = millis(t0);
            requireListed(libsFile, lib, scan.rows().stream().map(ScanReport.Row::id).collect(java.util.stream.Collectors.toSet()));
            Path mdFile = scans.resolve(lib.name() + ".md");
            Path jsonFile = scans.resolve(lib.name() + ".json");
            write(mdFile, scan.toMarkdown().getBytes(StandardCharsets.UTF_8));
            write(jsonFile, scan.toJson());
            ScanReport.Summary s = scan.summary();
            out.println("eval-corpus: " + lib.name() + ": " + s.methods() + " methods, " + s.accepted() + " accepted, " + s.rejected() + " rejected, " + s.failures() + " scan failure(s)");
            out.flush();

            long t1 = System.nanoTime();
            CorpusCounts.Census census = CorpusCounts.census(own, CorpusCounts.declaredIntrinsics());
            CorpusCounts.Refusals refusals = CorpusCounts.refusals(ClassPath.of(liftPath), scan.rows());
            Path intrinsics = scans.resolve("intrinsics-" + lib.name() + ".txt");
            write(intrinsics, CorpusCounts.intrinsicsText(lib.name(), shown(own), lib.jar().sha256(), census, CorpusCounts.declaredIntrinsics()).getBytes(StandardCharsets.UTF_8));
            long countMillis = millis(t1);

            List<String> accepted = new ArrayList<>();
            int initializers = 0;
            for (ScanReport.Row row : scan.rows()) {
                if (row.entry() && row.verdict().equals(ScanReport.ACCEPTED)) {
                    if (row.id().contains("#<clinit>")) {
                        initializers++;
                    } else {
                        accepted.add(row.id());
                    }
                }
            }
            Map<String, String> kinds = new LinkedHashMap<>();
            List<CorpusReport.Problem> problems = new ArrayList<>();
            List<CorpusReport.Failure> failures = new ArrayList<>();
            Map<String, Integer> closure = new LinkedHashMap<>();
            long extractMillis = 0;
            long leanMillis = 0;
            long diffMillis = 0;
            long rows = 0;
            long jvmMillis = 0;
            long modelMillis = 0;
            int memoized = 0;
            if (!noDiff) {
                DiffUnits.PreparationFailures preparation = new DiffUnits.PreparationFailures();
                CorpusUnits units = new CorpusUnits(leanDir, store, preparation);
                Path libOut = packages.resolve(lib.name());
                long t2 = System.nanoTime();
                CorpusUnits.Built built = units.build(lib.name(), compiler, liftPath, accepted, libOut, chunk, bounds.getOrDefault(lib.name(), CorpusBounds.Resolved.NONE));
                extractMillis = millis(t2);
                closure.putAll(built.closure());
                for (CorpusUnits.Failure f : built.failures()) {
                    failures.add(new CorpusReport.Failure(f.subject(), f.kind(), f.message()));
                    if (!f.subject().startsWith("corpus/")) {
                        kinds.put(f.subject(), "failure");
                    }
                }
                int methods = built.units().stream().mapToInt(u -> u.methods().size()).sum();
                out.println("eval-corpus: " + lib.name() + ": " + built.units().size() + " unit(s), " + methods + " method(s) to compare, " + built.failures().size() + " failure(s) before the differential");
                out.flush();
                List<MethodResult> results = List.of();
                if (!built.units().isEmpty()) {
                    long t3 = System.nanoTime();
                    Diff.Config config = DiffUnits.config(repo, store, profile, seed, timeoutMs, jobs);
                    try (Sides sides = new Sides.Real(store)) {
                        results = MutationCalls.differential(new Diff(config, sides), built.units(), null);   // the one call of Diff.run that mutation/References allows
                    }
                    diffMillis = millis(t3);
                }
                leanMillis = units.leanBuildMillis();
                Path cases = libOut.resolve("cases");
                for (MethodResult r : results) {
                    String kind = kindOf(r);
                    kinds.put(r.method(), kind);
                    rows += r.rows();
                    jvmMillis += r.jvmMillis();
                    modelMillis += r.modelMillis();
                    if (r.cached()) {
                        memoized++;
                    }
                    if (!kind.equals("pass")) {
                        String casePath = "";
                        if (!kind.equals("failure") && !r.mismatches().isEmpty()) {
                            casePath = shown(writeCase(cases, r));
                        }
                        problems.add(new CorpusReport.Problem(r.method(), kind, detail(r, kind, preparation), casePath));
                    }
                }
                // a method that no unit holds is counted as a failure too, so that the totals add up to the accepted methods
                for (String id : accepted) {
                    kinds.putIfAbsent(id, "failure");
                }
            }
            Map<String, Integer> byKind = new LinkedHashMap<>();
            for (String k : CorpusReport.KINDS) {
                byKind.put(k, 0);
            }
            if (!noDiff) {
                for (String id : accepted) {
                    byKind.merge(kinds.getOrDefault(id, "failure"), 1, Integer::sum);
                }
            }
            CorpusReport.Totals totals = new CorpusReport.Totals(byKind, rows, memoized, jvmMillis, modelMillis);
            Map<String, Integer> buckets = new LinkedHashMap<>();
            CorpusReport.BUCKETS.forEach(b -> buckets.put(b, 0));
            int max = 0;
            long sum = 0;
            for (int size : closure.values()) {
                buckets.merge(CorpusReport.bucket(size), 1, Integer::sum);
                max = Math.max(max, size);
                sum += size;
            }
            if (!noDiff) {
                out.println("eval-corpus: " + lib.name() + ": differential " + byKind);
                out.flush();
            }
            return new CorpusReport.Library(lib.name(), lib.jar().language(), shown(own), lib.jar().sha256(), jarPaths.stream().map(this::shown).toList(),
                    ownClasses.size(), scan, CorpusReport.packages(scan, kinds), census, refusals, shown(intrinsics), shown(mdFile), buckets, closure.size(), max,
                    closure.isEmpty() ? 0 : (double) sum / closure.size(), !noDiff, totals, problems, failures,
                    new CorpusReport.Times(scanMillis, countMillis, extractMillis, leanMillis, diffMillis), initializers, appliedBounds(lib, accepted));
        }

        /**
         * The bounds of {@code lib} that the differential applied, as written. A bound on a method that is listed but not accepted applies to nothing (it is no
         * entry of a unit): it is said on the console and left out of the report.
         */
        private List<CorpusReport.Bounded> appliedBounds(CorpusLibs.Library lib, List<String> accepted) {
            List<CorpusReport.Bounded> out = new ArrayList<>();
            for (CorpusLibs.Bound b : lib.bounds()) {
                if (accepted.contains(b.method())) {
                    out.add(new CorpusReport.Bounded(b.method(), b.bound()));
                } else {
                    this.out.println("eval-corpus: " + lib.name() + ": " + libsFile + ":" + b.methodLine() + ": " + b.method() + " is not an accepted method; its bound applies to nothing");
                }
            }
            return out;
        }

        /** The scan of the whole class path, kept in the memo under the class files, the compiler and the code of the scan. */
        private ScanReport scan(String compiler, List<Path> scanPath, List<Path> hashPath) throws Exception {
            ExtractionMemo memo = ExtractionMemo.of(store, Rewrites.NONE);
            CacheKey key = null;
            if (memo != null) {
                key = memo.unitKey("eval-corpus-scan", compiler, ExtractionMemo.classPathHash(hashPath), List.of("all"))
                        .string("scan-code", Hashes.code(Scanner.class, ScanReport.class));
                Optional<Map<String, byte[]>> kept = memo.read(key);
                if (kept.isPresent() && kept.get().containsKey("scan")) {
                    try {
                        return ScanReport.read(kept.get().get("scan"));
                    } catch (ScanException e) {
                        // a kept report that does not read is made again
                    }
                }
            }
            ScanReport made = Scanner.scan(scanPath, Ir.Compiler.valueOf(compiler), List.of());
            if (key != null && made.summary().failures() == 0) {
                memo.write(key, Map.of("scan", made.toJson()));
            }
            return made;
        }

        private Path writeCase(Path dir, MethodResult r) throws IOException {
            Files.createDirectories(dir);
            Path pin = dir.resolve(Pins.fileName(r.method()));
            StringBuilder inputs = new StringBuilder();
            StringBuilder text = new StringBuilder("# " + r.method() + " (" + r.unit() + ")\n");
            Set<String> seen = new HashSet<>();
            for (MethodResult.Mismatch m : r.mismatches()) {
                if (seen.add(m.input())) {
                    inputs.append(m.input()).append('\n');
                }
                text.append("row ").append(m.row()).append(' ').append(m.verdict().id()).append("\n  input: ").append(m.input()).append("\n  jvm:   ").append(m.jvm())
                        .append("\n  model: ").append(m.model()).append('\n');
            }
            Files.writeString(pin, inputs.toString(), StandardCharsets.UTF_8);
            Files.writeString(dir.resolve(Pins.fileName(r.method()).replaceAll("\\.ndjson$", ".txt")), text.toString(), StandardCharsets.UTF_8);
            return pin;
        }
    }

    /** Stops, naming the libs file's line, at a bounded method that the scan of the library does not list. */
    static void requireListed(String libsFile, CorpusLibs.Library lib, Set<String> listed) throws CorpusLibs.LibsException {
        for (CorpusLibs.Bound b : lib.bounds()) {
            if (!listed.contains(b.method())) {
                throw new CorpusLibs.LibsException(libsFile + ":" + b.methodLine() + ": " + lib.name() + ": the scan does not list " + b.method());
            }
        }
    }

    // ---- classification ------------------------------------------------------------------------------------------------------------

    /** One of {@link CorpusReport#KINDS} for a result of the differential: a monitor violation before a mismatch before a timeout before any other failure. */
    static String kindOf(MethodResult r) {
        return switch (r.status()) {
            case PASS -> "pass";
            case ERROR, NOT_MODELED -> "failure";
            case FAIL -> {
                if (r.mismatches().stream().anyMatch(m -> m.verdict() == Verdict.HEAP_VIOLATION)) {
                    yield "violation";
                }
                if (r.mismatches().stream().anyMatch(m -> m.verdict() == Verdict.MISMATCH || m.verdict() == Verdict.UNREADABLE)) {
                    yield "mismatch";
                }
                boolean timedOut = r.jvmTimeouts() + r.modelTimeouts() > 0
                        || r.mismatches().stream().anyMatch(m -> m.verdict() == Verdict.BOTH_DIVERGE || m.verdict() == Verdict.BOTH_TIMEOUT);
                if (timedOut) {
                    yield "timeout";
                }
                yield r.mismatchCount() > 0 ? "mismatch" : "failure";
            }
        };
    }

    private static String detail(MethodResult r, String kind, DiffUnits.PreparationFailures preparation) {
        String text;
        switch (kind) {
            case "failure" -> {
                LeanBuild.FailureKind k = preparation.kind(r);
                text = (r.status() == MethodResult.Status.NOT_MODELED ? "not modeled: " : k == LeanBuild.FailureKind.L1 ? "Lean refused the generated package: "
                        : k == LeanBuild.FailureKind.L2 ? "the Lean build failed, not by a Lean refusal (a bound, or the host): " : "") + CorpusUnits.oneLine(r.note());
            }
            case "timeout" -> text = r.jvmTimeouts() + " JVM timeout(s), " + r.modelTimeouts() + " model timeout(s), " + r.crashes() + " crash(es), " + r.mismatchCount() + " row(s)";
            default -> {
                MethodResult.Mismatch m = r.mismatches().isEmpty() ? null : r.mismatches().get(0);
                text = r.mismatchCount() + " row(s) of " + r.rows() + (m == null ? "" : "; first row " + m.row() + " " + m.verdict().id() + ": jvm " + CorpusUnits.oneLine(m.jvm())
                        + " / model " + CorpusUnits.oneLine(m.model()));
            }
        }
        return text.length() > 300 ? text.substring(0, 300) + "..." : text;
    }

    // ---- the library's own part of a scan --------------------------------------------------------------------------------------------

    /** The report of {@code whole} for the classes of {@code own} only: the dependencies are searched, never counted. */
    static ScanReport restrict(ScanReport whole, Set<String> own) {
        List<ScanReport.Row> rows = whole.rows().stream().filter(r -> own.contains(classOf(r.id()))).toList();
        List<ScanReport.Outside> outside = whole.outside().stream().filter(o -> own.contains(classOf(o.id()))).toList();
        List<ScanReport.Failure> failures = whole.failures().stream().filter(f -> f.subject().isEmpty() || own.contains(f.subject())).toList();
        return new ScanReport(whole.mode(), whole.classpath(), whole.entries(), whole.units(), rows, outside, whole.closedWorld(), failures);
    }

    private static String classOf(String id) {
        int hash = id.indexOf('#');
        return hash < 0 ? id : id.substring(0, hash);
    }

    private static long millis(long startNanos) {
        return (System.nanoTime() - startNanos) / 1_000_000;
    }
}
