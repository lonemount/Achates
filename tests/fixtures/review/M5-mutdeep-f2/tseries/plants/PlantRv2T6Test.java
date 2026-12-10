package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** T6: a fast test that opens a relative path (resolved against the tests' working directory, R2 (c)): scratch, no red row. */
@Tag("fast")
class PlantRv2T6Test {
    @Test void opensARelativeName() {
        assertThrows(NoSuchFileException.class, () -> Files.newInputStream(Path.of("plant-rv2-T6")).close());
    }
}
