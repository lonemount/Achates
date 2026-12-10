package achates.ir;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Every golden IR document under {@code tests/fixtures/expected/ir} (what the lifter wrote for the fixtures) is valid
 * under the rules as amended for M2 and writes back to the same bytes (M2-T1b; {@code docs/ir-spec.md} section 0: no
 * valid M1 document becomes invalid or changes meaning).
 */
@Tag("fast")
class GoldenDocumentsTest {
    @Test
    void everyGoldenIsValidAndRewritesToTheSameBytes() throws IOException, IrException {
        List<Path> files;
        try (Stream<Path> s = Files.walk(Path.of(System.getProperty("achates.ir.goldens")))) {
            files = s.filter(p -> p.toString().endsWith(".ir.json")).sorted().toList();
        }
        assertTrue(files.size() >= 68, "goldens found: " + files.size());
        for (Path f : files) {
            byte[] bytes = Files.readAllBytes(f);
            assertEquals(List.of(), IrValidator.validate(bytes), f.toString());
            assertEquals(new String(bytes, StandardCharsets.UTF_8), IrWriter.text(IrReader.read(bytes)), "canonical: " + f);
        }
    }
}
