package achates.cli;   // P40's javac plants (architect, M5-mutdeep-f2 round 15): compiled into a scratch jar, never installed

import achates.conformance.Harness;
import achates.conformance.OpResult;
import achates.diff.Diff;
import achates.diff.MethodResult;
import achates.diff.Unit;
import java.util.List;
import java.util.concurrent.Callable;

/** Calls into result code that are not bracketed, in each form javac emits; none of these methods is a bracketing method. */
final class Plants15 {
    private Plants15() {}
    static OpResult unbracketedInvoke(Harness h) { return h.runOperation("iadd"); }             // an invoke of a target, not in a bracketing method
    static List<OpResult> throughRun(Harness h) { return h.run(List.of("iadd"), true); }       // F31's case: a hashed method that holds the calls
    static Callable<List<MethodResult>> lambdaBody(Diff d, List<Unit> u) { return () -> d.run(u); }   // the invoke is in a synthetic method
    static Callable<OpResult> methodReference(Harness h) { return h::runVectors; }             // a handle
    static String byName() { return "runOperation"; }                                          // a name reflection could use
}

/** A class named as bracketing (its two methods are on the probe's list), each misusing it: neither is allowed. */
final class BracketBad15 {
    private BracketBad15() {}
    static List<OpResult> run(Harness h) { return h.run(List.of("iadd"), false); }             // result code that is not a target
    static Callable<OpResult> deferred(Harness h) { return () -> h.runOperation("iadd"); }     // the call is in the lambda's own method
}
