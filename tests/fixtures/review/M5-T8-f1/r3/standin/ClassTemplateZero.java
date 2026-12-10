package p;

import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.Parameter;
import org.junit.jupiter.params.ParameterizedClass;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;
import org.junit.jupiter.params.provider.ValueSource;

/** Vacuity one level down: the class template is the entry; its @Test runs, its zero-invocation template beside it verifies nothing. */
@Tag("deep")
@ParameterizedClass
@ValueSource(ints = {1})
class ClassTemplateZero {
    @Parameter int v;

    static Stream<String> none() { return Stream.empty(); }

    @Test
    void m() {}

    @ParameterizedTest(allowZeroInvocations = true)
    @MethodSource("none")
    void verifiesNothing(String s) {}
}
