package p;

import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.Parameter;
import org.junit.jupiter.params.ParameterizedClass;
import org.junit.jupiter.params.provider.MethodSource;

/** K4 at the entry: a class template with zero invocations (allowed); its method never runs. */
@Tag("deep")
@ParameterizedClass(allowZeroInvocations = true)
@MethodSource("none")
class ZeroClass {
    @Parameter String compiler;

    static Stream<String> none() { return Stream.empty(); }

    @Test
    void m() {}
}
