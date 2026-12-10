package achates.lift;

import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.ArrayList;
import java.util.List;
import java.util.function.Consumer;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Scratch: every mutant of L13 must be killed by the targeted tests or by the random programs. */
@Tag("fast")
class MutantsTest {
    private static String kill() {
        L13Test t = new L13Test();
        List<String> names = new ArrayList<>();
        String[] steps = {"chain", "divisor", "dividend", "both", "toBool", "random"};
        Consumer<Integer> dummy = i -> {};
        for (String step : steps) {
            try {
                switch (step) {
                    case "chain" -> t.aChainOfNegGetsFloorNMinusOneOver63Temporaries();
                    case "divisor" -> t.exampleOneDeepDivisorIsStoredThenChecked();
                    case "dividend" -> t.exampleOneBDeepDividendShallowDivisor();
                    case "both" -> t.bothOperandsDeepLeftStoredFirst();
                    case "toBool" -> t.exampleThreeToBoolOverADeepEntry();
                    default -> new DeepRandomTest().deepRandomMethodsAgreeWithTheJvm();
                }
            } catch (Throwable e) {
                names.add(step);
            }
        }
        return names.isEmpty() ? null : names.toString();
    }

    @Test
    void everyMutantIsKilled() {
        Translator.MUTANT_SKIP_L13 = false;
        assertTrue(kill() == null, "the unmutated lifter must pass");
        record M(String name, Runnable on, Runnable off) {}
        List<M> mutants = List.of(
            new M("store at depth 63 (too early)", () -> Translator.MUTANT_THRESHOLD = 63, () -> Translator.MUTANT_THRESHOLD = 64),
            new M("store at depth 65 (too late)", () -> Translator.MUTANT_THRESHOLD = 65, () -> Translator.MUTANT_THRESHOLD = 64),
            new M("never store", () -> Translator.MUTANT_SKIP_L13 = true, () -> Translator.MUTANT_SKIP_L13 = false),
            new M("check before the stores", () -> Translator.MUTANT_CHECK_FIRST = true, () -> Translator.MUTANT_CHECK_FIRST = false),
            new M("the right operand is not stored", () -> Translator.MUTANT_NO_RIGHT = true, () -> Translator.MUTANT_NO_RIGHT = false),
            new M("toBool over a deep entry is not stored", () -> Translator.MUTANT_NO_TOBOOL = true, () -> Translator.MUTANT_NO_TOBOOL = false));
        StringBuilder report = new StringBuilder();
        boolean allKilled = true;
        for (M m : mutants) {
            m.on.run();
            String killedBy;
            try {
                killedBy = kill();
            } finally {
                m.off.run();
            }
            report.append("\n  ").append(m.name).append(": ").append(killedBy == null ? "SURVIVED" : "killed by " + killedBy);
            allKilled &= killedBy != null;
        }
        System.out.println("L13 mutants:" + report);
        assertTrue(allKilled, report.toString());
    }
}
