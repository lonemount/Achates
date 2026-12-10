package p;

import java.util.List;
import org.junit.jupiter.api.DynamicTest;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.TestFactory;

/** Two deep factories in one class: one empty (JUnit: a pass with no children), one with named dynamic tests. */
class Factories {
    @Tag("deep")
    @TestFactory
    List<DynamicTest> emptyFactory() {
        return List.of();
    }

    @Tag("deep")
    @TestFactory
    List<DynamicTest> fullFactory() {
        return List.of(DynamicTest.dynamicTest("javac/A", () -> {}), DynamicTest.dynamicTest("ecj/B", () -> {}));
    }
}
