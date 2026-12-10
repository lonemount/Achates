package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import java.util.List;
import org.junit.jupiter.api.Test;

/** M12-T2 section 4: the real Gradle JVM, and R2's literal maps plants. */
class LaunchFrameTest {
    private static final String JVM = "7f000000-7f100000 r-xp 00000000 00:38 60487848 /opt/java/openjdk/lib/server/libjvm.so";
    private static final String PREFIX = "7f100000-7f200000 r-xp 00000000 00:38 60487849  ";

    @Test
    void theTestWorkersLaunchFramePasses() {
        assertNull(JvmVerifier.measureLaunchFrameProblem());
        assertNull(JvmVerifier.measurementProblem());
    }

    @Test
    void mapsRecognizeTheLastPathElementWithSpacesAndOneDeletedSuffix() {
        for (String path : List.of("/opt/java/openjdk/lib/libinstrument.so", "/tmp/jdk copy/lib/libinstrument.so",
                "/tmp/jdkcopy2/lib/libinstrument.so (deleted)")) {
            JvmVerifier.Problem problem = JvmVerifier.instrumentationProblem(List.of(JVM, " \t" + PREFIX + path + "  "));
            assertNotNull(problem, path);
            String expected = path.endsWith(" (deleted)") ? path.substring(0, path.length() - " (deleted)".length()) : path;
            assertEquals(message(expected), problem.message());
            assertFalse(problem.internal());
            assertNull(problem.cause());
        }
        assertNull(JvmVerifier.instrumentationProblem(List.of(JVM, "7f200000-7f300000 rw-p 00000000 00:00 0")));
        assertNull(JvmVerifier.instrumentationProblem(List.of(JVM)));
        assertNull(JvmVerifier.instrumentationProblem(List.of(PREFIX + "/x/libinstrument.so.old",
                PREFIX + "/x/libinstrument.so/file", PREFIX + "/x/libinstrument.so (deleted) (deleted)")));
    }

    @Test
    void mapsChooseTheLeastParsedPathRegardlessOfMappingOrderOrDuplicates() {
        String least = "/a/jdk copy/lib/libinstrument.so";
        String first = PREFIX + "/z/libinstrument.so";
        String second = PREFIX + least + " (deleted)";
        for (List<String> lines : List.of(List.of(first, second, second), List.of(second, first))) {
            assertEquals(message(least), JvmVerifier.instrumentationProblem(lines).message());
        }
    }

    private static String message(String path) {
        return "the JVM's launch frame: the process maps " + path
                + ", the JDK's instrumentation library, so an agent ran before main";
    }
}
