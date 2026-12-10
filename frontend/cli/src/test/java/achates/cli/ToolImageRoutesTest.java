package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

@Tag("gate")
@Tag("solo")
class ToolImageRoutesTest {
    static Path image;
    static Path copy;
    static Path byteHome;
    @BeforeAll static void setup() throws Exception {
        ImageRoutesTest.setup();
        image = ImageRoutesTest.scratch.resolve("tool-image");
        var home = ImageRoutesTest.home;
        var linked = ImageRoutesTest.capture(List.of(home.resolve("bin/jlink").toString(), "--module-path", home.resolve("jmods").toString(),
                "--add-modules", "java.se,jdk.unsupported,jdk.management,jdk.zipfs,jdk.compiler,jdk.jfr", "--no-header-files", "--no-man-pages", "--output", image.toString()),
                Map.of(), ImageRoutesTest.scratch.resolve("tool-jlink"));
        assertEquals(0, linked.exit(), linked.err());
        copy = ImageRoutesTest.scratch.resolve("writable-copy");
        var copied = ImageRoutesTest.capture(List.of("/bin/cp", "-a", "--reflink=auto", home.toString(), copy.toString()), Map.of(), ImageRoutesTest.scratch.resolve("copy-home"));
        assertEquals(0, copied.exit(), copied.err());
        byteHome = ImageRoutesTest.scratch.resolve("tool-byte-home");
        copied = ImageRoutesTest.capture(List.of("/bin/cp", "-a", "--reflink=auto", home.toString(), byteHome.toString()), Map.of(), ImageRoutesTest.scratch.resolve("copy-byte-home"));
        assertEquals(0, copied.exit(), copied.err());
        Path file = byteHome.resolve("conf/net.properties");
        byte[] bytes = Files.readAllBytes(file); bytes[bytes.length - 1] ^= 1;
        assertTrue(file.toFile().setWritable(true, true)); Files.write(file, bytes);
    }
    private static List<String> extract(Path executable, Path output) {
        return List.of(executable.toString(), "extract", "--compiler", "javac", "--classpath", ImageRoutesTest.fixtureClasspath,
                "--entry", "p.K#param(I)I", "--out", output.toString());
    }
    private static ImageRoutesTest.Result clean(ImageRoutesTest.Result result) {
        return new ImageRoutesTest.Result(result.exit(), result.out(), result.err().replaceAll("(?m)^(?:Picked up (?:JAVA_TOOL_OPTIONS|_JAVA_OPTIONS):|NOTE: Picked up JDK_JAVA_OPTIONS:).*\\R", ""));
    }
    @ParameterizedTest @ValueSource(strings = {"JAVA_HOME", "PATH", "JAVA_TOOL_OPTIONS", "JDK_JAVA_OPTIONS", "_JAVA_OPTIONS", "JAVA_OPTS", "ACHATES_OPTS", "copy", "byte"})
    void checkoutExtractUsesTheRecordedProcessImage(String route) throws Exception {
        Path scratch = ImageRoutesTest.scratch;
        Path cache = scratch.resolve("tool-cache-" + route);
        var env = ImageRoutesTest.environment(cache);
        if (route.equals("JAVA_HOME") || route.equals("copy") || route.equals("byte")) {
            env.put("JAVA_HOME", (route.equals("copy") ? copy : route.equals("byte") ? byteHome : image).toString());
        } else if (route.equals("PATH")) {
            env.remove("JAVA_HOME"); env.put("PATH", image.resolve("bin") + ":" + env.get("PATH"));
        } else env.put(route, "-Djava.home=" + image);
        Path document = scratch.resolve("tool-" + route + ".json");
        var result = clean(ImageRoutesTest.capture(extract(ImageRoutesTest.launcher, document), env, scratch.resolve("tool-" + route)));
        if (ImageRoutesTest.baseline != null) {
            // Main's existing L38.4 guard may already refuse an injected option. Record that as an existing refusal, not a byte-check red.
            System.out.println("main extract route=" + route + " exit=" + result.exit() + " document=" + Files.exists(document) + " stderr=" + result.err().strip());
            if (List.of("JAVA_HOME", "PATH", "copy", "byte").contains(route)) {
                assertEquals(0, result.exit(), result.err()); assertTrue(Files.exists(document));
            } else {
                assertEquals(2, result.exit()); assertTrue(result.err().contains("verifier refuses this JVM input argument"));
            }
            return;
        }
        assertEquals(0, result.exit(), result.err());
        assertTrue(Files.exists(document), "the caller's environment must not select the extract JVM");
    }
    @Test void pinnedExtractionEqualsMainByteForByte() throws Exception {
        Path scratch = ImageRoutesTest.scratch;
        var env = ImageRoutesTest.environment(scratch.resolve("tool-cache-control"));
        Path reference = scratch.resolve("reference.json"), actual = scratch.resolve("actual.json");
        var before = ImageRoutesTest.capture(extract(ImageRoutesTest.reference, reference), env, scratch.resolve("extract-reference"));
        var after = ImageRoutesTest.capture(extract(ImageRoutesTest.launcher, actual), env, scratch.resolve("extract-control"));
        assertEquals(0, before.exit(), before.err()); assertEquals(0, after.exit(), after.err());
        assertArrayEquals(Files.readAllBytes(reference), Files.readAllBytes(actual));
    }
    @Test void javacCannotCompileOrMemoizeUnderAnotherToolImage() throws Exception {
        Path scratch = ImageRoutesTest.scratch;
        Path repo = Files.createDirectories(scratch.resolve("fixture-root/tests/fixtures/java/spec")).getParent().getParent().getParent().getParent();
        Files.writeString(repo.resolve("STATUS.md"), "**Milestone:** M1\n");
        Files.copy(ImageRoutesTest.root.resolve("versions.toml"), repo.resolve("versions.toml"));
        Files.writeString(repo.resolve("tests/fixtures/java/spec/K.java"), """
                // achates-fixture
                // source: jvm-spec
                // feature: checked_tool_image
                // compilers: javac
                // milestone: M1
                // verdict: ACCEPT
                // evidence: diff+monitor
                package spec;
                public final class K { public static int id(int x) { return x; } }
                """);
        Path cache = scratch.resolve("tool-cache-javac");
        var env = ImageRoutesTest.environment(cache); env.put("JAVA_HOME", image.toString());
        var result = ImageRoutesTest.capture(List.of(ImageRoutesTest.launcher.toString(), "fixtures", "build", "--root", repo.toString(),
                "--milestone", "M1", "--out", scratch.resolve("fixture-output").toString()), env, scratch.resolve("tool-javac"));
        if (ImageRoutesTest.baseline != null) {
            assertEquals(0, result.exit(), result.err());
            assertTrue(Files.isDirectory(cache.resolve("compile")), "main memoizes the compile under its label");
            System.out.println("main javac RED: exit=0, compile entry stored under label");
        } else {
            ImageRoutesTest.refused(result, cache);
            assertFalse(Files.exists(scratch.resolve("fixture-output")));
        }
    }
}
