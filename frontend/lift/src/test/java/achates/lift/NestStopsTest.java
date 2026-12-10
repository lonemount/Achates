package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** KS2.5: no failed nest query becomes a fabricated constructor access verdict. */
@Tag("fast")
class NestStopsTest {
    @Test void aLoadFailureStopsTheToolWithTheCallingMethod() {
        JvmVerifier verifier = new JvmVerifier(new World(ClassPath.ofClasses(Map.of()), true));
        LiftFailure failure = assertThrows(LiftFailure.class, () -> verifier.nest("p.C#f()V", "p/Missing", "p/Other"));
        assertTrue(failure.internal());
        assertEquals("p.C#f()V", failure.methodId());
        assertInstanceOf(ClassNotFoundException.class, failure.getCause());
    }

    @Test void interruptionIsPreservedAndStopsTheTool() {
        JvmVerifier verifier = new JvmVerifier(new World(ClassPath.ofClasses(Map.of()), true));
        Thread.currentThread().interrupt();
        try {
            LiftFailure failure = assertThrows(LiftFailure.class, () -> verifier.nest("p.C#f()V", "p/Missing", "p/Other"));
            assertTrue(failure.internal());
            assertTrue(Thread.currentThread().isInterrupted());
            assertInstanceOf(InterruptedException.class, failure.getCause());
        } finally { Thread.interrupted(); }
    }
}
