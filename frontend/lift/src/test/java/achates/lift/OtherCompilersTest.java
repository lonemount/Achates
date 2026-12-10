package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.spi.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * The lifter on the output of the two other compilers of the fixture build (M2-T2b): ECJ 3.46.100 and kotlinc 2.4.20, compiled through
 * {@code Compilers} as the build does. The Java sources of {@link BranchesTest}, {@link SwitchesTest} and {@link CallsTest} are compiled
 * with ECJ and every method is run in the block interpreter against the JVM, as for {@code javac}; the Kotlin counterparts are in
 * {@code src/test/resources/kotlin}. What the Kotlin classes hold that Java's do not has a test of its own: the facade class of the
 * top-level functions, {@code tailrec} (a loop whose header is the first instruction), the {@code nop} that kotlinc writes for a line
 * with no code ({@code Layouts.kt}: translated as no statement, L21), and the calls that {@code step} brings in ({@code Ranges.kt}).
 */
@Tag("fast")
class OtherCompilersTest {
    private static String resource(String name) {
        try (InputStream in = OtherCompilersTest.class.getResourceAsStream("/kotlin/" + name)) {
            return new String(in.readAllBytes(), StandardCharsets.UTF_8);
        } catch (IOException e) {
            throw new IllegalStateException(e);
        }
    }

    private static final Built ECJ_BRANCHES = Built.compile("ecj", "B.java", BranchesTest.SOURCE);
    private static final Built ECJ_SWITCHES = Built.compile("ecj", "W.java", SwitchesTest.SOURCE);
    private static final Built ECJ_CALLS = Built.compile("ecj", "C.java", CallsTest.SOURCE);
    private static final Built KOTLIN_BRANCHES = Built.compile("kotlinc", "Branches.kt", resource("Branches.kt"));
    private static final Built KOTLIN_CALLS = Built.compile("kotlinc", "Calls.kt", resource("Calls.kt"));
    private static final Built KOTLIN_LAYOUTS = Built.compile("kotlinc", "Layouts.kt", resource("Layouts.kt"));
    private static final Built KOTLIN_RANGES = Built.compile("kotlinc", "Ranges.kt", resource("Ranges.kt"));

    private static final int[] BRANCH_OPCODES = {Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE,
        Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE, Opcodes.LCMP, Opcodes.GOTO};

    private static Set<Integer> opcodes(Built built, String className) {
        ClassNode cn = new ClassNode();
        new ClassReader(built.classes().get(className)).accept(cn, 0);
        Set<Integer> seen = new HashSet<>();
        for (MethodNode mn : cn.methods) {
            for (AbstractInsnNode insn : mn.instructions) {
                seen.add(insn.getOpcode());
            }
        }
        return seen;
    }

    // ---- ECJ

    @Test
    void ecjWritesEveryBranchInstructionOfTheSubset() {
        Set<Integer> seen = opcodes(ECJ_BRANCHES, "p.B");
        for (int op : BRANCH_OPCODES) {
            assertTrue(seen.contains(op), "ecj wrote no " + Refusal.mnemonic(op));
        }
        Set<Integer> switches = opcodes(ECJ_SWITCHES, "p.W");
        assertTrue(switches.contains(Opcodes.TABLESWITCH) && switches.contains(Opcodes.LOOKUPSWITCH), "ecj wrote both switches: " + switches);
    }

    @Test
    void everyBranchMethodUnderEcjAgreesWithTheJvm() throws Exception {
        int runs = BlockLift.agreeAll(ECJ_BRANCHES, "p.B", 300);
        assertTrue(runs > 10_000, "runs: " + runs);
    }

    @Test
    void everySwitchMethodUnderEcjAgreesWithTheJvm() throws Exception {
        int runs = SwitchesTest.agreeEverySwitchMethod(ECJ_SWITCHES);
        assertTrue(runs > 3_000, "runs: " + runs);
    }

    @Test
    void everyCallUnderEcjAgreesWithTheJvmWithItsCallees() throws Exception {
        int runs = 0;
        for (String m : CallsTest.BOUNDED) {
            runs += BlockLift.agreeWithCalls(ECJ_CALLS, "p.C#" + m, 400);
        }
        assertTrue(runs > 5_000, "runs: " + runs);
    }

    /** ECJ puts the test of a loop at the bottom, after a {@code goto}; the loop's header is that test (13.2). */
    @Test
    void anEcjLoopHasItsTestAtTheBottomAndTheBodyIsReachedFromTheTest() throws Exception {
        BlockForm.Lifted m = BlockLift.lifted(ECJ_BRANCHES, "p.B#whileLoop(I)I");
        // 0: s := 1; k := (n & 31) -> goto 2 ; 1: the body, falling into 2 ; 2: the test -> branch 1 3 ; 3: return
        BlockForm.Block first = m.blocks().get(0);
        assertTrue(first.terminator() instanceof BlockForm.Goto g && g.target() > 1, BlockLift.show(m));
        BlockForm.Block test = m.blocks().get(((BlockForm.Goto) first.terminator()).target());
        assertTrue(test.terminator() instanceof BlockForm.Branch b && b.taken() == 1, BlockLift.show(m));
        // javac's layout of the same method has the test first and a goto last
        BlockForm.Lifted j = BlockLift.lifted(Built.javac(Compile.java("p.B", BranchesTest.SOURCE)), "p.B#whileLoop(I)I");
        assertFalse(BlockLift.show(m).equals(BlockLift.show(j)), "the two layouts differ");
    }

    /**
     * {@code while ((x = n * 2 - k) > 0)}: ECJ stores {@code x} in the test, which is after the body that reads it, and its
     * LocalVariableTable has an entry for {@code x} that starts before the body (A4's offsets and L5's name from the first store).
     */
    @Test
    void aLocalThatTheBodyReadsBeforeTheTestStoresItKeepsItsDebugNameUnderEcj() throws Exception {
        String source = """
                package p;
                public class E {
                    public static int bottomTest(int n, int kk) {
                        int k = kk & 31;
                        int s = 0;
                        int x;
                        while ((x = n * 2 - k) > 0) {
                            s += x;
                            k++;
                            if (k > 50) { break; }
                        }
                        return s + k;
                    }
                }
                """;
        Built ecj = Built.compile("ecj", "E.java", source);
        BlockForm.Lifted m = BlockLift.lifted(ecj, "p.E#bottomTest(II)I");
        assertTrue(m.locals().stream().anyMatch(l -> l.name().equals("x")), "x: " + m.locals());
        assertTrue(m.locals().stream().anyMatch(l -> l.name().equals("s")), "s: " + m.locals());
        BlockLift.agree(ecj, "p.E#bottomTest(II)I", 400);
        BlockLift.agree(Built.compile("javac", "E.java", source), "p.E#bottomTest(II)I", 400);
    }

    // ---- kotlinc

    @Test
    void kotlincWritesEveryBranchAndSwitchInstructionOfTheSubset() {
        Set<Integer> seen = opcodes(KOTLIN_BRANCHES, "p.BranchesKt");
        for (int op : BRANCH_OPCODES) {
            assertTrue(seen.contains(op), "kotlinc wrote no " + Refusal.mnemonic(op));
        }
        assertTrue(seen.contains(Opcodes.TABLESWITCH) && seen.contains(Opcodes.LOOKUPSWITCH), "kotlinc wrote both switches: " + seen);
    }

    @Test
    void everyKotlinBranchFunctionAgreesWithTheJvm() throws Exception {
        int runs = BlockLift.agreeAll(KOTLIN_BRANCHES, "p.BranchesKt", 300);
        assertTrue(runs > 15_000, "runs: " + runs);
    }

    @Test
    void everyKotlinCallAgreesWithTheJvmWithItsCallees() throws Exception {
        int runs = 0;
        for (String m : CallsTest.BOUNDED) {
            runs += BlockLift.agreeWithCalls(KOTLIN_CALLS, "p.CallsKt#" + m, 400);
        }
        for (String m : List.of("boundedTailSum(I)I", "callsTailGcd(II)I", "tailFlip(ZI)Z", "tailGcd(II)I")) {
            runs += BlockLift.agreeWithCalls(KOTLIN_CALLS, "p.CallsKt#" + m, 400);
        }
        assertTrue(runs > 5_000, "runs: " + runs);
    }

    @Test
    void aTailrecFunctionIsALoopAndHasNoCallOfItself() throws Exception {
        List<BlockForm.Method> run = BlockLift.closure(KOTLIN_CALLS, "p.CallsKt#tailSum(II)I");
        assertEquals(List.of("p.CallsKt#tailSum(II)I"), run.stream().map(BlockForm.Method::id).toList(), "the closure of tailSum is tailSum");
        BlockForm.Lifted m = (BlockForm.Lifted) run.get(0);
        // its first instruction is the loop's header: block 0 is a target of a back edge, with the parameters as the loop's variables
        boolean backEdgeToEntry = m.blocks().stream().anyMatch(b -> b.number() > 0 && b.terminator().arms().contains(0));
        assertTrue(backEdgeToEntry, BlockLift.show(m));
        assertTrue(m.blocks().stream().flatMap(b -> b.statements().stream()).noneMatch(c -> c instanceof Ir.CallStmt || c instanceof Ir.AssignCall), BlockLift.show(m));
    }

    @Test
    void aTailrecFunctionWithABooleanParameterHasTheEntryBlockBeforeItsLoop() throws Exception {
        BlockForm.Lifted m = BlockLift.lifted(KOTLIN_CALLS, "p.CallsKt#tailFlip(ZI)Z");
        // block 0 only copies the Z parameter (L9); the loop's header is block 1, which a back edge reaches
        assertEquals("p_1 := ofBool(p)", BlockLift.statements(m.blocks().get(0)).get(0), BlockLift.show(m));
        assertTrue(m.blocks().stream().anyMatch(b -> b.number() > 1 && b.terminator().arms().contains(1)), BlockLift.show(m));
        assertFalse(m.blocks().stream().anyMatch(b -> b.number() > 0 && b.terminator().arms().contains(0)), "nothing jumps to the entry block: " + BlockLift.show(m));
    }

    @Test
    void mutualRecursionInKotlinIsOneClosure() throws Exception {
        List<BlockForm.Method> run = BlockLift.closure(KOTLIN_CALLS, "p.CallsKt#even(I)Z");
        assertEquals(List.of("p.CallsKt#even(I)Z", "p.CallsKt#odd(I)Z"), run.stream().map(BlockForm.Method::id).toList());
        assertTrue(run.stream().allMatch(m -> m instanceof BlockForm.Lifted));
    }

    // ---- the nop that kotlinc writes

    /** The offsets of the {@code nop}s of each method of the class, from {@code javap -c -p}. */
    private static Map<String, List<Integer>> nopOffsets(Built built, String className, Path dir) throws IOException {
        for (Map.Entry<String, byte[]> e : built.classes().entrySet()) {
            Path f = dir.resolve(e.getKey().replace('.', '/') + ".class");
            Files.createDirectories(f.getParent());
            Files.write(f, e.getValue());
        }
        StringWriter out = new StringWriter();
        PrintWriter pw = new PrintWriter(out);
        int rc = ToolProvider.findFirst("javap").orElseThrow().run(pw, pw, "-c", "-p", "-cp", dir.toString(), className);
        assertEquals(0, rc, out.toString());
        Pattern header = Pattern.compile("^  (?:[a-z]+ )*[\\w<>$]+ (\\w+)\\((.*)\\);$");
        Pattern nop = Pattern.compile("^\\s+(\\d+): nop\\s*$");
        Map<String, List<Integer>> result = new java.util.LinkedHashMap<>();
        String current = null;
        for (String line : out.toString().split("\n")) {
            Matcher h = header.matcher(line);
            if (h.matches()) {
                current = h.group(1);
                result.put(current, new ArrayList<>());
                continue;
            }
            Matcher n = nop.matcher(line);
            if (n.matches() && current != null) {
                result.get(current).add(Integer.parseInt(n.group(1)));
            }
        }
        return result;
    }

    /**
     * docs/ir-spec.md L21: {@code nop} has no statement. Every method of {@code Layouts.kt} holds at least one (the offsets are
     * {@code javap}'s), and is lifted, agrees with the JVM, and has the statements, the locals and the lines of the same method with
     * its {@code nop}s taken out of the class file ({@link Nops}); the blocks of the two differ only by the blocks that a {@code nop}
     * alone makes, which have no statement.
     */
    @Test
    void everyLayoutInWhichKotlincWritesANopIsLiftedAndTheNopHasNoStatement(@TempDir Path dir) throws Exception {
        Map<String, List<Integer>> nops = nopOffsets(KOTLIN_LAYOUTS, "p.LayoutsKt", dir);
        Built stripped = Nops.strip(KOTLIN_LAYOUTS);
        for (List<Integer> offsets : nopOffsets(stripped, "p.LayoutsKt", dir.resolve("stripped")).values()) {
            assertEquals(List.of(), offsets, "the helper takes every nop out");
        }
        int lifted = 0;
        for (Lifter.MethodInfo m : Lifter.methods(KOTLIN_LAYOUTS.classPath(), "p.LayoutsKt")) {
            if (!m.isStatic() || m.isSyntheticOrBridge() || m.id().contains("#<")) {
                continue;
            }
            String name = m.id().substring(m.id().indexOf('#') + 1, m.id().indexOf('('));
            List<Integer> at = nops.get(name);
            if (name.equals("twice")) {
                assertEquals(List.of(), at, "the inline helper has no nop: " + name);
                continue;
            }
            assertFalse(at.isEmpty(), name + ": the file says kotlinc writes a nop here, and it does not");
            BlockForm.Lifted with = BlockLift.lifted(KOTLIN_LAYOUTS, m.id());
            BlockForm.Lifted without = BlockLift.lifted(stripped, m.id());
            assertEquals(allStatements(without), allStatements(with), name + ": the same statements, with the same lines");
            assertEquals(without.locals(), with.locals(), name);
            assertEquals(without.params(), with.params(), name);
            assertTrue(with.blocks().size() >= without.blocks().size(), name);
            for (BlockForm.Block b : with.blocks()) {
                assertTrue(b.line().isPresent(), name + ": a block that a nop starts has the nop's line, and every line of the file has one");
            }
            assertTrue(BlockLift.agree(KOTLIN_LAYOUTS, m.id(), 300) > 0, name);
            lifted++;
        }
        assertTrue(lifted >= 16, "layouts: " + lifted);
    }

    private static List<Ir.Code> allStatements(BlockForm.Lifted m) {
        return m.blocks().stream().flatMap(b -> b.statements().stream()).toList();
    }

    /**
     * {@code while (true)} with its brace alone on the line: the header of the loop is the block that starts at the {@code nop}, and that block has
     * the offset of the {@code nop} and the line of the brace (L21); the statements after it have their own lines.
     */
    @Test
    void theHeaderOfAWhileTrueOnItsOwnLineStartsAtTheNopWithTheLineOfTheBrace(@TempDir Path dir) throws Exception {
        int nop = nopOffsets(KOTLIN_LAYOUTS, "p.LayoutsKt", dir).get("whileTrueOwnLine").get(0);
        List<String> source = resource("Layouts.kt").lines().toList();
        int brace = source.indexOf("    while (true) {") + 1;
        assertTrue(brace > 0);
        BlockForm.Lifted m = BlockLift.lifted(KOTLIN_LAYOUTS, "p.LayoutsKt#whileTrueOwnLine(I)I");
        BlockForm.Block header = m.blocks().stream().filter(b -> b.at() == nop).findFirst().orElseThrow(() -> new AssertionError(BlockLift.show(m)));
        assertEquals(java.util.Optional.of(brace), header.line(), BlockLift.show(m));
        assertEquals(java.util.Optional.of(brace + 1), ((Ir.Assign) header.statements().get(0)).line(), "s += i is on the next line");
        assertTrue(m.blocks().stream().anyMatch(b -> b.number() >= header.number() && b.terminator().arms().contains(header.number())), "a back edge reaches it: " + BlockLift.show(m));
    }

    /** The same logic with a line of code on every line (the Kotlin of frontend/structure's Shapes.kt) has no nop and is lifted. */
    @Test
    void theSameLogicWithCodeOnEveryLineHasNoNop() throws Exception {
        String source = """
                package p
                fun whileTrue(n: Int): Int {
                    var s = 0
                    var i = 0
                    while (true) { s += i
                        i++
                        if (i > (n and 15)) {
                            break
                        }
                    }
                    return s
                }
                fun noSubject(a: Int, b: Int): Int = when { a < 0 -> -1
                    a == b -> 0
                    else -> 1
                }
                """;
        Built built = Built.compile("kotlinc", "OneLine.kt", source);
        BlockLift.agree(built, "p.OneLineKt#whileTrue(I)I", 300);
        BlockLift.agree(built, "p.OneLineKt#noSubject(II)I", 300);
    }

    // ---- ranges and what they call

    @Test
    void aStepRangeCallsTheLibraryAndIsRefusedAsAnUnknownCalleeAlone() throws Exception {
        String progression = "kotlin.internal.ProgressionUtilKt#getProgressionLastElement(III)I";
        List<BlockForm.Method> run = BlockLift.closure(KOTLIN_RANGES, "p.RangesKt#stepClosed(I)I");
        // the closure follows the call into the library jar on the class path: the callee has a record, and so have the two helpers it
        // calls (differenceModulo and mod: plain int functions that are lifted). The callee itself is refused (`new`, `ldc`, `invokespecial`
        // and `athrow` for its zero stride; its `nop` is translated, L21), so the caller has no model
        assertEquals(List.of("kotlin.internal.ProgressionUtilKt#differenceModulo(III)I", progression, "kotlin.internal.ProgressionUtilKt#mod(II)I", "p.RangesKt#stepClosed(I)I"),
                run.stream().map(BlockForm.Method::id).sorted(MethodIds::compareUtf8).toList());
        assertTrue(BlockLift.of(run, "kotlin.internal.ProgressionUtilKt#mod(II)I") instanceof BlockForm.Lifted);
        assertEquals(List.of("UNKNOWN_EXTERNAL:" + progression + "@7"), BlockLift.reasonsOf(run, "p.RangesKt#stepClosed(I)I"));
        assertEquals(List.of("UNSUPPORTED_INSN:new@50", "UNSUPPORTED_INSN:ldc@54", "UNSUPPORTED_INSN:invokespecial@56", "UNSUPPORTED_INSN:athrow@59"), BlockLift.reasonsOf(run, progression));
        // without the closure the callee is not in the run, so it has no model either
        assertEquals(List.of("UNKNOWN_EXTERNAL:" + progression + "@7"), BlockLift.reasons(KOTLIN_RANGES, "p.RangesKt#stepClosed(I)I"));
        assertEquals(List.of("UNKNOWN_EXTERNAL:kotlin.internal.ProgressionUtilKt#getProgressionLastElement(JJJ)J@10"), BlockLift.reasons(KOTLIN_RANGES, "p.RangesKt#stepLong(J)J"));
    }

    @Test
    void untilStepAndAVariableStrideAreRefusedForTheirReferences() throws Exception {
        List<String> untilStep = BlockLift.reasons(KOTLIN_RANGES, "p.RangesKt#untilStep(I)I");
        // RangesKt.until and step return references: callees with no model, and the objects they return are what the rest refuses
        assertTrue(untilStep.contains("UNKNOWN_EXTERNAL:kotlin.ranges.RangesKt#until(II)Lkotlin/ranges/IntRange;@4"), untilStep.toString());
        assertTrue(untilStep.stream().anyMatch(r -> r.startsWith("UNKNOWN_EXTERNAL:kotlin.ranges.RangesKt#step(")), untilStep.toString());
        assertTrue(untilStep.contains("UNSUPPORTED_INSN:checkcast@7"), untilStep.toString());
        assertTrue(untilStep.stream().anyMatch(r -> r.startsWith("UNSUPPORTED_INSN:invokevirtual")), untilStep.toString());
        List<String> variable = BlockLift.reasons(KOTLIN_RANGES, "p.RangesKt#stepVariable(II)I");
        assertTrue(variable.stream().anyMatch(r -> r.startsWith("INVOKEDYNAMIC")), variable.toString());
        assertTrue(variable.stream().anyMatch(r -> r.startsWith("UNSUPPORTED_INSN:new")), variable.toString());
    }

    @Test
    void membershipInARangeIsTwoComparisonsAndNoCall() throws Exception {
        for (String id : List.of("inRange(I)I", "notInRange(I)I", "inLongRange(J)I")) {
            BlockLift.agree(KOTLIN_RANGES, "p.RangesKt#" + id, 300);
        }
        for (String id : List.of("p.RangesKt#inRange(I)I", "p.RangesKt#notInRange(I)I")) {
            BlockForm.Lifted m = BlockLift.lifted(KOTLIN_RANGES, id);
            assertTrue(m.blocks().stream().flatMap(b -> b.statements().stream()).noneMatch(c -> c instanceof Ir.CallStmt || c instanceof Ir.AssignCall), id);
        }
    }

    // ---- names and lines of what kotlinc writes

    @Test
    void theLocalsOfAnInlineCallAreNamedLegallyAndTheFunctionAgreesWithTheJvm() throws Exception {
        String source = """
                package p
                fun inl(n: Int): Int {
                    var s = 0
                    repeat(n and 7) { s += it }
                    return s
                }
                inline fun twice(x: Int) = x * 2 + 1
                fun inl2(n: Int): Int = twice(n) + twice(n + 1)
                """;
        Built built = Built.compile("kotlinc", "Inl.kt", source);
        for (String id : List.of("p.InlKt#inl(I)I", "p.InlKt#inl2(I)I")) {
            BlockForm.Lifted m = BlockLift.lifted(built, id); // BlockCheck: names match [A-Za-z_][A-Za-z0-9_]* and are unique
            BlockLift.agree(built, id, 300);
            // kotlinc's `$i$f$repeat`, `$i$a$-repeat-InlKt$inl$1` and `$i$f$twice` are locals with a `$` and a `-`: 2.5 sanitizes each to `_`
            for (Ir.Local l : m.locals()) {
                assertTrue(l.name().matches("[A-Za-z_][A-Za-z0-9_]*"), l.name());
            }
        }
    }

    @Test
    void everyBlockOfAKotlinFunctionHasALineExceptTheEntryBlockAMethodMayAdd() throws Exception {
        BlockForm.Lifted m = BlockLift.lifted(KOTLIN_BRANCHES, "p.BranchesKt#manyReturns(II)I");
        int previous = -1;
        for (BlockForm.Block b : m.blocks()) {
            assertTrue(b.at() > previous, "ascending offsets: block " + b.number());
            previous = b.at();
            assertTrue(b.line().isPresent(), "kotlinc wrote a line for block " + b.number());
        }
    }
}
