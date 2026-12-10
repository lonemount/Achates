package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Γ (the thirteenth note): a fast test that reads the checkout's .git entry: red-git, one row. */
@Tag("fast")
class PlantRv2GTest {
    /** The checkout, found by walking up from the working directory (J8 (c): a stat per ancestor, N2). */
    static Path checkout() {
        Path p = Path.of("").toAbsolutePath();
        while (!Files.isRegularFile(p.resolve("versions.toml"))) p = p.getParent();
        return p;
    }

    @Test void readsTheGitEntry() throws Exception {
        Path f = checkout().resolve(".git");
        assertTrue(Files.readAllBytes(f).length > 0);
        System.out.println("EXPECTED\tred-git\topenat\t0\topened\t" + f.toUri().toASCIIString());
    }
}
