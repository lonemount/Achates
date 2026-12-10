package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** JVMS 4.2.1/4.2.2/4.3 syntax is distinct from the IR's method-id vocabulary (2.2). */
@Tag("fast")
class StackDescriptorsTest {
    @ParameterizedTest @ValueSource(strings = {"p/A B", "p/A<B", "p/A>B", "p/A#B", "p/A(B", "p/A)B", "p/A\"B", "p/A\\B", "p/A\tB"})
    void jvmClassNamesKeepTheirStackEffectsWithoutBecomingIrNames(String name) {
        String type = "L" + name + ";";
        assertTrue(StackDescriptors.field(type));
        assertTrue(StackDescriptors.field("[" + type));
        assertTrue(StackDescriptors.method("(" + type + ")V"));
        assertTrue(StackDescriptors.method("()" + type));
        assertTrue(MethodIds.parse("p.C#q(" + type + ")V").isEmpty());
        assertTrue(MethodIds.parse("p.C#q()" + type).isEmpty());
    }

    @Test void theRestOfTheUnicodeCodespaceIsAllowedInJvmNames() {
        for (String name : List.of("A" + (char) 0, "A" + (char) 127, "A" + (char) 0xd800, "A😀")) {
            assertTrue(StackDescriptors.field("L" + name + ";"));
            assertTrue(StackDescriptors.method("(L" + name + ";)L" + name + ";"));
        }
    }

    @Test void completeFieldAndMethodDescriptorsUseTheJvmProductions() {
        for (String type : List.of("B", "C", "D", "F", "I", "J", "S", "Z", "Lp/C;", "[[J", "[Lp/C;", "[".repeat(255) + "I")) {
            assertTrue(StackDescriptors.field(type), type);
            assertTrue(StackDescriptors.method("(" + type + ")" + type), type);
        }
        assertTrue(StackDescriptors.method("()V"));
        assertTrue(StackDescriptors.method("(IJ[FLp/C;)D"));
        for (String type : List.of("", "V", "X", "[", "[V", "L;", "L/C;", "Lp//C;", "Lp/C/;", "Lp.C;", "Lp/[C;", "Lp/C", "II", "Lp/C;;", "[".repeat(256) + "I")) {
            assertFalse(StackDescriptors.field(type), type);
            // Empty and II are valid parameter lists, though neither is one field type; V is a valid result only.
            assertEquals(type.isEmpty() || type.equals("II"), StackDescriptors.method("(" + type + ")I"), type);
            assertEquals(type.equals("V"), StackDescriptors.method("()" + type), type);
        }
        for (String descriptor : List.of("", "I", "(I", "(I)", "(V)V", "()X", "()VV", "()Vextra", "(I))V")) {
            assertFalse(StackDescriptors.method(descriptor), descriptor);
        }
    }
}
