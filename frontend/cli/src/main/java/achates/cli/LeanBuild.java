package achates.cli;

import achates.diff.Unit;
import achates.verify.LakeRoute;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * Builds a generated Lake package with {@code lake}, which is incremental, and reads its registry (docs/naming.md). Every Lake command is a call of
 * {@code scripts/lake.sh} of the checkout that holds the {@code lean/} the run reads ({@link LakeRoute}; M8-T5s): the script checks that checkout before Lake starts.
 */
final class LeanBuild {
    private LeanBuild() {}

    private static final Set<Path> LIBRARIES = new HashSet<>();

    enum FailureKind { L1, L2 }

    static final class Failure extends IOException {
        private static final long serialVersionUID = 1L;
        final FailureKind kind;
        final int exit;
        final String log;
        Failure(Path dir, int exit, String log, Throwable cause, String... args) {
            super(failureMessage(dir, exit, log, args), cause);
            this.kind = failureKind(exit, log);
            this.exit = exit;
            this.log = log;
        }
    }

    record Result(int exit, String log) {}

    private static final Pattern FAILED_MODULE = Pattern.compile("^✖ \\[\\d+/\\d+\\] Building [A-Za-z_][A-Za-z0-9_]*(?:\\.[A-Za-z_][A-Za-z0-9_]*)*(?: \\([^\\r\\n]*\\))?\\s*$");
    private static final Pattern POSITIONED_ERROR = Pattern.compile("^error: .+\\.lean:\\d+:\\d+:.*$");

    /** MC6: only a positioned Lean refusal in every failed module job is L1. Unknown reports fail closed. */
    static FailureKind failureKind(int exit, String log) {
        return lakeRefused(exit, log) ? FailureKind.L1 : FailureKind.L2;
    }

    // Kept identical to RunCatalog.lakeRefused until M5-mutdeep-f2 routes its builds through the CLI.
    static boolean lakeRefused(int exit, String log) {
        if (exit != 1 || log.contains("exited with code")) return false;
        int failed = 0;
        boolean inFailed = false;
        boolean positioned = false;
        for (String line : log.split("\\R")) {
            if (line.startsWith("✖") || line.matches("^[✔⚠ℹ] \\[.*")) {
                if (inFailed && !positioned) return false;
                inFailed = line.startsWith("✖");
                positioned = false;
                if (inFailed) {
                    if (!FAILED_MODULE.matcher(line).matches()) return false;
                    failed++;
                }
            } else if (line.equals("Some required targets logged failures:")) {
                if (inFailed && !positioned) return false;
                inFailed = false;
            } else if (line.startsWith("error:")) {
                if (inFailed && POSITIONED_ERROR.matcher(line).matches()) positioned = true;
                else if (!line.equals("error: build failed")) return false;
            }
        }
        return failed > 0 && (!inFailed || positioned);
    }

    static String failureMessage(Path dir, int exit, String log, String... args) {
        String tail = log.length() > 3000 ? "..." + log.substring(log.length() - 3000) : log;
        return failureKind(exit, log) + ": `lake " + String.join(" ", args) + "` failed in " + dir + ":\n" + tail.strip();
    }

    /** Where {@code lake build} puts the executable {@code main} of a package. */
    static Path exe(Path pkg) {
        return pkg.resolve(".lake/build/bin/main");
    }

    /** The Lake targets of the library: its Lean artifacts, and its object files ({@code c.o.export} of every module: the default facet builds none of them). */
    static final String[] LIBRARY_TARGETS = {"AchatesExec", "AchatesExec:static.export"};

    /**
     * Makes sure the library {@code AchatesExec} in {@code leanDir} is built, objects included, once for the process: packages built side by side must not
     * both build it. A package's link needs the objects, and two packages that find them missing each build them in the same files (M4-T14,
     * {@code docs/notes/m3-close-lake-race.md}).
     */
    static void library(Path leanDir) throws IOException, InterruptedException {
        synchronized (LIBRARIES) {
            if (LIBRARIES.contains(leanDir)) {
                return;
            }
            lake(leanDir, leanDir, "build", LIBRARY_TARGETS[0], LIBRARY_TARGETS[1]);
            LIBRARIES.add(leanDir);
        }
    }

    /** Builds the package in {@code pkg} against the library in {@code leanDir} and lists its registry. */
    static Unit.Prepared prepare(Path pkg, Path leanDir) throws IOException, InterruptedException {
        library(leanDir);
        lake(leanDir, pkg, "build");
        Path exe = exe(pkg);
        Process p = new ProcessBuilder(exe.toString(), "--list").redirectErrorStream(true).start();
        String listed = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        if (p.waitFor() != 0) {
            throw new IOException(exe + " --list failed: " + listed.strip());
        }
        return new Unit.Prepared(exe, new HashSet<>(Arrays.asList(listed.split("\n"))));
    }

    /** Runs Lake in {@code dir} (the {@code lean/} itself, or a package that requires it) on the checkout of {@code leanDir}; a non-zero exit is a {@link Failure}. */
    static void lake(Path leanDir, Path dir, String... args) throws IOException, InterruptedException {
        Result result = operation(leanDir, dir, new java.io.PrintWriter(System.err, true), args);
        if (result.exit() != 0) throw new Failure(dir, result.exit(), result.log(), null, args);
    }

    /** Lake in {@code leanDir} itself, the {@code lean/} that the run reads. */
    static Result operation(Path leanDir, java.io.PrintWriter err, String... args) throws IOException, InterruptedException {
        return operation(leanDir, leanDir, err, args);
    }

    /**
     * Preserve the captured bytes while forwarding complete merged Lake/Lean lines as they arrive. The command is {@link LakeRoute#command}: the script
     * checks the checkout whose {@code lean/} is {@code leanDir} and runs Lake in {@code dir}. A refusal before any process starts (a {@code leanDir}
     * that {@link LakeRoute#rootOf} refuses, a root without the script) is a {@link Failure}, like a process that could not start.
     */
    static Result operation(Path leanDir, Path dir, java.io.PrintWriter err, String... args) throws IOException, InterruptedException {
        Process p;
        try {
            p = new ProcessBuilder(LakeRoute.command(LakeRoute.rootOf(leanDir), dir, args)).redirectErrorStream(true).start();
        } catch (IOException e) {
            throw new Failure(dir, -1, e.toString(), e, args);
        }
        String log;
        int exit;
        try {
            log = lines(p.getInputStream(), err);
            exit = p.waitFor();
        } catch (IOException e) {
            p.destroyForcibly();
            throw new Failure(dir, -1, e.toString(), e, args);
        } catch (InterruptedException e) {
            p.destroyForcibly();
            InterruptedException failure = new InterruptedException(failureMessage(dir, -1, e.toString(), args));
            failure.initCause(e);
            throw failure;
        }
        return new Result(exit, log);
    }

    static String lines(java.io.InputStream input, java.io.PrintWriter err) throws IOException {
        var log = new java.io.ByteArrayOutputStream();
        var line = new java.io.ByteArrayOutputStream();
        byte[] buffer = new byte[8192];
        for (int n; (n = input.read(buffer)) >= 0;) {
            log.write(buffer, 0, n);
            for (int i = 0; i < n; i++) {
                line.write(buffer[i]);
                if (buffer[i] == '\n') {
                    synchronized (err) { err.print(line.toString(StandardCharsets.UTF_8)); err.flush(); }
                    line.reset();
                }
            }
        }
        if (line.size() > 0) {
            synchronized (err) { err.print(line.toString(StandardCharsets.UTF_8)); err.flush(); }
        }
        return log.toString(StandardCharsets.UTF_8);
    }
}
