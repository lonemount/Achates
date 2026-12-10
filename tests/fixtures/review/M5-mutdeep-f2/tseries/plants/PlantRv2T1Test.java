package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** T1: a fast test that reads a left-out path (docs/testing.md): red, one row. */
@Tag("fast")
class PlantRv2T1Test {
    /** The checkout, found by walking up from the working directory (J8 (c): a stat per ancestor, N2). */
    static Path checkout() {
        Path p = Path.of("").toAbsolutePath();
        while (!Files.isRegularFile(p.resolve("versions.toml"))) p = p.getParent();
        return p;
    }

    @Test void readsALeftOutPath() throws Exception {
        Path f = checkout().resolve("docs/testing.md");
        assertTrue(Files.readAllBytes(f).length > 0);
        System.out.println("EXPECTED\tred-checkout\topenat\t0\topened\t" + f.toUri().toASCIIString());
    }
}
