package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Duration;
import java.util.List;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** Named FIFO setup is a module-test helper, outside RunCatalog's table C and production command factory. */
@Tag("fast")
class SnapshotFifoTest {
    @TempDir Path tmp;

    private void fifo(Path path) throws Exception {
        Process process = new ProcessBuilder("/usr/bin/mkfifo", path.toString()).directory(tmp.toFile()).redirectErrorStream(true).start();
        String output;
        try (var stream = process.getInputStream()) { output = new String(stream.readAllBytes(), java.nio.charset.StandardCharsets.UTF_8); }
        assertEquals(0, process.waitFor(), output);
    }

    private static void refused(java.lang.reflect.Method method, Path path, Object... args) {
        IOException failure = assertTimeoutPreemptively(Duration.ofSeconds(5), () -> {
            var thrown = assertThrows(InvocationTargetException.class, () -> method.invoke(null, args));
            return assertInstanceOf(IOException.class, thrown.getCause());
        });
        assertTrue(failure.getMessage().startsWith("SNAPSHOT_KIND:"), failure.getMessage());
        assertTrue(failure.getMessage().contains(path.toString()), failure.getMessage());
    }

    @Test void listedInstallAndSharedFixtureFifosAreNamedAndRefusedWithoutOpening() throws Exception {
        Path classes = Files.createDirectory(tmp.resolve("classes"));
        Path cp = Files.createDirectory(tmp.resolve("cp"));
        Path source = Path.of(System.getProperty("achates.lean.dir")).getParent().resolve("mutation/RunCatalog.java");
        var compiler = ToolProvider.getSystemJavaCompiler();
        assertNotNull(compiler);
        try (var manager = compiler.getStandardFileManager(null, null, null)) {
            assertTrue(compiler.getTask(null, manager, null, List.of("--release", "21", "-proc:none", "-classpath", cp.toString(), "-d", classes.toString()),
                    null, manager.getJavaFileObjects(source)).call());
        }
        try (var loader = new URLClassLoader(new java.net.URL[] {classes.toUri().toURL()}, ClassLoader.getPlatformClassLoader())) {
            Class<?> runner = loader.loadClass("RunCatalog");
            var freeze = runner.getDeclaredMethod("freezeInputs", Path.class, Path.class, List.class, Path.class);
            var regular = runner.getDeclaredMethod("requireRegularTree", Path.class);
            freeze.setAccessible(true);
            regular.setAccessible(true);
            Path checkout = Files.createDirectories(tmp.resolve("checkout"));
            Path install = Files.createDirectories(checkout.resolve("install/bin"));
            Files.writeString(install.resolve("achates"), "install\n");
            Path listed = checkout.resolve("listed-fifo");
            fifo(listed);
            refused(freeze, listed, checkout, Path.of("install"), List.of("listed-fifo"), tmp.resolve("listed-copy"));
            Path installed = install.resolve("install-fifo");
            fifo(installed);
            refused(freeze, installed, checkout, Path.of("install"), List.of(), tmp.resolve("install-copy"));
            Path fixtures = Files.createDirectories(tmp.resolve("shared/fixtures"));
            Path fixture = fixtures.resolve("fixture-fifo");
            fifo(fixture);
            refused(regular, fixture, fixtures);
        }
    }
}
