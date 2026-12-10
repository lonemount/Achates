package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** M5-T1b's shape: the test fails with a throwable that Gradle's listener cannot report. */
@Tag("deep")
class ListenerThrow {
    static final class Unreportable extends VirtualMachineError {
        Unreportable() { super("unreportable"); }
        @Override public String getMessage() { throw new IllegalStateException("getMessage throws"); }
        @Override public String toString() { throw new IllegalStateException("toString throws"); }
        @Override public StackTraceElement[] getStackTrace() { throw new IllegalStateException("getStackTrace throws"); }
        @Override public void printStackTrace(java.io.PrintWriter w) { throw new IllegalStateException("printStackTrace throws"); }
        @Override public void printStackTrace(java.io.PrintStream s) { throw new IllegalStateException("printStackTrace throws"); }
    }

    @Test
    void failsUnreportably() { throw new Unreportable(); }

    @Test
    void passesAfter() {}
}
