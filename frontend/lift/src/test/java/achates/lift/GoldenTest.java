package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrReader;
import achates.ir.IrWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/**
 * The lifter reproduces, byte for byte, two sets of documents that were written before it: the examples of
 * {@code docs/ir-spec.md} section 11 (derived from the JVMS and {@code javap}) and the M1-T1a reviewer's documents (from
 * {@code javac}'s bytecode, read by the reviewer's own reader and checked against the JVM). The entries are the static
 * methods of the class, as the implicit entry of {@code docs/fixture-format.md} section 4 says.
 */
@Tag("fast")
class GoldenTest {
    @Test
    void theExamplesOfTheSpecAreWhatTheLifterWrites() throws Exception {
        Map<String, String> sources = new LinkedHashMap<>();
        Map<String, String> examples = new LinkedHashMap<>();
        List<String> lines = Files.readAllLines(Path.of(System.getProperty("achates.spec")), StandardCharsets.UTF_8);
        for (int i = 0; i < lines.size(); i++) {
            String l = lines.get(i);
            // The examples named m2-... (section 11) are what the lifter and the structurer of M2 write: this test is the M1
            // lifter's (`Lifter.lift`, which keeps today's bytes until M2-T2c), so it reads the M1 examples only.
            if (l.startsWith("<!-- source: ") && l.endsWith(" -->")) {
                String name = l.substring("<!-- source: ".length(), l.length() - 4);
                if (!name.startsWith("m2-")) {
                    sources.put(name, block(lines, i + 1, "```java"));
                }
            } else if (l.startsWith("<!-- example: valid/") && l.endsWith(" -->")) {
                String name = l.substring("<!-- example: valid/".length(), l.length() - 4);
                if (!name.startsWith("m2-")) {
                    examples.put(name, block(lines, i + 1, "```json"));
                }
            }
        }
        assertEquals(sources.keySet(), examples.keySet());
        assertTrue(examples.size() >= 10, "the spec has ten examples");
        for (String name : examples.keySet()) {
            Map<String, byte[]> classes = Compile.java("p.A", sources.get(name));
            String actual = liftStatics(classes, "p.A");
            assertEquals(examples.get(name), actual, "example " + name);
        }
    }

    @ParameterizedTest
    @ValueSource(strings = {"Fresh", "Bools", "Names", "Refuse", "Sort", "Iinc", "Consts", "Slots"})
    void theReviewersDocumentsAreWhatTheLifterWrites(String name) throws Exception {
        Path dir = Path.of(System.getProperty("achates.lift.reviewed"));
        String source = Files.readString(dir.resolve(name + ".java"));
        byte[] expected = Files.readAllBytes(dir.resolve("expected").resolve(name + ".ir.json"));
        Map<String, byte[]> classes = Compile.java("review." + name, source);
        ClassPath cp = ClassPath.ofClasses(classes);

        // The entries are the ids of the expected document; the implicit entry (static methods) must be among them.
        Ir.Document want = IrReader.read(expected);
        List<String> ids = new ArrayList<>();
        want.methods().forEach(m -> ids.add(m.id()));
        for (Lifter.MethodInfo m : Lifter.methods(cp, "review." + name)) {
            if (m.isStatic() && !m.isSyntheticOrBridge() && !m.id().contains("#<clinit>")) {
                assertTrue(ids.contains(m.id()), "the reviewer's document has no entry for " + m.id());
            }
        }
        byte[] actual = IrWriter.write(Lifter.lift(cp, ids, Ir.Compiler.javac));
        assertEquals(new String(expected, StandardCharsets.UTF_8), new String(actual, StandardCharsets.UTF_8), name);
        assertTrue(java.util.Arrays.equals(expected, actual), name + ": the bytes differ");
    }

    /** Lifts every static method of the class, in the order of the ids, as canonical text without the final newline. */
    private static String liftStatics(Map<String, byte[]> classes, String className) throws Exception {
        ClassPath cp = ClassPath.ofClasses(classes);
        List<String> ids = new ArrayList<>();
        for (Lifter.MethodInfo m : Lifter.methods(cp, className)) {
            if (m.isStatic() && !m.isSyntheticOrBridge() && !m.id().contains("#<clinit>")) {
                ids.add(m.id());
            }
        }
        String text = new String(IrWriter.write(Lifter.lift(cp, ids, Ir.Compiler.javac)), StandardCharsets.UTF_8);
        assertTrue(text.endsWith("}\n"));
        return text.substring(0, text.length() - 1);
    }

    /** The lines of the fenced block that starts at {@code from} (the fence line must be {@code fence}). */
    private static String block(List<String> lines, int from, String fence) {
        assertEquals(fence, lines.get(from));
        StringBuilder sb = new StringBuilder();
        for (int i = from + 1; !lines.get(i).equals("```"); i++) {
            if (sb.length() > 0) {
                sb.append('\n');
            }
            sb.append(lines.get(i));
        }
        return sb.toString();
    }
}
