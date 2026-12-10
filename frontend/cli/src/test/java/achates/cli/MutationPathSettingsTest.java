package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import java.io.ByteArrayOutputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** Θ1's named cases: the setter refuses a working-directory path before using it. */
@Tag("fast")
class MutationPathSettingsTest {
    @TempDir Path scratch;

    private record Result(int exit, String output) {}

    private Result run(List<String> words, Map<String, String> environment) throws Exception {
        var builder = new ProcessBuilder(words).directory(scratch.toFile()).redirectErrorStream(true);
        builder.environment().putAll(environment);
        Process process = builder.start();
        String output = new String(process.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        return new Result(process.waitFor(), output);
    }

    private void domainPath(String entry) throws Exception {
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path classes = Files.createDirectory(scratch.resolve("classes"));
        Path empty = Files.createDirectory(scratch.resolve("empty"));
        Path source = Files.writeString(scratch.resolve("PathLookup.java"), """
                public class PathLookup {
                    public static void main(String[] args) {
                        try { NativeDomain.executable("true"); }
                        catch (Exception e) { System.err.println(e.getMessage()); System.exit(2); }
                    }
                }
                """);
        var errors = new ByteArrayOutputStream();
        assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, errors, errors,
                "--enable-preview", "--release", "21", "--class-path", empty.toString(), "--source-path", empty.toString(),
                "-d", classes.toString(), repo.resolve("mutation/NativeDomain.java").toString(), source.toString()), errors.toString());
        Result result = run(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(),
                "--enable-preview", "--enable-native-access=ALL-UNNAMED", "-XX:-UsePerfData", "--class-path", classes.toString(), "PathLookup"),
                Map.of("PATH", "/usr/bin:" + entry));
        assertEquals(2, result.exit(), result.output());
        assertTrue(result.output().contains("PATH entry is empty or relative: <" + entry + ">"), result.output());
    }

    @Test void domainStopsOnAnEmptyPathEntry() throws Exception { domainPath(""); }
    @Test void domainStopsOnARelativePathEntry() throws Exception { domainPath("relative"); }

    private void scriptStops(Map<String, String> environment, String named) throws Exception {
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path parent = Files.createDirectory(scratch.resolve("T-parent"));
        Result result = run(List.of("/bin/bash", repo.resolve("mutation/test-reads.sh").toString(), parent.toString()), environment);
        assertEquals(2, result.exit(), result.output());
        assertTrue(result.output().contains(named), result.output());
        try (var entries = Files.list(parent)) { assertEquals(0, entries.count()); }
    }

    @Test void tStopsOnAnEmptyPathEntryBeforeMakingAnything() throws Exception {
        scriptStops(Map.of("PATH", "/usr/bin:"), "PATH entry is empty or relative: <>");
    }
    @Test void tStopsOnARelativePathEntryBeforeMakingAnything() throws Exception {
        scriptStops(Map.of("PATH", "/usr/bin:relative"), "PATH entry is empty or relative: <relative>");
    }
    @Test void tStopsOnARelativeCacheBeforeMakingAnything() throws Exception {
        scriptStops(Map.of("PATH", "/usr/bin:/bin", "ACHATES_CACHE", "relative-cache"), "ACHATES_CACHE is empty or relative: <relative-cache>");
    }
    @Test void runCatalogRequiresRoot() throws Exception {
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path empty = Files.createDirectory(scratch.resolve("empty"));
        Result result = run(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(),
                "-XX:-UsePerfData", "--class-path", empty.toString(), repo.resolve("mutation/RunCatalog.java").toString()), Map.of());
        assertEquals(2, result.exit(), result.output());
        assertTrue(result.output().contains("--root is required"), result.output());
    }
}
