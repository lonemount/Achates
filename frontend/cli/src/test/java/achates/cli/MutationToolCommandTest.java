package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

@Tag("fast")
class MutationToolCommandTest {
    @TempDir Path tmp;

    @Test void packageCheckRefusesADirectoryWithoutLakeConfigurationBeforeStartingLean() {
        StringWriter err = new StringWriter();
        CommandLine command = new CommandLine(new MutationToolCommand());
        command.setErr(new PrintWriter(err, true));
        assertEquals(2, command.execute("--root", tmp.toString(), "--package", tmp.resolve("package").toString(),
                "--check", tmp.resolve("package/Tv.lean").toString()));
        assertTrue(err.toString().contains("--package is not a Lake package"), err.toString());
    }
    @Test void checkRefusesOnlyPositionedErrorsOfItsOwnModuleAndNotSignalsOrUnknownErrors() {
        Path lean = Path.of("/root/lean"), file = Path.of("/private/Check.lean");
        String refused = "/private/Check.lean:3:4: error: type mismatch\n  actual type\n";
        assertTrue(MutationToolCommand.refusedCheck(1, refused, file, lean));
        assertTrue(MutationToolCommand.refusedCheck(1, "error: /private/Check.lean:3:4: type mismatch\n", file, lean));
        for (int exit : new int[]{0, 2, 124, 137, 139}) assertFalse(MutationToolCommand.refusedCheck(exit, refused, file, lean));
        for (String other : new String[]{"error: missing import\n", "Else.lean:1:2: error: x\n", "error: Lean exited with code 137\n"}) {
            assertFalse(MutationToolCommand.refusedCheck(1, refused + other, file, lean));
        }
        assertFalse(MutationToolCommand.refusedCheck(1, "VM could not start\n", file, lean));
    }

    @Test void liveLinesPreserveRawLogIncludingCrLfUtf8AndFinalPartialLine() throws Exception {
        byte[] raw = "✔ [1/2] Built Example\r\nerror: P.lean:1:2: ü\npartial".getBytes(StandardCharsets.UTF_8);
        StringWriter text = new StringWriter();
        InputStream chunks = new InputStream() {
            int at;
            @Override public int read() { return at == raw.length ? -1 : raw[at++] & 255; }
            @Override public int read(byte[] target, int offset, int length) {
                if (at == raw.length) return -1;
                // Fragment UTF-8 and line boundaries. Progress must arrive before the next line's bytes are read.
                if (at > 0 && raw[at - 1] == '\n') assertEquals(new String(raw, 0, at, StandardCharsets.UTF_8), text.toString());
                target[offset] = raw[at++];
                return 1;
            }
        };
        assertEquals(new String(raw, StandardCharsets.UTF_8), LeanBuild.lines(chunks, new PrintWriter(text)));
        assertEquals(new String(raw, StandardCharsets.UTF_8), text.toString());
    }

    @Test void closingLineHasExitAndCountsAndRefusalModuleNames() {
        StringWriter text = new StringWriter();
        MutationRows.close(new PrintWriter(text), "build", "refused", 1, 1, 0, 1, 0,
                MutationToolCommand.failedModules("✖ [1/2] Building A.Bad (10ms)\nerror: A/Bad.lean:1:1: x\n✖ [2/2] Building A.Other\n"));
        assertEquals("mutation-close\tbuild\trefused\t1\t1\t0\t1\t0\tA.Bad,A.Other\n", text.toString());
    }
}
