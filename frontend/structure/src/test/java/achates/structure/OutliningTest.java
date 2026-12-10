package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.lift.BlockForm;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/**
 * Nesting beyond 32 levels is outlined, never refused (3.5, 13.6, decision "M2-plan" item 4). A ladder of {@code else if}s whose
 * arms all fall through to the join is the nest ({@code javac}'s own layout): each condition adds two levels. Judged against the
 * rule read literally ({@link LiteralOutline}) on the nest the structurer built before it cut, against the validator (V-NEST-1,
 * V-OUT-1, V-LBL-1), and by running it.
 */
@Tag("fast")
class OutliningTest {
    /**
     * {@code depth} conditions: block {@code i} tests and goes to its arm {@code depth + i} or on to the next; the last goes on to
     * the arm {@code 2 depth}; every arm goes to the join, {@code 2 depth + 1}, which returns.
     */
    static BlockForm.Lifted ladder(String id, int depth) {
        List<Forms.Spec> specs = new ArrayList<>();
        for (int i = 0; i < depth; i++) {
            specs.add(new Forms.Spec(new Forms.Br(Ir.CmpOp.icmpeq, i % 16, depth + i, i + 1 < depth ? i + 1 : 2 * depth)));
        }
        for (int i = 0; i <= depth; i++) {
            specs.add(new Forms.Spec(new Forms.Go(2 * depth + 1)));
        }
        specs.add(new Forms.Spec(new Forms.Exit()));
        return Forms.form(id, specs);
    }

    /** Every {@code outlined} statement is where 13.6 puts it and nothing else is cut: the literal rule on the inlined nest gives the method. */
    static void assertCutAsTheRuleSays(Ir.Lifted m) {
        LiteralOutline.Cut want = LiteralOutline.cut(LiteralOutline.inline(m));
        assertEquals(want.body(), m.code(), m.id() + ": body");
        assertEquals(want.outlines().size(), m.outlines().size(), m.id() + ": outlines");
        for (int i = 0; i < want.outlines().size(); i++) {
            assertEquals(i, m.outlines().get(i).id());
            assertEquals(want.outlines().get(i), m.outlines().get(i).body(), m.id() + ": outline " + i);
        }
    }

    @ParameterizedTest
    @ValueSource(ints = {1, 5, 15, 30, 31, 32, 33, 34, 40, 63, 64, 65, 100, 250})
    void aLadderIsCutAtTheLevelTheRuleSays(int depth) throws Exception {
        BlockForm.Lifted form = ladder("g.L#ladder" + depth + "(II)I", depth);
        Ir.Document doc = Structurer.structure(List.of(form)); // valid: V-NEST-1 holds
        Ir.Lifted m = assertInstanceOf(Ir.Lifted.class, doc.methods().get(0));
        assertCutAsTheRuleSays(m);
        GraphsTest.assertStatementsKept(form, m, "ladder " + depth);
        GraphsTest.assertSameProgram(form, m, "ladder " + depth);
        List<Ir.Code> uncut = LiteralOutline.inline(m);
        // an if at level k holds its else array at level k + 1, whose statements are the next block's statements and its if: the
        // nest has depth levels of ifs, so it needs no outline exactly when depth + 1 <= 32
        assertEquals(depth + 1, LiteralOutline.levels(uncut), "the nest the ladder builds");
        assertEquals(depth + 1 <= 32, m.outlines().isEmpty(), "outlines for a nest of " + (depth + 1));
    }

    @Test
    void outlinesAreIdsInTheOrderOfTheCutsAndAChainIsOneOutlinePerCut() throws Exception {
        Ir.Lifted m = assertInstanceOf(Ir.Lifted.class, Structurer.structure(ladder("g.L#chain(II)I", 200)));
        // 201 levels of nest: the body holds levels 1 to 32 and each outline 32 more but its first level, which is the
        // outlined statement's array: cuts happen at level 31 of each root, so the chain has ceil(201 / 31) - 1 outlines
        assertTrue(m.outlines().size() >= 6, "outlines: " + m.outlines().size());
        int next = 0;
        List<List<Ir.Code>> roots = new ArrayList<>();
        roots.add(m.code());
        m.outlines().forEach(o -> roots.add(o.body()));
        for (List<Ir.Code> root : roots) {
            List<List<Ir.Code>> arrays = new ArrayList<>();
            GraphsTest.collect(root, arrays);
            for (List<Ir.Code> a : arrays) {
                for (Ir.Code c : a) {
                    if (c instanceof Ir.Outlined o) {
                        assertEquals(next++, o.outline(), "the ids of the cuts ascend in the order the roots are walked");
                    }
                }
            }
        }
        assertEquals(m.outlines().size(), next);
    }

    @Test
    void aSourceElseIfChainLongerThanTheBoundIsOutlinedAndRunsLikeTheJvm() throws Exception {
        StringBuilder src = new StringBuilder("package p;\npublic class Chain {\n  static int chain(int a) {\n    int r;\n");
        int arms = 70;
        for (int i = 0; i < arms; i++) {
            src.append(i == 0 ? "    if" : "    else if").append(" (a == ").append(i * 3).append(") { r = ").append(i + 100).append("; }\n");
        }
        src.append("    else { r = -1; }\n    return r * 2;\n  }\n}\n");
        Map<String, byte[]> classes = Compile.java("p.Chain", src.toString());
        Ir.Lifted m = Checks.sameAsJvm(classes, "p.Chain#chain(I)I", 400);
        assertTrue(!m.outlines().isEmpty(), "an else-if chain of " + arms + " arms is deeper than 32 levels");
        assertCutAsTheRuleSays(m);
    }

    @Test
    void deeplyNestedLoopsAreOutlinedToo() throws Exception {
        StringBuilder src = new StringBuilder("package p;\npublic class Deep {\n  static int deep(int a) {\n    int s = 0;\n");
        int depth = 45;
        for (int i = 0; i < depth; i++) {
            src.append("    ".repeat(i + 1)).append("for (int i").append(i).append(" = 0; i").append(i).append(" < 1; i").append(i).append("++) {\n");
        }
        src.append("      s += a + 1;\n      if (s > 1000) { break; }\n");
        for (int i = depth - 1; i >= 0; i--) {
            src.append("    ".repeat(i + 1)).append("}\n");
        }
        src.append("    return s;\n  }\n}\n");
        Map<String, byte[]> classes = Compile.java("p.Deep", src.toString());
        Ir.Lifted m = Checks.sameAsJvm(classes, "p.Deep#deep(I)I", 200);
        assertTrue(!m.outlines().isEmpty(), "45 nested loops are deeper than 32 levels");
        assertCutAsTheRuleSays(m);
    }

    /** The else-if chain and the nest of loops of the two tests above, in the source of ECJ's language and in Kotlin's (M2-T2b). */
    @Test
    void theSameChainAndNestUnderEcjAreOutlinedAndRunLikeTheJvm() throws Exception {
        StringBuilder chain = new StringBuilder("package p;\npublic class Chain {\n  static int chain(int a) {\n    int r;\n");
        for (int i = 0; i < 70; i++) {
            chain.append(i == 0 ? "    if" : "    else if").append(" (a == ").append(i * 3).append(") { r = ").append(i + 100).append("; }\n");
        }
        chain.append("    else { r = -1; }\n    return r * 2;\n  }\n}\n");
        Pipeline.Built ecj = Pipeline.Built.compile("ecj", "Chain.java", chain.toString());
        Ir.Lifted m = Checks.sameAsJvm(ecj, "p.Chain#chain(I)I", 400);
        assertTrue(!m.outlines().isEmpty(), "an else-if chain of 70 arms is deeper than 32 levels");
        assertCutAsTheRuleSays(m);
        StringBuilder nest = new StringBuilder("package p;\npublic class Deep {\n  static int deep(int a) {\n    int s = 0;\n");
        for (int i = 0; i < 45; i++) {
            nest.append("    ".repeat(i + 1)).append("for (int i").append(i).append(" = 0; i").append(i).append(" < 1; i").append(i).append("++) {\n");
        }
        nest.append("      s += a + 1;\n      if (s > 1000) { break; }\n");
        for (int i = 44; i >= 0; i--) {
            nest.append("    ".repeat(i + 1)).append("}\n");
        }
        nest.append("    return s;\n  }\n}\n");
        Ir.Lifted d = Checks.sameAsJvm(Pipeline.Built.compile("ecj", "Deep.java", nest.toString()), "p.Deep#deep(I)I", 200);
        assertTrue(!d.outlines().isEmpty(), "45 nested loops are deeper than 32 levels");
        assertCutAsTheRuleSays(d);
    }

    /** In the deep tier with the Kotlin nest below: two more kotlinc compiles cost what a 60-second {@code make t0} cannot spare. */
    @Test
    @Tag("deep")
    void theSameChainAndAWhenOfRangesInKotlinAreOutlinedAndRunLikeTheJvm() throws Exception {
        // kotlinc turns a chain of `a == constant` into one lookupswitch, so the arms test `a < constant`, which stay a chain
        StringBuilder chain = new StringBuilder("package p\nfun chain(a: Int): Int {\n    val r: Int\n");
        for (int i = 0; i < 70; i++) {
            chain.append(i == 0 ? "    if" : "    else if").append(" (a < ").append(i * 3 - 100).append(") { r = ").append(i + 100).append(" }\n");
        }
        chain.append("    else { r = -1 }\n    return r * 2\n}\n");
        Ir.Lifted m = Checks.sameAsJvm(Pipeline.Built.compile("kotlinc", "Chain.kt", chain.toString()), "p.ChainKt#chain(I)I", 400);
        assertTrue(!m.outlines().isEmpty(), "an else-if chain of 70 arms is deeper than 32 levels");
        assertCutAsTheRuleSays(m);

        // a `when` over ranges: each arm builds a 0 or 1 from two comparisons and tests it, one level deeper than the arm before
        StringBuilder ranges = new StringBuilder("package p\nfun ranges(a: Int): Int =\n    when (a) {\n");
        for (int i = 0; i < 40; i++) {
            ranges.append("        in ").append(i * 10).append("..").append(i * 10 + 9).append(" -> ").append(i + 1).append('\n');
        }
        ranges.append("        else -> 0\n    }\n");
        Ir.Lifted r = Checks.sameAsJvm(Pipeline.Built.compile("kotlinc", "Ranges.kt", ranges.toString()), "p.RangesKt#ranges(I)I", 400);
        assertTrue(!r.outlines().isEmpty(), "a when of 40 ranges is deeper than 32 levels");
        assertCutAsTheRuleSays(r);
    }

    /** 45 nested loops in Kotlin: kotlinc takes seconds to compile them, so this is in the deep tier. */
    @Test
    @Tag("deep")
    void aNestOfKotlinLoopsIsOutlinedAndRunsLikeTheJvm() throws Exception {
        StringBuilder nest = new StringBuilder("package p\nfun deep(a: Int): Int {\n    var s = 0\n");
        for (int i = 0; i < 45; i++) {
            nest.append("    ".repeat(i + 1)).append("for (i").append(i).append(" in 0 until 1) {\n");
        }
        nest.append("      s += a + 1\n      if (s > 1000) { break }\n");
        for (int i = 44; i >= 0; i--) {
            nest.append("    ".repeat(i + 1)).append("}\n");
        }
        nest.append("    return s\n}\n");
        Ir.Lifted d = Checks.sameAsJvm(Pipeline.Built.compile("kotlinc", "Deep.kt", nest.toString()), "p.DeepKt#deep(I)I", 200);
        assertTrue(!d.outlines().isEmpty(), "45 nested loops are deeper than 32 levels");
        assertCutAsTheRuleSays(d);
    }

    @Test
    void aLongChainStructuresInTimeAndOutlinesItself() throws Exception {
        BlockForm.Lifted form = ladder("g.L#long(II)I", 3000);
        long start = System.nanoTime();
        Ir.Document doc = Structurer.structure(List.of(form));
        long ms = (System.nanoTime() - start) / 1_000_000;
        Ir.Lifted m = assertInstanceOf(Ir.Lifted.class, doc.methods().get(0));
        assertTrue(m.outlines().size() > 90, "outlines: " + m.outlines().size());
        assertTrue(ms < 20_000, "3,000 nested ifs took " + ms + " ms");
        GraphsTest.assertSameProgram(form, m, "ladder 3000");
    }

    /** The locals assigned in the text of {@code m}: the body, then each outline in the order of {@code outlines} (V-LOC-1). */
    private static List<String> firstAssignments(Ir.Lifted m) {
        List<String> out = new ArrayList<>();
        List<List<Ir.Code>> roots = new ArrayList<>();
        roots.add(m.code());
        m.outlines().forEach(o -> roots.add(o.body()));
        for (List<Ir.Code> root : roots) {
            collectAssignments(root, out);
        }
        return out;
    }

    private static List<String> inPlaceAssignments(Ir.Lifted m) {
        List<String> out = new ArrayList<>();
        collectAssignments(LiteralOutline.inline(m), out);
        return out;
    }

    /** The locals assigned in {@code array}, in the order of the text: a statement before the arrays it holds, the arrays in the order written. */
    private static void collectAssignments(List<Ir.Code> array, List<String> out) {
        for (Ir.Code c : array) {
            switch (c) {
                case Ir.Assign a -> {
                    if (!out.contains(a.local())) {
                        out.add(a.local());
                    }
                }
                case Ir.If i -> {
                    collectAssignments(i.then(), out);
                    collectAssignments(i.els(), out);
                }
                case Ir.Switch sw -> {
                    sw.cases().forEach(k -> collectAssignments(k.body(), out));
                    collectAssignments(sw.dflt(), out);
                }
                case Ir.Loop l -> collectAssignments(l.body(), out);
                case Ir.Block b -> collectAssignments(b.body(), out);
                default -> { }
            }
        }
    }

    @Test
    void localsAreInTheOrderOfTheTextWithTheBodyFirstAndThenTheOutlines() throws Exception {
        // a ladder of 80 conditions, each block assigning a local of its own, and a join that assigns z after the whole ladder: z is
        // in the body after the statement that holds the nest, and the locals of the conditions below level 32 are in the outlines
        int depth = 80;
        List<BlockForm.Block> blocks = new ArrayList<>();
        List<Ir.Local> locals = new ArrayList<>();
        for (int i = 0; i < depth; i++) {
            locals.add(new Ir.Local("a" + i, Ir.Type.I));
            BlockForm.Terminator t = new BlockForm.Branch(Forms.cmp(Ir.CmpOp.icmpeq, Forms.load("s"), Forms.k(i)), depth + i, i + 1 < depth ? i + 1 : 2 * depth, Optional.of(1));
            blocks.add(new BlockForm.Block(i, 10 * i, Optional.of(1), List.of(Forms.assign("a" + i, Forms.k(i))), t));
        }
        for (int i = 0; i <= depth; i++) {
            blocks.add(new BlockForm.Block(depth + i, 10 * (depth + i), Optional.of(1), List.of(), new BlockForm.Goto(2 * depth + 1)));
        }
        locals.add(new Ir.Local("z", Ir.Type.I));
        blocks.add(new BlockForm.Block(2 * depth + 1, 10 * (2 * depth + 1), Optional.of(1),
                List.of(Forms.assign("z", Forms.k(5)), new Ir.Return(Forms.load("s"), Optional.of(1))), new BlockForm.Exit()));
        BlockForm.Lifted form = new BlockForm.Lifted("g.L#locals(II)I", Ir.Compiler.assembler, List.of(Forms.S, Forms.Y), Forms.RET, locals, blocks);
        Ir.Lifted m = assertInstanceOf(Ir.Lifted.class, Structurer.structure(List.of(form)).methods().get(0)); // validated: V-LOC-1
        assertTrue(!m.outlines().isEmpty());
        List<String> want = firstAssignments(m);
        assertEquals(want, m.locals().stream().map(Ir.Local::name).toList(), "locals: the body, then the outlines");
        assertTrue(!want.equals(inPlaceAssignments(m)), "the test tells the two orders apart: the first assignment of z is in the body, after the nest");
        assertTrue(want.indexOf("z") < want.indexOf("a79"), want.toString());
    }
}
