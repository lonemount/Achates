package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.io.ByteArrayOutputStream;
import java.nio.file.*;
import java.util.Comparator;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** J7 (b): a module case's domain whose denied path lies inside the checkout (beneath its build/, never made): the helper lists
 *  every proper ancestor of that path, the checkout's own directories among them, so T is red; every red row of the helper's
 *  process is red-checkout (Z3, by its process number). The owner lies beneath one new directory of /var/tmp, as J7 has it. */
@Tag("fast")
class PlantRv2J7bTest {
    static Path checkout() {
        Path p = Path.of("").toAbsolutePath();
        while (!Files.isRegularFile(p.resolve("versions.toml"))) p = p.getParent();
        return p;
    }
    @Test void aDenialInsideTheCheckout() throws Exception {
        Path co = checkout();
        Path d = Files.createTempDirectory(Path.of("/var/tmp"), "domain-module-rv2-");
        try {
            Path cp = Files.createDirectory(d.resolve("classes")), owner = Files.createDirectory(d.resolve("owner"));
            var diagnostics = new ByteArrayOutputStream();
            assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, diagnostics, diagnostics, "--release", "21", "--enable-preview", "-d", cp.toString(),
                    co.resolve("mutation/NativeDomain.java").toString()), diagnostics.toString());
            Path denied = co.resolve("build/rv2-J7b-denied-never-made");
            assertFalse(Files.exists(denied));
            Process p = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/java").toString(), "--enable-preview", "--enable-native-access=ALL-UNNAMED",
                    "-XX:-UsePerfData", "--class-path", cp.toString(), "NativeDomain", "--scratch", owner.toString(), "--store", denied.toString(), "--deny-read", denied.toString(),
                    "--", "/usr/bin/true").directory(owner.toFile()).redirectErrorStream(true).start();
            long pid = p.pid();
            String output = new String(p.getInputStream().readAllBytes());
            assertEquals(0, p.waitFor(), output);
            System.out.println("EXPECTED\tprocess\t" + pid + "\tred-checkout");
        } finally {
            try (var files = Files.walk(d)) { for (Path f : files.sorted(Comparator.reverseOrder()).toList()) Files.delete(f); }
        }
    }
}
