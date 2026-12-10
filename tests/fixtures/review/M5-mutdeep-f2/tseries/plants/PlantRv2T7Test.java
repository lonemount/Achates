package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** T7: a fast test that lists docs/ (a listed directory beyond the key): red, the open and the listing. */
@Tag("fast")
class PlantRv2T7Test {
    /** The checkout, found by walking up from the working directory (J8 (c): a stat per ancestor, N2). */
    static Path checkout() {
        Path p = Path.of("").toAbsolutePath();
        while (!Files.isRegularFile(p.resolve("versions.toml"))) p = p.getParent();
        return p;
    }

    @Test void listsALeftOutDirectory() throws Exception {
        Path d = checkout().resolve("docs");
        try (var s = Files.list(d)) { assertTrue(s.count() > 0); }
        System.out.println("EXPECTED\tred-checkout\topenat\t0\topened\t" + d.toUri().toASCIIString());
        System.out.println("EXPECTED\tred-checkout\tgetdents64\t65536\topened\t" + d.toUri().toASCIIString());
    }
}
