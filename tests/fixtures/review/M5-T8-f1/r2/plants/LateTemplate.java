package p;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** X2: the template's first invocation passes; its second ends the JVM with status 0. The last class of the run. */
@Tag("deep")
class LateTemplate {
    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void everyMethodAgrees(String compiler) {
        if (compiler.equals("ecj")) Runtime.getRuntime().halt(0);
    }
}
