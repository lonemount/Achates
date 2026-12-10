package achates.cli.sub;   // P45's javac plants in another package (architect, M5-mutdeep-f2 round 16): the simple names of a bracketing class and of a hashed class

import achates.conformance.Harness;
import achates.conformance.OpResult;

/** The bracketing class's simple name and method, another package: achates/cli/sub/Bracket16 is another binary name: refused. */
final class Bracket16 {
    private Bracket16() {}
    static OpResult operation(Harness h, String n) { return h.runOperation(n); }
}

/**
 * A hashed class's simple name in a sub-package. refs15.py counted every achates/cli/... class of that simple name as hashed, so this call was
 * allowed; K (a)'s pattern (achates/cli/GoldenIr or achates/cli/GoldenIr$...) does not compare it. By binary name it is the caller side: refused.
 */
final class GoldenIr {
    private GoldenIr() {}
    static OpResult x(Harness h) { return h.runOperation("iadd"); }
}
