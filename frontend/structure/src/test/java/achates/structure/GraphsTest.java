package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrWriter;
import achates.lift.BlockForm;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Random graphs of blocks through the structurer (sections 13.1 to 13.8), against what shares nothing with it:
 * <ul>
 *   <li>a reducible graph is structured, and the structured method runs the very statements the blocks run, in the very order
 *       (equal traces, {@link Interp}), on many arguments, with loops that do not end cut at the same event;
 *   <li>an arbitrary graph is refused with {@code IRREDUCIBLE_CFG} exactly when the T1/T2 reduction says it is irreducible, and
 *       then at the offset and line of the block that 13.2 names (computed by {@link Oracle} from the definitions);
 *   <li>13.8: every statement of a live block is in the output once, in its block's order and next to the others of the block;
 *       the number of control statements is bounded by the terminators, the loops and the arms; the result is deterministic.
 * </ul>
 */
@Tag("fast")
class GraphsTest {
    private static final int[][] ARGS = argumentPairs();

    private static int[][] argumentPairs() {
        List<int[]> out = new ArrayList<>();
        Random rnd = new Random(7);
        int[] edge = {0, 1, -1, 2, 5, 15, 16, Integer.MAX_VALUE, Integer.MIN_VALUE};
        for (int s : edge) {
            for (int y : new int[] {0, 1, -3, 7}) {
                out.add(new int[] {s, y});
            }
        }
        for (int i = 0; i < 8; i++) {
            out.add(new int[] {rnd.nextInt(), rnd.nextInt(5) == 0 ? 0 : rnd.nextInt(100) - 50});
        }
        return out.toArray(new int[0][]);
    }

    /** Every cycle of trivial blocks (a spin that no event shows) gets a statement, so that every cycle of a run has an event. */
    static void breakTrivialCycles(List<Forms.Spec> specs) {
        int n = specs.size();
        for (int b = 0; b < n; b++) {
            int at = b;
            for (int i = 0; i <= n && specs.get(at).trivial(); i++) {
                at = ((Forms.Go) specs.get(at).term()).target();
                if (at == b) {
                    specs.set(b, new Forms.Spec(false, false, specs.get(b).term()));
                    break;
                }
            }
        }
    }

    static List<Forms.Spec> reducibleSpecs(Random rnd, int n, boolean trivial) {
        int[][] succ = Forms.reducible(rnd, n);
        assertTrue(Oracle.reducible(succ), "the generator must make reducible graphs: " + Arrays.deepToString(succ));
        List<Forms.Spec> specs = Forms.specs(rnd, succ, trivial);
        breakTrivialCycles(specs);
        return specs;
    }

    /** The two forms run the same program on every pair of arguments. */
    static void assertSameProgram(BlockForm.Lifted form, Ir.Lifted structured, String what) {
        for (int[] a : ARGS) {
            Interp.Run want = Interp.run(form, 300, 200_000, a[0], a[1]);
            Interp.Run got = Interp.run(structured, 300, 400_000, a[0], a[1]);
            assertEquals(want.trace(), got.trace(), what + " on " + Arrays.toString(a));
            assertEquals(want.outcome(), got.outcome(), what + " on " + Arrays.toString(a));
        }
    }

    @Test
    void reducibleGraphsAreStructuredAndRunTheSameProgram() throws Exception {
        assertEquals(70, reducibleGraphs(0, 70));
    }

    /** The reducible graphs of the seeds {@code from} to {@code to}: each structured, valid, and the same program; the number done. */
    static int reducibleGraphs(int from, int to) throws Exception {
        int structured = 0;
        for (int seed = from; seed < to; seed++) {
            Random rnd = new Random(seed);
            int n = 2 + rnd.nextInt(13);
            List<Forms.Spec> specs = reducibleSpecs(rnd, n, seed % 2 == 0);
            BlockForm.Lifted form = Forms.form("g.R#seed" + seed + "(II)I", specs);
            Ir.Document doc = Structurer.structure(List.of(form)); // validated by the sections 10 and 10a
            Ir.Lifted m = assertInstanceOf(Ir.Lifted.class, doc.methods().get(0), "seed " + seed + ": " + Arrays.deepToString(Forms.successors(specs)));
            assertSameProgram(form, m, "seed " + seed + " " + Arrays.deepToString(Forms.successors(specs)));
            structured++;
        }
        return structured;
    }

    @Test
    void arbitraryGraphsAreRefusedExactlyWhenTheyAreIrreducible() throws Exception {
        int[] counts = arbitraryGraphs(0, 250);
        assertTrue(counts[0] > 15 && counts[1] > 15, "both kinds are tried: " + counts[0] + " refused, " + counts[1] + " structured");
    }

    /** The arbitrary graphs of the seeds {@code from} to {@code to}: {refused, structured}, each judged by the oracle. */
    static int[] arbitraryGraphs(int from, int to) throws Exception {
        int refused = 0;
        int accepted = 0;
        for (int seed = from; seed < to; seed++) {
            Random rnd = new Random(1000 + seed);
            int n = 2 + rnd.nextInt(10);
            int[][] succ = Forms.arbitrary(rnd, n);
            List<Forms.Spec> specs = Forms.specs(rnd, succ, false);
            int[][] arms = Forms.successors(specs);
            BlockForm.Lifted form = Forms.form("g.A#seed" + seed + "(II)I", specs);
            Ir.Method m = Structurer.structure(form);
            boolean reducible = Oracle.reducible(arms);
            int at = Oracle.irreducibleAt(arms);
            assertEquals(reducible, at < 0, "the oracles agree: " + Arrays.deepToString(arms));
            String what = "seed " + seed + " " + Arrays.deepToString(arms);
            if (reducible) {
                Ir.Lifted l = assertInstanceOf(Ir.Lifted.class, m, what);
                Structurer.structure(List.of(form)); // valid
                assertSameProgram(form, l, what);
                accepted++;
            } else {
                Ir.Refused r = assertInstanceOf(Ir.Refused.class, m, what);
                BlockForm.Block block = form.blocks().get(at);
                assertEquals(List.of(new Ir.Reason("IRREDUCIBLE_CFG", java.util.Optional.empty(), java.util.Optional.of(block.at()), block.line())), r.reasons(), what);
                refused++;
            }
        }
        return new int[] {refused, accepted};
    }

    @Test
    void nothingIsLostDuplicatedOrReordered() throws Exception {
        statementsKept(0, 60);
    }

    static void statementsKept(int from, int to) throws Exception {
        for (int seed = from; seed < to; seed++) {
            Random rnd = new Random(5000 + seed);
            List<Forms.Spec> specs = reducibleSpecs(rnd, 2 + rnd.nextInt(14), true);
            BlockForm.Lifted form = Forms.form("g.P#seed" + seed + "(II)I", specs);
            Ir.Lifted m = assertInstanceOf(Ir.Lifted.class, Structurer.structure(form));
            assertStatementsKept(form, m, "seed " + seed + " " + Arrays.deepToString(Forms.successors(specs)));
        }
    }

    /** 13.8: the statements of the live blocks, each once, in order and together; the control statements are few. */
    static void assertStatementsKept(BlockForm.Lifted form, Ir.Lifted m, String what) {
        List<List<Ir.Code>> arrays = new ArrayList<>();
        collect(m.code(), arrays);
        m.outlines().forEach(o -> collect(o.body(), arrays));
        Map<Ir.Code, Integer> seen = new IdentityHashMap<>();
        int ifs = 0;
        int switches = 0;
        int loops = 0;
        int blocks = 0;
        int jumps = 0;
        int outlined = 0;
        for (List<Ir.Code> array : arrays) {
            for (Ir.Code c : array) {
                switch (c) {
                    case Ir.If i -> ifs++;
                    case Ir.Switch s -> switches++;
                    case Ir.Loop l -> loops++;
                    case Ir.Block b -> blocks++;
                    case Ir.Break b -> jumps++;
                    case Ir.Continue k -> jumps++;
                    case Ir.Outlined o -> outlined++;
                    default -> seen.merge(c, 1, Integer::sum);
                }
            }
        }
        Graph graph;
        try {
            graph = new Graph(form);
        } catch (StructureFailure e) {
            throw new AssertionError(e);
        }
        int terminators = 0;
        int armCount = 0;
        int live = 0;
        for (BlockForm.Block b : form.blocks()) {
            if (!graph.live[b.number()]) {
                continue;
            }
            live++;
            armCount += graph.arms[b.number()].length;
            terminators += graph.term[b.number()] instanceof BlockForm.Branch || graph.term[b.number()] instanceof BlockForm.Switch ? 1 : 0;
            List<Ir.Code> statements = b.statements();
            for (Ir.Code s : statements) {
                assertEquals(1, seen.getOrDefault(s, 0), what + ": block " + b.number() + " statement " + s + " once");
                seen.remove(s);
            }
            if (!statements.isEmpty()) {
                boolean together = false;
                for (List<Ir.Code> array : arrays) {
                    int i = indexOfIdentity(array, statements.get(0));
                    if (i >= 0) {
                        together = i + statements.size() <= array.size();
                        for (int j = 0; together && j < statements.size(); j++) {
                            together = array.get(i + j) == statements.get(j);
                        }
                    }
                }
                assertTrue(together, what + ": the statements of block " + b.number() + " are not one run of one array");
            }
        }
        assertTrue(seen.isEmpty(), what + ": statements that no live block has: " + seen.keySet());
        assertTrue(ifs + switches <= terminators, what + ": " + ifs + " ifs and " + switches + " switches for " + terminators + " branches and switches");
        assertTrue(loops <= live && blocks <= live, what + ": " + loops + " loops, " + blocks + " blocks, " + live + " live blocks");
        assertTrue(jumps <= armCount, what + ": " + jumps + " jumps for " + armCount + " arms");
        assertEquals(m.outlines().size(), outlined, what + ": one outlined statement for each outline");
    }

    private static int indexOfIdentity(List<Ir.Code> array, Ir.Code c) {
        for (int i = 0; i < array.size(); i++) {
            if (array.get(i) == c) {
                return i;
            }
        }
        return -1;
    }

    static void collect(List<Ir.Code> array, List<List<Ir.Code>> arrays) {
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

    @Test
    void theSameBlocksGiveTheSameBytes() throws Exception {
        for (int seed = 0; seed < 15; seed++) {
            Random rnd = new Random(9000 + seed);
            List<Forms.Spec> specs = reducibleSpecs(rnd, 2 + rnd.nextInt(14), true);
            BlockForm.Lifted form = Forms.form("g.D#seed" + seed + "(II)I", specs);
            String a = IrWriter.text(Structurer.structure(List.of(form)));
            String b = IrWriter.text(Structurer.structure(List.of(form)));
            assertEquals(a, b);
            assertFalse(a.isEmpty());
        }
    }
}
