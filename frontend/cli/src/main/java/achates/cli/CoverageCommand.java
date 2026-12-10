package achates.cli;

import achates.coverage.Coverage;
import achates.fixture.Milestone;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.file.Path;
import java.util.concurrent.Callable;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Spec;

/**
 * {@code achates coverage [--milestone M<n>]}: the coverage rule (PLAN §9.3). Every table of {@code plan/coverage.toml} up to the
 * milestone is checked against the build output of {@code achates fixtures build} and {@code conformance/cases/}. Exit 0 all met,
 * 1 something is missing (printed), 2 the check could not be made.
 *
 * <p>Without {@code --milestone} (the gate's call) the requirements of earlier milestones fail the run and what the current
 * milestone's tables add is listed, with exit 0; with it, every table up to the milestone is checked hard.
 */
@Command(
        name = "coverage",
        mixinStandardHelpOptions = true,
        description = "The coverage rule: what plan/coverage.toml requires of the fixtures and the conformance cases (docs/testing.md section 9).")
public final class CoverageCommand implements Callable<Integer> {
    @Spec CommandSpec spec;

    @Option(names = "--milestone", paramLabel = "M<n>", description = "The milestone to check, every table up to it hard (default: the current one, from STATUS.md, whose own tables are listed, not failed).")
    String milestone;

    @Option(names = "--with-waiting", description = "Judge the fixtures that wait for a task of STATUS.md \"Waiting fixtures\" as if every task were done (for the builder of an awaited task, before its Done line).")
    boolean withWaiting;

    @Option(names = "--built", description = "Output directory of `achates fixtures build` (default: build/fixtures under the root).")
    Path built;

    @Option(names = "--table", description = "The requirements (default: plan/coverage.toml under the root).")
    Path table;

    @Option(names = "--scan", paramLabel = "SCAN.JSON", description = "A report of `achates scan --json` (docs/scan.md): the reason codes it saw and no table lists, and the listed ones it did not see, are notes.")
    Path scan;

    @Option(names = "--root", description = "Repository root (default: the nearest parent directory with versions.toml).")
    Path root;

    @Override
    public Integer call() throws IOException {
        PrintWriter out = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        Path repo = (root != null ? root : FixturesCommand.findRoot(Path.of("").toAbsolutePath())).toAbsolutePath().normalize();
        int ms;
        boolean hard = milestone != null;
        if (milestone == null) {
            ms = Milestone.current(repo);
        } else {
            ms = Milestone.parse(milestone);
            if (ms < 0) {
                err.println("achates coverage: --milestone is a token on PLAN section 14's road, not '" + milestone + "'");
                return 2;
            }
        }
        Coverage.Report r =
                Coverage.check(
                        repo,
                        ms,
                        hard,
                        (built != null ? built : repo.resolve("build/fixtures")).toAbsolutePath().normalize(),
                        (table != null ? table : repo.resolve("plan/coverage.toml")).toAbsolutePath().normalize(),
                        withWaiting,
                        scan);
        r.lines().forEach(out::println);
        r.errors().forEach(err::println);
        return r.exitCode();
    }
}
