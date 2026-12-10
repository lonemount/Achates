package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assumptions.assumeTrue;

import achates.ir.Ir;
import achates.ir.IrReader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/**
 * The lifter's blocks are the statements of documents that were written before it. The structurer (M2-T2a) is not there yet, so
 * the block form cannot be compared byte for byte; but the structurer moves no statement (13.8, section 5 rule 7), so what the
 * lifter writes is fixed by a structured document all the same, and this test reads it back out:
 * <ul>
 *   <li>the parameters, the return type and the set of locals are the document's (names and types: 2.5, L1, L3, L13, L15);
 *   <li>the statements of all the blocks, and those of all the arrays of the document, are the same multiset (every statement,
 *       with its {@code line}, once);
 *   <li>the statements of a block are one run of consecutive statements of one array, in order (13.4: a block's statements
 *       stand together, followed by the code of its terminator);
 *   <li>each branch of the block form is an {@code if} of the document with its condition or the negation (13.5), and each
 *       switch a {@code switch} with its selector, and there are no others.
 * </ul>
 * The documents are the {@code m2-…} examples of {@code docs/ir-spec.md} section 11 (each compiled from its printed source) and
 * the M2-T1a reviewer's ({@code tests/fixtures/review/M2-T1a}: the Java files compiled with {@code javac}, the listings assembled
 * by {@link Listing}). Every method is compared, calls included (M2-T1e), with the run of the document's own ids (7.1).
 */
@Tag("fast")
class ExpectedDocumentsTest {
    private static final Path REVIEWED = Path.of(System.getProperty("achates.lift.reviewed.m2"));

    /**
     * The reviewer's directory is in the repository, so these tests run in every gate. The two tests that read it are skipped, and
     * say so, when it is absent: a scratch copy that leaves it out (a commit on a branch that cannot yet build or model every
     * fixture of it) still runs the rest.
     */
    private static void reviewedDirectoryIsThere() {
        assumeTrue(Files.isDirectory(REVIEWED), REVIEWED + " is absent: the reviewer's documents are not compared");
    }

    @Test
    void theM2ExamplesOfTheSpecAreWhatTheBlocksAreMadeOf() throws Exception {
        Map<String, String> sources = new LinkedHashMap<>();
        Map<String, String> examples = new LinkedHashMap<>();
        List<String> lines = Files.readAllLines(Path.of(System.getProperty("achates.spec")), StandardCharsets.UTF_8);
        for (int i = 0; i < lines.size(); i++) {
            String l = lines.get(i);
            if (l.startsWith("<!-- source: m2-") && l.endsWith(" -->")) {
                // Java source, or (m2-irreducible) an assembler listing
                sources.put(l.substring("<!-- source: ".length(), l.length() - 4), block(lines, i + 1, lines.get(i + 1).equals("```text") ? "```text" : "```java"));
            } else if (l.startsWith("<!-- example: valid/m2-") && l.endsWith(" -->")) {
                examples.put(l.substring("<!-- example: valid/".length(), l.length() - 4), block(lines, i + 1, "```json"));
            }
        }
        assertEquals(sources.keySet(), examples.keySet());
        assertTrue(examples.size() >= 8, "the spec has eight m2 examples");
        int compared = 0;
        for (String name : examples.keySet()) {
            String source = sources.get(name);
            Map<String, byte[]> classes = source.startsWith(".class") ? Listing.assemble(source) : Compile.java("p.A", source);
            compared += compare(name, classes, IrReader.read(examples.get(name).getBytes(StandardCharsets.UTF_8)));
        }
        assertTrue(compared >= 20, "methods compared: " + compared);
    }

    @ParameterizedTest
    @ValueSource(strings = {"Joins", "Loops2", "Switches", "Calls2", "Guards", "Divs", "Outlines"})
    void theReviewersJavaDocumentsAreWhatTheBlocksAreMadeOf(String name) throws Exception {
        reviewedDirectoryIsThere();
        String source = Files.readString(REVIEWED.resolve(name + ".java"));
        Ir.Document want = IrReader.read(Files.readAllBytes(REVIEWED.resolve("expected").resolve(name + ".ir.json")));
        int compared = compare(name, Compile.java("review." + name, source), want);
        assertTrue(compared >= 1, name + ": methods compared: " + compared);
    }

    @ParameterizedTest
    @ValueSource(strings = {"EcjLoop", "LoadBeforeStore", "Pop2AfterIntCall", "Refusals", "SharedExit", "StackJoin", "Threaded"})
    void theReviewersListingsAreWhatTheBlocksAreMadeOf(String name) throws Exception {
        reviewedDirectoryIsThere();
        Map<String, byte[]> classes = Listing.assemble(Files.readString(REVIEWED.resolve(name + ".asm")));
        Ir.Document want = IrReader.read(Files.readAllBytes(REVIEWED.resolve("expected").resolve(name + ".ir.json")));
        compare(name, classes, changedByM3(name, want));
    }

    /**
     * The reviewer's documents are M2's, and M3 changes the answer for one method of them: {@code deadNotReported} has an
     * {@code aconst_null} that step 1 refused in M2 (so the unreachable code after it was not a reason) and that M3 translates (L22), so
     * its reasons are those of the {@code athrow} alone (section 7, row "any other instruction that section 6's table does not
     * translate"). The expected value is the text's; the reviewer's file is not edited (a finding in {@code STATUS.md}).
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

    /** Lifts the methods of {@code want} into blocks and compares each with the document's method; the number compared. */
    private static int compare(String what, Map<String, byte[]> classes, Ir.Document want) throws Exception {
        List<String> ids = new ArrayList<>();
        want.methods().forEach(m -> ids.add(m.id()));
        List<BlockForm.Method> got = Lifter.liftBlocks(ClassPath.ofClasses(classes), ids, want.methods().get(0).compiler(), false, Lifter.Dialect.M3);
        assertEquals(ids, got.stream().map(BlockForm.Method::id).toList(), what);
        int compared = 0;
        for (int k = 0; k < ids.size(); k++) {
            Ir.Method w = want.methods().get(k);
            BlockForm.Method g = got.get(k);
            String id = what + ": " + w.id();
            switch (g) {
                case BlockForm.Refused r -> {
                    // the structurer's reason is not the lifter's; every other refusal, a call's included, is (7.1: the run is the ids)
                    assertTrue(w instanceof Ir.Refused, id + ": refused: " + r.record().reasons());
                    assertEquals(((Ir.Refused) w).reasons(), r.record().reasons(), id + ": the reasons");
                    compared++;
                }
                case BlockForm.Lifted l -> {
                    BlockCheck.assertSound(l);
                    if (w instanceof Ir.Refused wr) {
                        // the structurer's reason; the lifter has nothing to say about reducibility
                        assertEquals(List.of("IRREDUCIBLE_CFG"), wr.reasons().stream().map(Ir.Reason::code).toList(), id + ": the document refuses it, the lifter does not");
                    } else {
                        assertSameStatements(id, l, (Ir.Lifted) w);
                    }
                    compared++;
                }
            }
        }
        return compared;
    }

    private static void assertSameStatements(String id, BlockForm.Lifted got, Ir.Lifted want) {
        assertEquals(want.params(), got.params(), id + ": params");
        assertEquals(want.ret(), got.ret(), id + ": ret");
        assertEquals(java.util.Set.copyOf(want.locals()), java.util.Set.copyOf(got.locals()), id + ": locals");
        assertEquals(want.locals().size(), got.locals().size(), id + ": locals, no repeats");

        List<List<Ir.Code>> arrays = new ArrayList<>();
        collect(want.code(), arrays);
        want.outlines().forEach(o -> collect(o.body(), arrays));
        Map<Ir.Code, Integer> inDocument = new HashMap<>();
        List<Tested> conditions = new ArrayList<>();
        List<Tested> selectors = new ArrayList<>();
        for (List<Ir.Code> array : arrays) {
            for (Ir.Code c : array) {
                switch (c) {
                    case Ir.If i -> conditions.add(new Tested(i.cond(), i.line()));
                    case Ir.Switch s -> selectors.add(new Tested(s.selector(), s.line()));
                    case Ir.Assign a -> inDocument.merge(c, 1, Integer::sum);
                    case Ir.CheckDivisor d -> inDocument.merge(c, 1, Integer::sum);
                    case Ir.Return r -> inDocument.merge(c, 1, Integer::sum);
                    case Ir.CallStmt s -> inDocument.merge(c, 1, Integer::sum);
                    case Ir.AssignCall s -> inDocument.merge(c, 1, Integer::sum);
                    default -> { }
                }
            }
        }
        Map<Ir.Code, Integer> inBlocks = new HashMap<>();
        List<Tested> branches = new ArrayList<>();
        List<Tested> switches = new ArrayList<>();
        for (BlockForm.Block b : got.blocks()) {
            b.statements().forEach(c -> inBlocks.merge(c, 1, Integer::sum));
            if (!b.statements().isEmpty()) {
                boolean found = false;
                for (List<Ir.Code> array : arrays) {
                    found |= Collections.indexOfSubList(array, b.statements()) >= 0;
                }
                assertTrue(found, id + ": the statements of block " + b.number() + " are not one run of the document: " + BlockLift.statements(b));
            }
            switch (b.terminator()) {
                case BlockForm.Branch br -> branches.add(new Tested(br.cond(), br.line()));
                case BlockForm.Switch s -> switches.add(new Tested(s.selector(), s.line()));
                default -> { }
            }
        }
        assertEquals(inDocument, inBlocks, id + ": the statements");
        // 13.5: an if has the jump condition or its negation, whichever the rule picked, and the line of the instruction (L16)
        assertEquals(branches.size(), conditions.size(), id + ": branches and ifs");
        List<Tested> unmatched = new ArrayList<>(conditions);
        for (Tested t : branches) {
            Ir.Cond c = (Ir.Cond) t.node;
            Ir.Cond negation = c instanceof Ir.NullCmp n ? new Ir.NullCmp(n.op() == Ir.NullOp.isnull ? Ir.NullOp.notnull : Ir.NullOp.isnull, n.arg())
                    : new Ir.Cmp(((Ir.Cmp) c).op().negate(), ((Ir.Cmp) c).left(), ((Ir.Cmp) c).right());
            Tested negated = new Tested(negation, t.line);
            assertTrue(unmatched.remove(t) || unmatched.remove(negated), id + ": no if holds " + BlockLift.show(c) + " at line " + t.line);
        }
        assertEquals(selectors.size(), switches.size(), id + ": switches");
        List<Tested> selectorsLeft = new ArrayList<>(selectors);
        for (Tested t : switches) {
            assertTrue(selectorsLeft.remove(t), id + ": no switch on " + Lift.show((Ir.Expr) t.node) + " at line " + t.line);
        }
    }

    /** What an {@code if} or a {@code switch} tests, with its line: a {@code cmp} or a selector. */
    private record Tested(Object node, java.util.Optional<Integer> line) {}

    private static void collect(List<Ir.Code> array, List<List<Ir.Code>> arrays) {
        arrays.add(array);
        for (Ir.Code c : array) {
            switch (c) {
                case Ir.If i -> {
                    collect(i.then(), arrays);
                    collect(i.els(), arrays);
                }
                case Ir.Switch s -> {
                    s.cases().forEach(k -> collect(k.body(), arrays));
                    collect(s.dflt(), arrays);
                }
                case Ir.Loop l -> collect(l.body(), arrays);
                case Ir.Block b -> collect(b.body(), arrays);
                default -> { }
            }
        }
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
