package achates.cli;

import java.io.IOException;
import java.io.PrintWriter;
import java.nio.file.Path;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.regex.Pattern;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Parameters;
import picocli.CommandLine.Spec;

/** The mutation runner's two judging operations: Lake build and a positioned Lean module check. */
@Command(name = "mutation-tool", hidden = true, mixinStandardHelpOptions = true)
public final class MutationToolCommand implements Callable<Integer> {
    @Spec CommandSpec spec;
    @Option(names = "--root", required = true) Path root;
    @Option(names = "--package", description = "Lake package containing the module passed to --check (default: --root/lean).") Path packageDir;
    @Option(names = "--check") Path module;
    @Parameters List<String> targets = new ArrayList<>();

    @Override public Integer call() throws IOException, InterruptedException {
        PrintWriter out = spec.commandLine().getOut(), err = spec.commandLine().getErr();
        if (module != null && !targets.isEmpty()) {
            err.println("mutation-tool: --check takes no build target");
            return 2;
        }
        Path lean = root.toAbsolutePath().normalize().resolve("lean");
        Path directory = packageDir == null ? lean : packageDir.toAbsolutePath().normalize();
        if (packageDir != null && !Files.isRegularFile(directory.resolve("lakefile.toml"))) {
            err.println("mutation-tool: --package is not a Lake package: " + directory);
            return 2;
        }
        String command = module == null ? "build" : "check";
        try {
            LeanBuild.Result result;
            if (module == null) {
                List<String> args = new ArrayList<>(List.of("build"));
                args.addAll(targets);
                result = LeanBuild.operation(lean, err, args.toArray(String[]::new));
                var kind = LeanBuild.failureKind(result.exit(), result.log());
                int exit = result.exit() == 0 ? 0 : kind == LeanBuild.FailureKind.L1 ? 1 : 2;
                MutationRows.close(out, command, exit == 0 ? "built" : exit == 1 ? "refused" : "failed", exit,
                        targets.size(), exit == 0 ? targets.size() : 0, exit == 1 ? 1 : 0, exit == 2 ? 1 : 0, failedModules(result.log()));
                return exit;
            }
            Path file = module.toAbsolutePath().normalize();
            if (packageDir != null) {
                result = LeanBuild.operation(lean, directory, err, "build", "MutationTv");
            } else {
                result = LeanBuild.operation(lean, directory, err, "env", "lean", file.toString());
            }
            boolean errors = result.log().lines().anyMatch(MutationToolCommand::errorLine);
            boolean refused = packageDir == null ? refusedCheck(result.exit(), result.log(), file, lean)
                    : result.exit() == 1 && LeanBuild.failureKind(result.exit(), result.log()) == LeanBuild.FailureKind.L1
                            && failedModules(result.log()).equals("Tv");
            int exit = result.exit() == 0 && !errors ? 0 : refused ? 1 : 2;
            MutationRows.close(out, command, exit == 0 ? "checked" : exit == 1 ? "refused" : "failed", exit,
                    1, exit == 0 ? 1 : 0, exit == 1 ? 1 : 0, exit == 2 ? 1 : 0, "");
            return exit;
        } catch (LeanBuild.Failure failure) {
            err.println(failure.getMessage());
            MutationRows.close(out, command, "failed", 2, 0, 0, 0, 1, "");
            return 2;
        }
    }

    static String failedModules(String log) {
        Pattern job = Pattern.compile("^✖ \\[\\d+/\\d+\\] Building ([A-Za-z_][A-Za-z0-9_.]*)(?: \\(.*\\))?\\s*$");
        List<String> modules = new ArrayList<>();
        for (String line : log.split("\\R")) {
            var match = job.matcher(line);
            if (match.matches()) modules.add(match.group(1));
        }
        return String.join(",", modules);
    }

    private static boolean errorLine(String line) {
        return line.startsWith("error:") || line.contains(": error:") || line.contains(": error[");
    }

    static boolean refusedCheck(int exit, String log, Path module, Path lean) {
        if (exit != 1 || log.contains("exited with code")) return false;
        // Lean reports module:line:column: error: ...; the error: prefix form is also positioned.
        List<String> names = new ArrayList<>(List.of(module.toString()));
        if (module.startsWith(lean)) names.add(lean.relativize(module).toString());
        String files = names.stream().map(Pattern::quote).collect(java.util.stream.Collectors.joining("|"));
        Pattern positioned = Pattern.compile("^(?:error: )?(?:" + files + "):\\d+:\\d+: (?:error(?:\\[[^]]*\\])?: .*|.*)$");
        boolean seen = false;
        for (String line : log.split("\\R")) {
            if (!errorLine(line)) continue;
            if (!positioned.matcher(line).matches()) return false;
            seen = true;
        }
        return seen;
    }
}
