package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** A plain passing class that stays. */
@Tag("deep")
class Plain {
    @Test
    void ok() {}
}
