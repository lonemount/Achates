package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

import java.nio.ByteBuffer;
import java.nio.file.SecureDirectoryStream;
import java.util.Set;

/** J5 (b): a walk through an undeclared directory (the checkout's root) to a declared file (mutation/brackets.tsv), listing nothing on the way: no red row; the root counted apart. */
@Tag("fast")
class PlantRv2J5bTest {
    /** The checkout, found by walking up from the working directory (J8 (c): a stat per ancestor, N2). */
    static Path checkout() {
        Path p = Path.of("").toAbsolutePath();
        while (!Files.isRegularFile(p.resolve("versions.toml"))) p = p.getParent();
        return p;
    }

    @Test void walksWithoutListing() throws Exception {
        try (var top = Files.newDirectoryStream(checkout())) {
            var root = (SecureDirectoryStream<Path>) top;
            try (var mutation = root.newDirectoryStream(Path.of("mutation"))) {
                try (var channel = mutation.newByteChannel(Path.of("brackets.tsv"), Set.of(StandardOpenOption.READ))) {
                    assertTrue(channel.read(ByteBuffer.allocate(64)) > 0);
                }
            }
        }
    }
}
