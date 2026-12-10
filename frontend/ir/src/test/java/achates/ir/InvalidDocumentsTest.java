package achates.ir;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.fasterxml.jackson.databind.JsonNode;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * One invalid document per validator rule (M1-T1b, M2-T1b, M3-T1b, M4-T1b): the 44 patches of the table in
 * {@code docs/ir-spec.md} section 10 (the first of V-TYP-1 is replaced by one of 10b: no file), the 38 of section 10a,
 * the 44 of section 10b and the 44 of section 10c applied to their examples (four patches of 10a and 10b stop being
 * violations under M4 and 10c replaces them: no file), the byte-level cases of V-SYN-1, the depth and nesting files of
 * V-SYN-4 and V-NEST-1, and a few shape cases. The name of a file starts with the rule it must trigger,
 * {@code <rule>--<example>--<n>.json}.
 */
@Tag("fast")
class InvalidDocumentsTest {
    /** Rules whose violations the JSON Schema also rejects (the rest need types, uses, guards or order). */
    private static final Set<String> SHAPE_RULES = Set.of("V-SYN-2", "V-SYN-3", "V-KIND-1", "V-DOC-1", "V-CMP-1", "V-METH-1", "V-TYP-1", "V-ID-1", "V-RSN-1", "V-RSN-3", "V-RSN-4");

    static Map<String, Path> files() throws IOException {
        Map<String, Path> out = new TreeMap<>();
        try (Stream<Path> s = Files.list(SpecDoc.resources().resolve("invalid"))) {
            s.filter(p -> p.toString().endsWith(".json")).forEach(p -> out.put(p.getFileName().toString(), p));
        }
        return out;
    }

    static String rule(String fileName) {
        return fileName.substring(0, fileName.indexOf("--"));
    }

    @Test
    void theFilesAreTheCorpusOfTheSpec() throws IOException {
        Map<String, byte[]> corpus = SpecDoc.invalidCorpus();
        Path dir = SpecDoc.resources().resolve("invalid");
        if (SpecDoc.regenerate()) {
            Files.createDirectories(dir);
            for (Path old : files().values()) {
                Files.delete(old);
            }
            for (var e : corpus.entrySet()) {
                Files.write(dir.resolve(e.getKey()), e.getValue());
            }
        }
        assertEquals(new TreeSet<>(corpus.keySet()), new TreeSet<>(files().keySet()), "files of invalid/ (run ./gradlew :frontend:ir:test -Pregenerate)");
        for (var e : corpus.entrySet()) {
            assertArrayEquals(e.getValue(), Files.readAllBytes(dir.resolve(e.getKey())), e.getKey());
        }
        List<SpecDoc.Patch> patches = SpecDoc.patches();
        for (var e : Map.of("10", 44, "10a", 38, "10b", 44, "10c", 46).entrySet()) {
            assertEquals((long) e.getValue(), patches.stream().filter(p -> p.section().equals(e.getKey())).count(), "patches in section " + e.getKey());
        }
        assertEquals(1, patches.stream().filter(SpecDoc::replacedByM3).count(), "one patch of section 10 stops being a violation of its rule under M3");
        assertEquals(4, patches.stream().filter(SpecDoc::replacedByM4).count(), "four patches of 10a and 10b stop being violations of their rules under M4");
    }

    @Test
    void everyRuleHasAnInvalidDocument() throws IOException {
        Set<String> have = new TreeSet<>();
        files().keySet().forEach(n -> have.add(rule(n)));
        // V-SYN-1, V-SYN-4 and V-NEST-1 are tied to no patch; their files are written by hand.
        Set<String> table = new TreeSet<>(SpecDoc.rules());
        assertEquals(28 + 10 + 7 + 6, table.size(), "28 rules in section 10, 10 more in 10a, 7 more in 10b, 6 more in 10c");
        Set<String> missing = new TreeSet<>(table);
        missing.removeAll(have);
        assertEquals(Set.of(), missing, "a rule of the tables has no file");
        Set<String> extra = new TreeSet<>(have);
        extra.removeAll(table);
        assertEquals(Set.of(), extra, "a file names a rule that is not in the tables");
    }

    @Test
    void eachFileReportsItsRule() throws IOException {
        Pattern shape = Pattern.compile("V-[A-Z]+-[0-9] (-|\\S+) (/\\S*|\\(root\\)): .+");
        for (var e : files().entrySet()) {
            List<IrError> errors = IrValidator.validate(Files.readAllBytes(e.getValue()));
            String want = rule(e.getKey());
            assertTrue(errors.stream().anyMatch(x -> x.rule().equals(want)), e.getKey() + " must report " + want + ", got " + errors);
            for (IrError x : errors) {
                assertTrue(shape.matcher(x.toString()).matches(), "error format: " + x);
            }
            assertThrowsInvalid(e.getValue());
        }
    }

    private static void assertThrowsInvalid(Path f) throws IOException {
        try {
            IrReader.read(f);
        } catch (IrException ex) {
            assertFalse(ex.errors().isEmpty());
            return;
        }
        throw new AssertionError("the reader accepted " + f);
    }

    @Test
    void errorsNameTheMethodAndThePointer() throws IOException {
        List<IrError> errors = IrValidator.validate(Files.readAllBytes(files().get("V-DIV-1--two--1.json")));
        assertEquals(1, errors.size());
        assertEquals("V-DIV-1 p.A#two(IIII)I /methods/0/body/1/value/right", errors.get(0).toString().substring(0, errors.get(0).toString().indexOf(':')));
    }

    @Test
    void theSchemaRejectsEveryViolationOfTheShapeRules() throws Exception {
        MiniSchema schema = new MiniSchema(SpecDoc.MAPPER.readTree(InvalidDocumentsTest.class.getResourceAsStream("/achates/ir/achates-ir-0.1.schema.json")));
        for (var e : files().entrySet()) {
            String rule = rule(e.getKey());
            if (!SHAPE_RULES.contains(rule) || rule.equals("V-SYN-1")) {
                continue;
            }
            // A class type that has no record in `classes` is a V-TYP-1 violation that no shape sees: the schema cannot
            // follow a name from a type to the records, so it accepts the spelling and the validator rejects the document.
            if (rule.equals("V-TYP-1") && e.getKey().contains("--m4-")) {
                continue;
            }
            JsonNode doc = SpecDoc.MAPPER.readTree(Files.readAllBytes(e.getValue()));
            assertFalse(schema.accepts(doc), "the schema accepts " + e.getKey());
        }
    }
}
