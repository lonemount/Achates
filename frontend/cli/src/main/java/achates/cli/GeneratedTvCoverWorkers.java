package achates.cli;

import achates.diff.Fingerprints;
import achates.verify.JdkImage;
import achates.verify.LakeRoute;
import achates.verify.RuntimeKey;

import java.io.IOException;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Executors;
import java.util.regex.Pattern;

import static achates.cli.GeneratedTvCoverPlan.Input;
import static achates.cli.GeneratedTvCoverPlan.PlannedPackage;

/** Runs the generated TV row's library replay and unchanged package worker. */
final class GeneratedTvCoverWorkers {
    private static final Pattern LIBRARY_OK = Pattern.compile(
            "replay: ok: [0-9]+ declarations of [0-9]+ modules replayed from the toolchain, "
                    + "[0-9]+ unsafe or partial not added, [0-9]+ duplicate theorems checked and dropped");
    private static final List<String> WORKER_FILES = List.of(
            "scripts/generated-tv-sem.sh", "scripts/tv-check.sh", "scripts/lake.sh", "scripts/check_statements.lean",
            "scripts/audit-axioms.sh", "scripts/check-proof-statements.sh", "scripts/proof-suite.sh",
            "docs/promise/proof-templates.md", "bin/achates");

    record Result(PlannedPackage pkg, int theoremCount, String problem, GeneratedTvCoverLake lake) {
        Result(PlannedPackage pkg, int theoremCount, String problem) {
            this(pkg, theoremCount, problem, null);
        }
        boolean passed() { return problem == null; }

        Result recheckLiveInputs(Input input, Map<String, byte[]> files) throws IOException {
            input.requireUnchanged(files);
            if (lake == null) return this;
            var current = lake.advanceTo(input.readLiveLake(lake.dependency(), files), input.path());
            return new Result(pkg, theoremCount, problem, current);
        }
    }

    record Classes(List<Path> paths, String hash, String jarHash) {
        static Classes read(List<Path> paths) throws IOException {
            if (!Files.isDirectory(paths.getFirst())) throw new IOException("missing generated classes: " + paths.getFirst());
            return new Classes(paths, ExtractionMemo.classPathHash(paths), hashJar(paths));
        }

        void requireCurrent() throws IOException {
            if (!equals(read(paths))) throw new IOException("generated classes changed during validation: " + paths.getFirst());
        }

        private static String hashJar(List<Path> paths) throws IOException {
            // ExtractionMemo caches jar hashes. Read the current Kotlin standard library too.
            return paths.size() == 1 ? "" : CorpusLibs.sha256(paths.getLast());
        }
    }

    private static void checkpoint(Path shared, byte[] receipt) throws IOException {
        Path directory = Files.createDirectories(shared.getParent());
        Path temp = Files.createTempFile(directory, ".verified-", ".tmp");
        try {
            Files.write(temp, receipt);
            Files.move(temp, shared, StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
        } finally {
            Files.deleteIfExists(temp);
        }
    }

    private final Path root;
    private final Path lean;
    private final Path reports;
    private final Path cache;
    private final PrintWriter out;
    private final ConcurrentHashMap.KeySetView<Process, Boolean> active = ConcurrentHashMap.newKeySet();

    GeneratedTvCoverWorkers(Path root, Path lean, Path reports, PrintWriter out) throws IOException {
        this.root = root;
        this.lean = lean;
        this.reports = Files.createDirectories(reports);
        this.cache = CommandStore.create(null, null, root).root().resolve("generated-tv-cover-v3");
        this.out = out;
    }

    String prepareLibrary() throws IOException, InterruptedException {
        Path log = reports.resolve("library-build.log");
        if (run(new ProcessBuilder(LakeRoute.command(root, lean, "build", "AchatesProof", "AchatesProof.TvCheck.Main")), log) != 0) {
            throw new IOException("proof library build failed: " + log);
        }
        log = reports.resolve("lean-version.log");
        if (run(new ProcessBuilder(LakeRoute.command(root, lean, "--version")), log) != 0) {
            throw new IOException("cannot read Lake and Lean versions: " + log);
        }
        Path cliLog = reports.resolve("cli-version.log");
        // The independent checker invokes validate-ir --lean-term through the checkout launcher.
        if (run(new ProcessBuilder(root.resolve("bin/achates").toString(), "--version"), cliLog) != 0) {
            throw new IOException("cannot prepare the validation CLI: " + cliLog);
        }
        String base = libraryKey();
        log = reports.resolve("library-replay.log");
        if (run(new ProcessBuilder(LakeRoute.command(root, lean, "env", "lean", "--run",
                lean.resolve("AchatesProof/TvCheck/Main.lean").toString(), "--replay-modules", "AchatesProof")), log) != 0) {
            throw new IOException("proof library replay failed: " + log);
        }
        List<String> replay = Files.readAllLines(log);
        if (replay.size() != 1 || !LIBRARY_OK.matcher(replay.getFirst()).matches()) {
            throw new IOException("malformed proof library replay result: " + log);
        }
        requireLibrary(base);
        out.println(replay.getFirst());
        return base;
    }

    private String libraryKey() throws IOException {
        var inputs = new HashMap<String, String>();
        inputs.put("row", "generated-tv-cover/2");
        inputs.put("jdk", JdkImage.checkedTool());
        inputs.put("runtime", RuntimeKey.of(lean));
        inputs.put("lean-version", Manifests.sha256(Files.readAllBytes(reports.resolve("lean-version.log"))));
        for (String file : WORKER_FILES) addFile(inputs, root.resolve(file));
        Path install = root.resolve("frontend/cli/build/install/achates");
        addFile(inputs, install.resolve("bin/achates"));
        addFiles(inputs, install.resolve("lib"), ".jar");
        addFiles(inputs, lean, ".lean");
        addFiles(inputs, lean.resolve(".lake/build"), ".olean");
        return DiffUnits.hash(inputs);
    }

    void requireLibrary(String base) throws IOException {
        if (!lean.equals(root.resolve("lean").toRealPath()) || !base.equals(libraryKey())) {
            throw new IOException("prepared validation inputs changed during validation");
        }
    }

    private void addFiles(Map<String, String> inputs, Path directory, String suffix) throws IOException {
        try (var files = Files.walk(directory)) {
            for (Path file : files.filter(Files::isRegularFile)
                    .filter(path -> path.getFileName().toString().endsWith(suffix)).toList()) {
                addFile(inputs, file);
            }
        }
    }

    private void addFile(Map<String, String> inputs, Path file) throws IOException {
        inputs.put(root.relativize(file).toString(), CorpusLibs.sha256(file));
    }

    List<Result> validate(List<PlannedPackage> packages, Path generated, String base, int jobs,
                          Map<String, GeneratedTvCoverPlan.Plan> plans, Map<String, Classes> classes)
            throws IOException, InterruptedException {
        Thread shutdown = new Thread(this::stop, "generated-tv-cover-stop");
        Runtime.getRuntime().addShutdownHook(shutdown);
        var executor = Executors.newFixedThreadPool(jobs);
        try {
            var futures = packages.stream().map(pkg -> {
                String compiler = pkg.input().path().getParent().getFileName().toString();
                return executor.submit(() -> worker(pkg, generated, base, plans.get(compiler), classes.get(compiler)));
            }).toList();
            var results = new ArrayList<Result>();
            for (var future : futures) {
                try {
                    Result result = future.get();
                    results.add(result);
                    if (result.passed()) {
                        Path timed = reports.resolve(tag(result.pkg().input().unit()) + ".worker");
                        out.print(Files.readString(timed));
                    } else {
                        out.println("generated-tv-cover: FAIL: " + result.problem());
                    }
                    out.flush();
                } catch (ExecutionException e) {
                    throw new IOException("worker failed: " + e.getCause().getMessage(), e.getCause());
                }
            }
            return results;
        } finally {
            executor.shutdownNow();
            stop();
            Runtime.getRuntime().removeShutdownHook(shutdown);
        }
    }

    private Result worker(PlannedPackage pkg, Path generated, String base, GeneratedTvCoverPlan.Plan plan, Classes classes)
            throws InterruptedException {
        String unit = pkg.input().unit();
        String tag = tag(unit);
        Path log = reports.resolve(tag + ".worker");
        try {
            Path live = pkg.input().path();
            var files = GeneratedTvCoverPlan.packageFiles(live);
            pkg.input().requireUnchanged(files);
            var lake = pkg.input().readLiveLake(lean, files);
            Path privateWork = Files.createTempDirectory(reports.getParent(), "worker-");
            try {
                return workerInSnapshot(pkg, generated, base, plan, classes, log, privateWork, files, lake);
            } finally {
                try (var paths = Files.walk(privateWork)) {
                    for (Path path : paths.sorted(Comparator.reverseOrder()).toList()) Files.delete(path);
                }
            }
        } catch (IOException e) {
            return new Result(pkg, 0, unit + ": " + e.getMessage());
        }
    }

    private Result workerInSnapshot(PlannedPackage pkg, Path generated, String base, GeneratedTvCoverPlan.Plan plan,
                                    Classes classes, Path log, Path work, Map<String, byte[]> files, GeneratedTvCoverLake lake)
            throws IOException, InterruptedException {
        String unit = pkg.input().unit();
        Path live = pkg.input().path();
        Path snapshot = Files.createDirectories(work.resolve(plan.compiler()).resolve(live.getFileName()));
        for (var file : files.entrySet()) Files.write(snapshot.resolve(file.getKey()), file.getValue());
        var before = GeneratedTvCoverPlan.packageFiles(snapshot);
        pkg.input().requireUnchanged(before);
        var saved = GeneratedTvShapes.read(snapshot, plan.compiler(), before, false);
        String workerBase = DiffUnits.hash(Map.of("library", base, "resolution", lake.key(), "inputs", pkg.input().digest(),
                "declarations", Fingerprints.hashOf(saved.declarations().stream().sorted().toList()), "classpath jar", classes.jarHash()));
        String tag = tag(unit);
        Path relativeMemo = workerMemo(workerBase, unit, classes.hash(), before);
        Path stagedCache = work.resolve("cache");
        Path staged = stagedCache.resolve(relativeMemo);
        Path shared = cache.resolve(relativeMemo);
        lake = requireLiveInputs(pkg, lake, classes, base);
        byte[] previous = null;
        if (Files.isRegularFile(shared)) {
            previous = Files.readAllBytes(shared);
            Files.createDirectories(staged.getParent());
            Files.write(staged, previous);
        }

        var process = new ProcessBuilder("bash", root.resolve("scripts/generated-tv-sem.sh").toString(),
                "--root", root.toString(), "--timed-worker", "tv", workerBase, generated.toString(), snapshot.toString());
        var env = process.environment();
        env.put("GEN_TV_SEM_REPORTS", reports.toString());
        env.put("GEN_TV_SEM_CACHE", stagedCache.toString());
        env.put("TV_LAKE", root.resolve("scripts/lake.sh").toString());
        env.put("TV_VALIDATION", root.resolve("scripts/tv-check.sh").toString());
        env.put("TV_CHECK_STATEMENTS", root.resolve("scripts/check_statements.lean").toString());
        env.put("TV_CHECK_PROOF", root.resolve("scripts/check-proof-statements.sh").toString());
        env.put("TV_AUDIT_AXIOMS", root.resolve("scripts/audit-axioms.sh").toString());
        int exit = run(process, log);
        if (exit != 0) return new Result(pkg, 0, unit + ": worker exited " + exit + " (" + log + ")");
        Path verdict = reports.resolve(tag + ".result");
        byte[] receipt = Files.readAllBytes(verdict);
        var rows = new String(receipt, StandardCharsets.UTF_8).lines().toList();
        Result result = result(pkg, rows.isEmpty() ? null : rows.getFirst(), verdict);
        if (!result.passed()) return result;
        var after = GeneratedTvCoverPlan.packageFiles(snapshot);
        pkg.input().requireUnchanged(after);
        var resolved = GeneratedTvCoverLake.read(snapshot, lean, after);
        if (!lake.key().equals(resolved.key()) || (previous == null && resolved.lock() == null)) {
            throw new IOException("worker did not validate with the prepared Lake dependency: " + snapshot);
        }
        GeneratedTvCoverCommand.requirePassing(plan, pkg, result, saved);
        byte[] memo = Files.readAllBytes(staged);
        if (previous != null) {
            if (!Arrays.equals(previous, memo)
                    || !(new String(previous, StandardCharsets.UTF_8) + "memoized\t" + unit + "\n")
                            .equals(new String(receipt, StandardCharsets.UTF_8))) {
                throw new IOException("worker did not use the verified memo: " + verdict);
            }
        } else {
            if (!Arrays.equals(receipt, memo)) throw new IOException("worker memo disagrees with its receipt: " + verdict);
            requireListing(tag, saved.declarations());
        }
        lake = requireLiveInputs(pkg, lake, classes, base);
        // This package can be resumed as soon as its own checks pass, even if the row stops later.
        if (previous == null) checkpoint(shared, memo);
        return new Result(pkg, result.theoremCount(), null, lake);
    }

    private GeneratedTvCoverLake requireLiveInputs(PlannedPackage pkg, GeneratedTvCoverLake lake, Classes classes, String base)
            throws IOException {
        classes.requireCurrent();
        requireLibrary(base);
        Path live = pkg.input().path();
        var files = GeneratedTvCoverPlan.packageFiles(live);
        pkg.input().requireUnchanged(files);
        return lake.advanceTo(pkg.input().readLiveLake(lean, files), live);
    }

    private static Path workerMemo(String base, String unit, String classes, Map<String, byte[]> files) {
        // Match the stock worker's package_hash and memo path without changing either stock row.
        var packageInput = new StringBuilder();
        files.entrySet().stream().sorted(Map.Entry.comparingByKey()).forEach(file ->
                packageInput.append("f ").append(file.getKey()).append('\0')
                        .append(Manifests.sha256(file.getValue())).append("  -\n"));
        String source = Manifests.sha256(packageInput.toString().getBytes(StandardCharsets.UTF_8));
        String key = Manifests.sha256((base + '\0' + unit + '\0' + classes + '\0' + source + '\n').getBytes(StandardCharsets.UTF_8));
        return Path.of("tv", key.substring(0, 2), key);
    }

    private void requireListing(String tag, Set<String> expected) throws IOException {
        Path listing = reports.resolve(tag + ".listing");
        var actual = new HashSet<String>();
        try (var lines = Files.lines(listing)) {
            for (var it = lines.filter(line -> line.startsWith("tv\t")).iterator(); it.hasNext();) {
                String line = it.next();
                if (!line.endsWith(".tv") || !actual.add(line.substring(3, line.length() - 3))) {
                    throw new IOException("invalid validation declaration in " + listing);
                }
            }
        }
        if (!actual.equals(expected)) throw new IOException("worker theorem declarations disagree with Tv.lean: " + listing);
    }

    static Result result(PlannedPackage pkg, String line, Path verdict) {
        String unit = pkg.input().unit();
        String[] fields = line == null ? new String[0] : line.split("\t", -1);
        if (fields.length == 4 && fields[0].equals("ok") && fields[1].equals(unit)) {
            try {
                int count = Integer.parseInt(fields[3]);
                if (count >= 0 && count <= Integer.parseInt(fields[2])) return new Result(pkg, count, null);
            } catch (NumberFormatException ignored) {
                // A malformed worker record never becomes a passing verdict.
            }
        }
        return new Result(pkg, 0, unit + ": " + (line == null ? "no verdict" : line) + " (" + verdict + ")");
    }

    private int run(ProcessBuilder start, Path log) throws IOException, InterruptedException {
        Process process = start.directory(root.toFile()).redirectErrorStream(true).redirectOutput(log.toFile()).start();
        active.add(process);
        try {
            return process.waitFor();
        } finally {
            stop(process);
            active.remove(process);
        }
    }

    private void stop() {
        active.forEach(GeneratedTvCoverWorkers::stop);
    }

    private static void stop(Process process) {
        process.descendants().toList().reversed().forEach(ProcessHandle::destroyForcibly);
        if (process.isAlive()) process.destroyForcibly();
    }

    private static String tag(String unit) {
        return Manifests.sha256(unit.getBytes(StandardCharsets.UTF_8)).substring(0, 20);
    }
}
