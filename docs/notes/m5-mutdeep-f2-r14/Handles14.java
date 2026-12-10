package achates.cli;   // P39's javac plant (architect, M5-mutdeep-f2 round 14): compiled into a scratch jar, never installed

import achates.conformance.OpResult;
import achates.diff.MethodResult;
import java.util.List;

/** The hit flag set, and a result type built, outside the store-hit branches, in each form javac emits. */
final class Handles14 {
    interface Make14 {
        MethodResult make(String unit, String method, MethodResult.Status status, int rows, int mismatchCount, int bothDiverge,
            List<MethodResult.Mismatch> mismatches, int jvmTimeouts, int modelTimeouts, int crashes, long jvmMillis, long modelMillis,
            boolean cached, String note);
    }
    static List<OpResult> byLambda(List<OpResult> results) { return results.stream().map(r -> r.asCached()).toList(); }
    static List<OpResult> byReference(List<OpResult> results) { return results.stream().map(OpResult::asCached).toList(); }
    static Make14 byConstructorReference() { return MethodResult::new; }
    static Object byName() throws Exception { return OpResult.class.getMethod("asCached"); }
}
