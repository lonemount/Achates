package achates.cli;

import achates.verify.MemoCache;
import java.nio.file.Path;
import java.nio.file.Files;
import picocli.CommandLine;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Model.OptionSpec;
import picocli.CommandLine.Model.PositionalParamSpec;

/** Read only store selection before loading a command model or consulting any result. */
final class ImageStoreOptions {
    private ImageStoreOptions() {}

    static MemoCache store(String[] args) {
        var spec = CommandSpec.create().name("achates");
        spec.parser().unmatchedArgumentsAllowed(true).unmatchedOptionsArePositionalParams(true);
        spec.addPositional(PositionalParamSpec.builder().arity("0..*").type(String[].class).build());
        spec.addOption(OptionSpec.builder("--cache").type(Path.class).build());
        spec.addOption(OptionSpec.builder("--root").type(Path.class).build());
        spec.addOption(OptionSpec.builder("--no-cache").type(boolean.class).build());
        var cli = new CommandLine(spec);
        try {
            var parsed = cli.parseArgs(args);
            if (parsed.matchedOptionValue("--no-cache", false)) return null;
            Path cache = parsed.matchedOptionValue("--cache", null);
            if (cache != null) return new MemoCache(cache);
            Path root = parsed.matchedOptionValue("--root", null);
            return MemoCache.fromEnvironment(System.getenv(), root != null ? root
                    : defaultRoot());
        } catch (CommandLine.ParameterException e) {
            // The real command owns invalid arguments. Disabling records still enforces the image check.
            return null;
        }
    }

    private static Path defaultRoot() {
        Path from = Path.of("").toAbsolutePath();
        for (Path p = from; p != null; p = p.getParent())
            if (Files.isRegularFile(p.resolve("versions.toml"))) return p;
        return from;
    }
}
