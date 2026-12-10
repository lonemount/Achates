package p;

import static org.junit.jupiter.api.Assumptions.assumeTrue;

import org.junit.jupiter.api.Disabled;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** A disabled test and an aborted assumption, both tagged deep. */
@Tag("deep")
class Skips {
    @Disabled("by design")
    @Test
    void disabled() {}

    @Test
    void aborted() { assumeTrue(false, "the assumption fails"); }

    @Test
    void passes() {}
}
