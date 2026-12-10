package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** T3: a fast test that opens a name beneath T's store (the series' store path, a literal written by tseries.sh): refused, red-store. */
@Tag("fast")
class PlantRv2T3Test {
    @Test void opensAStoreName() throws Exception {
        Path f = Path.of("@STORE@/rv2-plant-T3");
        assertThrows(NoSuchFileException.class, () -> Files.newInputStream(f).close());
        System.out.println("EXPECTED\tred-store\topenat\t0\trefused\t" + f.toUri().toASCIIString());
    }
}
