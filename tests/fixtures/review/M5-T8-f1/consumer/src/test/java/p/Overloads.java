package p;

import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;

/** Two methods whose legacy reporting names coincide: t(X) for A.X and for B.X. */
@Tag("deep")
class Overloads {
    interface A { class X {} }
    interface B { class X {} }

    static Stream<A.X> ax() { return Stream.of(new A.X()); }
    static Stream<B.X> bx() { return Stream.of(new B.X()); }

    @ParameterizedTest
    @MethodSource("ax")
    void t(A.X x) {}

    @ParameterizedTest
    @MethodSource("bx")
    void t(B.X x) {}
}
