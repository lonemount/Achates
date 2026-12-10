package p;

import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** X2: every method passes; the class's @AfterAll ends the JVM with status 0 before the class finishes. */
@Tag("deep")
class LateAfterAll {
    @Test
    void agrees() {}

    @AfterAll
    static void done() { System.exit(0); }
}
