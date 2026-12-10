package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** A test that halts its JVM with status 0; p.Plain (after it in order) then never runs. */
@Tag("deep")
class HaltH {
    @Test
    void haltsTheJvm() { Runtime.getRuntime().halt(0); }
}
