package p;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Nested;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** A nested class and display names on the class and a method. */
@DisplayName("Pretty outer")
class Outer {
    @Tag("deep")
    @DisplayName("pretty method")
    @Test
    void m() {}

    @Nested
    @DisplayName("Pretty inner")
    class In {
        @Tag("deep")
        @Test
        void n() {}
    }
}
