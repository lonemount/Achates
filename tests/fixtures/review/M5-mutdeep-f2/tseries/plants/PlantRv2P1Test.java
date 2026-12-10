package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** P1, the reviewer's own: a read outside I2's three ways (a fixture's source beneath tests/fixtures: not the class path, not a declared directory, not a build output): red. */
@Tag("fast")
class PlantRv2P1Test {
    /** The checkout, found by walking up from the working directory (J8 (c): a stat per ancestor, N2). */
    static Path checkout() {
        Path p = Path.of("").toAbsolutePath();
        while (!Files.isRegularFile(p.resolve("versions.toml"))) p = p.getParent();
        return p;
    }

    @Test void readsAFixtureSource() throws Exception {
        Path f = checkout().resolve("tests/fixtures/java/spec/Arith.java");
        assertTrue(Files.readString(f).contains("achates-fixture"));
        System.out.println("EXPECTED\tred-checkout\topenat\t0\topened\t" + f.toUri().toASCIIString());
    }
}
