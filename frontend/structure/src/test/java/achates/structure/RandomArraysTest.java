package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/**
 * Random array programs ({@link RandomArrays}) through each compiler, the lifter's block form and the structurer: every method is lifted
 * (these are the programs a compiler writes for the subset of M3), and agrees with the JVM as to its result, its exception and the
 * contents of the arrays it was given, on the edge arrays of {@link ArrayChecks}.
 */
@Tag("fast")
class RandomArraysTest {
    /** The number of methods checked, of statements that store into an array, of heap reads, and of runs past the interpreter's budget. */
    static int[] run(String compiler, long firstSeed, int classes, int methods, int cap) throws Exception {
        int checked = 0;
        int stores = 0;
        int reads = 0;
        int refused = 0;
        ArrayChecks.resetCounts();
        for (long seed = firstSeed; seed < firstSeed + classes; seed++) {
            String name = "A" + seed;
            String source = RandomArrays.source(name, seed, methods);
            Pipeline.Built built;
            try {
                built = Pipeline.Built.compile(compiler, name + ".java", source);
            } catch (IllegalStateException e) {
                if (compiler.equals("ecj")) {
                    continue; // ECJ is stricter than javac about code it finds unreachable or variables unassigned
                }
                throw new AssertionError("the generator wrote a program that " + compiler + " rejects (seed " + seed + "):\n" + e.getMessage() + "\n" + source, e);
            }
            for (String id : Checks.ids(built.classes(), "p." + name)) {
                Ir.Lifted m;
                try {
                    m = ArrayChecks.sameAsJvm(built, id, cap);
                } catch (AssertionError | Exception e) {
                    throw new AssertionError(compiler + ": " + id + " (seed " + seed + "):\n" + source, e);
                }
                if (m == null) {
                    refused++;
                    continue;
                }
                checked++;
                String text = m.code().toString();
                stores += text.split("Store\\[", -1).length - 1;
                reads += text.split("ElemPlace\\[", -1).length - 1;
            }
        }
        assertEquals(0, refused, compiler + ": a method of a random program is refused");
        return new int[] {checked, stores, reads, ArrayChecks.runs, ArrayChecks.inconclusive};
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void randomArrayProgramsAgreeWithTheJvm(String compiler) throws Exception {
        int[] r = run(compiler, 0x3A00, 10, 5, 40);
        System.out.println("random array programs, " + compiler + ": " + r[0] + " methods, " + r[1] + " stores, " + r[2] + " heap reads, " + r[3] + " runs, " + r[4] + " past the budget");
        assertTrue(r[0] >= 40 || compiler.equals("ecj") && r[0] >= 25, "methods: " + r[0]);
        assertTrue(r[1] > 20 && r[2] > 80, "stores " + r[1] + ", reads " + r[2]);
        assertTrue(r[4] * 20 < r[3] + r[4], "runs past the budget: " + r[4] + " of " + (r[3] + r[4]));
    }

    /** The deep tier: ten times the programs, other seeds, longer argument lists. */
    @Tag("deep")
    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void manyMoreRandomArrayProgramsAgreeWithTheJvm(String compiler) throws Exception {
        int[] r = run(compiler, 0x7B000, 260, 6, 160);
        System.out.println("deep random array programs, " + compiler + ": " + r[0] + " methods, " + r[1] + " stores, " + r[2] + " heap reads, " + r[3] + " runs, " + r[4] + " past the budget");
        assertTrue(r[0] >= 1000 || compiler.equals("ecj") && r[0] >= 500, "methods: " + r[0]);
        assertTrue(r[4] * 20 < r[3] + r[4], "runs past the budget: " + r[4] + " of " + (r[3] + r[4]));
    }

    @Test
    void theGeneratorIsDeterministic() {
        assertEquals(RandomArrays.source("A1", 7, 3), RandomArrays.source("A1", 7, 3));
        List<String> sources = new ArrayList<>();
        for (long seed = 0; seed < 5; seed++) {
            sources.add(RandomArrays.source("A1", seed, 3));
        }
        assertEquals(5, sources.stream().distinct().count());
    }
}
