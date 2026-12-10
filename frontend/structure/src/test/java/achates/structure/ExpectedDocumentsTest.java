package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assumptions.assumeTrue;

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
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/**
 * The structurer writes the documents that were written before it, byte for byte: the {@code m2-…} examples of
 * {@code docs/ir-spec.md} section 11 (each from the source printed next to it) and the M2-T1a reviewer's fourteen documents
 * ({@code tests/fixtures/review/M2-T1a}: Java files and assembler listings with their expected documents). The block form is
 * what {@code Lifter.liftBlocks} writes for the class. Every method of every document is compared (the calls and the refusals of
 * step 4 of section 7 since M2-T1e: 139 methods), and the document is checked by the validator, as
 * {@code Lifter.liftDocument} does before it returns.
 */
@Tag("fast")
class ExpectedDocumentsTest {
    private static final String REVIEWED_PROPERTY = "achates.structure.reviewed.m2";

    /** The reviewer's directory is in the repository; a scratch copy that leaves it out still runs the rest, and says so. */
    private static Path reviewed() {
        Path dir = Path.of(System.getProperty(REVIEWED_PROPERTY));
        assumeTrue(Files.isDirectory(dir), dir + " is absent: the reviewer's documents are not compared");
        return dir;
    }

    @Test
    void theM2ExamplesOfTheSpecAreWrittenByteForByte() throws Exception {
        Map<String, String> sources = new LinkedHashMap<>();
        Map<String, String> examples = new LinkedHashMap<>();
        List<String> lines = Files.readAllLines(Path.of(System.getProperty("achates.spec")), StandardCharsets.UTF_8);
        for (int i = 0; i < lines.size(); i++) {
            String l = lines.get(i);
            if (l.startsWith("<!-- source: m2-") && l.endsWith(" -->")) {
                sources.put(l.substring("<!-- source: ".length(), l.length() - 4), block(lines, i + 1, lines.get(i + 1).equals("```text") ? "```text" : "```java"));
            } else if (l.startsWith("<!-- example: valid/m2-") && l.endsWith(" -->")) {
                examples.put(l.substring("<!-- example: valid/".length(), l.length() - 4), block(lines, i + 1, "```json"));
            }
        }
        assertEquals(examples.keySet(), sources.keySet());
        assertTrue(examples.size() >= 8, "the spec has eight m2 examples");
        int compared = 0;
        for (String name : examples.keySet()) {
            String source = sources.get(name);
            Map<String, byte[]> classes = source.startsWith(".class") ? Listing.assemble(source) : Compile.java("p.A", source);
            compared += compare(name, classes, IrReader.read(examples.get(name).getBytes(StandardCharsets.UTF_8)));
        }
        assertEquals(30, compared, "every method of the eight examples");
    }

    /**
     * The {@code m3-…} examples of section 11 (each from the source printed next to it, with every static method of the class as an entry):
     * arrays, the narrow types, the null tests, {@code void} and the Kotlin tests for {@code null}, written by the lifter and the structurer
     * byte for byte. {@code m3-kotlin} is compiled by {@code kotlinc} as {@code A.kt} (the document says so: {@code compiler: kotlinc}).
     */
    @Test
    void theM3ExamplesOfTheSpecAreWrittenByteForByte() throws Exception {
        Map<String, String> sources = new LinkedHashMap<>();
        Map<String, String> examples = new LinkedHashMap<>();
        List<String> lines = Files.readAllLines(Path.of(System.getProperty("achates.spec")), StandardCharsets.UTF_8);
        for (int i = 0; i < lines.size(); i++) {
            String l = lines.get(i);
            if (l.startsWith("<!-- source-m3: m3-") && l.endsWith(" -->")) {
                sources.put(l.substring("<!-- source-m3: ".length(), l.length() - 4), block(lines, i + 1, lines.get(i + 1).equals("```kotlin") ? "```kotlin" : "```java"));
            } else if (l.startsWith("<!-- example-m3: valid/m3-") && l.endsWith(" -->")) {
                examples.put(l.substring("<!-- example-m3: valid/".length(), l.length() - 4), block(lines, i + 1, "```json"));
            }
        }
        assertEquals(examples.keySet(), sources.keySet());
        assertEquals(7, examples.size(), "the spec has seven m3 examples");
        int compared = 0;
        for (String name : examples.keySet()) {
            Ir.Document want = IrReader.read(examples.get(name).getBytes(StandardCharsets.UTF_8));
            String compiler = want.methods().get(0).compiler().name();
            Map<String, byte[]> classes = compiler.equals("kotlinc") ? Compile.with("kotlinc", "A.kt", sources.get(name)) : Compile.java("p.A", sources.get(name));
            compared += compare(name, Compile.classPath(compiler, classes), want);
        }
        assertEquals(38, compared, "every method of the seven examples");
    }

    @ParameterizedTest
    @ValueSource(strings = {"Joins", "Loops2", "Switches", "Calls2", "Guards", "Divs", "Outlines"})
    void theReviewersJavaDocumentsAreWrittenByteForByte(String name) throws Exception {
        Path dir = reviewed();
        int compared = compare(name, Compile.java("review." + name, Files.readString(dir.resolve(name + ".java"))), expected(dir, name));
        assertTrue(compared >= 1, name + ": methods compared: " + compared);
    }

    @ParameterizedTest
    @ValueSource(strings = {"EcjLoop", "LoadBeforeStore", "Pop2AfterIntCall", "Refusals", "SharedExit", "StackJoin", "Threaded"})
    void theReviewersListingsAreWrittenByteForByte(String name) throws Exception {
        Path dir = reviewed();
        int compared = compare(name, Listing.assemble(Files.readString(dir.resolve(name + ".asm"))), changedByM3(name, expected(dir, name)));
        assertTrue(compared >= 1, name + ": methods compared: " + compared);
    }

    /**
     * The reviewer's documents are M2's, and M3 changes the answer for one method of them: {@code deadNotReported} has an {@code aconst_null}
     * that step 1 refused in M2 (so the unreachable code after it was not a reason) and that M3 translates (L22), so its reasons are those
     * of the {@code athrow} alone (section 7). The expected value is the text's; the reviewer's file is not edited (a finding in
     * {@code STATUS.md}).
     */
    private static Ir.Document changedByM3(String name, Ir.Document want) {
        if (!name.equals("Refusals")) {
            return want;
        }
        List<Ir.Method> methods = new ArrayList<>();
        int changed = 0;
        for (Ir.Method m : want.methods()) {
            if (m.id().equals("review.Refusals#deadNotReported(I)I")) {
                methods.add(new Ir.Refused(m.id(), m.compiler(), List.of(new Ir.Reason("UNSUPPORTED_INSN", java.util.Optional.of("athrow"), java.util.Optional.of(7), java.util.Optional.empty()))));
                changed++;
            } else {
                methods.add(m);
            }
        }
        assertEquals(1, changed, "the one method of Refusals that M3 changes");
        return new Ir.Document(methods);
    }

    private static Ir.Document expected(Path dir, String name) throws Exception {
        return IrReader.read(Files.readAllBytes(dir.resolve("expected").resolve(name + ".ir.json")));
    }

    /**
     * The whole run of the document's own ids ({@code Lifter.liftDocument}: the lifter's block form, the structurer, the closure of
     * 7.1 and the validation) written as text, against the expected document, method for method: the calls, the refusals of the
     * scan, the refusals of the structurer and the callers that these leave without a model. The number of methods compared.
     */
    private static int compare(String what, Map<String, byte[]> classes, Ir.Document want) throws Exception {
        return compare(what, ClassPath.ofClasses(classes), want);
    }

    private static int compare(String what, ClassPath classPath, Ir.Document want) throws Exception {
        List<String> ids = new ArrayList<>();
        want.methods().forEach(m -> ids.add(m.id()));
        Ir.Document got = Lifter.liftDocument(classPath, ids, want.methods().get(0).compiler(), false, Structurer::structure, Lifter.Dialect.M3);
        assertEquals(IrWriter.text(want), IrWriter.text(got), what);
        return want.methods().size();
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
