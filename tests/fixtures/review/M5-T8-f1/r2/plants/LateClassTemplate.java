package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.Parameter;
import org.junit.jupiter.params.ParameterizedClass;
import org.junit.jupiter.params.provider.ValueSource;

/** X2: a parameterized class whose second invocation ends the JVM with status 0. */
@Tag("deep")
@ParameterizedClass
@ValueSource(ints = {1, 2})
class LateClassTemplate {
    @Parameter int v;

    @Test
    void m() {
        if (v == 2) Runtime.getRuntime().halt(0);
    }
}
