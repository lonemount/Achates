package achates.cli.sub;   // Reviewer step 2 plant (M5-mutdeep-f2, step2.sh, section listing): copied to <scratch>/achates/cli/sub/Over2.java

import achates.conformance.Harness;
import achates.conformance.OpResult;

/** The declared bracketing class's simple name in another package, invoking a target with no bracket: refused. */
public final class Over2 {
    private Over2() {}
    public static OpResult op(Harness h, String n) { return h.runOperation(n); }
}
