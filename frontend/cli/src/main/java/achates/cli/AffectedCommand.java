package achates.cli;

import achates.affected.Affected;
import achates.affected.Git;
import achates.conformance.Ops;
import achates.diff.Unit;
import achates.fixture.Milestone;
import achates.verify.MemoCache;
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
 * {@code achates affected}: what a change since a git revision can affect (PLAN §10.3 item 3, §10.4; rules in {@link Affected} and
 * docs/testing.md section 8). {@code achates diff --affected}, {@code achates conformance --affected} and {@code achates fixtures golden
 * --affected} run what this lists.
 */
@Command(
        name = "affected",
        mixinStandardHelpOptions = true,
        description = "Lists what a change since a git revision can affect: conformance operations, methods to diff, Gradle modules whose deep tests should run."
                + " The change is the working tree against the revision, untracked files included. Exit 0; 2 on a usage error or a revision that is no commit.")
public final class AffectedCommand implements Callable<Integer> {
    @Spec CommandSpec spec;

    @Option(names = "--since", defaultValue = "HEAD", paramLabel = "REV", description = "The git revision to compare the working tree with. Default: ${DEFAULT-VALUE}, the uncommitted change.")
    String since;

    @Option(names = "--list", paramLabel = "WHAT", description = "Print one item per line and nothing else: operations, methods, units, tv-units, modules or files (the changed paths that count).")
    String list;

    @Option(names = "--generated", defaultValue = "50", description = "Generated programs to consider next to the fixtures (as `achates diff`; 0 for none). Default: ${DEFAULT-VALUE}.")
    int generated;

    @Option(names = "--gen-seed", defaultValue = "1", description = "The seed of the generated programs. Default: ${DEFAULT-VALUE}.")
    long genSeed;

    @Option(names = "--gen-chunk", defaultValue = "10", description = "Generated programs in one Lean package. Default: ${DEFAULT-VALUE}.")
    int genChunk;

    @Option(names = "--no-fixtures", description = "Do not consider the fixtures.")
    boolean noFixtures;

    @Option(names = "--built", description = "Output directory of `fixtures build` (default: build/fixtures under the root).")
    Path built;

    @Option(names = "--milestone", paramLabel = "M<n>", description = "Current milestone (default: STATUS.md).")
    String milestone;

    @Option(names = "--with-waiting", description = "Judge the fixtures that wait for a task of STATUS.md \"Waiting fixtures\" as if every task were done (for the builder of an awaited task, before its Done line).")
    boolean withWaiting;

    @Option(names = "--cache", description = "The memo store (default: $ACHATES_CACHE, else <root>/.achates-cache).")
    Path cache;

    @Option(names = "--runtime-key", description = "Print the runtime part of the keys of the results (frontend/verify RuntimeKey: today the hash of the whole Lean runtime, `lean/AchatesExec.lean`, `lean/AchatesExec/` and the Lake files) and nothing else. The scripts that key a build or a check read it here: one function, one place.")
    boolean runtimeKey;

    @Option(names = "--lean-dir", description = "With --runtime-key: the Lean library to read (default: lean/ under the root).")
    Path leanDir;

    @Option(names = "--root", description = "Repository root (default: the nearest parent directory with versions.toml).")
    Path root;

    @Parameters(paramLabel = "PATH", description = "Fixture files or directories (default: all of tests/fixtures).")
    List<Path> paths = new ArrayList<>();

    private static final List<String> LISTS = List.of("operations", "methods", "units", "tv-units", "modules", "files");

    @Override
    public Integer call() throws IOException {
        PrintWriter out = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        if (list != null && !LISTS.contains(list)) {
            err.println("achates affected: --list is one of " + String.join(", ", LISTS));
            return 2;
        }
        if (generated < 0 || genChunk < 1) {
            err.println("achates affected: --generated must not be negative and --gen-chunk must be positive");
            return 2;
        }
        Path repo = (root != null ? root : FixturesCommand.findRoot(Path.of("").toAbsolutePath())).toAbsolutePath().normalize();
        if (runtimeKey) {
            Path lean = leanDir != null ? leanDir.toAbsolutePath().normalize() : repo.resolve("lean");
            try {
                out.println(RuntimeKey.of(lean));
            } catch (RuntimeException e) {
                err.println("achates affected: --runtime-key: " + e.getMessage());
                return 2;
            }
            return 0;
        }
        Affected a;
        try {
            a = Affected.since(repo, since);
        } catch (Git.GitException e) {
            err.println("achates affected: " + e.getMessage());
            return 2;
        }
        List<String> operations = a.operations(Ops.all().stream().map(o -> o.name()).toList());
        List<String> modules = a.modules();
        List<Unit> units = new ArrayList<>();
        boolean needed = !a.changedPaths().isEmpty() && (list == null || list.equals("methods") || list.equals("units") || list.equals("tv-units"));
        if (needed) {
            int ms = milestone == null ? Milestone.current(repo) : Milestone.parse(milestone);
            if (ms < 0) {
                err.println("achates affected: --milestone is a token on PLAN section 14's road, not '" + milestone + "'");
                return 2;
            }
            if (!Files.isRegularFile(repo.resolve("lean/lean-toolchain"))) {
                err.println("achates affected: no lean/lean-toolchain under " + repo + " (--root)");
                return 2;
            }
            MemoCache store = cache != null ? new MemoCache(cache) : MemoCache.fromEnvironment(System.getenv(), repo);
            DiffUnits made = new DiffUnits(repo, ms, (built != null ? built : repo.resolve("build/fixtures")).toAbsolutePath().normalize(), paths, genSeed, generated, genChunk, store).withWaiting(withWaiting);
            List<Unit> all = new ArrayList<>();
            int code = noFixtures ? 0 : made.fixtures(all, new ArrayList<>(), err);
            if (code != 0) {
                err.println("achates affected: the fixtures cannot be listed (run `achates fixtures build`)");
                return code;
            }
            if (generated > 0 && a.mayAffectGenerated()) {
                code = made.generated(all, err);
                if (code != 0) {
                    return code;
                }
            }
            units = list != null && list.equals("tv-units") && a.translationValidationChanged() ? List.copyOf(all) : narrow(a, all);
        }
        if (list != null) {
            switch (list) {
                case "operations" -> operations.forEach(out::println);
                case "modules" -> modules.forEach(out::println);
                case "files" -> a.changedPaths().forEach(out::println);
                case "units" -> units.forEach(u -> out.println(u.name()));
                case "tv-units" -> units.forEach(u -> out.println(u.name()));
                default -> units.forEach(u -> u.methods().forEach(out::println));
            }
            return 0;
        }
        out.println("affected since " + since + ": " + a.changedPaths().size() + " changed file(s) that can change a result");
        if (!a.dirtyDefinitions().isEmpty()) {
            out.println("runtime definitions: " + String.join(" ", a.dirtyDefinitions()));
        }
        out.println("operations (conformance --ops): " + (operations.isEmpty() ? "none" : String.join(",", operations)));
        out.println("value vectors: " + (a.vectors() ? "yes" : "no"));
        int count = units.stream().mapToInt(u -> u.methods().size()).sum();
        out.println("methods (diff): " + count + " in " + units.size() + " unit(s)");
        for (Unit u : units) {
            List<String> ids = u.methods();
            out.println("  " + u.name() + ": " + String.join(" ", ids.subList(0, Math.min(ids.size(), 8))) + (ids.size() > 8 ? " ... and " + (ids.size() - 8) + " more" : ""));
        }
        out.println("modules (deepTest): " + (modules.isEmpty() ? "none" : String.join(" ", modules)));
        return 0;
    }

    /** The units of {@code units} restricted to the methods that {@code a} says can behave differently; a unit with none is dropped. */
    static List<Unit> narrow(Affected a, List<Unit> units) {
        List<Unit> out = new ArrayList<>();
        for (Unit u : units) {
            List<String> hit = a.methods(new Affected.Target(u.name(), u.source() == null, u.source(), u.goldenDir(), u.modules(), u.methods(), u.calls()));
            if (!hit.isEmpty()) {
                out.add(u.withMethods(hit));
            }
        }
        return out;
    }
}
