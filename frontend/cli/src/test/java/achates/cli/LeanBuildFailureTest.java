package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** MC6 on the pinned Lake's recorded reports, with every unknown failure kept as L2. */
@Tag("fast")
class LeanBuildFailureTest {
    @TempDir Path tmp;
    private static String report(String name) throws IOException {
        try (var in = LeanBuildFailureTest.class.getResourceAsStream("lake-reports/" + name)) {
            if (in == null) throw new IOException("missing recorded report " + name);
            return new String(in.readAllBytes(), StandardCharsets.UTF_8);
        }
    }

    @Test
    void recordedReportsAndFailureMessages() throws Exception {
        for (String line : report("cases.tsv").lines().toList()) {
            String[] c = line.split("\t");
            int exit = Integer.parseInt(c[1]);
            var kind = LeanBuild.FailureKind.valueOf(c[2]);
            String log = report(c[0]);
            assertEquals(kind, LeanBuild.failureKind(exit, log), c[0]);
            assertTrue(LeanBuild.failureMessage(Path.of("pack"), exit, log, "build").startsWith(kind + ": `lake build` failed"), c[0]);
        }
    }

    @Test
    void everyFailedJobNeedsItsOwnPositionedError() throws Exception {
        String type = report("round4-2.log");
        String second = "✖ [3/3] Building P.Other\n";
        for (String log : List.of(type + second, second + type, type + "✖ [3/3] Building P.Bad:c.o\nerror: P/Bad.lean:1:1: x\n",
                type + "✖ [3/3] Running P.Other\nerror: P/Other.lean:1:1: x\n", type.replace("Building", "Compiling"),
                type.replace("error: P/Bad.lean:1:17:", "error: P/Bad.lean:"), type + "error: disk full\n",
                "error: P/Bad.lean:1:17: x\n", "error: P/Bad.lean:1:17: x\n" + second,
                type + "error: Lean exited with code 137\n", type + "error: compiler exited with code 1\n")) {
            assertEquals(LeanBuild.FailureKind.L2, LeanBuild.failureKind(1, log), log);
        }
        assertEquals(LeanBuild.FailureKind.L1, LeanBuild.failureKind(1, type + second + "error: P/Other.lean:2:0: x\n"));
        assertEquals(LeanBuild.FailureKind.L1, LeanBuild.failureKind(1, type + "✔ [3/3] Built P.Other (1ms)\n"));
    }

    @Test
    void aSignalLimitOrUnknownExitCannotBeARefusalEvenWithTypeErrors() throws Exception {
        String type = report("round4-2.log");
        for (int exit : List.of(0, 2, 124, 137, 139, 143)) {
            assertEquals(LeanBuild.FailureKind.L2, LeanBuild.failureKind(exit, type), "exit " + exit);
        }
        // The classifier sees the whole report, even if the failure's displayed tail loses the signal line.
        String log = "error: Lean exited with code 139\n" + "x".repeat(4000) + "\n" + type;
        assertTrue(LeanBuild.failureMessage(Path.of("pack"), 1, log, "build").startsWith("L2: `lake build` failed"));
    }

    /** A Lean directory whose real path is not plain ASCII, or holds a quote or a backslash, fails before Lake starts, naming the path (M8-T5s). */
    @Test
    void aLeanDirectoryWhoseRealPathIsNotPlainAsciiFailsBeforeAnyProcessStarts() throws IOException {
        for (String bad : java.util.List.of("q\"uote", "back\\slash", "new\nline", "del\u007fete")) {
            Path lean = Files.createDirectories(tmp.resolve(bad).resolve("lean"));
            IOException failure = assertThrows(IOException.class, () -> LeanBuild.library(lean), bad);
            assertTrue(failure.getMessage().startsWith("L2: `lake build"), failure.getMessage());
            assertTrue(failure.getCause().getMessage().contains("printable ASCII"), failure.getCause().getMessage());
        }
    }

    @Test
    void failureBeforeLakeStartsStillNamesL2() {
        IOException failure = assertThrows(IOException.class, () -> LeanBuild.library(tmp.resolve("absent")));
        assertTrue(failure.getMessage().startsWith("L2: `lake build"), failure.getMessage());
        assertTrue(failure.getCause() instanceof IOException);
    }
}
