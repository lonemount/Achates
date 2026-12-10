package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** W1: a file an earlier execution left in the tests' working directory (written by tseries.sh before the run), read by its relative name: absent (W's one emptied directory). */
@Tag("fast")
class PlantRv2W1Test {
    @Test void readsAnEarlierWorkFile() {
        assertThrows(NoSuchFileException.class, () -> Files.readAllBytes(Path.of("plant-rv2-W1")));
    }
}
