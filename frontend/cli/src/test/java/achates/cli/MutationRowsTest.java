package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import achates.conformance.OpResult;
import achates.conformance.Rows;
import achates.conformance.Verdict;
import achates.diff.MethodResult;
import achates.diff.Sides;
import achates.evidence.EvidenceFile;
import achates.value.Value;
import achates.value.Outcome;
import achates.value.ValueCodec;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class MutationRowsTest {
    private static final String ONE = ValueCodec.encodeOutcome(new Outcome.Ok(new Value.Int(1), List.of()));
    private static final String TWO = ValueCodec.encodeOutcome(new Outcome.Ok(new Value.Int(2), List.of()));
    @Test void everyMethodHasItsRowCountEvenWhenTheHumanReportGroupsUnits() {
        List<MethodResult> results = new ArrayList<>();
        for (int i = 0; i < 401; i++) {
            results.add(new MethodResult("unit", "A#f" + i + "()I", MethodResult.Status.PASS, 7, 0, 0, List.of(), 0, 0, 0, 0, 0, false, ""));
        }
        results.add(new MethodResult("unit", "A#bad()I", MethodResult.Status.FAIL, 16, 1, 0,
                List.of(new MethodResult.Mismatch(9, Verdict.MISMATCH, "input", ONE, TWO)), 0, 0, 0, 0, 0, false, ""));
        StringWriter text = new StringWriter();
        MutationRows.differential(results, new PrintWriter(text));
        assertEquals(402, text.toString().lines().count());
        assertTrue(text.toString().endsWith("mutation-result\tA#bad()I\tunit\t16\t9\toracle\tfail\n"));
        assertTrue(text.toString().startsWith("mutation-result\tA#f0()I\tunit\t7\t-1\t\tpass\n"));
    }

    @Test void conformanceKeepsTheFirstMismatchAndEscapesIdentifiers() {
        var first = new OpResult.Mismatch(3, Verdict.MISMATCH, "input", ONE, TWO);
        var second = new OpResult.Mismatch(4, Verdict.MISMATCH, "input", ONE, TWO);
        var result = new OpResult("op\tname", OpResult.Status.FAIL, new Rows.Counts(4, 6, 8), 2,
                List.of(first, second), 0, 0, 0, 0, 0, false, "");
        StringWriter text = new StringWriter();
        MutationRows.conformance(List.of(result), new PrintWriter(text));
        assertEquals("mutation-result\top\\tname\t\t18\t3\toracle\tfail\n", text.toString());
    }

    @Test void failuresToRunAndTimeoutRowsAreErrorsWhileHeapViolationsAreOracles() {
        var error = MethodResult.error("unit", "A#error()I", "build failed");
        var timeout = new MethodResult("unit", "A#timeout()I", MethodResult.Status.FAIL, 8, 1, 0,
                List.of(new MethodResult.Mismatch(5, Verdict.MISMATCH, "input", Sides.TIMEOUT_LINE, TWO)), 1, 0, 0, 0, 0, false, "");
        var heap = new MethodResult("unit", "A#heap()I", MethodResult.Status.FAIL, 8, 1, 0,
                List.of(new MethodResult.Mismatch(2, Verdict.HEAP_VIOLATION, "input",
                        ONE + "  [heap-shape: rule 4: arg0[0] is \r and was A, and the summary says arg0 is not written]", ONE)),
                0, 0, 0, 0, 0, false, "");
        StringWriter text = new StringWriter();
        MutationRows.differential(List.of(error, timeout, heap), new PrintWriter(text));
        assertTrue(text.toString().contains("A#error()I\tunit\t0\t-1\terror\terror"));
        assertTrue(text.toString().contains("A#timeout()I\tunit\t8\t5\terror\tfail"));
        assertTrue(text.toString().contains("A#heap()I\tunit\t8\t2\toracle\tfail"));
    }

    @Test void realFailureOutcomesOnEitherSideLabelBothSuitesAsErrors() {
        List<String> failures = new ArrayList<>(List.of(Sides.TIMEOUT_LINE));
        for (var code : Outcome.FailCode.values()) failures.add(ValueCodec.encodeOutcome(new Outcome.Fail(code)));
        for (String failure : failures) for (boolean jvmFails : List.of(true, false)) {
            String jvm = jvmFails ? failure : ONE;
            String model = jvmFails ? ONE : failure;
            var diff = new MethodResult("unit", "A#f()I", MethodResult.Status.FAIL, 8, 1, 0,
                    List.of(new MethodResult.Mismatch(5, Verdict.MISMATCH, "input", jvm, model)), 0, 0, 0, 0, 0, false, "");
            var conf = new OpResult("op", OpResult.Status.FAIL, new Rows.Counts(8, 0, 0), 1,
                    List.of(new OpResult.Mismatch(5, Verdict.MISMATCH, "input", jvm, model)), 0, 0, 0, 0, 0, false, "");
            StringWriter text = new StringWriter();
            MutationRows.differential(List.of(diff), new PrintWriter(text));
            MutationRows.conformance(List.of(conf), new PrintWriter(text));
            assertEquals(2, text.toString().lines().filter(line -> line.endsWith("\t5\terror\tfail")).count(), text.toString());
        }
    }

    @Test void checkRecordsDistinguishVerdictsHeapFindingsMonitorsAndOtherEvidence() {
        var ordinary = new MethodResult("unit", "A#ordinary()I", MethodResult.Status.FAIL, 1, 1, 0,
                List.of(new MethodResult.Mismatch(1, Verdict.MISMATCH, "input", ONE, TWO)), 0, 0, 0, 0, 0, false, "");
        var heap = new MethodResult("unit", "A#heap()I", MethodResult.Status.FAIL, 1, 1, 0,
                List.of(new MethodResult.Mismatch(1, Verdict.HEAP_VIOLATION, "input", ONE + "  [heap-shape: rule 1]", ONE)),
                0, 0, 0, 0, 0, false, "");
        assertEquals("verdict comparison", MutationRows.differentialCheck(ordinary));
        assertEquals("heap-shape finding", MutationRows.differentialCheck(heap));

        var judged = new EvidenceFile.Judged("A#f()I", "ACCEPT", "REJECTED", List.of(), List.of("verdict differs"), List.of(
                new EvidenceFile.Check("diff+monitor", EvidenceFile.Check.FAIL, "first: (heap-violation) [heap-shape: rule 1]"),
                new EvidenceFile.Check("monitor", EvidenceFile.Check.FAIL, "monitor reported a violation"),
                new EvidenceFile.Check("static-read", EvidenceFile.Check.FAIL, "evidence differs")));
        StringWriter text = new StringWriter();
        MutationRows.evidence("unit", judged, new PrintWriter(text));
        assertTrue(text.toString().contains("mutation-check\tevidence\tunit|A#f()I\tverdict comparison\n"));
        assertTrue(text.toString().contains("mutation-check\tevidence\tunit|A#f()I\theap-shape finding\n"));
        assertTrue(text.toString().contains("mutation-check\tevidence\tunit|A#f()I\tmonitor violation\n"));
        assertTrue(text.toString().contains("mutation-check\tevidence\tunit|A#f()I\tevidence result\n"));
    }

    @Test void unreadableAndJointTimeoutOrDivergenceAreErrorsButDefinedOutcomesAreOracles() {
        for (Verdict verdict : List.of(Verdict.UNREADABLE, Verdict.BOTH_TIMEOUT, Verdict.BOTH_DIVERGE, Verdict.MISMATCH)) {
            var result = new OpResult("op", OpResult.Status.FAIL, new Rows.Counts(1, 0, 0), 1,
                    List.of(new OpResult.Mismatch(0, verdict, "input", ONE, ValueCodec.encodeOutcome(new Outcome.Threw("java.lang.ArithmeticException")))),
                    0, 0, 0, 0, 0, false, "");
            StringWriter text = new StringWriter();
            MutationRows.conformance(List.of(result), new PrintWriter(text));
            assertTrue(text.toString().endsWith(verdict == Verdict.MISMATCH ? "\toracle\tfail\n" : "\terror\tfail\n"), text.toString());
        }
    }
}
