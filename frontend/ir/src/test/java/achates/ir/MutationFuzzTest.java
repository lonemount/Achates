package achates.ir;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.fail;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.JsonNodeFactory;
import com.fasterxml.jackson.databind.node.ObjectNode;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The validator and the reader on documents that are one or two random edits away from the examples (M4-T1b): whatever the edit, the
 * validator answers with errors and never throws, a document it accepts is read, and what is read is written to bytes that the
 * validator accepts and that read back to the same records ("a record never holds an invalid value", {@code Ir}). The edits are the
 * kind a hand-edited document has: a member deleted, a value replaced by another of the document or by a name from a pool (class names,
 * types, kinds, the receiver's name), an element copied or swapped. The seed is fixed, so a failure is a file.
 */
@Tag("fast")
class MutationFuzzTest {
    private static final List<String> STRINGS = List.of("p.A", "p.B", "Lp/A;", "Lp/B;", "I", "J", "V", "[I", "[[J", "this", "x", "", "java.lang.Error", "java.lang.RuntimeException",
            "java.lang.Object", "null", "exact", "cha", "final", "class", "abstract", "interface", "static", "new", "throw", "field", "p.A#get()I", "p.A#<init>()V", "p.A#nothere()V",
            "0", "-1", "2147483648", "\u0000", "IDENTITY", "Ljava/lang/String;", "[Lp/A;", "F", "Z");
    private static final JsonNodeFactory F = JsonNodeFactory.instance;

    @Test
    void editedExamplesAreValidatedReadAndWrittenWithoutAnInvalidRecord() throws IOException {
        List<byte[]> examples = new ArrayList<>();
        for (Path f : SpecExamplesTest.validFiles()) {
            examples.add(Files.readAllBytes(f));
        }
        // a longer hunt by hand: ACHATES_FUZZ_N=300000 ACHATES_FUZZ_SEED=7 ./gradlew :frontend:ir:test --tests '*MutationFuzzTest' (the first of these found a crash at edit 199,765)
        int iterations = Integer.parseInt(System.getenv().getOrDefault("ACHATES_FUZZ_N", "6000"));
        Random rnd = new Random(Long.parseLong(System.getenv().getOrDefault("ACHATES_FUZZ_SEED", "20261005")));
        int accepted = 0;
        for (int i = 0; i < iterations; i++) {
            byte[] base = examples.get(rnd.nextInt(examples.size()));
            JsonNode doc = SpecDoc.MAPPER.readTree(base);
            int edits = 1 + rnd.nextInt(2);
            for (int e = 0; e < edits; e++) {
                doc = edit(doc, rnd);
            }
            byte[] bytes = (SpecDoc.MAPPER.writeValueAsString(doc) + "\n").getBytes(StandardCharsets.UTF_8);
            List<IrError> errors;
            try {
                errors = IrValidator.validate(bytes);
            } catch (RuntimeException | StackOverflowError ex) {
                fail("the validator threw on the document of edit " + i + ": " + ex + "\n" + new String(bytes, StandardCharsets.UTF_8), ex);
                return;
            }
            if (!errors.isEmpty()) {
                continue;
            }
            accepted++;
            try {
                Ir.Document read = IrReader.read(bytes);
                byte[] written = IrWriter.write(read);
                assertEquals(List.of(), IrValidator.validate(written), "the written document of edit " + i + " is not valid:\n" + new String(written, StandardCharsets.UTF_8));
                assertEquals(read, IrReader.read(written), "edit " + i);
                M4Nodes.first(read);
            } catch (IrException | RuntimeException ex) {
                fail("a document that the validator accepts did not read, write or read back (edit " + i + "): " + ex + "\n" + new String(bytes, StandardCharsets.UTF_8), ex);
            }
        }
        // some edits keep a document valid (a line, a name that is free), so the second half of the property is exercised
        if (accepted == 0) {
            fail("no edited document was valid: the property above was not exercised");
        }
    }

    /** One edit of a copy of {@code doc}. */
    private static JsonNode edit(JsonNode doc, Random rnd) {
        JsonNode root = doc.deepCopy();
        List<JsonNode> nodes = new ArrayList<>();
        collect(root, nodes);
        JsonNode n = nodes.get(rnd.nextInt(nodes.size()));
        switch (rnd.nextInt(6)) {
            case 0 -> { // delete a member or an element
                if (n instanceof ObjectNode o && o.size() > 0) {
                    List<String> names = new ArrayList<>();
                    o.fieldNames().forEachRemaining(names::add);
                    o.remove(names.get(rnd.nextInt(names.size())));
                } else if (n instanceof ArrayNode a && a.size() > 0) {
                    a.remove(rnd.nextInt(a.size()));
                }
            }
            case 1, 2 -> { // replace a string member by a name from the pool
                if (n instanceof ObjectNode o && o.size() > 0) {
                    List<String> names = new ArrayList<>();
                    o.fieldNames().forEachRemaining(names::add);
                    String key = names.get(rnd.nextInt(names.size()));
                    if (o.get(key).isTextual()) {
                        o.put(key, STRINGS.get(rnd.nextInt(STRINGS.size())));
                    } else if (o.get(key).isBoolean()) {
                        o.put(key, !o.get(key).asBoolean());
                    } else if (o.get(key).isIntegralNumber()) {
                        o.put(key, rnd.nextInt(70000));
                    }
                }
            }
            case 3 -> { // replace a member by another subtree of the document
                if (n instanceof ObjectNode o && o.size() > 0) {
                    List<String> names = new ArrayList<>();
                    o.fieldNames().forEachRemaining(names::add);
                    o.set(names.get(rnd.nextInt(names.size())), nodes.get(rnd.nextInt(nodes.size())).deepCopy());
                }
            }
            case 4 -> { // copy an element of an array next to itself, or swap two
                if (n instanceof ArrayNode a && a.size() > 0) {
                    int k = rnd.nextInt(a.size());
                    if (rnd.nextBoolean()) {
                        a.insert(k, a.get(k).deepCopy());
                    } else if (a.size() > 1) {
                        JsonNode x = a.get(k);
                        int m = rnd.nextInt(a.size());
                        a.set(k, a.get(m));
                        a.set(m, x);
                    }
                }
            }
            default -> { // add a member
                if (n instanceof ObjectNode o) {
                    o.put(rnd.nextBoolean() ? "extra" : "class", STRINGS.get(rnd.nextInt(STRINGS.size())));
                }
            }
        }
        return root;
    }

    private static void collect(JsonNode n, List<JsonNode> out) {
        out.add(n);
        n.forEach(c -> collect(c, out));
    }
}
