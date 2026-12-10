package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;

import achates.ir.Ir;
import achates.ir.IrReader;
import achates.ir.IrWriter;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The lifter and the structurer of M4 (M4-T1c) write the {@code m4-…} examples of {@code docs/ir-spec.md} section 11 byte for byte, each from the
 * source printed next to it ({@code javac --release 21 -g}), in the dialect of M4. The lifter of M4-T1c is the second reading of those documents: where
 * they differ, the first question is which of the two followed the text.
 *
 * Every method and class record is compared with the handwritten document, including L19, L34, L37 and L39 calls.
 */
@Tag("fast")
class ObjectsExamplesTest {
    private record Example(String name, String source, Ir.Document document) {}

    private static List<Example> examples() throws Exception {
        Map<String, String> sources = new LinkedHashMap<>();
        Map<String, String> documents = new LinkedHashMap<>();
        List<String> lines = Files.readAllLines(Path.of(System.getProperty("achates.spec")), StandardCharsets.UTF_8);
        for (int i = 0; i < lines.size(); i++) {
            String l = lines.get(i);
            if (l.startsWith("<!-- source-m4: m4-") && l.endsWith(" -->")) {
                sources.put(l.substring("<!-- source-m4: ".length(), l.length() - 4), block(lines, i + 1, "```java"));
            } else if (l.startsWith("<!-- example-m4: valid/m4-") && l.endsWith(" -->")) {
                documents.put(l.substring("<!-- example-m4: valid/".length(), l.length() - 4), block(lines, i + 1, "```json"));
            }
        }
        assertEquals(documents.keySet(), sources.keySet());
        assertEquals(6, documents.size(), "the spec has six m4 examples, including m4-leaf");
        List<Example> out = new ArrayList<>();
        for (String name : documents.keySet()) {
            out.add(new Example(name, sources.get(name), IrReader.read(documents.get(name).getBytes(StandardCharsets.UTF_8))));
        }
        return out;
    }

    private static String text(Ir.Method m) {
        return IrWriter.text(new Ir.Document(List.of(m)));
    }

    @Test
    void theM4ExamplesOfTheSpecAreWrittenMethodForMethod() throws Exception {
        int compared = 0;
        for (Example e : examples()) {
            Map<String, byte[]> classes = Compile.java("p.A", e.source());
            List<String> ids = new ArrayList<>();
            e.document().methods().forEach(m -> ids.add(m.id()));
            Ir.Document got = Lifter.liftDocument(ClassPath.ofClasses(classes), ids, Ir.Compiler.javac, false, Structurer::structure, Lifter.Dialect.M4);
            assertEquals(ids, got.methods().stream().map(Ir.Method::id).toList(), e.name());
            for (Ir.Method want : e.document().methods()) {
                Ir.Method have = got.methods().stream().filter(m -> m.id().equals(want.id())).findFirst().orElseThrow();
                assertEquals(text(want), text(have), e.name() + ": " + want.id());
                compared++;
            }
            assertEquals(IrWriter.text(e.document()), IrWriter.text(got), e.name() + ": class records and whole document");
        }
        assertEquals(33, compared, "every method of the six examples: byte for byte");
    }

    /** {@code m4-throw}: no method waits for calls, so the whole document, the class records included, is written byte for byte. */
    @Test
    void theThrowExampleIsWrittenWithItsClassRecords() throws Exception {
        Example e = examples().stream().filter(x -> x.name().equals("m4-throw")).findFirst().orElseThrow();
        List<String> ids = new ArrayList<>();
        e.document().methods().forEach(m -> ids.add(m.id()));
        Ir.Document got = Lifter.liftDocument(ClassPath.ofClasses(Compile.java("p.A", e.source())), ids, Ir.Compiler.javac, false, Structurer::structure, Lifter.Dialect.M4);
        assertEquals(IrWriter.text(e.document()), IrWriter.text(got));
    }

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
