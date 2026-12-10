package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("gate")
@Tag("solo")
class ImageStoreProcessTest {
    @Test void actualProcessesUseSelectedStoreAndNoCacheLeavesBothStoresUntouched() throws Exception {
        Path root = Path.of("").toAbsolutePath();
        while (!Files.isRegularFile(root.resolve("versions.toml"))) root = root.getParent();
        Path scratch = Files.createTempDirectory(Files.createDirectories(root.resolve("build/image-store-process")), "case-");
        Path envStore = scratch.resolve("environment-store"), selected = scratch.resolve("selected-store");
        for (int i = 0; i < 3; i++) {
            var command = new java.util.ArrayList<>(List.of(root.resolve("bin/achates").toString(), "fixtures", "build",
                    "--help", "--cache", selected.toString()));
            if (i == 2) command.add("--no-cache");
            Path log = scratch.resolve("process-" + i + ".log");
            var pb = new ProcessBuilder(command).directory(root.toFile()).redirectErrorStream(true).redirectOutput(log.toFile());
            pb.environment().put("ACHATES_NO_REBUILD", "1");
            pb.environment().put("ACHATES_CACHE", envStore.toString());
            Process process = pb.start();
            assertTrue(process.waitFor(30, java.util.concurrent.TimeUnit.SECONDS));
            assertEquals(0, process.exitValue(), Files.readString(log));
            try (var files = Files.walk(selected)) {
                var entries = files.filter(Files::isRegularFile).toList();
                assertEquals(1, entries.size(), "only one checked-image record, never a result for --help");
                assertTrue(entries.getFirst().startsWith(selected.resolve("jdk-image-check")));
                assertEquals(achates.verify.JdkImage.pin(), Files.readString(entries.getFirst()));
            }
            assertFalse(Files.exists(envStore), "--cache overrides ACHATES_CACHE even for the early check");
        }
        Path noCacheStore = scratch.resolve("no-cache-store");
        var pb = new ProcessBuilder(root.resolve("bin/achates").toString(), "fixtures", "ir", "--help", "--no-cache",
                "--cache", noCacheStore.toString()).directory(root.toFile()).redirectErrorStream(true).redirectOutput(scratch.resolve("no-cache.log").toFile());
        pb.environment().put("ACHATES_NO_REBUILD", "1"); pb.environment().put("ACHATES_CACHE", envStore.toString());
        Process process = pb.start();
        assertTrue(process.waitFor(30, java.util.concurrent.TimeUnit.SECONDS)); assertEquals(0, process.exitValue());
        assertFalse(Files.exists(noCacheStore)); assertFalse(Files.exists(envStore));
    }
}
