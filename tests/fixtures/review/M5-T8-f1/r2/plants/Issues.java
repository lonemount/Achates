package p;

import org.junit.jupiter.api.Nested;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** R1's "an issue": deep test methods JUnit 5.14 does not run, each reported at discovery; one method that runs. */
@Tag("deep")
class Issues {
    @Test
    void runs() {}

    @Test
    private void privateTest() {}

    @Test
    int returnsAValue() { return 0; }

    class InnerNotNested {
        @Test
        void inner() {}
    }

    @Nested
    static class StaticNested {
        @Test
        void s() {}
    }
}
