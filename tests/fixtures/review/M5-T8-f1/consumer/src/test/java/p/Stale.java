package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** A plain passing class, removed between two runs to see whether its XML outlives it. */
@Tag("deep")
class Stale {
    @Test
    void s() {}
}
