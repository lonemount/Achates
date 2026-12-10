package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** A test that exits its JVM with status 0 (shutdown hooks run); p.Plain (after it in order) then never runs. */
@Tag("deep")
class HaltE {
    @Test
    void exitsTheJvm() { System.exit(0); }
}
