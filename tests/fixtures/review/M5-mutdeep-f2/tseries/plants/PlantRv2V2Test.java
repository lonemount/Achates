package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant, written by the reviewer's helper t-notes: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.io.ByteArrayOutputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardOpenOption;
import java.util.List;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** V2's plant (t-notes, reviewer step 2), in Θ1's and Θ2's form. For ONE T run, then removed; no Z4 (V2 is a stop by its own rule).
 *  Under T: runs NativeTrace on /usr/bin/true (a delegation to T's owner) and, after it returns, appends one line to its record
 *  (Java opens it O_WRONLY|O_APPEND, flags 1025). T must exit 2 before judging any row:
 *  "STOP: T: java.io.IOException: delegated record write open: <record>; owner position N: <pid> <worker> openat 1025 ...". */
@Tag("fast")
class PlantRv2V2Test {
    @TempDir Path scratch;

    @Test
    void appendsToItsDelegatedRecordAfterTheDelegationReturns() throws Exception {
        long tracer = 0;
        for (String line : Files.readAllLines(Path.of("/proc/self/status"))) if (line.startsWith("TracerPid:")) tracer = Long.parseLong(line.substring(10).strip());
        assertNotEquals(0L, tracer, "V2's plant runs under T only");
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path classes = Files.createDirectory(scratch.resolve("classes")), empty = Files.createDirectory(scratch.resolve("empty"));
        var errors = new ByteArrayOutputStream();
        assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, errors, errors, "--enable-preview", "--release", "21",
                "--class-path", empty.toString(), "--source-path", empty.toString(), "-d", classes.toString(),
                repo.resolve("mutation/NativeDomain.java").toString(), repo.resolve("mutation/NativeTrace.java").toString()), errors.toString());
        Path record = scratch.resolve("v2.tsv");
        var command = List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(), "--enable-preview", "--enable-native-access=ALL-UNNAMED",
                "-XX:-UsePerfData", "--class-path", classes.toString(), "NativeTrace", "--record", record.toString(), "--", "/usr/bin/true");
        Process delegation = new ProcessBuilder(command).directory(scratch.toFile()).redirectErrorStream(true).start();
        String text = new String(delegation.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        assertEquals(0, delegation.waitFor(), text);
        Files.writeString(record, "one appended line\n", StandardOpenOption.WRITE, StandardOpenOption.APPEND);
        System.out.println("V2-append\t" + ProcessHandle.current().pid() + "\t" + record);
    }
}
