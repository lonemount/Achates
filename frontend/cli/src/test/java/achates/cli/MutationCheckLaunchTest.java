package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.net.URLClassLoader;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class MutationCheckLaunchTest {
    @TempDir Path scratch;

    @Test void everyStructuralCheckRunsWithPerfDataDisabledAndKeepsItsTableRow() throws Exception {
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path classes = Files.createDirectory(scratch.resolve("classes"));
        var names = List.of("ClassFiles", "References", "ControlCheck", "KeyCode", "ChangedPaths", "ShapeCode", "KeepCode", "StoreWalk",
                "NativeDomain", "NativeTrace", "TraceKinds");
        Path probe = scratch.resolve("CheckProbe.java");
        String source = """
                public class CheckProbe {
                    public static void main(String[] args) {
                        System.out.println(java.lang.management.ManagementFactory.getPlatformMXBean(
                                com.sun.management.HotSpotDiagnosticMXBean.class).getVMOption("UsePerfData").getValue());
                    }
                }
                """;
        for (String name : names) source += "class " + name + " { public static void main(String[] args) { CheckProbe.main(args); } }\n";
        Files.writeString(probe, source);
        assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-proc:none",
                "--class-path", classes.toString(), "--source-path", classes.toString(), "-d", classes.toString(),
                repo.resolve("mutation/RunCatalog.java").toString(), probe.toString()));
        try (var loader = new URLClassLoader(new java.net.URL[]{classes.toUri().toURL()}, ClassLoader.getPlatformClassLoader())) {
            Class<?> runner = loader.loadClass("RunCatalog");
            var launch = runner.getDeclaredMethod("structuralCheckCommand", Path.class, String.class, List.class);
            launch.setAccessible(true);
            var classify = runner.getDeclaredMethod("commandRow", List.class); classify.setAccessible(true);
            var expected = List.of("CHECK_READER", "CHECK_REFERENCES", "CHECK_CONTROL", "CHECK_KEY_CODE", "CHECK_CHANGED_PATHS",
                    "CHECK_SHAPE", "CHECK_KEEP_CODE", "CHECK_STORE_WALK", "CHECK_DOMAIN", "CHECK_TRACE", "CHECK_TRACE_KINDS");
            for (int i = 0; i < names.size(); i++) {
                String name = names.get(i);
                @SuppressWarnings("unchecked") var words = (List<String>) launch.invoke(null, classes, name, List.of("check", "input"));
                assertEquals(expected.get(i), classify.invoke(null, words).toString(), words.toString());
                Path output = scratch.resolve(name + ".out");
                Process child = new ProcessBuilder(words).redirectErrorStream(true).redirectOutput(output.toFile()).start();
                try {
                    assertTrue(child.waitFor(60, TimeUnit.SECONDS), name + " did not finish");
                    String text = Files.readString(output);
                    assertEquals(0, child.exitValue(), text);
                    assertEquals("false", text.strip(), name + ": " + text);
                } finally {
                    child.descendants().forEach(ProcessHandle::destroyForcibly);
                    child.destroyForcibly(); child.waitFor();
                }
            }
            @SuppressWarnings("unchecked") var reflective = (List<String>) launch.invoke(null, classes, "References", List.of("reflective", "input"));
            assertEquals("CHECK_REFLECTIVE", classify.invoke(null, reflective).toString());
        }
    }
}
