package achates.jdkclosure;

import static org.junit.jupiter.api.Assertions.*;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Renders in the Gradle test JVM: its own arguments are all on the renderer's allow-list as they are, with no module option (round 4, F3; RendererArgumentsTest.theGradleTestJvmsOwnArgumentsPassTheListAsTheyAre says which and why). */
@Tag("gate")
class JdkErrorRowTest {
    @Test void plantedPinnedJdkInternalErrorRowIsBlockedAtNew() throws IOException {
        MethodId plant = new MethodId("java/lang/invoke/MethodHandleStatics", "newInternalError",
                "(Ljava/lang/String;)Ljava/lang/InternalError;");
        String listing = new String(new ClosureListing(new JdkImage()).render(List.of(plant)), StandardCharsets.UTF_8);
        assertTrue(listing.contains(plant + " outside-G instruction=1 new java/lang/InternalError"), listing);
        assertTrue(listing.contains("verdict 00 blocked"));
        assertFalse(listing.contains("java/lang/InternalError#<init>"));
    }

    @Test void pinnedRowsHave36AdmissionsAndSixRangeCheckBlocks() throws IOException {
        String listing = new String(new ClosureListing(new JdkImage()).render(ModelRoots.all()), StandardCharsets.UTF_8);
        assertEquals(36, listing.lines().filter(s -> s.matches("verdict [0-9]+ admitted")).count());
        assertEquals(6, listing.lines().filter(s -> s.matches("verdict [0-9]+ blocked")).count());
        assertEquals(6, listing.lines().filter(s -> s.contains("java/util/Arrays#rangeCheck(III)V outside-G instruction=4 new java/lang/IllegalArgumentException")).count());
        assertEquals(6, listing.lines().filter(s -> s.startsWith("clone ")).count());
        for (String line : listing.lines().filter(s -> s.startsWith("root ")).toList()) {
            assertTrue(line.contains("class-flags=0x0031"), line); // public final super
            assertTrue(line.matches(".*method-flags=0x0(009|109)"), line); // public static, optionally native
        }
        assertFalse(listing.contains("#<clinit>"));
    }
}
