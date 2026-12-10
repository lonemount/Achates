package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * J7 of M5-T2-f1 at its limits: F1's slots shape at V_L, F1's frames shape at M_H and the chain of locals at M_A, each at the last
 * size under the limit (lifted, as on main) and the first past it (the tool's failure, with the method's id and the limit's name).
 * The sizes are the counts' own (docs/notes/m5-t2-f1.md, "J7"): V = (N + 1)(L + 1) of the slots shape; H = 16,771,968 at f = 2,594
 * for the frames shape of 64 parameters and a chain of 32 classes; A = 1,072,933,637 at l = 644 for the chain. The failure is the
 * same, count included, in every run and every compiler mode, whatever the caller's stack and heap. About a minute of CPU.
 */
@Tag("deep")
class MeterLimitsTest {
    private static BlockForm.Method lift(Map<String, byte[]> classes, String id) throws Exception {
        return Lifter.liftBlocks(ClassPath.ofClasses(classes), List.of(id), Ir.Compiler.assembler).get(0);
    }

    private static LiftFailure fails(Map<String, byte[]> classes, String id) {
        LiftFailure failure = assertThrows(LiftFailure.class, () -> lift(classes, id));
        assertEquals(id, failure.methodId());
        assertFalse(failure.internal(), failure.getMessage());
        return failure;
    }

    @Test void theSlotsShapeAtVl() throws Exception {
        // (16,757 + 2 + 1)(2,000 + 1 + 1) = 33,553,520 <= 2^25 = 33,554,432 < (16,758 + 3) * 2,002 = 33,555,522
        assertInstanceOf(BlockForm.Lifted.class, lift(Map.of("p.W", MeterTest.slots(16_757, 2_000)), "p.W#m()I"));
        assertTrue(fails(Map.of("p.W", MeterTest.slots(16_758, 2_000)), "p.W#m()I").getMessage()
                .contains("V(m) = (N + 1)(L + 1) = 33555522 passes V_L = 2^25"));
    }

    @Test void theFramesShapeAtMh() throws Exception {
        String id = LimitShapes.framesId(64, 32);
        assertInstanceOf(BlockForm.Lifted.class, lift(LimitShapes.frames(2_594, 64, 32), id));
        String first = fails(LimitShapes.frames(2_595, 64, 32), id).getMessage();
        assertTrue(first.contains("J7: the walks of the method's analyses visit more than M_H = 2^24 classes (16777242)"), first);
        assertEquals(first, fails(LimitShapes.frames(2_595, 64, 32), id).getMessage(), "the same point in every run");
    }

    @Test void theChainAtMa() throws Exception {
        assertInstanceOf(BlockForm.Lifted.class, lift(Map.of("q.Chain", LimitShapes.chain(644)), "q.Chain#m([I)I"));
        String message = fails(Map.of("q.Chain", LimitShapes.chain(645)), "q.Chain#m([I)I").getMessage();
        assertTrue(message.contains("J7: the method's analyses pass M_A = 2^30 (1073742445)"), message);
    }

    @Test void theFailurePointIsTheSameInEveryModeAndOnAnyStackOrHeap() throws Exception {
        List<String> seen = new ArrayList<>();
        for (List<String> mode : List.of(List.<String>of(), List.of("-Xint", "-Xss256k"), List.of("-XX:TieredStopAtLevel=1", "-Xmx256m"))) {
            List<String> command = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin", "java").toString(),
                    "-XX:ActiveProcessorCount=1", "-XX:+UseSerialGC"));
            command.addAll(mode);
            command.addAll(List.of("-cp", System.getProperty("java.class.path"), AnalysisChild.class.getName(), "limit"));
            Process process = new ProcessBuilder(command).redirectErrorStream(true).start();
            String out = new String(process.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
            assertEquals(0, process.waitFor(), out);
            assertTrue(out.contains("M_H = 2^24 classes (16777242)"), mode + ": " + out);
            seen.add(out);
        }
        assertEquals(1, seen.stream().distinct().count(), seen.toString());
    }
}
