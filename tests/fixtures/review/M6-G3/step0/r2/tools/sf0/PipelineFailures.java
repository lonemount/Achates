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
        // M6-G3 step 0, round 2 (reviewer's plant of SF0, from docs/notes/m6-g3.md alone): in the chain of a decided LiftFailure, a
        // LinkageError is the lifter's answer when no VirtualMachineError stands in the chain or its suppressed exceptions, at any depth.
        boolean lifterAnswer = failure instanceof achates.lift.LiftFailure lift && !lift.internal() && !vmFailure(failure);
        var seen = Collections.newSetFromMap(new IdentityHashMap<Throwable, Boolean>());
        Throwable root = failure;
        for (Throwable cause = failure; cause != null; cause = cause.getCause()) {
            boolean machineError = cause instanceof Error && !(lifterAnswer && cause instanceof LinkageError);
            if (!seen.add(cause) || machineError || cause instanceof java.io.IOException || cause instanceof UncheckedIOException || cause instanceof InterruptedException) {
                if (failure instanceof RuntimeException runtime) throw runtime;
                throw new IllegalStateException("pipeline aborted", failure);
            }
            root = cause;
        }
        return root;
    }

    /** JvmVerifier.hasVmFailure's walk, made again (SF0). */
    static boolean vmFailure(Throwable failure) {
        var seen = Collections.newSetFromMap(new IdentityHashMap<Throwable, Boolean>());
        java.util.Deque<Throwable> todo = new java.util.ArrayDeque<>();
        todo.push(failure);
        while (!todo.isEmpty()) {
            Throwable t = todo.pop();
            if (!seen.add(t)) { continue; }
            if (t instanceof VirtualMachineError) { return true; }
            if (t.getCause() != null) { todo.push(t.getCause()); }
            for (Throwable s : t.getSuppressed()) { todo.push(s); }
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
