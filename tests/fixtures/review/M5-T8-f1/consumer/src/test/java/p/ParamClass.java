package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.Parameter;
import org.junit.jupiter.params.ParameterizedClass;
import org.junit.jupiter.params.provider.ValueSource;

/** A parameterized class (JUnit 5.13+): the class is the template, each invocation runs every method. */
@Tag("deep")
@ParameterizedClass
@ValueSource(ints = {1, 2})
class ParamClass {
    @Parameter int v;

    @Test
    void m() {}
}
