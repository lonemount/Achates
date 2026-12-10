package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The random graphs of {@link GraphsTest} at scale (the deep tier): other seeds, many more of them. */
@Tag("deep")
class DeepGraphsTest {
    @Test
    void manyReducibleGraphsRunTheSameProgram() throws Exception {
        assertEquals(20_000, GraphsTest.reducibleGraphs(100_000, 120_000));
    }

    @Test
    void manyArbitraryGraphsAreClassifiedLikeTheOracle() throws Exception {
        int[] counts = GraphsTest.arbitraryGraphs(200_000, 230_000);
        assertTrue(counts[0] > 1000 && counts[1] > 1000, "refused " + counts[0] + ", structured " + counts[1]);
    }

    @Test
    void manyGraphsKeepEveryStatement() throws Exception {
        GraphsTest.statementsKept(300_000, 310_000);
    }

    @Test
    void manyReducibleGraphsGiveTheBytesOfTheLiteralReading() throws Exception {
        assertEquals(30_000, LiteralDifferentialTest.reducible(1_000_000, 1_030_000, 24));
        assertEquals(500, LiteralDifferentialTest.reducible(2_000_000, 2_000_500, 80));
    }

    @Test
    void manyArbitraryGraphsAreJudgedAsTheLiteralReadingDoes() throws Exception {
        int[] counts = LiteralDifferentialTest.arbitrary(3_000_000, 3_030_000, 14);
        assertTrue(counts[0] > 1000 && counts[1] > 1000, "refused " + counts[0] + ", structured " + counts[1]);
    }

    @Test
    void manyRandomJavaMethodsAgreeWithTheJvmAndTheirBlocks() throws Exception {
        int[] r = RandomProgramTest.run(10_000, 120, 25, 4, 60);
        assertTrue(r[0] >= 2800, "methods " + r[0]);
        assertTrue(r[1] > 2000 && r[2] > 500 && r[3] > 500, "loops " + r[1] + ", switches " + r[2] + ", blocks " + r[3]);
    }

    @Test
    void manyDeeplyNestedRandomMethodsAreOutlinedAndAgree() throws Exception {
        int[] r = RandomProgramTest.run(20_000, 400, 1, 40, 30);
        assertTrue(r[0] >= 300 && r[5] <= 60, "methods " + r[0] + ", classes that javac wrote and HotSpot rejects: " + r[5]);
        assertTrue(r[4] > 50, "methods outlined: " + r[4]);
    }

    @Test
    void largeMethods() throws Exception {
        ScaleTest.loopsInARow(10_000);
        ScaleTest.nestedLoopsOutlined(8_000);
        ScaleTest.joins(12_000);
        ScaleTest.switchKeys(20_000);
        ScaleTest.randomReducible(3_000);
    }
}
