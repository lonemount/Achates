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
 * The documents that the reviewer of {@code docs/ir-spec.md} wrote from javac output (M1-T1a review,
 * {@code tests/fixtures/review/M1-T1a/expected}) are valid and canonical under this code: a second, independent reading
 * of sections 2, 3, 7, 9 and 10, on shapes the spec's examples do not have (temporaries, slot reuse, names, refusals).
 */
@Tag("fast")
class ReviewedDocumentsTest {
    @Test
    void everyReviewedDocumentIsValidAndCanonical() throws IOException, IrException {
        List<Path> files;
        try (Stream<Path> s = Files.list(Path.of(System.getProperty("achates.ir.reviewed")))) {
            files = s.filter(p -> p.toString().endsWith(".ir.json")).sorted().toList();
        }
        assertTrue(files.size() >= 8, "documents found: " + files);
        for (Path f : files) {
            byte[] bytes = Files.readAllBytes(f);
            assertEquals(List.of(), IrValidator.validate(bytes), f.toString());
            assertEquals(new String(bytes, StandardCharsets.UTF_8), IrWriter.text(IrReader.read(bytes)), "canonical: " + f.getFileName());
        }
    }
}
