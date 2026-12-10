package achates.cli;

import achates.ir.NodeNotHandled;
import java.util.Collections;
import java.util.IdentityHashMap;

/** Keeps an unfinished CLI pipeline consumer's stop out of reports and memo caches. */
final class NodeFailures {
    private NodeFailures() {}

    /** The node stop in a failure's cause chain, or null; worker threads may wrap it. */
    static NodeNotHandled find(Throwable failure) {
        var seen = Collections.newSetFromMap(new IdentityHashMap<Throwable, Boolean>());
        for (Throwable cause = failure; cause != null && seen.add(cause); cause = cause.getCause()) {
            if (cause instanceof NodeNotHandled node) {
                return node;
            }
        }
        return null;
    }

    /** A consumer stop aborts the command, even where other failures become per-method results. */
    static void rethrow(Throwable failure) {
        NodeNotHandled node = find(failure);
        if (node != null) {
            throw node;
        }
    }
}
