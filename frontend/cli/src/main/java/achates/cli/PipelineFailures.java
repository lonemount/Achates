package achates.cli;

import java.io.UncheckedIOException;
import java.util.Collections;
import java.util.IdentityHashMap;

/** Per-unit pipeline failures (decision M5-F3b-guards), with machine failures kept fatal. */
final class PipelineFailures {
    private PipelineFailures() {}

    /** The component's type alone decides whether it reports a tool failure. */
    static boolean isInternal(Throwable failure) {
        return failure instanceof achates.lift.LiftFailure lift && lift.internal()
                || failure instanceof achates.structure.StructureFailure structure && structure.internal()
                || failure instanceof achates.own.OwnException own && own.internal()
                || failure instanceof achates.emit.EmitException emit && emit.internal();
    }

    static void rethrowInternal(Throwable failure) {
        if (isInternal(failure)) throw new IllegalStateException(failure.getMessage(), failure);
    }

    static Throwable root(Throwable failure) {
        NodeFailures.rethrow(failure);
        boolean decidedLinkage = failure instanceof achates.lift.LiftFailure lift && !lift.internal()
                && !hasVmFailure(failure, Collections.newSetFromMap(new IdentityHashMap<Throwable, Boolean>()));
        var seen = Collections.newSetFromMap(new IdentityHashMap<Throwable, Boolean>());
        Throwable root = failure;
        for (Throwable cause = failure; cause != null; cause = cause.getCause()) {
            if (!seen.add(cause) || cause instanceof Error && !(decidedLinkage && cause instanceof LinkageError) || cause instanceof java.io.IOException || cause instanceof UncheckedIOException || cause instanceof InterruptedException) {
                if (failure instanceof RuntimeException runtime) throw runtime;
                throw new IllegalStateException("pipeline aborted", failure);
            }
            root = cause;
        }
        return root;
    }

    private static boolean hasVmFailure(Throwable failure, java.util.Set<Throwable> seen) {
        if (failure == null || !seen.add(failure)) return false;
        if (failure instanceof VirtualMachineError) return true;
        if (hasVmFailure(failure.getCause(), seen)) return true;
        for (Throwable suppressed : failure.getSuppressed()) {
            if (hasVmFailure(suppressed, seen)) return true;
        }
        return false;
    }

    /** Root class, innermost Achates frame and message, in a single line readable without a stack trace. */
    static String internal(RuntimeException failure) {
        Throwable root = root(failure);
        String frame = "none";
        for (StackTraceElement at : root.getStackTrace()) {
            if (at.getClassName().startsWith("achates.")) {
                frame = at.getClassName() + "." + at.getMethodName();
                break;
            }
        }
        return (root.getClass().getName() + " at " + frame + ": " + String.valueOf(root.getMessage()))
                .replaceAll("[\\r\\n\\u0085\\u2028\\u2029]", " ");
    }
}
