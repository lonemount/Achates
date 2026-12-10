package achates.emit;

import static org.junit.jupiter.api.Assertions.*;

import achates.own.OwnException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.concurrent.Callable;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class InternalFailuresTest {
    @Test void theFactoryKeepsTheMessageAndCause() {
        EmitException check = new EmitException("message");
        Throwable cause = new IllegalStateException("tool");
        EmitException crash = EmitException.internal("message", cause);
        assertFalse(check.internal()); assertTrue(crash.internal());
        assertEquals(check.getMessage(), crash.getMessage()); assertSame(cause, crash.getCause());
    }

    @Test void e1StackOverflowIsInternalAndACheckedFailureKeepsItsObject() throws Exception {
        Method worker = LeanEmitter.class.getDeclaredMethod("onBigStack", Callable.class);
        worker.setAccessible(true);
        StackOverflowError error = new StackOverflowError("tool stack");
        InvocationTargetException thrown = assertThrows(InvocationTargetException.class, () -> worker.invoke(null, (Callable<Object>) () -> { throw error; }));
        EmitException crash = assertInstanceOf(EmitException.class, thrown.getCause());
        assertTrue(crash.internal()); assertSame(error, crash.getCause());
        assertEquals("a method nests or chains more deeply than the emitter follows", crash.getMessage());
        EmitException check = new EmitException("component check");
        InvocationTargetException checked = assertThrows(InvocationTargetException.class, () -> worker.invoke(null, (Callable<Object>) () -> { throw check; }));
        assertSame(check, checked.getCause()); assertFalse(check.internal());
    }

    @Test void e2AnOwnExceptionKeepsItsFormExactly() {
        OwnException check = new OwnException("checker message");
        OwnException crash = OwnException.internal("checker message", new StackOverflowError());
        EmitException decided = LeanEmitter.checkerFailure(check);
        EmitException internal = LeanEmitter.checkerFailure(crash);
        assertFalse(decided.internal()); assertTrue(internal.internal());
        assertEquals(decided.getMessage(), internal.getMessage()); assertSame(crash, internal.getCause());
        assertEquals("the checker gives the document no manifest, nothing is emitted: checker message", internal.getMessage());
    }
}
