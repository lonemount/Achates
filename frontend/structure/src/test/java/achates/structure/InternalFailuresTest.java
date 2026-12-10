package achates.structure;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.lift.BlockForm;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.Callable;
import java.util.concurrent.CountDownLatch;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class InternalFailuresTest {
    private static final String ID = "p.T#f()I";

    @Test void constructorsAndFactoryKeepTheSameDiagnostic() {
        Throwable cause = new IllegalStateException("tool");
        StructureFailure decided = new StructureFailure(ID, "message", cause);
        StructureFailure crash = StructureFailure.internal(ID, "message", cause);
        assertFalse(decided.internal()); assertFalse(new StructureFailure(ID, "message").internal());
        assertTrue(crash.internal()); assertEquals(decided.getMessage(), crash.getMessage());
        assertEquals(decided.methodId(), crash.methodId()); assertSame(cause, crash.getCause());
    }

    @Test void s1ABlockCheckIsStillDecided() {
        BlockForm.Lifted empty = new BlockForm.Lifted(ID, Ir.Compiler.assembler, List.of(), new Ir.Ret(Ir.Type.I, false, false), List.of(), List.of());
        assertFalse(assertThrows(StructureFailure.class, () -> Structurer.structure(empty)).internal());
    }

    private static Method worker() throws Exception {
        Method method = Structurer.class.getDeclaredMethod("onLargeStack", String.class, Callable.class);
        method.setAccessible(true); return method;
    }

    @Test void s2TheWorkerPreservesBothStructureFailureObjectsAndWrapsCrashes() throws Exception {
        Method worker = worker();
        for (StructureFailure failure : List.of(new StructureFailure(ID, "check"), StructureFailure.internal(ID, "tool", new IllegalStateException()))) {
            InvocationTargetException thrown = assertThrows(InvocationTargetException.class, () -> worker.invoke(null, ID, (Callable<Object>) () -> { throw failure; }));
            assertSame(failure, thrown.getCause());
        }
        for (Throwable failure : List.of(new IllegalStateException("tool"), new StackOverflowError("tool"), new Exception("checked tool"))) {
            InvocationTargetException thrown = assertThrows(InvocationTargetException.class, () -> worker.invoke(null, ID, (Callable<Object>) () -> {
                if (failure instanceof Error error) { throw error; } throw (Exception) failure;
            }));
            StructureFailure crash = assertInstanceOf(StructureFailure.class, thrown.getCause());
            assertTrue(crash.internal()); assertSame(failure, crash.getCause());
            assertEquals(ID + ": internal error: " + failure, crash.getMessage());
        }
    }

    @Test void s2TheInterruptedJoinIsInternal() throws Exception {
        Method worker = worker();
        CountDownLatch release = new CountDownLatch(1), done = new CountDownLatch(1);
        try {
            Thread.currentThread().interrupt();
            InvocationTargetException thrown = assertThrows(InvocationTargetException.class, () -> worker.invoke(null, ID, (Callable<Object>) () -> {
                try { release.await(); return null; } finally { done.countDown(); }
            }));
            StructureFailure crash = assertInstanceOf(StructureFailure.class, thrown.getCause());
            assertTrue(crash.internal()); assertEquals(ID + ": interrupted", crash.getMessage());
            assertInstanceOf(InterruptedException.class, crash.getCause());
        } finally { Thread.interrupted(); release.countDown(); done.await(); }
    }

    private static Ir.Document doc(Ir.Return statement) {
        return new Ir.Document(List.of(new Ir.Lifted(ID, Ir.Compiler.assembler, List.of(), new Ir.Ret(Ir.Type.I, false, false), List.of(), List.of(statement))));
    }

    @Test void s3ReturnedErrorsAreDecidedAndAWriterExceptionIsInternal() throws Exception {
        Method validate = Structurer.class.getDeclaredMethod("validate", Ir.Document.class);
        validate.setAccessible(true);
        InvocationTargetException checked = assertThrows(InvocationTargetException.class, () -> validate.invoke(null, doc(new Ir.Return(new Ir.Const(Ir.Type.J, "0"), Optional.empty()))));
        assertFalse(assertInstanceOf(StructureFailure.class, checked.getCause()).internal());
        InvocationTargetException crashed = assertThrows(InvocationTargetException.class, () -> validate.invoke(null, doc(new Ir.Return(new Ir.Const(Ir.Type.I, "0"), null))));
        StructureFailure failure = assertInstanceOf(StructureFailure.class, crashed.getCause());
        assertTrue(failure.internal());
        assertInstanceOf(NullPointerException.class, failure.getCause());
        assertTrue(failure.getMessage().startsWith(ID + ": the structured document cannot be written and checked: "));
    }
}
