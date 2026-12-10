package achates.cli;

import achates.adapt.Adapter;
import achates.adapt.Pin;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.Callable;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Spec;

/**
 * {@code achates adapt}: the public-program adapter (M4-T8b; {@code docs/fixture-format.md} section 13). It reads an SV-COMP checkout at the commit that
 * {@code versions.toml} pins ({@code scripts/fetch-sv-benchmarks.sh} makes one), applies the license rules of {@code docs/promise/licenses.md} with the matcher
 * of M4-T8a, rewrites each program's {@code main} into an entry method with parameters, and writes {@code <out>/<set>/<OrigClass>/} for the test writer, with
 * {@code SKIPPED.md} for the programs it does not take.
 */
@Command(
        name = "adapt",
        mixinStandardHelpOptions = true,
        description = "Adapts SV-COMP programs into fixture sources: license rules, then main -> entry(parameters). Writes <out>/<set>/<OrigClass>/ and SKIPPED.md.")
public final class AdaptCommand implements Callable<Integer> {
    @Spec CommandSpec spec;

    @Option(names = "--upstream", description = "The SV-Benchmarks checkout (default: build/upstream/sv-benchmarks under the repository root).")
    Path upstream;

    @Option(names = "--set", description = "A set of java/ to read; repeatable (default: the sets of versions.toml [sv_benchmarks]).")
    List<String> sets = new ArrayList<>();

    @Option(names = "--task", description = "A task directory to read; repeatable (default: every task of the sets).")
    List<String> tasks = new ArrayList<>();

    @Option(names = "--out", description = "Where to write (default: build/adapted under the repository root).")
    Path out;

    @Option(names = "--root", description = "Repository root (default: the nearest parent directory with versions.toml).")
    Path root;

    @Option(names = "--no-pin-check", description = "Do not require the checkout to be at the pinned commit (for a stand-in tree).")
    boolean noPinCheck;

    @Option(names = "--all-reasons", description = "For a skipped program, list every reason of every rule, not the first only.")
    boolean allReasons;

    @Override
    public Integer call() {
        PrintWriter outW = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        Path repo = (root != null ? root : FixturesCommand.findRoot(Path.of("").toAbsolutePath())).toAbsolutePath().normalize();
        try {
            Pin pin = Pin.read(repo.resolve("versions.toml"));
            Path up = upstream != null ? upstream : repo.resolve("build/upstream/sv-benchmarks");
            Path to = out != null ? out : repo.resolve("build/adapted");
            Set<String> wanted = new LinkedHashSet<>(sets.isEmpty() ? pin.sets() : sets);
            Adapter.Summary s = Adapter.run(new Adapter.Config(up, pin, List.copyOf(wanted), Set.copyOf(tasks), to, !noPinCheck, allReasons), outW);
            outW.println("adapt: " + s.written().size() + " adapted, " + s.skipped().size() + " skipped, into " + to + " (SKIPPED.md, ADAPTED.md)");
            return 0;
        } catch (IOException e) {
            err.println("achates adapt: " + e.getMessage());
            return 2;
        }
    }
}
