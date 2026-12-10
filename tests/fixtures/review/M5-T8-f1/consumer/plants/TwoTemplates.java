package p;

import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;
import org.junit.jupiter.params.provider.ValueSource;

/** Two deep templates in one class: one whose source yields nothing (allowed), one with default invocation names. */
@Tag("deep")
class TwoTemplates {
    static Stream<String> none() { return Stream.empty(); }

    @ParameterizedTest(allowZeroInvocations = true)
    @MethodSource("none")
    void verifiesNothing(String s) {}

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void everyMethodAgrees(String compiler) {}
}
