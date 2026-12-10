package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Π (the twelfth note): another task's /proc entries: a read through its cwd and through its root (red-checkout, by what they reach), its environ (red-process), its stat (N1-process, not red). */
@Tag("fast")
class PlantRv2PiTest {
    /** The checkout, found by walking up from the working directory (J8 (c): a stat per ancestor, N2). */
    static Path checkout() {
        Path p = Path.of("").toAbsolutePath();
        while (!Files.isRegularFile(p.resolve("versions.toml"))) p = p.getParent();
        return p;
    }

    @Test void readsAnotherTask() throws Exception {
        Path co = checkout();
        Process p = new ProcessBuilder("/usr/bin/sleep", "60").directory(co.toFile()).start();
        try {
            long pid = p.pid();
            Files.readAllBytes(Path.of("/proc/" + pid + "/stat"));
            Files.readAllBytes(Path.of("/proc/" + pid + "/cwd/docs/testing.md"));
            Files.readAllBytes(Path.of("/proc/" + pid + "/root" + co + "/docs/decisions.md"));
            Files.readAllBytes(Path.of("/proc/" + pid + "/environ"));
            System.out.println("EXPECTED\tred-checkout\topenat\t0\topened\t" + co.resolve("docs/testing.md").toUri().toASCIIString());
            System.out.println("EXPECTED\tred-checkout\topenat\t0\topened\t" + co.resolve("docs/decisions.md").toUri().toASCIIString());
            System.out.println("EXPECTED\tred-process\topenat\t0\topened\tfile:///proc/" + pid + "/environ");
        } finally { p.destroyForcibly(); p.waitFor(); }
    }
}
