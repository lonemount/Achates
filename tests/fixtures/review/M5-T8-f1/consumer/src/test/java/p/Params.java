package p;

import org.junit.jupiter.api.RepeatedTest;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** Templates: a parameterized method with a custom invocation name, and a repeated test. */
@Tag("deep")
class Params {
    @ParameterizedTest(name = "{0} named")
    @ValueSource(strings = {"x", "y"})
    void p(String s) {}

    @RepeatedTest(2)
    void r() {}
}
