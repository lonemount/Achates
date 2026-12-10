package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** A second deep class, so that a --tests filter can leave the worker's plan with a deep test and without p.Plain. */
@Tag("deep")
class Other {
    @Test
    void ok() {}
}
