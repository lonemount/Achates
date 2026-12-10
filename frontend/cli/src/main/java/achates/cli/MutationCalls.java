package achates.cli;

import achates.conformance.Harness;
import achates.conformance.OpResult;
import achates.diff.Diff;
import achates.diff.MethodResult;
import achates.diff.Unit;
import java.util.List;

/** One direct invocation per bracket. The declaration is outside the installed jar. */
final class MutationCalls {
    private MutationCalls() {}

    static OpResult operation(Harness harness, String name, MutationHits.Trace trace) {
        var bracket = MutationHits.open(trace);
        try {
            OpResult result = harness.runOperation(name);
            if (trace != null) trace.result(bracket, result, "conformance", result.op(), result.cached(), result.serialize());
            return result;
        } finally { MutationHits.close(bracket); }
    }

    static OpResult vectors(Harness harness, MutationHits.Trace trace) {
        var bracket = MutationHits.open(trace);
        try {
            OpResult result = harness.runVectors();
            if (trace != null) trace.result(bracket, result, "conformance", result.op(), result.cached(), result.serialize());
            return result;
        } finally { MutationHits.close(bracket); }
    }

    static List<MethodResult> differential(Diff diff, List<Unit> units, MutationHits.Trace trace) throws InterruptedException {
        var bracket = MutationHits.open(trace);
        try {
            List<MethodResult> results = diff.run(units);
            if (trace != null) for (MethodResult result : results)
                trace.result(bracket, result, "diff", EvidenceJudge.diffKey(result.unit(), result.method()), result.cached(), result.serialize());
            return results;
        } finally { MutationHits.close(bracket); }
    }
}
