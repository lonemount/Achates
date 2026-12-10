package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * J1 and J4 of M5-T2-f1 in JVMs of their own (T2-N3: a JVM that a VirtualMachineError reached runs no further lift, so a test
 * that provokes one, or that would if the rule did not hold, is a child process).
 */
@Tag("gate")
class AnalysisChildTest {
    private static String child(List<String> options, String scenario) throws Exception {
        List<String> command = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin", "java").toString(),
                "-XX:ActiveProcessorCount=1", "-XX:+UseSerialGC"));
        command.addAll(options);
        command.addAll(List.of("-cp", System.getProperty("java.class.path"), AnalysisChild.class.getName(), scenario));
        Process process = new ProcessBuilder(command).redirectErrorStream(true).start();
        String out = new String(process.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        assertEquals(0, process.waitFor(), out);
        return out;
    }

    @Test void theCallersStackIsNoInput() throws Exception {
        // N11's chain of switch defaults at the format's bound, unrefused: main ends in a StackOverflowError on a small caller
        for (List<String> mode : List.of(List.<String>of(), List.of("-Xint"), List.of("-XX:TieredStopAtLevel=1"))) {
            String out = child(mode, "depth");
            assertTrue(out.contains("depth 5461 defaults from a 256 KiB caller: lifted"), mode + ": " + out);
        }
    }

    @Test void anOutOfMemoryErrorIsTheToolsWithTheMethodsId() throws Exception {
        String out = child(List.of("-Xmx64m"), "oom");
        assertTrue(out.contains("oom: failure internal=true id=p.W#m()I cause=java.lang.OutOfMemoryError"), out);
    }

    @Test void castDimensionsGiveTheSameRefusalOnTheSameHeapInEveryCompilerMode() throws Exception {
        String expected = "dimensions 6000: [UNSUPPORTED_INSN:checkcast@7, UNSUPPORTED_INSN:checkcast@10, UNSUPPORTED_INSN:checkcast@20]";
        for (List<String> mode : List.of(List.<String>of(), List.of("-XX:TieredStopAtLevel=1"), List.of("-Xint"))) {
            List<String> options = new ArrayList<>(mode);
            options.add("-Xmx32m");
            assertEquals(expected, child(options, "dimensions").strip(), mode.toString());
        }
    }
}
