package achates.cli;

import achates.lift.LiftFailure;
import achates.structure.StructureFailure;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.util.ArrayList;
import java.util.List;

/**
 * SF0 by the text (docs/notes/m6-g3.md, SF0; docs/fixture-format.md 14, "Machine failures still end the command"): the one test of a
 * machine failure, PipelineFailures.root, on synthetic chains written from the sentence alone. A LinkageError in the cause chain of a
 * decided LiftFailure is the lifter's answer when every Error of the chain is a LinkageError and no VirtualMachineError stands in the
 * chain or in an exception suppressed in it, at any depth; everything else ends the command as before: an IOException, an
 * UncheckedIOException, an InterruptedException, a loop, any other Error, an internal failure, and a failure of another component.
 * Each case prints its outcome; a wrong one is a FAIL. Usage: java achates.cli.Sf0
 */
public final class Sf0 {
    private Sf0() {}

    record Case(String name, Throwable failure, boolean passes, Class<?> root) {}

    static LiftFailure decided(Throwable cause) {
        return new LiftFailure("p.X#f()I", "the class p.X cannot be linked on this JVM (synthetic): " + cause, cause);
    }

    public static void main(String[] args) {
        List<Case> cases = new ArrayList<>();
        cases.add(new Case("decided over VerifyError (G5's answer)", decided(new VerifyError("v")), true, VerifyError.class));
        cases.add(new Case("decided over ClassFormatError", decided(new ClassFormatError("c")), true, ClassFormatError.class));
        cases.add(new Case("decided over NoClassDefFoundError over ExceptionInInitializerError over RuntimeException",
                decided(new NoClassDefFoundError("n").initCause(new ExceptionInInitializerError(new RuntimeException("r")))), true, RuntimeException.class));
        cases.add(new Case("decided over RuntimeException over LinkageError (every Error a LinkageError)",
                decided(new RuntimeException("r", new LinkageError("l"))), true, LinkageError.class));
        cases.add(new Case("decided with no cause", new LiftFailure("p.X#f()I", "decided, no cause"), true, LiftFailure.class));
        cases.add(new Case("decided over Malformed-like IllegalArgumentException (the reader's own cause)",
                decided(new IllegalArgumentException("CF1: ...")), true, IllegalArgumentException.class));
        LinkageError suppressedOom = new LinkageError("l");
        suppressedOom.addSuppressed(new OutOfMemoryError("oom"));
        cases.add(new Case("decided over LinkageError with a suppressed OutOfMemoryError", decided(suppressedOom), false, null));
        cases.add(new Case("decided over LinkageError over InternalError (a VirtualMachineError)", decided(new LinkageError("l", new InternalError("i"))), false, null));
        cases.add(new Case("decided over LinkageError over IOException", decided(new LinkageError("l", new IOException("io"))), false, null));
        cases.add(new Case("decided over LinkageError over RuntimeException over StackOverflowError",
                decided(new LinkageError("l", new RuntimeException("r", new StackOverflowError()))), false, null));
        cases.add(new Case("decided over AssertionError (an Error that is no LinkageError)", decided(new AssertionError("a")), false, null));
        cases.add(new Case("decided over LinkageError over InterruptedException", decided(new LinkageError("l", new InterruptedException("i"))), false, null));
        cases.add(new Case("decided over LinkageError over UncheckedIOException", decided(new LinkageError("l", new UncheckedIOException(new IOException("io")))), false, null));
        RuntimeException deep = new RuntimeException("deep");
        deep.addSuppressed(new OutOfMemoryError("oom"));
        LinkageError deepSuppressed = new LinkageError("l");
        deepSuppressed.addSuppressed(deep);
        cases.add(new Case("decided over LinkageError whose suppressed exception suppresses an OutOfMemoryError (depth 2)", decided(deepSuppressed), false, null));
        LinkageError loopA = new LinkageError("a");
        RuntimeException loopB = new RuntimeException("b");
        loopA.initCause(loopB);
        loopB.initCause(loopA);
        cases.add(new Case("decided over a cause chain that loops", decided(loopA), false, null));
        LiftFailure topSuppressed = decided(new VerifyError("v"));
        topSuppressed.addSuppressed(new OutOfMemoryError("oom"));
        cases.add(new Case("decided over VerifyError, the failure itself suppressing an OutOfMemoryError", topSuppressed, false, null));
        cases.add(new Case("internal LiftFailure over VerifyError", LiftFailure.internal("p.X#f()I", "m", new VerifyError("v")), false, null));
        cases.add(new Case("decided StructureFailure over LinkageError (another component)", new StructureFailure("p.X#f()I", "m", new LinkageError("l")), false, null));
        cases.add(new Case("IllegalStateException over LinkageError (a RuntimeException)", new IllegalStateException("s", new LinkageError("l")), false, null));

        int fails = 0;
        for (Case c : cases) {
            String outcome;
            boolean passed;
            Throwable root = null;
            try {
                root = PipelineFailures.root(c.failure());
                passed = true;
                outcome = "passes, root " + root.getClass().getSimpleName();
            } catch (IllegalStateException e) {
                passed = false;
                outcome = "ends the command (" + e.getMessage() + ")";
            }
            boolean ok = passed == c.passes() && (!passed || c.root().isInstance(root));
            if (!ok) fails++;
            System.out.println((ok ? "ok   " : "FAIL ") + c.name() + ": " + outcome + (ok ? "" : ", expected " + (c.passes() ? "passes" : "ends the command")));
        }
        boolean internal = PipelineFailures.isInternal(decided(new VerifyError("v")));
        System.out.println((internal ? "FAIL " : "ok   ") + "isInternal reads the failure's own flag alone: decided over VerifyError is " + (internal ? "internal" : "decided"));
        if (internal) fails++;
        System.out.println("sum sf0 " + cases.size() + " chains, " + fails + " wrong");
        System.exit(fails == 0 ? 0 : 1);
    }
}
