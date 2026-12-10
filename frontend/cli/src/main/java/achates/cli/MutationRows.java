package achates.cli;

import achates.conformance.OpResult;
import achates.conformance.Verdict;
import achates.diff.MethodResult;
import achates.value.Json;
import achates.value.Outcome;
import achates.value.ValueCodec;
import achates.value.ValueFormatException;
import java.io.PrintWriter;
import java.util.List;
import java.util.Locale;

/** Ordered row counts consumed by the mutation runner; human tables may collapse many methods into one unit. */
final class MutationRows {
    private MutationRows() {}

    static void close(PrintWriter out, String command, String judgement, int exit, long units, long pass, long fail, long error, String modules) {
        out.printf("mutation-close\t%s\t%s\t%d\t%d\t%d\t%d\t%d\t%s%n",
                command, judgement, exit, units, pass, fail, error, escape(modules));
        out.flush();
    }

    static void progress(PrintWriter err, String work) {
        synchronized (err) {
            err.println("mutation-progress\t" + work);
            err.flush();
        }
    }

    /** No result was run for these failed extraction parts; successful parts were not judged. */
    static void parts(String suite, List<achates.fixture.FixtureError> errors, MutationHits.Trace trace, PrintWriter out) {
        long failed = 0;
        for (int i = 0; i < errors.size(); i++) {
            var error = errors.get(i);
            String status = PartFailures.status(error);
            if (status.equals("fail")) failed++;
            trace.unit(suite, PartFailures.unit(error, i), status, List.of());
            if (status.equals("fail")) check(trace.out, suite, PartFailures.unit(error, i), "golden");
        }
        long harness = errors.size() - failed;
        close(out, suite, harness > 0 ? "error" : "fail", 1, errors.size(), 0, failed, harness, "");
    }

    /** Stable judged-method data for MC2, separate from progress and from the rows. */
    static void evidence(String unit, achates.evidence.EvidenceFile.Judged judged, PrintWriter err) {
        err.printf("mutation-judged\t%s\t%s\t%s%n", escape(unit), escape(judged.id()), escape(judged.toString()));
        if (!judged.problems().isEmpty()) check(err, "evidence", unit + "|" + judged.id(), "verdict comparison");
        for (achates.evidence.EvidenceFile.Check evidence : judged.checks()) if (evidence.status().equals(achates.evidence.EvidenceFile.Check.FAIL)) {
            String name = switch (evidence.kind()) {
                case "diff+monitor" -> evidence.detail().contains("heap-violation") || evidence.detail().contains("[heap-shape:")
                        ? "heap-shape finding" : "verdict comparison";
                case "monitor" -> "monitor violation";
                default -> "evidence result";
            };
            check(err, "evidence", unit + "|" + judged.id(), name);
        }
        err.flush();
    }

    /** The check whose own result made a mutation suite fail; report metadata only. */
    static void check(PrintWriter err, String suite, String unit, String check) {
        err.printf("mutation-check\t%s\t%s\t%s%n", escape(suite), escape(unit), escape(check));
        err.flush();
    }

    static void conformance(List<OpResult> results, PrintWriter out) {
        for (OpResult r : results) {
            var first = r.mismatches().isEmpty() ? null : r.mismatches().getFirst();
            emit(out, r.op(), "", r.rows().total(), first == null ? -1 : first.row(),
                    first == null ? r.passed() ? "" : "error" : detection(first.verdict(), first.jvm(), first.model()),
                    r.status().name());
        }
        out.flush();
    }

    static void differential(List<MethodResult> results, PrintWriter out) {
        for (MethodResult r : results) {
            var first = r.mismatches().isEmpty() ? null : r.mismatches().getFirst();
            emit(out, r.method(), r.unit(), r.rows(), first == null ? -1 : first.row(),
                    first == null ? r.passed() ? "" : "error" : detection(first.verdict(), first.jvm(), first.model()),
                    r.status().name());
        }
        out.flush();
    }

    static String differentialCheck(MethodResult result) {
        return result.mismatches().stream().anyMatch(m -> m.verdict() == Verdict.HEAP_VIOLATION)
                ? "heap-shape finding" : "verdict comparison";
    }

    private static String detection(Verdict verdict, String jvm, String model) {
        // Diff assigns HEAP_VIOLATION after equal value outcomes; any kept row can carry the monitor annotation.
        // Parse the outcome alone, preserving timeout/failure classification when a finding is appended.
        if (verdict == Verdict.HEAP_VIOLATION) return "oracle";
        jvm = jvm.split("  \\[heap-shape: ", 2)[0];
        return verdict == Verdict.UNREADABLE || verdict == Verdict.BOTH_TIMEOUT || verdict == Verdict.BOTH_DIVERGE
                || failedOutcome(jvm) || failedOutcome(model) ? "error" : "oracle";
    }

    private static boolean failedOutcome(String line) {
        try {
            // Return and post-state types are not needed to decode these outcome kinds.
            if (!(Json.parse(line) instanceof Json.Obj obj)) return true;
            if (!obj.members().containsKey("timeout") && !obj.members().containsKey("fail")) return false;
            var outcome = ValueCodec.decodeOutcome(line, null, List.of());
            return outcome instanceof Outcome.Timeout || outcome instanceof Outcome.Fail;
        } catch (ValueFormatException e) {
            return true;
        }
    }

    private static void emit(PrintWriter out, String id, String unit, long rows, long first, String detection, String status) {
        out.printf("mutation-result\t%s\t%s\t%d\t%d\t%s\t%s%n", escape(id), escape(unit), rows, first, detection, status.toLowerCase(Locale.ROOT));
    }

    private static String escape(String text) {
        return text.replace("\\", "\\\\").replace("\t", "\\t").replace("\n", "\\n").replace("\r", "\\r");
    }
}
