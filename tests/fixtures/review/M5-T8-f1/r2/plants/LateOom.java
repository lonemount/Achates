package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** X2's question without a halt: the second invocation throws OutOfMemoryError, which JUnit rethrows as unrecoverable. */
@Tag("deep")
class LateOom {
    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void everyMethodAgrees(String compiler) {
        if (compiler.equals("ecj")) throw new OutOfMemoryError("planted");
    }
}
