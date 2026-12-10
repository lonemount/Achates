package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrWriter;
import achates.lift.BlockForm;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;
import java.util.Random;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The structurer against {@link LiteralStructurer}, the slow literal reading of section 13, on random blocks: the same bytes where
 * the policy is the point (which units are labeled, the order of the labeled children, the {@code if} rule, jump threading, the
 * grouping of the keys of a switch, the cut of the nest, the numbering of the labels, the order of the locals), and the same
 * refusal, at the same offset and line, for a graph that is not reducible. Trivial blocks are allowed here (nothing runs).
 */
@Tag("fast")
class LiteralDifferentialTest {
    /** Both structure {@code form}: equal bytes, or the same {@code IRREDUCIBLE_CFG}. Returns whether it was structured. */
    static boolean same(BlockForm.Lifted form, String what) throws Exception {
        LiteralStructurer.Result want = LiteralStructurer.structure(form);
        Ir.Method got = Structurer.structure(form);
        if (want.irreducibleAt() != null) {
            Ir.Refused r = assertInstanceOf(Ir.Refused.class, got, what);
            BlockForm.Block block = form.blocks().stream().filter(b -> b.at() == want.irreducibleAt()).findFirst().orElseThrow();
            assertEquals(List.of(new Ir.Reason("IRREDUCIBLE_CFG", Optional.empty(), Optional.of(block.at()), block.line())), r.reasons(), what);
            return false;
        }
        Ir.Lifted l = assertInstanceOf(Ir.Lifted.class, got, what);
        assertEquals(IrWriter.text(new Ir.Document(List.of(want.lifted()))), IrWriter.text(new Ir.Document(List.of(l))), what);
        return true;
    }

    static int reducible(int from, int to, int maxBlocks) throws Exception {
        int done = 0;
        for (int seed = from; seed < to; seed++) {
            Random rnd = new Random(seed);
            int[][] succ = Forms.reducible(rnd, 2 + rnd.nextInt(maxBlocks - 1));
            List<Forms.Spec> specs = Forms.specs(rnd, succ, true);
            if (same(Forms.form("g.R#seed" + seed + "(II)I", specs), "seed " + seed + " " + Arrays.deepToString(succ))) {
                done++;
            }
        }
        return done;
    }

    static int[] arbitrary(int from, int to, int maxBlocks) throws Exception {
        int refused = 0;
        int structured = 0;
        for (int seed = from; seed < to; seed++) {
            Random rnd = new Random(seed);
            int[][] succ = Forms.arbitrary(rnd, 2 + rnd.nextInt(maxBlocks - 1));
            List<Forms.Spec> specs = Forms.specs(rnd, succ, true);
            if (same(Forms.form("g.A#seed" + seed + "(II)I", specs), "seed " + seed + " " + Arrays.deepToString(succ))) {
                structured++;
            } else {
                refused++;
            }
        }
        return new int[] {refused, structured};
    }

    @Test
    void reducibleGraphsGiveTheBytesOfTheLiteralReading() throws Exception {
        assertEquals(300, reducible(20_000, 20_300, 16));
    }

    @Test
    void bigReducibleGraphsGiveTheBytesOfTheLiteralReading() throws Exception {
        assertEquals(40, reducible(30_000, 30_040, 60));
    }

    @Test
    void arbitraryGraphsAreRefusedOrStructuredAsTheLiteralReadingDoes() throws Exception {
        int[] counts = arbitrary(40_000, 41_000, 14);
        assertTrue(counts[0] > 40 && counts[1] > 40, "refused " + counts[0] + ", structured " + counts[1]);
    }
}
