package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

@Tag("fast")
class ConformanceCommandTest {
    @TempDir Path tmp;

    @Test void progressFollowsCompletionButRowsStayInSubmissionOrder() {
        var laterProgress = new java.util.concurrent.CountDownLatch(2);
        var text = new StringWriter();
        var progress = new PrintWriter(text, true) {
            @Override public void println(String line) {
                super.println(line);
                if (!line.endsWith("\tslow")) laterProgress.countDown();
            }
        };
        var slow = achates.conformance.OpResult.error("slow", "first mismatch");
        var fast = achates.conformance.OpResult.noCase("fast");
        var vectors = achates.conformance.OpResult.noCase("value-vectors");
        var results = ConformanceCommand.runOperations(3, java.util.List.of("slow", "fast"), true, name -> {
            assertTrue(Thread.currentThread().isDaemon());
            if (name.equals("fast")) return fast;
            try {
                assertTrue(laterProgress.await(5, java.util.concurrent.TimeUnit.SECONDS));
            } catch (InterruptedException e) {
                throw new IllegalStateException(e);
            }
            return slow;
        }, () -> {
            assertTrue(Thread.currentThread().isDaemon());
            return vectors;
        }, progress);
        assertEquals(java.util.List.of(slow, fast, vectors), results);
        assertEquals(3, text.toString().lines().count());
        assertEquals("mutation-progress\tslow", text.toString().lines().toList().getLast());
        assertTrue(text.toString().lines().allMatch(line -> line.startsWith("mutation-progress\t")));
        var rows = new StringWriter();
        MutationRows.conformance(results, new PrintWriter(rows, true));
        assertEquals(java.util.List.of("slow", "fast", "value-vectors"), rows.toString().lines()
                .map(line -> line.split("\t")[1]).toList());
    }

    @Test void aThrownOperationOrVectorStillReportsProgressAndKeepsTheCause() {
        var failure = new IllegalArgumentException("same object");
        for (boolean vectors : java.util.List.of(false, true)) {
            var text = new StringWriter();
            var thrown = org.junit.jupiter.api.Assertions.assertThrows(IllegalStateException.class,
                    () -> ConformanceCommand.runOperations(1, vectors ? java.util.List.of() : java.util.List.of("throw"), vectors,
                            name -> { throw failure; }, () -> { throw failure; }, new PrintWriter(text, true)));
            org.junit.jupiter.api.Assertions.assertSame(failure, thrown.getCause());
            assertEquals("the harness failed: " + failure, thrown.getMessage());
            assertEquals("mutation-progress\t" + (vectors ? "value-vectors" : "throw") + "\n", text.toString());
        }
        assertEquals(java.util.List.of(achates.conformance.OpResult.noCase("quiet")),
                ConformanceCommand.runOperations(1, java.util.List.of("quiet"), false,
                        achates.conformance.OpResult::noCase, () -> { throw new AssertionError("vectors not selected"); }, null));
    }

    @Test void mutationClosingUsesStatusesAndKeepsTheCommandsExit() {
        var pass = new achates.conformance.OpResult("iadd", achates.conformance.OpResult.Status.PASS,
                new achates.conformance.Rows.Counts(1, 0, 0), 0, java.util.List.of(), 0, 0, 0, 0, 0, false, "");
        var fail = new achates.conformance.OpResult("ineg", achates.conformance.OpResult.Status.FAIL,
                new achates.conformance.Rows.Counts(1, 0, 0), 1, java.util.List.of(), 0, 0, 0, 0, 0, false, "");
        var error = achates.conformance.OpResult.error("idiv", "machine failure");
        var missing = achates.conformance.OpResult.noCase("irem");
        for (var results : java.util.List.of(java.util.List.of(pass, missing), java.util.List.of(pass, fail),
                java.util.List.of(pass, fail, error), java.util.List.of(missing))) {
            var out = new StringWriter();
            var command = new ConformanceCommand();
            command.mutationRows = true;
            int exit = command.report(results, achates.verify.Profile.SMOKE, new PrintWriter(out, true), new PrintWriter(new StringWriter(), true));
            String closing = out.toString().lines().reduce((a, b) -> b).orElseThrow();
            if (results.contains(error)) assertEquals("mutation-close\tconformance\terror\t1\t3\t1\t1\t1\t", closing);
            else if (results.contains(fail)) assertEquals("mutation-close\tconformance\tfail\t1\t2\t1\t1\t0\t", closing);
            else if (results.contains(pass)) assertEquals("mutation-close\tconformance\tpass\t0\t1\t1\t0\t0\t", closing);
            else assertEquals("mutation-close\tconformance\terror\t0\t0\t0\t0\t0\t", closing);
            assertEquals(results.contains(fail) ? 1 : 0, exit);
        }
    }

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

    private static final String GOOD =
            "format: achates-conformance/0.1\nop: ineg\noperands: int\nedge.0: 0 1\nrow: 0\n";

    @Test
    void noCasesDirectoryIsNotAnError() {
        Result r = run("conformance", "--check-cases", "--root", tmp.toString());
        assertEquals(0, r.exit(), r.err());
        assertTrue(r.out().contains("not present; 0 case files"), r.out());
        assertTrue(r.out().contains("no case file yet (" + achates.conformance.Ops.all().size() + "): "), r.out());
    }

    @Test
    void theCasesDirectoryUnderTheRootIsLinted() throws IOException {
        Path dir = Files.createDirectories(tmp.resolve("conformance/cases"));
        Files.writeString(dir.resolve("ineg.case"), GOOD);
        Files.writeString(dir.resolve("README.md"), "not a case file, and not reported");
        Result r = run("conformance", "--check-cases", "--root", tmp.toString());
        assertEquals(0, r.exit(), r.err());
        assertTrue(r.out().contains("1 case file(s), 1 valid, 0 error(s)"), r.out());
        assertTrue(r.out().contains("no case file yet (" + (achates.conformance.Ops.all().size() - 1) + "): "), r.out());
    }

    @Test
    void anErrorPrintsFileLineRuleAndExitsOne() throws IOException {
        Path f = Files.writeString(tmp.resolve("ineg.case"), GOOD.replace("edge.0: 0 1", "edge.0: 0 2147483648"));
        Result r = run("conformance", "--check-cases", f.toString());
        assertEquals(1, r.exit());
        assertTrue(r.err().contains(f + ":4: out-of-range: "), r.err());
        assertTrue(r.out().contains("1 case file(s), 0 valid, 1 error(s)"), r.out());
    }

    @Test
    void withoutOpsOrCheckCasesItSaysWhatToGive() {
        Result r = run("conformance");
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("--ops"), r.err());
    }

    @Test
    void anUnknownOperationOrProfileIsAUsageError() {
        Result r = run("conformance", "--ops", "iadd3");
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("no operation 'iadd3'"), r.err());
        r = run("conformance", "--ops", "iadd", "--profile", "huge");
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("unknown profile"), r.err());
    }

    private static Path repoRoot() {
        for (Path p = Path.of("").toAbsolutePath(); p != null; p = p.getParent()) {
            if (Files.isRegularFile(p.resolve("versions.toml"))) {
                return p;
            }
        }
        throw new IllegalStateException("no versions.toml above the working directory");
    }

    @Test
    void theHarnessRunsAnOperationAndReportsIt() throws IOException {
        Path cases = Files.createDirectories(tmp.resolve("cases"));
        Files.writeString(cases.resolve("ineg.case"), GOOD);
        String[] args = {"conformance", "--ops", "ineg,iadd", "--profile", "smoke", "--root", repoRoot().toString(), "--cases",
            cases.toString(), "--cache", tmp.resolve("cache").toString()};
        Result r = run(args);
        assertEquals(0, r.exit(), r.err() + r.out());
        assertTrue(r.out().contains("ineg"), r.out());
        assertTrue(r.out().contains("pass"), r.out());
        assertTrue(r.out().contains("no case file yet (1): iadd"), r.out());
        assertTrue(r.out().contains("1 operation(s) run, 0 failed"), r.out());
        Result again = run(args);
        assertTrue(again.out().contains("(memoized)"), again.out());
    }

    @Test
    void theVectorsAloneAreRoundTripped() {
        Result r = run("conformance", "--vectors", "--root", repoRoot().toString(), "--cache", tmp.resolve("cache").toString());
        assertEquals(0, r.exit(), r.err() + r.out());
        assertTrue(r.out().contains("value-vectors"), r.out());
        assertTrue(r.out().contains("185"), r.out());
    }

    @Test
    void theReportSeparatesUnrunRowsOnBothSidesFromActualFailures() {
        var mismatch = new achates.conformance.OpResult.Mismatch(15, achates.conformance.Verdict.UNREADABLE,
                "input", "not run", "not run");
        var result = new achates.conformance.OpResult("iadd", achates.conformance.OpResult.Status.FAIL,
                new achates.conformance.Rows.Counts(20, 0, 0), 10, java.util.List.of(mismatch),
                4, 0, 4, 1, 2, false, "", 6, 6, 4, 4);
        java.io.StringWriter out = new java.io.StringWriter();
        java.io.StringWriter err = new java.io.StringWriter();
        assertEquals(1, new ConformanceCommand().report(java.util.List.of(result), achates.verify.Profile.SMOKE,
                new java.io.PrintWriter(out), new java.io.PrintWriter(err)));
        assertTrue(out.toString().contains("not run"));
        assertTrue(out.toString().contains("4 JVM timeout(s), 0 model timeout(s), 4 crash(es)"));
        assertTrue(out.toString().contains("6 JVM row(s) not run, 6 model row(s) not run"));
        assertTrue(out.toString().contains("4 JVM failure(s), 4 model failure(s) stopped batches"));
        assertTrue(err.toString().contains("jvm:   not run"));
        assertTrue(err.toString().contains("model: not run"));
        assertTrue(err.toString().contains("failures at cap stops: 4 JVM, 4 model"));
    }

    @Test
    void aRootWithoutLeanIsAUsageError() {
        Result r = run("conformance", "--ops", "iadd", "--root", tmp.toString());
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("lean/lean-toolchain"), r.err());
    }
}
