package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import java.io.IOException;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class PipelineFailuresTest {
    @Test void rawAndWrappedIoAbortBeforeAnErrorCanBecomeAPartJudgement() {
        IOException io = new IOException("unreadable classpath");
        IllegalStateException direct = assertThrows(IllegalStateException.class, () -> PipelineFailures.root(io));
        assertSame(io, direct.getCause());
        RuntimeException wrapper = new RuntimeException("lifter wrapper", new Exception("middle", io));
        assertSame(wrapper, assertThrows(RuntimeException.class, () -> PipelineFailures.root(wrapper)));
        assertSame(wrapper, assertThrows(RuntimeException.class, () -> PipelineFailures.internal(wrapper)));
    }

    @Test void normalProductFailuresKeepTheirRootAndCycleAndMachineFailuresStillAbort() {
        IllegalArgumentException leaf = new IllegalArgumentException("refusal");
        RuntimeException wrapper = new RuntimeException(leaf);
        assertSame(leaf, PipelineFailures.root(wrapper));
        Exception a = new Exception("a"), b = new Exception("b", a);
        a.initCause(b);
        assertThrows(IllegalStateException.class, () -> PipelineFailures.root(a));
        for (Throwable fatal : new Throwable[]{new Error("VM"), new InterruptedException("stop"),
                new java.io.UncheckedIOException(new IOException("disk"))}) {
            assertThrows(IllegalStateException.class, () -> PipelineFailures.root(new Exception("outer", fatal)));
        }
    }
}
