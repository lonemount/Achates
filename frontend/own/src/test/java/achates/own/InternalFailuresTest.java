package achates.own;

import static org.junit.jupiter.api.Assertions.*;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.Arrays;
import java.util.concurrent.CountDownLatch;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class InternalFailuresTest {
    @Test void onlyTheFactoryMakesACrashForm() {
        OwnException check = new OwnException("message");
        Throwable cause = new IllegalStateException("tool");
        OwnException crash = OwnException.internal("message", cause);
        assertFalse(check.internal()); assertTrue(crash.internal());
        assertEquals(check.getMessage(), crash.getMessage()); assertSame(cause, crash.getCause());
    }

    private static Class<?> jobType() {
        return Arrays.stream(OwnChecker.class.getDeclaredClasses()).filter(c -> c.getSimpleName().equals("Job")).findFirst().orElseThrow();
    }
    private static Method worker() throws Exception {
        Method worker = OwnChecker.class.getDeclaredMethod("onBigStack", jobType());
        worker.setAccessible(true); return worker;
    }

    @Test void o1StackOverflowIsInternalAndACheckedFailureKeepsItsObject() throws Exception {
        Method worker = worker();
        StackOverflowError error = new StackOverflowError("tool stack");
        Object job = Proxy.newProxyInstance(jobType().getClassLoader(), new Class<?>[] {jobType()}, (p, m, a) -> { throw error; });
        InvocationTargetException thrown = assertThrows(InvocationTargetException.class, () -> worker.invoke(null, job));
        OwnException crash = assertInstanceOf(OwnException.class, thrown.getCause());
        assertTrue(crash.internal()); assertSame(error, crash.getCause());
        assertEquals("a method nests statements more deeply than the checker follows: no manifest", crash.getMessage());
        OwnException check = new OwnException("component check");
        Object checkedJob = Proxy.newProxyInstance(jobType().getClassLoader(), new Class<?>[] {jobType()}, (p, m, a) -> { throw check; });
        InvocationTargetException checked = assertThrows(InvocationTargetException.class, () -> worker.invoke(null, checkedJob));
        assertSame(check, checked.getCause()); assertFalse(check.internal());
    }

    @Test void o2InterruptedWaitIsInternal() throws Exception {
        Method worker = worker();
        CountDownLatch release = new CountDownLatch(1), done = new CountDownLatch(1);
        Object job = Proxy.newProxyInstance(jobType().getClassLoader(), new Class<?>[] {jobType()}, (p, m, a) -> {
            try { release.await(); return null; } finally { done.countDown(); }
        });
        try {
            Thread.currentThread().interrupt();
            InvocationTargetException thrown = assertThrows(InvocationTargetException.class, () -> worker.invoke(null, job));
            OwnException crash = assertInstanceOf(OwnException.class, thrown.getCause());
            assertTrue(crash.internal()); assertEquals("interrupted while checking", crash.getMessage());
            assertInstanceOf(InterruptedException.class, crash.getCause());
        } finally { Thread.interrupted(); release.countDown(); done.await(); }
    }
}
