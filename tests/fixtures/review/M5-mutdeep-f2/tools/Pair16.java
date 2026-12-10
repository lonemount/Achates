package achates.cli;   // Round 16's reviewer plant (M5-mutdeep-f2, step 0; probes16r.sh pair): compiled into a copy of the CLI's jar in a scratch directory

import achates.conformance.Harness;
import achates.conformance.OpResult;
import achates.diff.Diff;
import java.util.List;

/** A bracketing method named for one target that invokes another target too, and one that invokes its target twice: what the listing says of each invoke. */
final class Pair16 {
    private Pair16() {}
    static OpResult operation(Harness h, String n, Diff d) throws InterruptedException {   // named as bracketing for Harness.runOperation
        d.run(List.of());                                      // Diff.run, a second target, no bracket of its own
        return h.runOperation(n);
    }
    static OpResult twice(Harness h, String n) {               // named as bracketing: two invokes of its target
        h.runOperation(n);
        return h.runOperation(n);
    }
}
