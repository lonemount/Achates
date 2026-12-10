package achates.cli;   // Reviewer step 2 plants (M5-mutdeep-f2, step2.sh, section listing): compiled into a copy of the CLI's jar in a scratch directory

import achates.conformance.Harness;
import achates.conformance.OpResult;
import achates.diff.Diff;
import java.util.List;
import java.util.function.Function;
import java.util.function.UnaryOperator;

// Caller-side shapes against the built listing (References check) and its declaration (brackets.tsv). Each case puts only its own
// classes into a planted CLI jar, beside a MutationCalls without its operation method, and declares its own binding for
// Harness.runOperation in place of MutationCalls.operation's.

/** Declared bracketing for Harness.runOperation, well formed: allowed (the control). */
final class Good2 {
    private Good2() {}
    static OpResult op(Harness h, String n, MutationHits.Trace t) {
        var b = MutationHits.open(t);
        try { return h.runOperation(n); } finally { MutationHits.close(b); }
    }
}

/** Declared; opens its bracket, invokes its target once, and Diff.run too: a second target, refused. */
final class Second2 {
    private Second2() {}
    static OpResult op(Harness h, String n, Diff d, MutationHits.Trace t) throws InterruptedException {
        var b = MutationHits.open(t);
        try { d.run(List.of()); return h.runOperation(n); } finally { MutationHits.close(b); }
    }
}

/** Declared; its target twice inside one bracket: a stop (item 5: once). */
final class Twice2 {
    private Twice2() {}
    static OpResult op(Harness h, String n, MutationHits.Trace t) {
        var b = MutationHits.open(t);
        try { h.runOperation(n); return h.runOperation(n); } finally { MutationHits.close(b); }
    }
}

/** Declared; the target invoked before the bracket opens: a stop (N78's B18Late). */
final class Late2 {
    private Late2() {}
    static OpResult op(Harness h, String n, MutationHits.Trace t) {
        OpResult r = h.runOperation(n);
        var b = MutationHits.open(t);
        try { return r; } finally { MutationHits.close(b); }
    }
}

/** Not declared, opens a bracket: a stop (N78's B18Undeclared). */
final class Undeclared2 {
    private Undeclared2() {}
    static OpResult op(Harness h, String n, MutationHits.Trace t) {
        var b = MutationHits.open(t);
        try { return h.runOperation(n); } finally { MutationHits.close(b); }
    }
}

/** Declared op(Harness,String,Trace); an overload op(Harness) and a nest member's op, neither declared: both refused. */
final class Over2 {
    private Over2() {}
    static OpResult op(Harness h, String n, MutationHits.Trace t) {
        var b = MutationHits.open(t);
        try { return h.runOperation(n); } finally { MutationHits.close(b); }
    }
    static OpResult op(Harness h) { return h.runOperation("iadd"); }
    static final class Inner { static OpResult op(Harness h, String n, MutationHits.Trace t) { return h.runOperation(n); } }
}

/** A method reference to OpResult::asCached (a handle to a flag setter outside its owners): refused. */
final class Handle2 {
    private Handle2() {}
    static UnaryOperator<OpResult> handle() { return OpResult::asCached; }
}

/** A lambda whose body invokes a target (its body a method of its own): refused. */
final class Lambda2 {
    private Lambda2() {}
    static Function<Harness, OpResult> lambda() { return h -> h.runOperation("iadd"); }
}

/** A string equal to a distinctive name of R: refused. */
final class Name2 {
    private Name2() {}
    static String name() { return "runVectors"; }
}
