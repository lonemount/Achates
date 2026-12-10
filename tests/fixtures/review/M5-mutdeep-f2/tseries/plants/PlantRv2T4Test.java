package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** T4: a fast test that reads a new file beneath mutation/ (written by tseries.sh): bound by R1, no red row. */
@Tag("fast")
class PlantRv2T4Test {
    /** The checkout, found by walking up from the working directory (J8 (c): a stat per ancestor, N2). */
    static Path checkout() {
        Path p = Path.of("").toAbsolutePath();
        while (!Files.isRegularFile(p.resolve("versions.toml"))) p = p.getParent();
        return p;
    }

    @Test void readsANewDeclaredFile() throws Exception {
        assertEquals("rv2 T4 declared bytes\n", Files.readString(checkout().resolve("mutation/plant-rv2-T4.txt")));
    }
}
