package achates.emit;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.FileVisitResult;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.SimpleFileVisitor;
import java.nio.file.attribute.BasicFileAttributes;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;

/**
 * A generated package built in a scratch directory against the library in {@code lean/} (the path dependency
 * {@code Achates}), with its executable. Not in the repository: the directory is temporary and deleted on close.
 */
final class LeanScratch implements AutoCloseable {
    record Proc(int exit, String out, String err) {}

    private final Path dir;
    final String buildOutput;

    private LeanScratch(Path dir, String buildOutput) {
        this.dir = dir;
        this.buildOutput = buildOutput;
    }

    static Path leanDir() {
        return Path.of(System.getProperty("achates.lean.dir"));
    }

    /** The real Lean path, restricted so the JVM, shell and TOML name the same directory without escaping. */
    private static Path checkedLeanDir() throws IOException {
        Path configured = leanDir();
        Path real = configured.toRealPath();
        String text = real.toString();
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (c < 0x20 || c > 0x7e || c == '"' || c == '\\') {
                throw new AssertionError("Lake route requires printable ASCII without quotes or backslashes: "
                        + configured + " resolves to " + real);
            }
        }
        return real;
    }

    /**
     * The Lake route of the checkout whose {@code lean/} Lake reads, resolving a test's directory link first.
     * Resolve the package directory here too: a relative or process-relative path would be resolved again
     * after the child changes working directory, and could select a different package.
     * Kept local without a dependency on frontend/verify; refuse a missing regular script with its path
     * before starting any process.
     */
    static List<String> lake(Path dir, String... args) throws IOException {
        Path real = checkedLeanDir();
        if (!real.endsWith("lean")) {
            throw new AssertionError("Lake route requires a real directory named lean: " + leanDir() + " resolves to " + real);
        }
        Path root = real.getParent();
        Path route = root.resolve("scripts/lake.sh");
        if (!Files.isRegularFile(route)) {
            throw new AssertionError("Lake route is not a regular file: " + route);
        }
        List<String> command = new ArrayList<>(List.of(route.toString(), "--root", root.toString(), "-C", dir.toRealPath().toString()));
        command.addAll(List.of(args));
        return List.copyOf(command);
    }

    /** Writes the package and runs {@code lake build}. The build must print no warning: generated code is clean. */
    static LeanScratch build(Emitted e) throws IOException, InterruptedException {
        return build(e, 600);
    }

    /** As {@link #build(Emitted)}, giving up (an {@link AssertionError}) after {@code timeoutSeconds}. */
    static LeanScratch build(Emitted e, int timeoutSeconds) throws IOException, InterruptedException {
        Path dir = Files.createTempDirectory("achates-emit-");
        try {
            Path lean = checkedLeanDir();
            e.writeTo(dir);
            Files.writeString(dir.resolve("lean-toolchain"), Files.readString(lean.resolve("lean-toolchain")));
            Files.writeString(dir.resolve("lakefile.toml"), """
                    name = "gen"
                    defaultTargets = ["main"]
                    leanOptions = { autoImplicit = false }

                    [[require]]
                    name = "Achates"
                    path = "%s"

                    [[lean_lib]]
                    name = "Gen"
                    roots = ["Types", "Consts", "Funs", "Bridge", "Ir", "Tv"]

                    [[lean_exe]]
                    name = "main"
                    root = "Main"
                    """.formatted(lean));
            Proc p = run(lake(dir, "build"), dir, "", timeoutSeconds);
            String all = p.out() + p.err();
            if (p.exit() != 0 || all.contains("warning") || all.contains("error")) {
                throw new AssertionError("lake build of the generated package: exit " + p.exit() + "\n" + all);
            }
            return new LeanScratch(dir, all);
        } catch (IOException | InterruptedException | RuntimeException | Error ex) {
            deleteTree(dir);
            throw ex;
        }
    }

    /** What came of {@code lake build} of a generated package: how long it took and, if it failed, whether Lean's kernel gave up. */
    record Attempt(boolean built, boolean kernel, boolean timeout, double seconds, String output) {}

    /**
     * Writes the package and runs {@code lake build} for at most {@code timeoutSeconds}, and says what happened instead of
     * failing: the measurements of {@code ScaleFlowTest} (D2 at scale) count the packages that Lean does not build.
     */
    static Attempt attempt(Emitted e, int timeoutSeconds) throws IOException, InterruptedException {
        Path dir = Files.createTempDirectory("achates-emit-");
        try {
            Path lean = checkedLeanDir();
            e.writeTo(dir);
            Files.writeString(dir.resolve("lean-toolchain"), Files.readString(lean.resolve("lean-toolchain")));
            Files.writeString(dir.resolve("lakefile.toml"), """
                    name = "gen"
                    defaultTargets = ["main"]
                    leanOptions = { autoImplicit = false }

                    [[require]]
                    name = "Achates"
                    path = "%s"

                    [[lean_lib]]
                    name = "Gen"
                    roots = ["Types", "Consts", "Funs", "Bridge", "Ir", "Tv"]

                    [[lean_exe]]
                    name = "main"
                    root = "Main"
                    """.formatted(lean));
            long start = System.nanoTime();
            try {
                Proc p = run(lake(dir, "build"), dir, "", timeoutSeconds);
                String all = p.out() + p.err();
                double seconds = (System.nanoTime() - start) / 1e9;
                boolean ok = p.exit() == 0 && !all.contains("warning") && !all.contains("error");
                return new Attempt(ok, all.contains("(kernel)") || p.exit() == 137, false, seconds, all);
            } catch (AssertionError timeout) {
                return new Attempt(false, false, true, timeoutSeconds, timeout.getMessage());
            }
        } finally {
            deleteTree(dir);
        }
    }

    /** {@code <exe> --list}: the registry's ids, in order. */
    List<String> list() throws IOException, InterruptedException {
        Proc p = run(List.of(exe().toString(), "--list"), dir, "", 60);
        if (p.exit() != 0) {
            throw new AssertionError("--list: exit " + p.exit() + "\n" + p.err());
        }
        List<String> out = new ArrayList<>(List.of(p.out().split("\n", -1)));
        out.remove(out.size() - 1); // the text ends with a newline
        return out;
    }

    /** {@code <exe> <id>} with the lines on stdin (each ending in a newline): the exit code, stdout and stderr. */
    Proc serve(String id, List<String> lines) throws IOException, InterruptedException {
        StringBuilder in = new StringBuilder();
        for (String l : lines) {
            in.append(l).append('\n');
        }
        return run(List.of(exe().toString(), id), dir, in.toString(), 120);
    }

    /** As {@link #serve}, with a stack of {@code kb} kilobytes: a loop that grows the stack shows. */
    Proc serveOnStack(String id, List<String> lines, int kb, int timeoutSeconds) throws IOException, InterruptedException {
        StringBuilder in = new StringBuilder();
        for (String l : lines) {
            in.append(l).append('\n');
        }
        return run(List.of("sh", "-c", "ulimit -s " + kb + "; exec \"$0\" \"$@\"", exe().toString(), id), dir, in.toString(), timeoutSeconds);
    }

    Proc serveRaw(List<String> args, String stdin) throws IOException, InterruptedException {
        List<String> cmd = new ArrayList<>();
        cmd.add(exe().toString());
        cmd.addAll(args);
        return run(cmd, dir, stdin, 60);
    }

    Path exe() {
        return dir.resolve(".lake/build/bin/main");
    }

    /** The package directory: a check file written here imports the built modules ({@code lake env lean}). */
    Path dir() {
        return dir;
    }

    /** Builds a proof/data product that the executable intentionally does not import. */
    Proc buildModule(String module) throws IOException, InterruptedException {
        return run(lake(dir, "build", module), dir, "", 300);
    }

    static Proc run(List<String> cmd, Path cwd, String stdin, int timeoutSeconds) throws IOException, InterruptedException {
        // The output goes to files, so that the timeout holds for a process that does not end or does not print: reading a
        // pipe to its end would wait for it (a function evaluated at start-up that never returns hangs the program silently).
        Path err = Files.createTempFile("achates-emit-err-", ".txt");
        Path out = Files.createTempFile("achates-emit-out-", ".txt");
        try {
            ProcessBuilder pb = new ProcessBuilder(cmd).directory(cwd.toFile()).redirectError(err.toFile()).redirectOutput(out.toFile());
            Process proc = pb.start();
            Thread writer = new Thread(() -> {
                try (var os = proc.getOutputStream()) {
                    os.write(stdin.getBytes(StandardCharsets.UTF_8));
                } catch (IOException ignored) {
                    // the process ended before it read everything: its exit code says why
                }
            });
            writer.start();
            if (!proc.waitFor(timeoutSeconds, TimeUnit.SECONDS)) {
                proc.destroyForcibly();
                proc.waitFor();
                throw new AssertionError("timeout after " + timeoutSeconds + " s: " + cmd);
            }
            writer.join();
            return new Proc(proc.exitValue(), Files.readString(out, StandardCharsets.UTF_8), Files.readString(err, StandardCharsets.UTF_8));
        } finally {
            Files.deleteIfExists(err);
            Files.deleteIfExists(out);
        }
    }

    @Override
    public void close() throws IOException {
        deleteTree(dir);
    }

    private static void deleteTree(Path root) {
        try {
            Files.walkFileTree(root, new SimpleFileVisitor<>() {
                @Override
                public FileVisitResult visitFile(Path f, BasicFileAttributes a) throws IOException {
                    Files.delete(f);
                    return FileVisitResult.CONTINUE;
                }

                @Override
                public FileVisitResult postVisitDirectory(Path d, IOException e) throws IOException {
                    Files.delete(d);
                    return FileVisitResult.CONTINUE;
                }
            });
        } catch (IOException ignored) {
            // a temporary directory that stays is not a test failure
        }
    }
}
