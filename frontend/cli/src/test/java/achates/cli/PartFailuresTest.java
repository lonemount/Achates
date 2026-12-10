package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import achates.fixture.FixtureError;
import achates.verify.MemoCache;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Path;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class PartFailuresTest {
    @TempDir Path tmp;

    static FixtureError error(String rule, String payload) {
        return new FixtureError("tests/fixtures/java/spec/A.java", 1, rule, "javac: " + payload);
    }

    @Test void bothCommandsCountEveryCodeAloneAndMixedWithoutReadingMessageWords() {
        List<FixtureError> parts = new ArrayList<>();
        for (String rule : List.of("ir-extract-failed", "lean-emit-failed", "manifest-failed")) {
            parts.add(error(rule, "not-built: internal-error: java.io.IOException at achates.cli.No.run: error"));
        }
        for (String component : List.of("ir", "lift", "structure", "own", "emit", "kotlin")) {
            parts.add(error("internal-error", "java.lang.IllegalStateException at achates." + component + ".Check.<init>: not-built"));
        }
        int codeParts = parts.size();
        for (String payload : List.of("java.lang.IllegalStateException at achates.cli.Check.run: manifest-failed",
                "java.io.IOException at achates.emit.Check.run: ir-extract-failed",
                "java.io.UncheckedIOException at achates.emit.Check.run: lean-emit-failed",
                "java.lang.OutOfMemoryError at achates.emit.Check.run: manifest-failed",
                "no.such.Type at achates.emit.Check.run: manifest-failed",
                "java.lang.IllegalStateException at achates.emitter.Check.run: manifest-failed",
                "not a recorded type and frame; achates.emit.Check.run")) parts.add(error("internal-error", payload));
        for (String rule : List.of("not-built", "internal-failure", "future-code")) {
            parts.add(error(rule, "java.lang.IllegalStateException at achates.emit.Check.run: manifest-failed"));
        }
        for (String suite : List.of("diff", "evidence")) {
            for (int i = 0; i < parts.size(); i++) verify(suite, List.of(parts.get(i)), i < codeParts ? 1 : 0, true);
            verify(suite, parts, codeParts, true);
            verify(suite, List.of(parts.getFirst(), error("not-built", "no classes")), 1, true);
            verify(suite, List.of(parts.getFirst(), parts.get(3)), 2, true);
            verify(suite, parts, codeParts, false);
        }
    }

    void verify(String suite, List<FixtureError> errors, int failed, boolean rows) {
        var out = new StringWriter();
        var err = new StringWriter();
        var store = new MemoCache(tmp.resolve("cache"));
        if (suite.equals("diff")) {
            var made = new DiffUnits(tmp, 5, tmp, List.of(), 1, 0, 1, store);
            made.partErrors.addAll(errors);
            var command = new DiffCommand();
            command.mutationRows = rows;
            command.beforeRun(made, store, new PrintWriter(out), new PrintWriter(err));
        } else {
            var command = new EvidenceCommand();
            command.mutationRows = rows;
            command.beforeRun(errors, store, new PrintWriter(out), new PrintWriter(err));
        }
        if (!rows) {
            assertEquals("", out.toString());
            assertEquals("", err.toString());
            return;
        }
        int harness = errors.size() - failed;
        assertEquals("mutation-close\t" + suite + "\t" + (harness > 0 ? "error" : "fail") + "\t1\t"
                + errors.size() + "\t0\t" + failed + "\t" + harness + "\t\n", out.toString());
        assertEquals(errors.size() + failed, err.toString().lines().count());
        int line = 0;
        for (int i = 0; i < errors.size(); i++) {
            String record = err.toString().lines().toList().get(line++);
            assertEquals("mutation-unit\t" + suite + "\tpart|" + i + "|" + errors.get(i) + "\t"
                    + PartFailures.status(errors.get(i)) + "\t", record);
            if (PartFailures.status(errors.get(i)).equals("fail")) {
                assertEquals("mutation-check\t" + suite + "\tpart|" + i + "|" + errors.get(i) + "\tgolden",
                        err.toString().lines().toList().get(line++));
            }
        }
        assertFalse(err.toString().contains("selector|"));
        assertFalse(err.toString().contains("mutation-result\t"));
    }

    static class PrivateRuntime extends RuntimeException {
        private static final long serialVersionUID = 1L;
        static { if (true) throw new AssertionError("type inspection initialized the class"); }
    }

    @Test void privateRuntimeTypeIsResolvedWithoutInitializationAndEscapedRecordsStayOneLine() {
        var part = error("internal-error", PrivateRuntime.class.getName() + " at achates.own.Check.run: refusal");
        assertEquals("fail", PartFailures.status(part));
        var out = new StringWriter();
        var err = new StringWriter();
        var trace = new MutationHits.Trace(new PrintWriter(err));
        MutationRows.parts("diff", List.of(error("not-built", "one\tpart\nnext\\line")), trace, new PrintWriter(out));
        assertEquals(1, err.toString().lines().count());
        assertTrue(err.toString().contains("one\\tpart\\nnext\\\\line"));
    }

    @Test void realBeforeRunReturnsKeepPlainOutputByteForByteAndWriteHarnessRecordsOnlyWithTheFlag() throws Exception {
        Files.createDirectories(tmp.resolve("lean"));
        Files.writeString(tmp.resolve("lean/lean-toolchain"), "unused\n");
        Path source = tmp.resolve("tests/fixtures/java/spec/A.java");
        Files.createDirectories(source.getParent());
        Files.writeString(source, """
                // achates-fixture
                // source: jvm-spec
                // feature: PartFailure
                // compilers: javac
                // milestone: M5
                // verdict: ACCEPT
                // evidence: diff+monitor
                package spec;
                public class A { public static int f() { return 0; } }
                """);
        String part = "tests/fixtures/java/spec/A.java:1: not-built: javac: no build output at "
                + tmp.resolve("build/fixtures/javac/java/spec/A") + " (run `achates fixtures build`)\n";
        for (String suite : List.of("diff", "evidence")) {
            List<String> args = new ArrayList<>(List.of(suite, "--root", tmp.toString(), "--milestone", "M5", "--cache", tmp.resolve("cache").toString()));
            args.addAll(suite.equals("diff") ? List.of("--method", "all", "--generated", "0") : List.of("--all"));
            for (boolean rows : List.of(false, true)) {
                var out = new StringWriter();
                var err = new StringWriter();
                var cli = Main.commandLine().setOut(new PrintWriter(out, true)).setErr(new PrintWriter(err, true));
                List<String> invocation = new ArrayList<>(args);
                if (rows) invocation.add("--mutation-rows");
                assertEquals(1, cli.execute(invocation.toArray(String[]::new)), err.toString());
                String old = part + "achates " + suite + ": 1 error(s) before any run (run `achates fixtures build`)\n";
                assertEquals(rows ? "mutation-close\t" + suite + "\terror\t1\t1\t0\t0\t1\t\n" : "", out.toString());
                assertEquals(old + (rows ? "mutation-unit\t" + suite + "\tpart|0|" + part.strip() + "\terror\t\n" : ""), err.toString());
            }
        }
    }
}
