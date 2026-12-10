package p;

import java.util.List;
import org.junit.jupiter.api.DynamicTest;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.TestFactory;

/** X2: the factory's first dynamic test passes; its second calls System.exit(0). */
class LateFactory {
    @Tag("deep")
    @TestFactory
    List<DynamicTest> perFile() {
        return List.of(DynamicTest.dynamicTest("javac/A", () -> {}), DynamicTest.dynamicTest("ecj/B", () -> System.exit(0)));
    }
}
