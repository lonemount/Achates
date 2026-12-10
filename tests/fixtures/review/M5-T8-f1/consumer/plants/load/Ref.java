package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** A deep test class that cannot be loaded at run time: its superclass is absent from the runtime class path. */
@Tag("deep")
class Ref extends h.Helper {
    @Test
    void t() {}
}
