package p;

import java.util.stream.Stream;
import org.junit.jupiter.api.Nested;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.Parameter;
import org.junit.jupiter.params.ParameterizedClass;
import org.junit.jupiter.params.provider.MethodSource;

/** K4 below a class: a passing method beside a nested class template with zero invocations. */
@Tag("deep")
class ONest {
    static Stream<String> none() { return Stream.empty(); }

    @Test
    void ok() {}

    @Nested
    @ParameterizedClass(allowZeroInvocations = true)
    @MethodSource("p.ONest#none")
    class Z {
        @Parameter String compiler;

        @Test
        void m() {}
    }
}
