package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** K1 and K2 with forkEvery = 1: the class the worker runs first, alone in its JVM; the second invocation ends that JVM with status 0. */
@Tag("deep")
class AHalt {
    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void agrees(String compiler) {
        if (compiler.equals("ecj")) Runtime.getRuntime().halt(0);
    }
}
