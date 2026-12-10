package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.diff.Diff;
import achates.diff.MethodResult;
import achates.diff.Sides;
import achates.diff.Unit;
import java.io.IOException;
import java.io.PrintStream;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/**
 * {@code build/fixtures-lean} is written by two kinds of run at once: the build of generated code ({@code achates fixtures lean}, which writes the packs of
 * all the fixtures) and a differential or evidence run over some of the fixtures ({@code DiffUnits.fixtures}, which writes and builds a package for each
 * unit, a single-fixture package where the whole plan has a pack). The first must not remove what the second is building in
 * (M6-flake9: the gate's review/M6-T4e, {@code lake build failed in .../javac/review/M6-T4e/Boundary4eJ}, a directory absent afterwards).
 */
@Tag("gate")
class LeanOutputSharingTest {
    @TempDir Path tmp;

    private static final String HEADER = "// achates-fixture\n// source: jvm-spec\n// feature: %s\n// compilers: javac\n// milestone: M1\n"
            + "// verdict: ACCEPT\n// evidence: diff+monitor\n\npackage spec;\n\npublic final class %s {\n    static int %s(int a) { return a + 1; }\n}\n";

    private record Result(int exit, String out, String err) {}

    private static Result run(String... args) {
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(err, true));
        int exit = cl.execute(args);
        return new Result(exit, out.toString(), err.toString());
    }

    /** Two fixtures of one directory, whose classes are disjoint, so the whole plan holds them in one pack; built, with the real {@code lean/} beside them. */
    private Path repo() throws IOException {
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M1 (plan)\n");
        Path dir = Files.createDirectories(tmp.resolve("tests/fixtures/java/spec"));
        Files.writeString(dir.resolve("A.java"), HEADER.formatted("A", "A", "f"));
        Files.writeString(dir.resolve("B.java"), HEADER.formatted("B", "B", "g"));
        Result b = run("fixtures", "build", "--root", tmp.toString(), "--out", tmp.resolve("build/fixtures").toString());
        assertEquals(0, b.exit(), b.err());
        Files.createSymbolicLink(tmp.resolve("lean"), Path.of(System.getProperty("achates.lean.dir")));
        return dir.resolve("A.java");
    }

    private Result fixturesLean() {
        return run("fixtures", "lean", "--root", tmp.toString(), "--built", tmp.resolve("build/fixtures").toString(),
                "--lean-dir", tmp.resolve("lean").toString(), "--out", tmp.resolve("build/fixtures-lean").toString());
    }

    /** Stops the first write to standard error of a thread other than {@code test} once {@code armed}, until {@code go}. */
    private static final class BlockingErr extends PrintStream {
        private final Thread test;
        private final AtomicBoolean armed;
        private final CountDownLatch reached;
        private final CountDownLatch go;

        BlockingErr(PrintStream real, Thread test, AtomicBoolean armed, CountDownLatch reached, CountDownLatch go) {
            super(real, true);
            this.test = test;
            this.armed = armed;
            this.reached = reached;
            this.go = go;
        }

        @Override public void write(byte[] b, int off, int len) {
            if (Thread.currentThread() != test && armed.compareAndSet(true, false)) {
                reached.countDown();
                try {
                    go.await();
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                }
            }
            super.write(b, off, len);
        }
    }

    /** Reaches the model of a unit that was built, and stops there. */
    private static final class StopAtTheModel implements Sides {
        @Override public Answers jvm(List<Path> cp, String id, List<Integer> writes, List<String> inputs, long timeout) {
            throw new IllegalStateException("the model was built");
        }
        @Override public Answers model(Path exe, String id, List<String> inputs, long timeout, long startup) {
            throw new AssertionError("the JVM side comes first");
        }
        @Override public void close() {}
    }

    /**
     * The interleaving: the evidence run of A alone has written its package ({@code javac/java/spec/A}, where the whole plan has {@code _pack-A}) and not yet
     * started {@code lake} in it (it is held in the build of the library, which comes between the two), when the build of generated code writes the whole
     * plan. The unit's build must still find its package.
     */
    @Test
    void aWholePlanWriteDoesNotRemoveThePackageAUnitHasWrittenAndIsAboutToBuild() throws Exception {
        Path source = repo();
        Path unitPackage = tmp.resolve("build/fixtures-lean/javac/java/spec/A");
        PrintStream real = System.err;
        var armed = new AtomicBoolean();
        var reached = new CountDownLatch(1);
        var go = new CountDownLatch(1);
        ExecutorService worker = Executors.newSingleThreadExecutor();
        System.setErr(new BlockingErr(real, Thread.currentThread(), armed, reached, go));
        try {
            List<Unit> units = new ArrayList<>();
            var err = new StringWriter();
            assertEquals(0, new DiffUnits(tmp, 1, tmp.resolve("build/fixtures"), List.of(source), 1, 0, 1, null).fixtures(units, new ArrayList<>(), new PrintWriter(err, true)), err.toString());
            assertEquals(1, units.size());
            armed.set(true);
            Future<List<MethodResult>> evidence = worker.submit(() -> new Diff(DiffPreparationTest.config(), new StopAtTheModel()).run(units));
            assertTrue(reached.await(120, TimeUnit.SECONDS), "the unit's build did not get as far as the library's");
            assertTrue(Files.isRegularFile(unitPackage.resolve("lakefile.toml")), "the unit has written its package");

            Result whole = fixturesLean();
            assertEquals(0, whole.exit(), whole.err());
            assertTrue(Files.isRegularFile(tmp.resolve("build/fixtures-lean/javac/java/spec/_pack-A/lakefile.toml")), "the whole plan's pack is written");

            go.countDown();
            List<MethodResult> results = evidence.get(300, TimeUnit.SECONDS);
            assertEquals(1, results.size());
            assertEquals("the model was built", results.get(0).note(), "the unit's build ran in its package");
        } finally {
            go.countDown();
            System.setErr(real);
            worker.shutdownNow();
        }
    }
}
