package p;

import java.util.List;
import org.junit.jupiter.api.DynamicTest;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.TestFactory;

/** A deep factory with two dynamic tests (the green copy's factory). */
class FullFactory {
    @Tag("deep")
    @TestFactory
    List<DynamicTest> fullFactory() {
        return List.of(DynamicTest.dynamicTest("javac/A", () -> {}), DynamicTest.dynamicTest("ecj/B", () -> {}));
    }
}
