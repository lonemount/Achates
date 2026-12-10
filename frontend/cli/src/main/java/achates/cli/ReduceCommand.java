package achates.cli;

import achates.diff.Diff;
import achates.diff.MethodResult;
import achates.diff.Sides;
import achates.diff.Unit;
import achates.fixture.Milestone;
import achates.gen.Generator;
import achates.gen.Reduction;
import achates.ir.JsonTree;
import achates.verify.MemoCache;
import achates.verify.Profile;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.UncheckedIOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.concurrent.Callable;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Parameters;
import picocli.CommandLine.Spec;

/** Shrink generated programs while retaining an observed differential row kind under one compiler. */
@Command(name = "reduce", mixinStandardHelpOptions = true,
        description = "Shrinks a generated source or reduction directory: statements, expressions, constants. Writes the program and failing row for triage.")
public final class ReduceCommand implements Callable<Integer> {
    @Spec CommandSpec spec;
    @Parameters(index = "0", description = "Generated .java/.kt source, or an earlier reduction directory.") Path input;
    @Option(names = "--out", required = true, description = "New or empty output directory.") Path out;
    @Option(names = "--method", description = "Failing method id; required for an original generated source.") String method;
    @Option(names = "--compiler", description = "javac, ecj or kotlinc; required for an original generated source.") String compiler;
    @Option(names = "--profile", description = "smoke, quick or deep (default: smoke, or the replayed reduction's profile).") String profile;
    @Option(names = "--seed", description = "Differential input seed (default: 1, or the replayed reduction's seed).") Long seed;
    @Option(names = "--timeout-ms", description = "Per-call timeout (default: 10000, or the replayed reduction's timeout).") Long timeoutMs;
    @Option(names = "--root", description = "Repository root.") Path root;
    @Option(names = "--cache", description = "Memo store; defaults to ACHATES_CACHE or the repository store.") Path cache;

    record Request(Reduction.Program program, String method, String compiler, Profile profile, long seed, long timeoutMs) {
        String language() { return compiler.equals("kotlinc") ? "kotlin" : "java"; }
        String extension() { return compiler.equals("kotlinc") ? ".kt" : ".java"; }
    }

    /** A mismatch of two values must never be replaced by a timeout, crash or unreadable row. */
    record FailureKind(String verdict, String jvm, String model) {
        static FailureKind of(MethodResult.Mismatch row) {
            return new FailureKind(row.verdict().id(), outcomeKind(row.jvm()), outcomeKind(row.model()));
        }
        private static String outcomeKind(String line) {
            String kind = jsonKind(line);
            if (kind != null) return kind;
            // Diff appends the monitor's finding after the complete JSON outcome. The separator may also occur
            // inside a JSON string, so only a prefix that parses as an outcome is taken.
            for (int end = line.indexOf("  [heap-shape: "); end >= 0; end = line.indexOf("  [heap-shape: ", end + 1)) {
                kind = jsonKind(line.substring(0, end));
                if (kind != null) return kind;
            }
            return "unreadable";
        }
        private static String jsonKind(String line) {
            try {
                if (JsonTree.parse(line.getBytes(java.nio.charset.StandardCharsets.UTF_8)) instanceof JsonTree.Obj object) {
                    List<String> kinds = List.of("ok", "throw", "timeout", "div", "fail").stream().filter(object.members()::containsKey).toList();
                    if (kinds.size() == 1) return kinds.getFirst();
                }
            } catch (JsonTree.SyntaxException ignored) { /* Not a value-format outcome. */ }
            return null;
        }
    }

    @Override public Integer call() throws Exception {
        PrintWriter stdout = spec.commandLine().getOut(), err = spec.commandLine().getErr();
        Path repo = (root == null ? FixturesCommand.findRoot(Path.of("").toAbsolutePath()) : root).toAbsolutePath().normalize();
        try {
            Request request = request();
            Path destination = out.toAbsolutePath().normalize();
            if (Files.exists(destination)) {
                try (var files = Files.list(destination)) {
                    if (files.findAny().isPresent()) throw new IllegalArgumentException("--out must be empty");
                }
            }
            if (destination.startsWith(input.toAbsolutePath().normalize())) throw new IllegalArgumentException("--out must be outside the input");
            MemoCache store = CommandStore.create(cache, null, repo);
            // Check the evidence JVM before any memo lookup or extraction.
            achates.diff.Fingerprints.evidenceJdkIdentity();
            Path work = Files.createTempDirectory(Files.createDirectories(repo.resolve("build/reduce")), "run-");
            DiffUnits units = new DiffUnits(repo, Milestone.current(repo), work, List.of(), 0, 0, 1, store);
            Diff.Config config = DiffUnits.config(repo, store, request.profile(), request.seed(), request.timeoutMs(), 1);
            try (Sides sides = new Sides.Real(store)) {
                Runner runner = new Runner(request, units, config, sides, work);
                MethodResult original = runner.run(request.program());
                MethodResult.Mismatch first = firstFailure(original);
                if (first == null) throw new IllegalArgumentException("selected method has no failing differential row (compile, preparation and missing-model errors are not rows)");
                FailureKind kind = FailureKind.of(first);
                Reduction.Program current = request.program();
                MethodResult[] kept = {original};
                for (Reduction.Phase phase : Reduction.Phase.values()) {
                    while (true) {
                        Reduction.Program next = current.shrink(phase, request.language(), candidate -> {
                            MethodResult result = runner.run(candidate);
                            if (matching(result, kind) == null) return false;
                            kept[0] = result;
                            return true;
                        });
                        if (next == current) break;
                        current = next;
                        stdout.println("reduce: " + phase.name().toLowerCase(java.util.Locale.ROOT) + " -> " + current.size(request.language()) + " source bytes");
                        stdout.flush();
                    }
                }
                Files.createDirectories(destination);
                Files.writeString(destination.resolve(current.className() + request.extension()), current.source(request.language()));
                Files.write(destination.resolve("program.achates"), current.encode());
                Files.write(destination.resolve("original-row.tsv"), original.serialize());
                Files.write(destination.resolve("failing-row.tsv"), kept[0].serialize());
                Files.writeString(destination.resolve("witness.json"), witness(request, matching(kept[0], kind)));
                Files.writeString(destination.resolve("reduction.json"), metadata(request, request.program().size(request.language()), current.size(request.language()), runner.attempts, kind));
                stdout.println("reduce: " + request.program().size(request.language()) + " -> " + current.size(request.language())
                        + " source bytes; " + request.compiler() + " " + kind.verdict() + "; " + runner.attempts + " candidates; " + destination);
            }
            return 0;
        } catch (IllegalArgumentException | Generator.GenException e) {
            err.println("achates reduce: " + e.getMessage());
            return 2;
        }
    }

    private Request request() throws IOException, Generator.GenException {
        Path source = input.toAbsolutePath().normalize();
        Reduction.Program program;
        JsonTree.Obj previous = null;
        if (Files.isDirectory(source)) {
            previous = object(source.resolve("reduction.json"));
            if (!string(previous, "schema").equals("achates-reduction/1")) throw new IllegalArgumentException("unknown reduction schema");
            if (compiler != null && !compiler.equals(string(previous, "compiler"))) throw new IllegalArgumentException("replay must keep the original compiler");
            program = Reduction.decode(Files.readAllBytes(source.resolve("program.achates")));
            if (method == null) method = string(previous, "method");
            if (compiler == null) compiler = string(previous, "compiler");
            if (profile == null) profile = string(previous, "profile");
            if (seed == null) seed = number(previous, "seed");
            if (timeoutMs == null) timeoutMs = number(previous, "timeoutMs");
        } else {
            if (method == null || compiler == null) throw new IllegalArgumentException("original source requires --method and --compiler");
            Path parent = source.getParent();
            while (parent != null && !Files.isRegularFile(parent.resolve(Generator.MANIFEST))) parent = parent.getParent();
            if (parent == null) throw new IllegalArgumentException("source has no ancestor gen-manifest.json");
            JsonTree.Obj manifest = object(parent.resolve(Generator.MANIFEST));
            if (!string(manifest, "schema").equals(Generator.SCHEMA)) throw new IllegalArgumentException("unknown generator schema");
            int count = Math.toIntExact(number(manifest, "count"));
            int index = DiffUnits.generatedIndex(method, count);
            program = Reduction.original(new Generator.Options(number(manifest, "seed"), count, string(manifest, "lang"), string(manifest, "features"), false), index);
        }
        if (!List.of("javac", "ecj", "kotlinc").contains(compiler)) throw new IllegalArgumentException("--compiler must be javac, ecj or kotlinc");
        Request request = new Request(program, method, compiler, Profile.byName(profile == null ? "smoke" : profile), seed == null ? 1 : seed, timeoutMs == null ? 10_000 : timeoutMs);
        if (request.timeoutMs() <= 0) throw new IllegalArgumentException("--timeout-ms must be positive");
        if (!method.matches("\\Qgen." + program.className() + "\\E(?:Obj|Data|Constants|Shape|Point|Pair|Empty)?#.+")) {
            throw new IllegalArgumentException("method is outside the program");
        }
        Path actual = previous == null ? source : source.resolve(program.className() + request.extension());
        if (!actual.getFileName().toString().equals(program.className() + request.extension()) || !Files.readString(actual).equals(program.source(request.language()))) {
            throw new IllegalArgumentException("source differs from its generator program (or does not match --compiler)");
        }
        return request;
    }

    static MethodResult.Mismatch firstFailure(MethodResult result) {
        return result != null && result.status() == MethodResult.Status.FAIL && !result.mismatches().isEmpty() ? result.mismatches().getFirst() : null;
    }

    static MethodResult.Mismatch matching(MethodResult result, FailureKind kind) {
        if (result == null || result.status() != MethodResult.Status.FAIL) return null;
        return result.mismatches().stream().filter(row -> FailureKind.of(row).equals(kind)).findFirst().orElse(null);
    }

    private static final class Runner {
        final Request request;
        final DiffUnits units;
        final Diff.Config config;
        final Sides sides;
        final Path work;
        int attempts;
        Runner(Request request, DiffUnits units, Diff.Config config, Sides sides, Path work) {
            this.request = request; this.units = units; this.config = config; this.sides = sides; this.work = work;
        }
        MethodResult run(Reduction.Program program) {
            try {
                // Each candidate has a private class directory. Stale classes can never supply a deleted helper.
                Path dir = Files.createDirectory(work.resolve("c%05d".formatted(attempts++)));
                Path source = dir.resolve(program.className() + request.extension());
                Files.writeString(source, program.source(request.language()));
                Unit unit = units.reduced(dir, request.compiler(), request.method(), source);
                if (unit == null) return null;
                List<MethodResult> result = MutationCalls.differential(new Diff(config, sides), List.of(unit), null);
                if (units.preparationFailures.hasL2(result)) throw new IllegalStateException("model preparation stopped at L2");
                return result.isEmpty() ? null : result.getFirst();
            } catch (IOException e) { throw new UncheckedIOException(e); }
            catch (InterruptedException e) { Thread.currentThread().interrupt(); throw new IllegalStateException("reduction interrupted", e); }
        }
    }

    private static JsonTree.Obj object(Path file) throws IOException {
        try {
            if (JsonTree.parse(Files.readAllBytes(file)) instanceof JsonTree.Obj object) return object;
            throw new IllegalArgumentException("expected object in " + file);
        } catch (JsonTree.SyntaxException e) { throw new IllegalArgumentException("invalid JSON in " + file + ": " + e.getMessage(), e); }
    }
    private static String string(JsonTree.Obj object, String key) {
        if (object.members().get(key) instanceof JsonTree.Str string) return string.value();
        throw new IllegalArgumentException("missing string field " + key);
    }
    private static long number(JsonTree.Obj object, String key) {
        if (object.members().get(key) instanceof JsonTree.Int number) {
            try { return number.value().longValueExact(); }
            catch (ArithmeticException e) { throw new IllegalArgumentException("field out of range: " + key, e); }
        }
        throw new IllegalArgumentException("missing integer field " + key);
    }
    private static String quote(String value) {
        StringBuilder out = new StringBuilder("\"");
        for (int i = 0; i < value.length(); i++) {
            char c = value.charAt(i);
            if (c == '"' || c == '\\') out.append('\\').append(c);
            else if (c < 32) out.append(String.format(java.util.Locale.ROOT, "\\u%04x", (int) c));
            else out.append(c);
        }
        return out.append('"').toString();
    }
    static String witness(Request request, MethodResult.Mismatch row) {
        return "{\n  \"compiler\": " + quote(request.compiler()) + ",\n  \"method\": " + quote(request.method())
                + ",\n  \"row\": " + row.row() + ",\n  \"kind\": " + quote(row.verdict().id())
                + ",\n  \"input\": " + quote(row.input()) + ",\n  \"jvm\": " + quote(row.jvm()) + ",\n  \"model\": " + quote(row.model()) + "\n}\n";
    }
    private static String metadata(Request request, int before, int after, int attempts, FailureKind kind) {
        return "{\n  \"schema\": \"achates-reduction/1\",\n  \"method\": " + quote(request.method())
                + ",\n  \"compiler\": " + quote(request.compiler()) + ",\n  \"profile\": " + quote(request.profile().name())
                + ",\n  \"seed\": " + request.seed() + ",\n  \"timeoutMs\": " + request.timeoutMs()
                + ",\n  \"beforeBytes\": " + before + ",\n  \"afterBytes\": " + after + ",\n  \"attempts\": " + attempts
                + ",\n  \"rowKind\": " + quote(kind.verdict()) + ",\n  \"jvmKind\": " + quote(kind.jvm()) + ",\n  \"modelKind\": " + quote(kind.model()) + "\n}\n";
    }
}
