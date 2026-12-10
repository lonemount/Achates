package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.lift.BlockForm;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Large methods: the structurer is linear in the blocks and arms (the construction, the cut and the numbering walk each statement a
 * constant number of times), and its recursion runs on a thread with a large stack. A method is at most 65,535 bytes of code, so
 * at most about 32,000 blocks.
 */
@Tag("fast")
class ScaleTest {
    /** {@code n} loops one after another: {@code while (c) { }} each (a header that branches to its body, which goes back to it). */
    static BlockForm.Lifted sequentialLoops(String id, int n) {
        List<Forms.Spec> specs = new ArrayList<>();
        for (int i = 0; i < n; i++) {
            specs.add(new Forms.Spec(new Forms.Br(Ir.CmpOp.icmpeq, i % 16, 2 * i + 1, 2 * i + 2)));
            specs.add(new Forms.Spec(new Forms.Go(2 * i)));
        }
        specs.add(new Forms.Spec(new Forms.Exit()));
        return Forms.form(id, specs);
    }

    /** {@code depth} loops inside one another, the test of each at the top of its body, the innermost body going back to its header. */
    static BlockForm.Lifted nestedLoops(String id, int depth) {
        List<Forms.Spec> specs = new ArrayList<>();
        for (int i = 0; i < depth; i++) {
            specs.add(new Forms.Spec(new Forms.Br(Ir.CmpOp.icmpeq, i % 16, i + 1, depth + 1 + i)));
        }
        specs.add(new Forms.Spec(new Forms.Go(depth - 1))); // the innermost body: back to the innermost header
        for (int i = 0; i < depth; i++) {
            specs.add(new Forms.Spec(i == 0 ? new Forms.Exit() : new Forms.Go(i - 1))); // what follows loop i: the end of the body of loop i - 1
        }
        return Forms.form(id, specs);
    }

    /** {@code n} tests in a row, each skipping the next block when it holds: joins of two arms everywhere. */
    static BlockForm.Lifted skips(String id, int n) {
        List<Forms.Spec> specs = new ArrayList<>();
        for (int i = 0; i < n; i++) {
            specs.add(new Forms.Spec(new Forms.Br(Ir.CmpOp.icmpne, i % 16, Math.min(i + 2, n), i + 1)));
        }
        specs.add(new Forms.Spec(new Forms.Exit()));
        return Forms.form(id, specs);
    }

    /** One switch of {@code keys} keys (spread out), each to a block of its own that goes to the join, and a default. */
    static BlockForm.Lifted wideSwitch(String id, int keys) {
        List<Forms.Spec> specs = new ArrayList<>();
        int[] ks = new int[keys];
        int[] ts = new int[keys];
        for (int i = 0; i < keys; i++) {
            ks[i] = 3 * i - 7;
            ts[i] = 1 + i;
        }
        specs.add(new Forms.Spec(new Forms.Sw(ks, ts, keys + 1)));
        for (int i = 0; i <= keys; i++) {
            specs.add(new Forms.Spec(new Forms.Go(keys + 2)));
        }
        specs.add(new Forms.Spec(new Forms.Exit()));
        return Forms.form(id, specs);
    }

    private static Ir.Lifted timed(BlockForm.Lifted form, long limitMs) throws Exception {
        long start = System.nanoTime();
        Ir.Document doc = Structurer.structure(List.of(form));
        long ms = (System.nanoTime() - start) / 1_000_000;
        assertTrue(ms < limitMs, form.id() + ": " + form.blocks().size() + " blocks took " + ms + " ms");
        return assertInstanceOf(Ir.Lifted.class, doc.methods().get(0));
    }

    @Test
    void manyLoopsInARow() throws Exception {
        loopsInARow(1000);
    }

    @Test
    void loopsNestedAThousandDeepAreOutlined() throws Exception {
        nestedLoopsOutlined(1000);
    }

    @Test
    void aLongRunOfJoinsIsOneBlockPerJoin() throws Exception {
        joins(1500);
    }

    @Test
    void aSwitchOfTwoThousandKeys() throws Exception {
        switchKeys(2000);
    }

    @Test
    void aBigRandomReducibleGraph() throws Exception {
        randomReducible(900);
    }

    static void loopsInARow(int n) throws Exception {
        BigStack.run(() -> {
            BlockForm.Lifted form = sequentialLoops("g.S#loops(II)I", n);
            Ir.Lifted m = timed(form, 30_000);
            GraphsTest.assertStatementsKept(form, m, n + " loops");
            GraphsTest.assertSameProgram(form, m, n + " loops");
        });
    }

    static void nestedLoopsOutlined(int depth) throws Exception {
        BigStack.run(() -> {
            BlockForm.Lifted form = nestedLoops("g.S#nest(II)I", depth);
            Ir.Lifted m = timed(form, 30_000);
            assertTrue(m.outlines().size() > depth / 40, "outlines: " + m.outlines().size());
            OutliningTest.assertCutAsTheRuleSays(m);
            GraphsTest.assertSameProgram(form, m, depth + " loops");
        });
    }

    static void joins(int n) throws Exception {
        BigStack.run(() -> {
            BlockForm.Lifted form = skips("g.S#skips(II)I", n);
            Ir.Lifted m = timed(form, 30_000);
            GraphsTest.assertStatementsKept(form, m, n + " skips");
            GraphsTest.assertSameProgram(form, m, n + " skips");
        });
    }

    static void switchKeys(int keys) throws Exception {
        BigStack.run(() -> {
            BlockForm.Lifted form = wideSwitch("g.S#wide(II)I", keys);
            Ir.Lifted m = timed(form, 30_000);
            Ir.Switch sw = (Ir.Switch) m.code().stream().filter(c -> c instanceof Ir.Switch).findFirst().orElseThrow();
            assertEquals(keys, sw.cases().size());
            GraphsTest.assertSameProgram(form, m, keys + " keys");
        });
    }

    static void randomReducible(int n) throws Exception {
        BigStack.run(() -> {
            Random rnd = new Random(77);
            int[][] succ = Forms.reducible(rnd, n);
            List<Forms.Spec> specs = Forms.specs(rnd, succ, true);
            GraphsTest.breakTrivialCycles(specs);
            BlockForm.Lifted form = Forms.form("g.S#random(II)I", specs);
            Ir.Lifted m = timed(form, 30_000);
            GraphsTest.assertStatementsKept(form, m, n + " random blocks");
            GraphsTest.assertSameProgram(form, m, n + " random blocks");
            assertTrue(LiteralDifferentialTest.same(form, n + " random blocks against the literal reading"));
        });
    }
}
