package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** X3: one class name in two modules. In module b (-Dsame.halt=true on its task) the test ends its JVM with status 0. */
@Tag("deep")
class Same {
    @Test
    void m() {
        if (Boolean.getBoolean("same.halt")) Runtime.getRuntime().halt(0);
    }
}
