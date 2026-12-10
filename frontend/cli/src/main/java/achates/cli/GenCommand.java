package achates.cli;

import achates.gen.GenRun;
import achates.gen.Generator;
import achates.verify.MemoCache;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.concurrent.Callable;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Spec;

/** {@code achates gen}: random programs and their feature histogram (PLAN §6.5, §9.3). */
@Command(
        name = "gen",
        mixinStandardHelpOptions = true,
        description = "Generates Java and Kotlin programs with a feature histogram and optional m4 ownership near misses. Same seed, same bytes.")
public final class GenCommand implements Callable<Integer> {
    @Spec CommandSpec spec;

    @Option(names = "--seed", required = true, description = "Seed of the run.")
    long seed;

    @Option(names = "--count", required = true, description = "Number of programs (classes), 1 to 9999; each has three methods under m1, four entry methods and helpers under m2.")
    int count;

    @Option(names = "--lang", defaultValue = "java", description = "java, kotlin or both: the same programs written as Java, as Kotlin, or as both (docs/generator.md section 8). Default: ${DEFAULT-VALUE}.")
    String lang;

    @Option(names = "--features", defaultValue = "m2", description = "Feature set: m1 (straight-line), m2 (control flow), m3 (arrays and narrow types), m4 (bounded m3 with objects and calls), m5 (m4 with constant tables and JDK calls), m6 (m5 with Kotlin M6 constructs and Java twins). Default: ${DEFAULT-VALUE}.")
    String features;

    @Option(names = "--near-miss", description = "Break one ownership rule in each m4 program; record intended codes and valid counterparts.")
    boolean nearMiss;

    @Option(names = "--out", required = true, description = "Output directory: src/gen/*.java and *.kt, histogram.json, histogram.md, histogram-kotlin.json, gen-manifest.json.")
    Path out;

    @Option(names = "--strict", description = "Exit 3 when the histogram has a zero bin, Kotlin's included (a run of at least 27 programs has none under m1, of 32 under m2).")
    boolean strict;

    @Option(names = "--root", description = "Repository root for the default memo cache (default: the nearest parent directory with versions.toml).")
    Path root;

    @Override
    public Integer call() throws IOException {
        PrintWriter stdout = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        MemoCache cache = MemoCache.fromEnvironment(System.getenv(), root != null ? root : findRoot(Path.of("").toAbsolutePath()));
        try {
            GenRun.Outcome r = GenRun.run(new Generator.Options(seed, count, lang, features, nearMiss), out, cache);
            List<String> zero = r.zeroBins();
            stdout.println(
                    "gen: seed " + seed + ", " + count + " programs, " + r.methods() + " methods, " + r.files() + " files in " + out
                            + (r.cacheHit() ? " (memoized)" : ""));
            stdout.println(zero.isEmpty() ? "histogram: no zero bins" : "histogram: " + zero.size() + " zero bins: " + String.join(" ", zero));
            if (nearMiss) stdout.println("near-miss: " + count + " ownership probes in addition to the m4 base methods; intended codes in gen-manifest.json, accepted counterparts in valid/src/gen");
            return strict && !zero.isEmpty() ? 3 : 0;
        } catch (Generator.GenException e) {
            err.println("achates gen: " + e.getMessage());
            return 2;
        }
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
