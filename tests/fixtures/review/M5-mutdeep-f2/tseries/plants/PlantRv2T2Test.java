package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** T2: a fast test that runs git in the checkout: every red row of that process red-git (Z3: by its process number). */
@Tag("fast")
class PlantRv2T2Test {
    /** The checkout, found by walking up from the working directory (J8 (c): a stat per ancestor, N2). */
    static Path checkout() {
        Path p = Path.of("").toAbsolutePath();
        while (!Files.isRegularFile(p.resolve("versions.toml"))) p = p.getParent();
        return p;
    }

    @Test void runsGitInTheCheckout() throws Exception {
        Path co = checkout();
        Process p = new ProcessBuilder("/usr/bin/git", "-C", co.toString(), "rev-parse", "--git-dir").directory(co.toFile()).redirectErrorStream(true).start();
        long pid = p.pid();
        p.getInputStream().readAllBytes();
        assertEquals(0, p.waitFor());
        System.out.println("EXPECTED\tprocess\t" + pid + "\tred-git");
    }
}
