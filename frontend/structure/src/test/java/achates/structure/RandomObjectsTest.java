package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/**
 * Random object programs ({@link RandomObjects}) through each compiler, the lifter in the dialect of M4 and the structurer: every method and
 * constructor of the class is lifted (except the constructors of the exception class, which are instance methods of a throwable class), and agrees with
 * the JVM ({@link ObjectsDifferentialTest}) as to its result, its exception and the heap that the arguments and the result reach, on random objects
 * with aliases and nulls.
 */
@Tag("fast")
class RandomObjectsTest {
    /** The methods of the random class that the lifter refuses: the two constructors of the exception class. */
    private static ObjectsDifferentialTest.Program program(String name, String source) {
        return new ObjectsDifferentialTest.Program(name, source, "p." + name + "$E#<init>()V", "p." + name + "$E#<init>(Ljava/lang/String;)V");
    }

    /** The number of sources that the compiler accepted. */
    static int run(String compiler, long firstSeed, int classes, int methods) throws Exception {
        int accepted = 0;
        for (long seed = firstSeed; seed < firstSeed + classes; seed++) {
            String name = "R" + seed;
            String source = RandomObjects.source(name, seed, methods);
            Map<String, byte[]> built;
            try {
                built = compiler.equals("javac") ? Compile.java("p." + name, source) : Compile.with(compiler, name + ".java", source);
            } catch (IllegalStateException e) {
                if (compiler.equals("ecj")) {
                    continue; // ECJ is stricter than javac about code it finds unreachable or variables unassigned
                }
                throw new AssertionError("the generator wrote a program that " + compiler + " rejects (seed " + seed + "):\n" + e.getMessage() + "\n" + source, e);
            }
            try {
                ObjectsDifferentialTest.check(program(name, source), compiler, built);
            } catch (AssertionError | Exception e) {
                throw new AssertionError(compiler + " (seed " + seed + "):\n" + source, e);
            }
            accepted++;
        }
        return accepted;
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void randomObjectProgramsAgreeWithTheJvm(String compiler) throws Exception {
        int returned = ObjectsDifferentialTest.RETURNED.get();
        int threw = ObjectsDifferentialTest.THREW.get();
        int accepted = run(compiler, 0x4B00, 8, 6);
        returned = ObjectsDifferentialTest.RETURNED.get() - returned;
        threw = ObjectsDifferentialTest.THREW.get() - threw;
        System.out.println("random object programs, " + compiler + ": " + accepted + " classes, " + returned + " runs returned, " + threw + " threw");
        assertTrue(accepted >= 5, compiler + ": sources accepted: " + accepted);
        // a program whose runs all throw says nothing about the heap, and one that never throws nothing about the order of the checks
        assertTrue(returned > 500 && threw > 500, "returned " + returned + ", threw " + threw);
    }

    /** The deep tier: many more programs, other seeds. */
    @Tag("deep")
    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void manyMoreRandomObjectProgramsAgreeWithTheJvm(String compiler) throws Exception {
        int accepted = run(compiler, 0x9C000, 120, 6);
        assertTrue(accepted >= 60, compiler + ": sources accepted: " + accepted);
    }

    @Test
    void theGeneratorIsDeterministic() {
        assertEquals(RandomObjects.source("R1", 7, 3), RandomObjects.source("R1", 7, 3));
        List<String> sources = new ArrayList<>();
        for (long seed = 0; seed < 5; seed++) {
            sources.add(RandomObjects.source("R1", seed, 3));
        }
        assertEquals(5, sources.stream().distinct().count());
    }
}
