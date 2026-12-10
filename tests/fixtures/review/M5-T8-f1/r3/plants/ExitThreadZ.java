package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Runs after ExitThread (name order) and outlasts its thread's delay. */
@Tag("deep")
class ExitThreadZ {
    @Test
    void slow() throws InterruptedException { Thread.sleep(3000); }
}
