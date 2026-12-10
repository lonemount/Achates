package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("gate")
class VerifierEnvironmentTest {
    @TempDir Path temp;
    private String child(List<String> options, Map<String, String> env, String scenario) throws Exception {
        List<String> command = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin", "java").toString(), "-XX:ActiveProcessorCount=1", "-Xmx512m"));
        command.addAll(options);
        command.addAll(List.of("-cp", System.getProperty("java.class.path"), VerifierDesignChild.class.getName(), scenario));
        ProcessBuilder builder = new ProcessBuilder(command).redirectErrorStream(true);
        builder.environment().putAll(env);
        Process process = builder.start();
        String out = new String(process.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        assertEquals(0, process.waitFor(), out);
        return out;
    }
    @Test
    void theChoicePrecedesMeasurementAndOtherTargetsFailUnderForeignOptions() throws Exception {
        String plain = child(List.of(), Map.of(), "links");
        assertTrue(plain.contains("50: [VERIFIER_CHOICE]"), plain);
        assertTrue(plain.contains("51: []"), plain);
        Path flags = temp.resolve("flags"); Files.writeString(flags, "+UseSerialGC\n");
        Path args = temp.resolve("args"); Files.writeString(args, "-Dunknown.property=expanded\n");
        Path vm = temp.resolve("vm"); Files.writeString(vm, "-Xbootclasspath/a:" + temp + "\n");
        for (List<String> options : List.of(List.of("-Xbootclasspath/a:" + temp), List.of("-XX:Flags=" + flags), List.of("@" + args),
                List.of("-XX:VMOptionsFile=" + vm), List.of("--add-modules=java.sql"), List.of("-Xverify:none"))) {
            String out = child(options, Map.of(), "links");
            assertTrue(out.contains("50: [VERIFIER_CHOICE]"), out);
            assertTrue(out.contains("51: tool v.R#m()I"), out);
        }
        String out = child(List.of(), Map.of("JAVA_TOOL_OPTIONS", "-Xbootclasspath/a:" + temp), "links");
        assertTrue(out.contains("50: [VERIFIER_CHOICE]"), out); assertTrue(out.contains("51: tool v.R#m()I"), out);
    }
    @Test
    void theFieldWalkHasNoHierarchyFramesInInterpretedAndCompiledModes() throws Exception {
        for (List<String> options : List.of(List.of("-Xint"), List.of("-XX:TieredStopAtLevel=1"))) {
            String out = child(options, Map.of(), "walks");
            assertTrue(out.contains("field resolves on 1 MiB"), out);
            assertTrue(out.contains("field resolves on 8 MiB"), out);
            assertTrue(out.contains("bound chain links from 1 MiB caller"), out);
        }
    }
    @Test
    void aVmFailureAndAnInterruptedWaitNeverGiveARefusal() throws Exception {
        String out = child(List.of(), Map.of(), "vm");
        assertTrue(out.contains("VM failure stops before verdict"), out);
        assertTrue(out.contains("interrupted wait stops with method id=v.T#m()I"), out);
    }
}
