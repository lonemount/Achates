package achates.cli;

import achates.affected.Affected;
import achates.affected.Git;
import achates.fixture.Fixture;
import achates.fixture.FixtureBuild;
import achates.fixture.FixtureError;
import achates.fixture.FixtureList;
import achates.fixture.FixtureSet;
import achates.fixture.Milestone;
import achates.fixture.Part;
import achates.verify.MemoCache;
import java.io.PrintWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Callable;
import picocli.CommandLine.Command;
import picocli.CommandLine.Mixin;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Parameters;
import picocli.CommandLine.Spec;

/** {@code achates fixtures lint|build|list}: the format is docs/fixture-format.md. */
@Command(
        name = "fixtures",
        mixinStandardHelpOptions = true,
        description = "Fixtures under tests/fixtures: header lint, build, listing, golden IR and Lean, generated packages.")
public final class FixturesCommand implements Runnable {
    @Spec CommandSpec spec;

    @Override
    public void run() {
        spec.commandLine().usage(spec.commandLine().getOut());
    }

    /** Options shared by the three subcommands. */
    static final class Common {
        @Option(names = "--root", description = "Repository root (default: the nearest parent directory with versions.toml).")
        Path root;

        @Option(names = "--milestone", paramLabel = "M<n>", description = "Current milestone (default: STATUS.md).")
        String milestone;

        @Option(names = "--with-waiting", description = "Judge the fixtures that wait for a task of STATUS.md \"Waiting fixtures\" as if every task were done. For the builder of an awaited task, before its Done line.")
        boolean withWaiting;

        FixtureSet load(Path repo, List<Path> paths) {
            return FixtureSet.load(repo, paths, withWaiting);
        }

        Path root() {
            return (root != null ? root : findRoot(Path.of("").toAbsolutePath())).toAbsolutePath().normalize();
        }

        int milestone(Path repo, PrintWriter err) {
            if (milestone == null) {
                return Milestone.current(repo);
            }
            int n = Milestone.parse(milestone);
            if (n < 0) {
                err.println("achates fixtures: --milestone is a token on PLAN section 14's road, not '" + milestone + "'");
            }
            return n;
        }
    }

    static Path findRoot(Path from) {
        for (Path p = from; p != null; p = p.getParent()) {
            if (Files.isRegularFile(p.resolve("versions.toml"))) {
                return p;
            }
        }
        return from;
    }

    /**
     * The fixture files whose build and golden a change can affect, for {@code --affected} (docs/testing.md section 7). Null means all
     * of them: the generation or the differential changed, or the runtime did, so a result of any fixture can change, and the
     * differential reads every built fixture. Otherwise: the fixtures whose source or golden changed.
     */
    static List<Path> affectedFixtures(FixtureSet set, int milestone, Path repo, Affected change) {
        if (change.mayAffectGenerated()) {
            return null;
        }
        List<Path> hit = new ArrayList<>();
        for (Fixture f : set.fixtures()) {
            String source = repo.relativize(f.file().toAbsolutePath().normalize()).toString().replace('\\', '/');
            if (f.active(milestone) && f.compilers().stream().anyMatch(c -> change.goldenAffected(source, GoldenIr.packageDir(c, f)))) {
                hit.add(f.file());
            }
        }
        return hit;
    }

    /** The deferred parts, then the waiting ones and the entries that match no fixture (docs/fixture-format.md section 3.1). */
    private static void printDeferred(FixtureSet set, int milestone, PrintWriter out) {
        int n = 0;
        for (Fixture f : set.fixtures()) {
            for (Part p : f.header().parts()) {
                if (Milestone.isAfter(p.milestone(), milestone)) {
                    out.println("deferred " + f.key() + "::" + p.selectorText() + " (M" + p.milestone() + ")");
                    n++;
                }
            }
        }
        out.println(n + " deferred part(s)");
        set.waitingLines(milestone).forEach(out::println);
        out.println(set.waitingParts(milestone) + " waiting part(s)");
    }

    @Command(name = "lint", mixinStandardHelpOptions = true, description = "Check the header of every fixture (sections 1 to 6.2 and 8).")
    public static final class Lint implements Callable<Integer> {
        @Spec CommandSpec spec;
        @Mixin Common common = new Common();

        @Parameters(paramLabel = "PATH", description = "Fixture files or directories (default: all of tests/fixtures).")
        List<Path> paths = new ArrayList<>();

        @Override
        public Integer call() {
            PrintWriter out = spec.commandLine().getOut();
            PrintWriter err = spec.commandLine().getErr();
            Path repo = common.root();
            int milestone = common.milestone(repo, err);
            if (milestone < 0) {
                return 2;
            }
            FixtureSet set = common.load(repo, paths);
            List<FixtureError> errors = new ArrayList<>(set.errors());
            errors.addAll(set.guards(milestone));
            for (FixtureError e : errors) {
                err.println(e);
            }
            printDeferred(set, milestone, out);
            out.println(
                    set.files() + " fixture file(s), " + set.fixtures().size() + " valid, " + errors.size() + " error(s), milestone M" + milestone);
            return errors.isEmpty() ? 0 : 1;
        }
    }

    @Command(name = "build", mixinStandardHelpOptions = true, description = "Compile the active fixtures and resolve their selectors and witnesses.")
    public static final class Build implements Callable<Integer> {
        @Spec CommandSpec spec;
        @Mixin Common common = new Common();

        @Option(names = "--out", required = true, description = "Output directory; one subdirectory per compiler.")
        Path out;

        @Option(names = "--cache", description = "The memo store of the compiles (default: $ACHATES_CACHE, else <root>/.achates-cache), under which compile/ is used.")
        Path cache;

        @Option(names = "--cache-below", description = "Read missing cache entries below; writes remain in --cache (default: ACHATES_CACHE_BELOW).")
        Path cacheBelow;

        @Option(names = "--no-cache", description = "Compile every file; read and write no memo.")
        boolean noCache;

        @Option(names = "--affected", description = "Only the fixtures that `achates affected` says a change can affect: all of them when the generation, the differential or the runtime changed, else those whose source or golden changed. The others are neither built nor removed.")
        boolean affected;

        @Option(names = "--since", defaultValue = "HEAD", description = "With --affected: the git revision to compare the working tree with. Default: ${DEFAULT-VALUE} (the uncommitted change).")
        String since;

        @Parameters(paramLabel = "PATH", description = "Fixture files or directories (default: all of tests/fixtures).")
        List<Path> paths = new ArrayList<>();

        @Override
        public Integer call() {
            PrintWriter stdout = spec.commandLine().getOut();
            PrintWriter err = spec.commandLine().getErr();
            Path repo = common.root();
            int milestone = common.milestone(repo, err);
            if (milestone < 0) {
                return 2;
            }
            FixtureSet set = common.load(repo, paths);
            for (FixtureError e : set.errors()) {
                err.println(e);
            }
            if (!set.errors().isEmpty()) {
                stdout.println("not building: " + set.errors().size() + " header error(s) (run `achates fixtures lint`)");
                return 1;
            }
            if (affected) {
                List<Path> hit;
                try {
                    hit = affectedFixtures(set, milestone, repo, Affected.since(repo, since));
                } catch (Git.GitException e) {
                    err.println("achates fixtures build: --affected: " + e.getMessage());
                    return 2;
                }
                stdout.println("build --affected since " + since + ": " + (hit == null ? "all" : hit.size() + " of " + set.fixtures().size()) + " fixture(s)");
                if (hit != null) {
                    if (hit.isEmpty()) {
                        return 0;
                    }
                    set = common.load(repo, hit);
                }
            }
            Path store = noCache ? null : CommandStore.create(cache, cacheBelow, repo).root();
            FixtureBuild.Report r = FixtureBuild.buildDocuments(set, milestone, out.toAbsolutePath().normalize(), store == null ? null : store.toAbsolutePath().normalize(), DocumentInput::index);
            r.lines().forEach(stdout::println);
            for (FixtureError e : r.errors()) {
                err.println(e);
            }
            stdout.println(
                    r.built() + " built, " + r.deferred() + " deferred part(s), " + r.waiting() + " waiting part(s), " + r.skipped() + " skipped compiler(s), " + r.errors().size()
                            + " error(s), milestone M" + milestone);
            return r.errors().isEmpty() ? 0 : 1;
        }
    }

    @Command(name = "list", mixinStandardHelpOptions = true, description = "List the fixtures and their judged methods.")
    public static final class ListCmd implements Callable<Integer> {
        @Spec CommandSpec spec;
        @Mixin Common common = new Common();

        @Option(names = "--json", required = true, description = "Write JSON (the only format).")
        boolean json;

        @Option(names = "--built", description = "Output directory of `fixtures build` (default: build/fixtures under the root).")
        Path built;

        @Parameters(paramLabel = "PATH", description = "Fixture files or directories (default: all of tests/fixtures).")
        List<Path> paths = new ArrayList<>();

        @Override
        public Integer call() {
            PrintWriter out = spec.commandLine().getOut();
            PrintWriter err = spec.commandLine().getErr();
            Path repo = common.root();
            int milestone = common.milestone(repo, err);
            if (milestone < 0) {
                return 2;
            }
            FixtureSet set = common.load(repo, paths);
            List<FixtureError> errors = new ArrayList<>(set.errors());
            Path dir = built != null ? built : repo.resolve("build/fixtures");
            String text = FixtureList.json(set, milestone, dir.toAbsolutePath().normalize(), errors);
            for (FixtureError e : errors) {
                err.println(e);
            }
            if (!errors.isEmpty()) {
                return 1;
            }
            out.print(text);
            out.flush();
            return 0;
        }
    }

    @Command(
            name = "golden",
            mixinStandardHelpOptions = true,
            description = "Extract the judged methods of every active fixture, emit their Lean, and compare both with tests/fixtures/expected/ir and expected/lean (docs/testing.md section 3).")
    public static final class Golden implements Callable<Integer> {
        DocumentInput.Reader documentReader = DocumentInput::read;
        @Spec CommandSpec spec;
        @Mixin Common common = new Common();

        @Option(names = "--built", description = "Output directory of `fixtures build` (default: build/fixtures under the root).")
        Path built;

        @Option(names = "--update", description = "Write the goldens that differ and remove the stale ones. For triage, and for a trusted task that means to change them (PLAN section 11.6).")
        boolean update;

        @Option(names = "--affected", description = "Only the fixtures whose source or golden changed since --since, or all of them when the lifter, the IR module, the emitter or the build changed (`achates affected`).")
        boolean affected;

        @Option(names = "--cache", description = "The memo store of the extractions (default: $ACHATES_CACHE, else <root>/.achates-cache), under which extract/ is used.")
        Path cache;

        @Option(names = "--cache-below", description = "Read missing cache entries below; writes remain in --cache (default: ACHATES_CACHE_BELOW).")
        Path cacheBelow;

        @Option(names = "--no-cache", description = "Extract every unit; read and write no memo.")
        boolean noCache;

        @Option(names = "--since", defaultValue = "HEAD", description = "With --affected: the git revision to compare the working tree with. Default: ${DEFAULT-VALUE} (the uncommitted change).")
        String since;

        @Parameters(paramLabel = "PATH", description = "Fixture files or directories (default: all of tests/fixtures).")
        List<Path> paths = new ArrayList<>();

        @Override
        public Integer call() {
            PrintWriter out = spec.commandLine().getOut();
            PrintWriter err = spec.commandLine().getErr();
            Path repo = common.root();
            int milestone = common.milestone(repo, err);
            if (milestone < 0) {
                return 2;
            }
            FixtureSet set = common.load(repo, paths);
            for (FixtureError e : set.errors()) {
                err.println(e);
            }
            if (!set.errors().isEmpty()) {
                out.println("no golden check: " + set.errors().size() + " header error(s) (run `achates fixtures lint`)");
                return 1;
            }
            if (affected) {
                if (update) {
                    err.println("achates fixtures golden: --affected and --update do not go together");
                    return 2;
                }
                Affected change;
                try {
                    change = Affected.since(repo, since);
                } catch (Git.GitException e) {
                    err.println("achates fixtures golden: --affected: " + e.getMessage());
                    return 2;
                }
                List<Path> hit = new ArrayList<>();
                for (Fixture f : set.fixtures()) {
                    String source = repo.relativize(f.file().toAbsolutePath().normalize()).toString().replace('\\', '/');
                    if (f.active(milestone) && f.compilers().stream().anyMatch(c -> change.goldenAffected(source, GoldenIr.packageDir(c, f)))) {
                        hit.add(f.file());
                    }
                }
                out.println("golden --affected since " + since + ": " + hit.size() + " of " + set.fixtures().size() + " fixture(s)");
                if (hit.isEmpty()) {
                    return 0;
                }
                paths = hit;
                set = common.load(repo, paths);
            }
            Path dir = (built != null ? built : repo.resolve("build/fixtures")).toAbsolutePath().normalize();
            // the extraction of each unit is kept under what it reads (ExtractionMemo); `fixtures ir` and `fixtures lean` keep nothing, so the determinism check makes both of its runs
            MemoCache store = noCache ? null : CommandStore.create(cache, cacheBelow, repo);
            GoldenIr.Extraction found = GoldenIr.extract(set, milestone, dir, Rewrites.NONE, ExtractionMemo.of(store, Rewrites.NONE), documentReader);
            for (FixtureError e : found.errors()) {
                err.println(e);
            }
            if (!found.errors().isEmpty()) {
                out.println("no golden check: " + found.errors().size() + " error(s)");
                return 1;
            }
            Path golden = repo.resolve(FixtureSet.DIRECTORY).resolve(GoldenIr.EXPECTED);
            boolean partial = !paths.isEmpty();
            if (update) {
                List<String> done = GoldenIr.update(found, golden, partial);
                done.forEach(out::println);
                out.println("golden IR, manifests and Lean: " + found.documents().size() + " document(s), " + found.manifests().size() + " manifest(s), " + found.lean().size()
                        + " module(s), " + done.size() + " changed, milestone M" + milestone);
                return 0;
            }
            GoldenIr.Report r = GoldenIr.compare(found, golden, milestone, partial);
            r.lines().forEach(out::println);
            out.println(
                    "golden IR: " + found.documents().size() + " document(s), " + r.matched() + " equal, " + r.missingCurrent() + " missing (listed), " + r.failures()
                            + " failure(s), milestone M" + milestone);
            GoldenIr.Report m = GoldenIr.compareManifests(found, golden, milestone, partial);
            m.lines().forEach(out::println);
            out.println(
                    "golden manifests: " + found.manifests().size() + " manifest(s), " + m.matched() + " equal, " + m.missingCurrent() + " missing (listed), " + m.failures()
                            + " failure(s), milestone M" + milestone);
            GoldenIr.Report l = GoldenIr.compareLean(found, golden, milestone, partial);
            l.lines().forEach(out::println);
            out.println(
                    "golden Lean: " + found.lean().size() + " module(s) in " + found.documents().size() + " package(s), " + l.matched() + " equal, " + l.missingCurrent()
                            + " package(s) missing (listed), " + l.failures() + " failure(s), milestone M" + milestone);
            return r.failures() + m.failures() + l.failures() == 0 ? 0 : 1;
        }
    }

    @Command(
            name = "ir",
            mixinStandardHelpOptions = true,
            description = "Write the IR of every active fixture under --out, as <compiler>/<fixture>.ir.json (the determinism check runs this twice and compares).")
    public static final class WriteIr implements Callable<Integer> {
        @Spec CommandSpec spec;
        @Mixin Common common = new Common();

        @Option(names = "--built", description = "Output directory of `fixtures build` (default: build/fixtures under the root).")
        Path built;

        @Option(names = "--out", required = true, description = "Directory for the documents.")
        Path out;

        @Parameters(paramLabel = "PATH", description = "Fixture files or directories (default: all of tests/fixtures).")
        List<Path> paths = new ArrayList<>();

        @Override
        public Integer call() {
            PrintWriter stdout = spec.commandLine().getOut();
            PrintWriter err = spec.commandLine().getErr();
            Path repo = common.root();
            int milestone = common.milestone(repo, err);
            if (milestone < 0) {
                return 2;
            }
            FixtureSet set = common.load(repo, paths);
            List<FixtureError> errors = new ArrayList<>(set.errors());
            Path dir = (built != null ? built : repo.resolve("build/fixtures")).toAbsolutePath().normalize();
            GoldenIr.Extraction found = GoldenIr.extract(set, milestone, dir);
            errors.addAll(found.errors());
            for (FixtureError e : errors) {
                err.println(e);
            }
            if (!errors.isEmpty()) {
                return 1;
            }
            GoldenIr.writeAll(found, out.toAbsolutePath().normalize());
            stdout.println(found.documents().size() + " document(s) written to " + out + ", milestone M" + milestone);
            return 0;
        }
    }
    /**
     * What a trusted component's output is for every active fixture, in one directory, failures included (the mutation harness, M3-T18: the count {@code changed}
     * of a {@code java-patch} entry compares two such directories, one made by the control's CLI and one by the mutant's). Unlike {@code ir} and {@code lean}, a
     * fixture that cannot be lifted, checked or emitted does not stop the others: it is written as {@code <compiler>/<stem>.error}.
     */
    @Command(
            name = "dump",
            hidden = true,
            mixinStandardHelpOptions = true,
            description = "The mutation harness (M3-T18): write each fixture's IR document, manifest and Lean modules, or its error, under --out.")
    public static final class Dump implements Callable<Integer> {
        DocumentInput.Reader documentReader = DocumentInput::read;
        @Spec CommandSpec spec;
        @Mixin Common common = new Common();

        @Option(names = "--built", description = "Output directory of `fixtures build` (default: build/fixtures under the root).")
        Path built;

        @Option(names = "--out", required = true, description = "Directory for the files.")
        Path out;

        @Option(names = "--cache") Path cache;
        @Option(names = "--cache-below") Path cacheBelow;
        @Option(names = "--ir-rewrite", hidden = true) String irRewrite;
        @Option(names = "--lean-rewrite", hidden = true) String leanRewrite;
        @Option(names = "--rewrite-report", hidden = true) Path rewriteReport;

        @Option(names = "--generated", description = "Number of generated programs (default: the differential's selection).")
        Integer generated;
        @Option(names = "--gen-seed", description = "Seed of the generated programs (default: the differential's selection).")
        Long genSeed;
        @Option(names = "--gen-chunk", description = "Generated programs in each package (default: the differential's selection).")
        Integer genChunk;

        @Parameters(paramLabel = "PATH", description = "Fixture files or directories (default: all of tests/fixtures).")
        List<Path> paths = new ArrayList<>();

        @Override
        public Integer call() throws java.io.IOException {
            PrintWriter stdout = spec.commandLine().getOut();
            PrintWriter err = spec.commandLine().getErr();
            DiffCommand selection = GeneratedDump.defaults();
            if (generated != null) selection.generated = generated;
            if (genSeed != null) selection.genSeed = genSeed;
            if (genChunk != null) selection.genChunk = genChunk;
            if (selection.generated < 0 || selection.genChunk < 1) {
                err.println("achates fixtures dump: --generated must not be negative and --gen-chunk must be positive");
                return 2;
            }
            Path repo = common.root();
            int milestone = common.milestone(repo, err);
            if (milestone < 0) {
                return 2;
            }
            FixtureSet set = common.load(repo, paths);
            if (!set.errors().isEmpty()) {
                set.errors().forEach(err::println);
                return 1;
            }
            Path dir = (built != null ? built : repo.resolve("build/fixtures")).toAbsolutePath().normalize();
            MemoCache store = CommandStore.create(cache, cacheBelow, repo);
            Rewrites planted;
            try {
                planted = new Rewrites(irRewrite, leanRewrite);
            } catch (IllegalArgumentException e) {
                err.println("achates fixtures dump: " + e.getMessage());
                return 2;
            }
            GoldenIr.Extraction found = GoldenIr.extract(set, milestone, dir, planted, ExtractionMemo.of(store, planted), documentReader);
            Path to = out.toAbsolutePath().normalize();
            GoldenIr.writeAll(found, to);
            for (Map.Entry<String, byte[]> m : found.lean().entrySet()) {
                Path file = to.resolve(m.getKey());
                Files.createDirectories(file.getParent());
                Files.write(file, m.getValue());
            }
            String prefix = FixtureSet.DIRECTORY + "/";
            for (FixtureError e : found.errors()) {
                // `<file>:<line>: <rule>: <compiler>: <message>` of a fixture: the file of the fixture is under tests/fixtures, the message starts with its compiler
                String stem = e.file().startsWith(prefix) ? e.file().substring(prefix.length()) : e.file();
                int dot = stem.lastIndexOf('.');
                stem = dot > stem.lastIndexOf('/') ? stem.substring(0, dot) : stem;
                int colon = e.message().indexOf(": ");
                String compiler = colon > 0 && e.message().substring(0, colon).matches("[a-z0-9]+") ? e.message().substring(0, colon) : "none";
                Path file = to.resolve(compiler).resolve(stem + ".error");
                Files.createDirectories(file.getParent());
                Files.writeString(file, e.rule() + ": " + e.message() + "\n");
            }
            stdout.println(found.documents().size() + " document(s), " + found.manifests().size() + " manifest(s), " + found.lean().size() + " module(s), " + found.errors().size()
                    + " error(s) written to " + out + ", milestone M" + milestone);
            long units = set.fixtures().stream().filter(f -> f.active(milestone))
                    .flatMap(f -> f.compilers().stream()).filter(c -> FixtureBuild.wired(c, milestone)).count();
            if (selection.generated > 0) units += GeneratedDump.write(repo, store, to, selection);
            planted.write(rewriteReport);
            MutationRows.close(stdout, "fixtures dump", "dumped", 0, units, units, 0, 0, "");
            return 0;
        }
    }

    @Command(
            name = "lean",
            mixinStandardHelpOptions = true,
            description = "Write the Lake package of every active fixture under --out, as <compiler>/<fixture>/ or <compiler>/<dir>/_pack-<fixture>/, and .packages, the list of them (the build of generated code builds those, and the determinism check reads them). Nothing under --out is removed.")
    public static final class WriteLean implements Callable<Integer> {
        @Spec CommandSpec spec;
        @Mixin Common common = new Common();

        @Option(names = "--built", description = "Output directory of `fixtures build` (default: build/fixtures under the root).")
        Path built;

        @Option(names = "--out", required = true, description = "Directory for the packages.")
        Path out;

        @Option(names = "--lean-dir", description = "The Lean library `Achates` (default: lean/ under the root).")
        Path leanDir;

        @Parameters(paramLabel = "PATH", description = "Fixture files or directories (default: all of tests/fixtures).")
        List<Path> paths = new ArrayList<>();

        @Override
        public Integer call() {
            PrintWriter stdout = spec.commandLine().getOut();
            PrintWriter err = spec.commandLine().getErr();
            Path repo = common.root();
            int milestone = common.milestone(repo, err);
            if (milestone < 0) {
                return 2;
            }
            FixtureSet set = common.load(repo, paths);
            List<FixtureError> errors = new ArrayList<>(set.errors());
            Path dir = (built != null ? built : repo.resolve("build/fixtures")).toAbsolutePath().normalize();
            GoldenIr.Extraction found = GoldenIr.extract(achates.fixture.Fixture.withoutDocuments(set), milestone, dir);
            errors.addAll(found.errors());
            for (FixtureError e : errors) {
                err.println(e);
            }
            if (!errors.isEmpty()) {
                return 1;
            }
            try {
                GoldenIr.writeLean(found, out.toAbsolutePath().normalize(), (leanDir != null ? leanDir : repo.resolve("lean")).toAbsolutePath().normalize());
            } catch (java.io.IOException e) {
                err.println("achates fixtures lean: cannot write " + out + ": " + e.getMessage());
                return 2;
            }
            stdout.println(found.documents().size() + " package(s) written to " + out + ", milestone M" + milestone);
            return 0;
        }
    }
}
