package p;

import java.util.List;
import java.util.stream.Stream;
import org.junit.jupiter.api.DynamicContainer;
import org.junit.jupiter.api.DynamicNode;
import org.junit.jupiter.api.DynamicTest;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.TestFactory;

/** Vacuity one level down: the factory is the entry; one dynamic test runs, the dynamic container beside it holds nothing. */
class FactoryEmptyContainer {
    @Tag("deep")
    @TestFactory
    List<DynamicNode> perCompiler() {
        return List.of(DynamicTest.dynamicTest("javac/A", () -> {}), DynamicContainer.dynamicContainer("ecj", Stream.empty()));
    }
}
