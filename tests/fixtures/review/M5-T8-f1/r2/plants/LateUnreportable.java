package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** The repair's question: M5-T1b's shape (round 1's ListenerThrow) in a template's second invocation. Does the template finish SUCCESSFUL? */
@Tag("deep")
class LateUnreportable {
    static final class Unreportable extends VirtualMachineError {
        Unreportable() { super("unreportable"); }
        @Override public String getMessage() { throw new IllegalStateException("getMessage throws"); }
        @Override public String toString() { throw new IllegalStateException("toString throws"); }
        @Override public StackTraceElement[] getStackTrace() { throw new IllegalStateException("getStackTrace throws"); }
        @Override public void printStackTrace(java.io.PrintWriter w) { throw new IllegalStateException("printStackTrace throws"); }
        @Override public void printStackTrace(java.io.PrintStream s) { throw new IllegalStateException("printStackTrace throws"); }
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void everyMethodAgrees(String compiler) {
        if (compiler.equals("ecj")) throw new Unreportable();
    }
}
