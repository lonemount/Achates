package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import org.junit.jupiter.api.*;

@Tag("fast")
class MutationDomainTableTest {
    @Test void privateTableRecheckAndDeferredCloseHoldForDirectoryAndJarClasspaths() throws Exception {
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path work = Files.createTempDirectory(Path.of("/var/tmp"), "domain-table-module-");
        try {
            Path tools = Files.createDirectory(work.resolve("tools"));
            assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null,
                    "--release", "21", "-d", tools.toString(), repo.resolve("mutation/DomainTablePlants.java").toString()));
            Path log = work.resolve("module.log");
            Process process = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/java").toString(),
                    "--class-path", tools.toString(), "DomainTablePlants", "module",
                    repo.resolve("mutation/NativeDomain.java").toString(), work.resolve("runs").toString())
                    .redirectErrorStream(true).redirectOutput(log.toFile()).start();
            try {
                assertTrue(process.waitFor(60, TimeUnit.SECONDS), "domain table plants stopped making progress");
                String output = Files.readString(log); System.out.print(output);
                assertEquals(0, process.exitValue(), output);
                assertTrue(output.contains("domain table plants: ok"), output);
                for (String kind : List.of("directory", "jar")) {
                    for (String mode : List.of("p1", "p2a", "p6", "census"))
                        assertTrue(output.contains("-- branch " + kind + " " + mode + ": exit "), output);
                }
            } finally {
                process.descendants().forEach(ProcessHandle::destroyForcibly);
                process.destroyForcibly(); process.waitFor();
            }
        } finally {
            try (var files = Files.walk(work)) {
                for (Path file : files.sorted(Comparator.reverseOrder()).toList()) Files.delete(file);
            }
        }
    }
}
