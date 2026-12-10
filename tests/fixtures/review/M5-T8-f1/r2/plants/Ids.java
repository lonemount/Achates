package p;

import java.util.List;
import java.util.stream.Stream;
import org.junit.jupiter.api.DynamicContainer;
import org.junit.jupiter.api.DynamicNode;
import org.junit.jupiter.api.DynamicTest;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.TestFactory;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.Arguments;
import org.junit.jupiter.params.provider.MethodSource;

/** Unique ids with brackets in a parameter type, a generic, and a dynamic container (R4: a result's entry is a prefix). */
@Tag("deep")
class Ids {
    static Stream<Arguments> arrays() { return Stream.of(Arguments.of((Object) new String[] {"a"})); }
    static Stream<List<String>> lists() { return Stream.of(List.of("a")); }

    @ParameterizedTest
    @MethodSource("arrays")
    void arr(String[] a) {}

    @ParameterizedTest
    @MethodSource("lists")
    void list(List<String> a) {}

    @TestFactory
    List<DynamicNode> nested() {
        return List.of(DynamicContainer.dynamicContainer("javac", Stream.of(DynamicTest.dynamicTest("A", () -> {}))));
    }
}
