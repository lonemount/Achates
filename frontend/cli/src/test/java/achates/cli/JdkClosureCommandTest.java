package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.concurrent.TimeUnit;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
@Tag("solo")
class JdkClosureCommandTest {
    @TempDir Path tmp;
    @Test void pinChecksVersionBuildAndVendorRatherThanOnlyJava21() throws IOException {
        String version = Runtime.version().toString().replaceFirst("-LTS$", "");
        String vendor = System.getProperty("java.vendor.version", System.getProperty("java.vendor"));
        String pin = "[java]\njdk = \"" + version + "\"\nvendor = \"" + vendor + "\"\n[lean]\n";
        JdkClosureCommand.verifyPin(pin);
        assertThrows(IOException.class, () -> JdkClosureCommand.verifyPin(pin.replace(version, "21.0.0+1")));
        assertThrows(IOException.class, () -> JdkClosureCommand.verifyPin(pin.replace(vendor, "other-vendor")));
        assertThrows(IOException.class, () -> JdkClosureCommand.verifyPin("[java]\njdk = \"21\"\n"));
    }
    @Test void limitedBootLayerStillReadsTheImageWithoutReexecution() throws Exception {
        String version = Runtime.version().toString().replaceFirst("-LTS$", "");
        String vendor = System.getProperty("java.vendor.version", System.getProperty("java.vendor"));
        Path versions = tmp.resolve("versions.toml");
        Files.writeString(versions, "[java]\njdk = \"" + version + "\"\nvendor = \"" + vendor
                + "\"\n[kotlin]\nkotlinc = \"" + kotlin.Unit.class.getPackage().getImplementationVersion() + "\"\n");
        Path log = tmp.resolve("limited-modules.log");
        Process child = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/java").toString(),
                "-XX:ActiveProcessorCount=1", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC",
                "--limit-modules=java.se", "-cp", System.getProperty("java.class.path"),
                Main.class.getName(), "jdk-closure", "--versions", versions.toString())
                .redirectErrorStream(true).redirectOutput(log.toFile()).start();
        try {
            assertTrue(child.waitFor(15, TimeUnit.SECONDS), "renderer did not finish");
            String output = Files.readString(log);
            assertEquals(0, child.exitValue(), output);
            assertTrue(output.contains("format achates-jdk-closure/3"), output);
            assertEquals(43, output.lines().filter(s -> s.matches("verdict [0-9]+ admitted")).count(), output);
            assertTrue(output.contains("invokedynamic=0 reflective-loaders=0"), output);
        } finally {
            if (child.isAlive()) {
                child.descendants().forEach(ProcessHandle::destroyForcibly);
                child.destroyForcibly();
            }
        }
    }

    /** M6-T2d-f1, round 3's F3 (repaired in round 4): a renderer started with an option off the allow-list (RendererArgumentsTest has the forms) stops, naming it. */
    @Test void aRendererOptionOffTheAllowListStopsTheRenderNamingIt() throws Exception {
        String version = Runtime.version().toString().replaceFirst("-LTS$", "");
        String vendor = System.getProperty("java.vendor.version", System.getProperty("java.vendor"));
        Path versions = tmp.resolve("versions-f3.toml");
        Files.writeString(versions, "[java]\njdk = \"" + version + "\"\nvendor = \"" + vendor
                + "\"\n[kotlin]\nkotlinc = \"" + kotlin.Unit.class.getPackage().getImplementationVersion() + "\"\n");
        String option = "--add-exports=java.base/sun.security.util=ALL-UNNAMED";
        Path log = tmp.resolve("exports.log");
        Process child = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/java").toString(),
                "-XX:ActiveProcessorCount=1", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC",
                option, "-cp", System.getProperty("java.class.path"),
                Main.class.getName(), "jdk-closure", "--versions", versions.toString())
                .redirectErrorStream(true).redirectOutput(log.toFile()).start();
        try {
            assertTrue(child.waitFor(15, TimeUnit.SECONDS), "renderer did not finish");
            String output = Files.readString(log);
            assertEquals(2, child.exitValue(), output);
            assertTrue(output.contains("JDK_CLOSURE_UNRESOLVED: jdk-closure renders only in a JVM whose input arguments are all on its allow-list; this JVM was started with " + option), output);
            assertFalse(output.contains("format achates-jdk-closure"), output);
        } finally {
            if (child.isAlive()) {
                child.descendants().forEach(ProcessHandle::destroyForcibly);
                child.destroyForcibly();
            }
        }
    }

    @Test void kotlinVersionPinMustMatchTheJarManifest() throws IOException {
        JdkClosureCommand.verifyKotlinPin("[kotlin]\nkotlinc = \"2.4.20\"\n", "2.4.20");
        assertThrows(IOException.class, () -> JdkClosureCommand.verifyKotlinPin("[kotlin]\nkotlinc = \"2.4.20\"\n", "2.4.19"));
        assertThrows(IOException.class, () -> JdkClosureCommand.verifyKotlinPin("[kotlin]\nkotlinc = \"2.4.20\"\n", null));
        assertThrows(IOException.class, () -> JdkClosureCommand.verifyKotlinPin("[java]\n", "2.4.20"));
    }
}
