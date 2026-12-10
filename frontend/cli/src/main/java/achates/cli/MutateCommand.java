package achates.cli;

import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.PosixFilePermissions;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.LinkedHashMap;
import java.util.HexFormat;
import java.util.Set;
import java.util.concurrent.Callable;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.ParameterException;
import picocli.CommandLine.Spec;

/** Checkout command: the source-launched runner owns controls, scratch copies, verdicts and memo keys. */
@Command(name = "mutate", mixinStandardHelpOptions = true,
        description = "Runs catalog mutants on scratch copies and writes Markdown and JSON reports for C1. Survivors exit 0; harness failures exit 2.")
public final class MutateCommand implements Callable<Integer> {
    static final Set<String> COMPONENTS = Set.of("runtime", "jdk", "lift", "structure", "own", "emit", "ir", "kotlin", "tvcheck");
    @Spec CommandSpec spec;
    @Option(names = "--targets", defaultValue = "all", description = "Comma-separated components, or all: runtime,jdk,lift,structure,own,emit,ir,kotlin,tvcheck.") String targets;
    @Option(names = "--tier", defaultValue = "quick", description = "quick (catalog smoke/quick suites) or deep (deep profiles).") String tier;
    @Option(names = "--only", description = "Comma-separated catalog ids; every id must belong to --targets.") String only;
    @Option(names = "--report", description = "Markdown report; its sibling has the .json extension. Default: build/mutation-<tier>.md.") Path report;
    @Option(names = "--root", description = "Checkout root; default: nearest parent containing versions.toml.") Path root;
    @Option(names = "--jobs", defaultValue = "2", description = "Mutants to run together, one scratch copy and one sequential suite per job.") int jobs;
    @Option(names = "--memo", description = "Memo directory; default: ACHATES_CACHE, else <root>/.achates-cache.") Path memo;
    @Option(names = "--no-memo", description = "Compute every selected mutant and its controls.") boolean noMemo;
    @Option(names = "--scratch", description = "Scratch directory outside the checkout (must be absent or empty).") Path scratch;
    @Option(names = "--keep", description = "Keep the scratch copies and suite logs.") boolean keep;
    @Option(names = "--catalog", description = "Catalog relative to --root; default: mutation/catalog.toml.") Path catalog;
    @Option(names = "--check-patches", description = "Apply, compile and count Java patches without running suites.") boolean checkPatches;
    @Option(names = "--check-planting", description = "Check each selected planting path at smoke, without suite controls or kept mutation verdicts.") boolean checkPlanting;
    @Option(names = "--check-tv", description = "Build reached fixture Tv modules, then use diff or sem-diff for entries the theorem does not catch.") boolean checkTv;
    @Option(names = "--one-per-path", description = "With --check-planting, select the first catalog entry of each (kind, component).") boolean onePerPath;
    @Option(names = "--with-waiting", description = "Include waiting fixtures with --check-patches.") boolean withWaiting;
    @Option(names = "--splice", description = "Also update the legacy Mutant Testing section of a run record relative to --root.") Path splice;
    @Option(names = "--self-test", hidden = true) boolean selfTest;
    @Option(names = "--list-commands", hidden = true) boolean listCommands;

    private void validateOptions() {
        if (!Set.of("quick", "deep").contains(tier)) fail("--tier must be quick or deep");
        if (jobs < 1) fail("--jobs must be positive");
        if (!targets.equals("all")) for (String component : targets.split(",", -1)) {
            if (!COMPONENTS.contains(component)) fail("unknown --targets component: " + component);
        }
        if (withWaiting && !checkPatches) fail("--with-waiting requires --check-patches");
        if ((checkPatches ? 1 : 0) + (checkPlanting ? 1 : 0) + (checkTv ? 1 : 0) > 1)
            fail("--check-patches, --check-planting and --check-tv are mutually exclusive");
        if (onePerPath && !checkPlanting) fail("--one-per-path requires --check-planting");
        if (only != null && List.of(only.split(",", -1)).stream().anyMatch(String::isBlank)) fail("--only contains an empty id");
    }

    List<String> arguments(Path repo, Path launcherClassPath) {
        validateOptions();
        List<String> args = new ArrayList<>();
        args.add(Path.of(System.getProperty("java.home"), "bin/java").toString());
        args.addAll(List.of("--class-path", launcherClassPath.toString()));
        args.add(repo.resolve("mutation/RunCatalog.java").toString());
        if (selfTest) {
            args.addAll(List.of("--root", repo.toString(), "--self-test"));
            if (listCommands) args.add("--list-commands");
            return args;
        }
        args.addAll(List.of("--root", repo.toString(), "--targets", targets, "--tier", tier, "--jobs", Integer.toString(jobs)));
        if (!checkPatches && !checkPlanting && !listCommands) args.addAll(List.of("--report", (report != null ? report.toAbsolutePath().normalize()
                : repo.resolve(checkTv ? "build/mutation-tv.md" : "build/mutation-" + tier + ".md")).toString()));
        add(args, "--only", only);
        add(args, "--memo", memo == null ? null : memo.toAbsolutePath().normalize().toString());
        add(args, "--scratch", scratch == null ? null : scratch.toAbsolutePath().normalize().toString());
        add(args, "--catalog", catalog == null ? null : catalog.toString());
        add(args, "--splice", splice == null ? null : splice.toString());
        if (noMemo) args.add("--no-memo");
        if (keep) args.add("--keep");
        if (checkPatches) args.add("--check-patches");
        if (checkPlanting) args.add("--check-planting");
        if (checkTv) args.add("--check-tv");
        if (onePerPath) args.add("--one-per-path");
        if (withWaiting) args.add("--with-waiting");
        if (listCommands) args.add("--list-commands");
        return args;
    }

    private static void add(List<String> args, String option, String value) {
        if (value != null) args.addAll(List.of(option, value));
    }

    static Map<String, String> launchEnvironment(Map<String, String> inherited) {
        Map<String, String> result = new LinkedHashMap<>();
        result.put("PATH", "/usr/local/bin:/usr/bin:/bin");
        inherited.forEach((name, value) -> {
            if (name.equals("LANG") || name.startsWith("LC_")) result.put(name, value);
        });
        return result;
    }

    static String sourceDigest(byte[] bytes) {
        try {
            return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes));
        } catch (NoSuchAlgorithmException impossible) {
            throw new AssertionError(impossible);
        }
    }

    static Path toolchains(Map<String, String> inherited) throws IOException {
        String elan = inherited.get("ELAN_HOME");
        if (elan != null && !elan.isEmpty()) return Path.of(elan).toAbsolutePath().normalize().resolve("toolchains");
        String home = inherited.get("HOME");
        if (home == null || home.isEmpty()) throw new IOException("neither ELAN_HOME nor HOME names the toolchains");
        return Path.of(home).toAbsolutePath().normalize().resolve(".elan/toolchains");
    }

    static void checkInstall(Path repo) throws IOException {
        try {
            Path loaded = Path.of(MutateCommand.class.getProtectionDomain().getCodeSource().getLocation().toURI()).toRealPath();
            Path lib = repo.resolve("frontend/cli/build/install/achates/lib").toRealPath();
            if (!Files.isRegularFile(loaded) || !loaded.getParent().equals(lib)) {
                throw new IOException("mutate must run from this checkout's CLI install: " + loaded);
            }
        } catch (java.net.URISyntaxException e) {
            throw new IOException("cannot locate the running CLI install", e);
        }
    }

    private void fail(String message) {
        throw new ParameterException(spec.commandLine(), "achates mutate: " + message);
    }

    @Override public Integer call() throws InterruptedException {
        Path repo = (root != null ? root : FixturesCommand.findRoot(Path.of("").toAbsolutePath())).toAbsolutePath().normalize();
        // Validate before making a temporary directory or starting a source launcher.
        validateOptions();
        if (!Files.isRegularFile(repo.resolve("mutation/RunCatalog.java"))) {
            spec.commandLine().getErr().println("achates mutate: no mutation/RunCatalog.java under " + repo + " (--root)");
            return 2;
        }
        Process child = null;
        Path launchDirectory = null;
        try {
            if (!selfTest) checkInstall(repo);
            byte[] source = Files.readAllBytes(repo.resolve("mutation/RunCatalog.java"));
            launchDirectory = Files.createTempDirectory("achates-mutate-launch-",
                    PosixFilePermissions.asFileAttribute(PosixFilePermissions.fromString("rwx------"))).toAbsolutePath();
            Path launcherClassPath = Files.createDirectory(launchDirectory.resolve("cp"));
            Path copy = launchDirectory.resolve("RunCatalog.java");
            Files.write(copy, source);
            List<String> args = arguments(repo, launcherClassPath);
            args.set(3, copy.toString());
            Map<String, String> inherited = System.getenv();
            if (selfTest) {
                args.addAll(List.of("--result-store", Path.of(inherited.getOrDefault("ACHATES_CACHE", repo.resolve(".achates-cache").toString()))
                        .toAbsolutePath().normalize().toString()));
            }
            if (!selfTest) {
                args.addAll(List.of("--source-digest", sourceDigest(source), "--result-store",
                        Path.of(inherited.getOrDefault("ACHATES_CACHE", repo.resolve(".achates-cache").toString())).toAbsolutePath().normalize().toString(),
                        "--toolchains", toolchains(inherited).toString()));
            }
            ProcessBuilder builder = new ProcessBuilder(args).directory(launchDirectory.toFile());
            builder.environment().clear();
            builder.environment().putAll(launchEnvironment(inherited));
            child = builder.start();
            Process running = child;
            Thread out = Thread.startVirtualThread(() -> forward(running.getInputStream(), spec.commandLine().getOut()));
            Thread err = Thread.startVirtualThread(() -> forward(running.getErrorStream(), spec.commandLine().getErr()));
            int exit = child.waitFor();
            out.join();
            err.join();
            return exit;
        } catch (IOException e) {
            spec.commandLine().getErr().println("achates mutate: " + e.getMessage());
            return 2;
        } finally {
            if (child != null && child.isAlive()) {
                List<ProcessHandle> descendants = child.descendants().toList();
                descendants.reversed().forEach(ProcessHandle::destroyForcibly);
                child.destroyForcibly();
                child.onExit().join();
            }
            if (launchDirectory != null) {
                try {
                    Files.deleteIfExists(launchDirectory.resolve("RunCatalog.java"));
                    Files.deleteIfExists(launchDirectory.resolve("cp"));
                    Files.delete(launchDirectory);
                } catch (IOException e) {
                    spec.commandLine().getErr().println("achates mutate: cleaning launcher class path: " + e.getMessage());
                }
            }
        }
    }

    private static void forward(InputStream stream, PrintWriter writer) {
        try (var reader = new java.io.InputStreamReader(stream, StandardCharsets.UTF_8)) {
            char[] buffer = new char[4096];
            int count;
            while ((count = reader.read(buffer)) >= 0) {
                writer.write(buffer, 0, count);
                writer.flush();
            }
        } catch (IOException e) {
            writer.println("achates mutate: reading runner output: " + e.getMessage());
            writer.flush();
        }
    }
}
