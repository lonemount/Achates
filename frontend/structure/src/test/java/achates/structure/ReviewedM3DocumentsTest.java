package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assumptions.assumeTrue;

import achates.ir.Ir;
import achates.ir.IrReader;
import achates.ir.IrWriter;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.TestFactory;
import org.junit.jupiter.api.DynamicTest;

/**
 * The lifter and the structurer write the documents of the M3-T1a reviewer (tests/fixtures/review/M3-T1a) byte for byte: the Java
 * fixtures and programs with {@code javac} and with {@code ecj}, the assembler listings, and the Kotlin one with {@code kotlinc}, each
 * against {@code expected/<compiler>/<Name>.ir.json}. Those documents were written by a lifter and a structurer that the author wrote
 * from sections 6, 7 and 13 alone (the kit of {@code docs/notes/ir-spec-check-m3.md}); this lifter is a second reading, and the
 * documents carry the refusals of section 7's new rows, the null entries of L22, the three Kotlin calls of L29 and the arrays through a
 * join. Every method of every document is compared, as the entries of {@code Lifter.liftDocument} without the closure.
 */
@Tag("fast")
class ReviewedM3DocumentsTest {
    private static final String PROPERTY = "achates.structure.reviewed.m3";

    private record Case(String compiler, String name, Path source) {}

    private static Path reviewed() {
        Path dir = Path.of(System.getProperty(PROPERTY));
        assumeTrue(Files.isDirectory(dir), dir + " is absent: the reviewer's documents are not compared");
        return dir;
    }

    private static List<Case> cases(Path dir) throws IOException {
        List<Case> out = new ArrayList<>();
        List<Path> files = new ArrayList<>();
        for (Path d : List.of(dir, dir.resolve("programs"))) {
            if (Files.isDirectory(d)) {
                try (Stream<Path> list = Files.list(d)) {
                    files.addAll(list.filter(Files::isRegularFile).sorted().toList());
                }
            }
        }
        for (Path f : files) {
            String file = f.getFileName().toString();
            if (file.lastIndexOf('.') < 0) {
                continue; // `reads`, the set's declaration of what it reads
            }
            String name = file.substring(0, file.lastIndexOf('.'));
            if (file.endsWith(".java")) {
                for (String compiler : List.of("javac", "ecj")) {
                    if (Files.exists(dir.resolve("expected").resolve(compiler).resolve(name + ".ir.json"))) {
                        out.add(new Case(compiler, name, f));
                    }
                }
            } else if (file.endsWith(".asm")) {
                out.add(new Case("assembler", name, f));
            } else if (file.endsWith(".kt")) {
                out.add(new Case("kotlinc", name, f));
            }
        }
        return out;
    }

    @TestFactory
    List<DynamicTest> everyDocumentOfTheReviewerIsWrittenByteForByte() throws Exception {
        Path dir = reviewed();
        List<Case> cases = cases(dir);
        assertTrue(cases.size() >= 30, "the set has javac and ecj documents for 14 fixtures, 6 listings and the Kotlin file: " + cases.size());
        List<DynamicTest> out = new ArrayList<>();
        for (Case c : cases) {
            out.add(DynamicTest.dynamicTest(c.compiler() + "/" + c.name(), () -> check(dir, c)));
        }
        return out;
    }

    /**
     * The methods that the documents lift agree with the JVM (the same programs as above, now by meaning and not by bytes): each lifted
     * method of each document runs in the interpreters of this module as it runs on the JVM, on {@code null}, empty, short and aliased
     * arrays and the edge values of its other parameters ({@link ArrayChecks}). The listings run too: they are verifiable classes of version 52.
     * Deep tier (about 10 s of its own): {@code make t0} runs the byte-for-byte comparison above and {@code ArraysPipelineTest}.
     */
    @Tag("deep")
    @TestFactory
    List<DynamicTest> everyLiftedMethodOfTheReviewerAgreesWithTheJvm() throws Exception {
        return agreeWithTheJvm(300, 30_000);
    }

    private static List<DynamicTest> agreeWithTheJvm(int cap, int minimumRuns) throws Exception {
        Path dir = reviewed();
        List<DynamicTest> out = new ArrayList<>();
        ArrayChecks.resetCounts();
        for (Case c : cases(dir)) {
            out.add(DynamicTest.dynamicTest(c.compiler() + "/" + c.name(), () -> {
                Ir.Document want = expected(dir, c);
                String source = Files.readString(c.source());
                Map<String, byte[]> classes = compiled(c, source);
                String compiler = c.compiler().equals("assembler") ? (c.name().equals("Intrinsics") ? "kotlinc" : "javac") : c.compiler();
                Pipeline.Built built = new Pipeline.Built(c.compiler(), want.methods().get(0).compiler(), classes, Compile.classPath(compiler, classes));
                Map<String, Map<String, long[]>> bounds = headerBounds(source);
                for (Ir.Method m : want.methods()) {
                    if (m instanceof Ir.Lifted) {
                        String selector = m.id().substring(m.id().indexOf('#') + 1);
                        assertTrue(ArrayChecks.sameAsJvm(built, m.id(), cap, bounds.getOrDefault(selector, Map.of())) != null,
                                m.id() + " is lifted in the document and refused now");
                    }
                }
            }));
        }
        out.add(DynamicTest.dynamicTest("most runs end within the interpreter's budget", () -> {
            assertTrue(ArrayChecks.runs > minimumRuns, "runs: " + ArrayChecks.runs);
            assertTrue(ArrayChecks.inconclusive * 20 < ArrayChecks.runs + ArrayChecks.inconclusive,
                    "runs past the interpreter's budget: " + ArrayChecks.inconclusive + " of " + (ArrayChecks.runs + ArrayChecks.inconclusive));
        }));
        return out;
    }

    /**
     * The {@code bound:} lines of a header (docs/fixture-format.md 9.2), by the selector of the {@code method:} line that they follow:
     * {@code // bound: n in -3..40, m in 0..1} is {@code n -> {-3, 40}}, {@code m -> {0, 1}}.
     */
    static Map<String, Map<String, long[]>> headerBounds(String source) {
        Map<String, Map<String, long[]>> out = new java.util.HashMap<>();
        String selector = null;
        for (String line : source.split("\n")) {
            if (!line.startsWith("//") && !line.isBlank()) {
                break;
            }
            if (line.startsWith("// method: ")) {
                selector = line.substring("// method: ".length()).trim();
            } else if (line.startsWith("// bound: ") && selector != null) {
                for (String entry : line.substring("// bound: ".length()).split(",")) {
                    String[] parts = entry.trim().split(" in |\\.\\.");
                    out.computeIfAbsent(selector, k -> new java.util.HashMap<>()).put(parts[0], new long[] {Long.parseLong(parts[1]), Long.parseLong(parts[2])});
                }
            }
        }
        return out;
    }

    /** The classes of a case, compiled once for the tests of this class (the Kotlin compile alone takes seconds). */
    private static final Map<String, Map<String, byte[]>> COMPILED = new java.util.concurrent.ConcurrentHashMap<>();

    private static Map<String, byte[]> compiled(Case c, String source) {
        return COMPILED.computeIfAbsent(c.compiler() + "/" + c.name(), k -> switch (c.compiler()) {
            case "assembler" -> Listing.assemble(source);
            case "kotlinc" -> Compile.with("kotlinc", c.name() + ".kt", source);
            case "javac" -> Compile.java("review." + c.name(), source);
            default -> Compile.with(c.compiler(), c.name() + ".java", source);
        });
    }

    private static void check(Path dir, Case c) throws Exception {
        String source = Files.readString(c.source());
        Ir.Document want = expected(dir, c);
        Map<String, byte[]> classes = compiled(c, source);
        List<String> ids = new ArrayList<>();
        want.methods().forEach(m -> ids.add(m.id()));
        Ir.Document got = Lifter.liftDocument(Compile.classPath(c.compiler().equals("assembler") ? (c.name().equals("Intrinsics") ? "kotlinc" : "javac") : c.compiler(), classes), ids,
                want.methods().get(0).compiler(), false, Structurer::structure, Lifter.Dialect.M3);
        assertEquals(IrWriter.text(want), IrWriter.text(got), c.compiler() + "/" + c.name());
    }

    /**
     * Explicit amendments of the M3 oracle by 6a/KN5 and L29/N7. The reviewer owns its historical kit documents;
     * these module expectations add exactly five nullable parameters and the one adopted signature, with no ignored bytes
     * and no flags or bodies inferred from the production lifter/metadata reader. The review step decides the kit's own pins.
     */
    private static Ir.Document expected(Path dir, Case c) throws Exception {
        Ir.Document old = IrReader.read(Files.readAllBytes(dir.resolve("expected").resolve(c.compiler()).resolve(c.name() + ".ir.json")));
        if (!c.name().equals("Intrinsics")) { return old; }
        Set<String> nullable = c.compiler().equals("kotlinc") ? Set.of(
                "review.IntrinsicsKt#size([I)I", "review.IntrinsicsKt#maybe([I)I", "review.IntrinsicsKt#firstOrNull([I)I",
                "review.IntrinsicsKt#whenNull([I)I", "review.IntrinsicsKt#letSize([I)I") : Set.of();
        List<Ir.Method> methods = new ArrayList<>();
        int amended = 0;
        for (Ir.Method m : old.methods()) {
            if (nullable.contains(m.id())) {
                Ir.Lifted l = org.junit.jupiter.api.Assertions.assertInstanceOf(Ir.Lifted.class, m);
                methods.add(new Ir.Lifted(l.id(), l.compiler(), List.of(new Ir.Param("a", Ir.Type.valueOf("[I"), true, false)),
                        l.ret(), l.locals(), l.code(), l.outlines()));
                amended++;
            } else if (c.compiler().equals("assembler") && m.id().equals("review.Intrinsics#ktTwoArg([I)I")) {
                methods.add(new Ir.Lifted(m.id(), Ir.Compiler.assembler, List.of(new Ir.Param("p0", Ir.Type.valueOf("[I"), false, false)),
                        new Ir.Ret(Ir.Type.I, false, false), List.of(), List.of(
                                new Ir.CheckNonNull(new Ir.LocalPlace("p0"), Optional.empty()),
                                new Ir.Return(new Ir.Const(Ir.Type.I, "1"), Optional.empty()))));
                amended++;
            } else {
                methods.add(m);
            }
        }
        assertEquals(c.compiler().equals("kotlinc") ? 5 : c.compiler().equals("assembler") ? 1 : 0, amended);
        return new Ir.Document(methods, old.classes(), old.constants());
    }
}
