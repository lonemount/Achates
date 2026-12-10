package achates.cli;   // P45's javac plants (architect, M5-mutdeep-f2 round 16): compiled into a copy of the CLI's jar in a scratch directory, never installed

import achates.conformance.Harness;
import achates.conformance.OpResult;
import java.util.function.Supplier;

/**
 * The confusions of F34's class, each a method that invokes a target with no bracket and shares a name with the bracketing method
 * {@code achates/cli/Bracket16.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult;}: only that one is
 * allowed. The reviewer's round-15 plants ({@code Bracket15}) are compiled beside this file from their own sources.
 */
final class Bracket16 {
    private Bracket16() {}
    static OpResult operation(Harness h, String n) { return h.runOperation(n); }   // the bracketing method (the builder's would open the bracket): allowed
    static OpResult operation(Harness h) { return h.runOperation("iadd"); }        // an overload: the same owner and name, another descriptor: refused
    static OpResult deferred(Harness h, String n) {                                 // the body is lambda$deferred$0, a synthetic method of its own: refused
        Supplier<OpResult> s = () -> h.runOperation(n);
        return s.get();
    }
    static final class Inner {                                                      // a nest member, achates/cli/Bracket16$Inner: another binary name: refused
        static OpResult operation(Harness h, String n) { return h.runOperation(n); }
    }
}

/** Named like a nest member of a hashed class, with no NestHost: K (a) compares it (only in B), and the listing counts it hashed. */
final class GoldenIr$Fake {
    private GoldenIr$Fake() {}
    static OpResult x(Harness h) { return h.runOperation("iadd"); }
}
