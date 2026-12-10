package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** J5 (a): a Files.list of a left-out directory (plan/): red, its open and its listing. */
@Tag("fast")
class PlantRv2J5aTest {
    /** The checkout, found by walking up from the working directory (J8 (c): a stat per ancestor, N2). */
    static Path checkout() {
        Path p = Path.of("").toAbsolutePath();
        while (!Files.isRegularFile(p.resolve("versions.toml"))) p = p.getParent();
        return p;
    }

    @Test void listsPlan() throws Exception {
        Path d = checkout().resolve("plan");
        try (var s = Files.list(d)) { assertTrue(s.count() > 0); }
        System.out.println("EXPECTED\tred-checkout\topenat\t0\topened\t" + d.toUri().toASCIIString());
        System.out.println("EXPECTED\tred-checkout\tgetdents64\t65536\topened\t" + d.toUri().toASCIIString());
    }
}
