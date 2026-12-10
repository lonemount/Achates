package achates.cli;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Duration;
import java.time.Instant;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** M12-T2d: bin/achates gives extract a fixed, three-entry environment. */
@Tag("gate")
@Tag("solo")
class LaunchEnvironmentTest {
    private static final List<String> ENTRIES = List.of(
            "tricky.AlgoPopCount#popKernighan(I)I",
            "tricky.AlgoPopCount#popLong(J)I",
            "tricky.AlgoPopCount#popLongTricks(J)I",
            "tricky.AlgoPopCount#popLoop(I)I",
            "tricky.AlgoPopCount#popTricks(I)I",
            "tricky.AlgoPopCount#sameCount(II)Z");
    private static final String BAD_OPTION = "-XX:AchatesLaunchEnvironmentPlant=1";
    private static Path root;
    private static Path scratch;
    private static Path classpath;
    private static Path golden;
    private static Path stubHome;
    private static Path realHome;

    record Result(int exit, String out, String err) {}

    @BeforeAll static void setup() throws Exception {
        root = Path.of(System.getProperty("achates.lean.dir")).getParent();
        scratch = Files.createTempDirectory(Files.createDirectories(root.resolve("build/m12-t2d")), "launch-environment-");
        realHome = Path.of(System.getProperty("java.home")).toRealPath();
        stubHome = Files.createDirectories(scratch.resolve("stub-jdk/bin")).getParent();
        Path stub = stubHome.resolve("bin/java");
        Files.writeString(stub, "#!/bin/sh\nexit 97\n");
        assertTrue(stub.toFile().setExecutable(true));

        Path fixture = root.resolve("tests/fixtures/java/tricky/AlgoPopCount.java");
        Path built = scratch.resolve("fixtures");
        Result result = capture(List.of(root.resolve("bin/achates").toString(), "fixtures", "build", "--out", built.toString(), fixture.toString()),
                controlEnvironment(), scratch.resolve("fixture-build"));
        assertEquals(0, result.exit(), result.out() + result.err());
        classpath = built.resolve("javac/java/tricky/AlgoPopCount");
        golden = root.resolve("tests/fixtures/expected/ir/javac/java/tricky/AlgoPopCount.ir.json");
        assertTrue(Files.isRegularFile(classpath.resolve("tricky/AlgoPopCount.class")));
    }

    @ParameterizedTest(name = "caller variable {0} is absent from extract")
    @ValueSource(strings = {"LANG", "LC_ALL", "TZ", "JAVA_HOME", "PATH", "JAVA_TOOL_OPTIONS",
            "_JAVA_OPTIONS", "JDK_JAVA_OPTIONS", "JAVA_OPTS", "ACHATES_OPTS", "ACHATES_CACHE"})
    void eachCallerVariableIsDroppedAlone(String variable) throws Exception {
        Map<String, String> environment = controlEnvironment();
        plant(environment, variable);
        assertGoldenAndExactEnvironment(variable, environment);
    }

    @Test void aFullyPollutedCallerStillProducesTheGolden() throws Exception {
        Map<String, String> environment = controlEnvironment();
        for (String variable : List.of("LANG", "LC_ALL", "TZ", "JAVA_HOME", "PATH", "JAVA_TOOL_OPTIONS",
                "_JAVA_OPTIONS", "JDK_JAVA_OPTIONS", "JAVA_OPTS", "ACHATES_OPTS", "ACHATES_CACHE")) {
            plant(environment, variable);
        }
        assertGoldenAndExactEnvironment("all", environment);
    }

    @Test void leadingRootOptionsAndAnUnambiguousPrefixAreIsolated() throws Exception {
        for (List<String> arguments : List.of(List.of("-h", "extract"), List.of("extr", "--help"))) {
            Map<String, String> environment = controlEnvironment();
            environment.put("JDK_JAVA_OPTIONS", BAD_OPTION);
            var command = new ArrayList<String>();
            command.add(root.resolve("bin/achates").toString());
            command.addAll(arguments);
            Result result = capture(command, environment, scratch.resolve("route-" + arguments.getFirst().replace('-', '_')));
            assertEquals(0, result.exit(), result.out() + result.err());
            assertTrue(result.out().startsWith("Usage: achates"), result.out());
            assertFalse(result.err().contains("AchatesLaunchEnvironmentPlant"), result.err());
        }
    }

    @Test void otherCommandsStillReadTheStartScriptOptions() throws Exception {
        Map<String, String> environment = controlEnvironment();
        environment.put("JAVA_OPTS", BAD_OPTION);
        Result result = capture(List.of(root.resolve("bin/achates").toString(), "--version"), environment, scratch.resolve("version-plant"));
        assertNotEquals(0, result.exit(), result.out() + result.err());
        assertTrue(result.err().contains("AchatesLaunchEnvironmentPlant"), result.err());
    }

    private static void assertGoldenAndExactEnvironment(String label, Map<String, String> environment) throws Exception {
        Path fifo = scratch.resolve("document-" + label + ".fifo");
        Process mkfifo = new ProcessBuilder("/usr/bin/mkfifo", fifo.toString()).start();
        assertEquals(0, mkfifo.waitFor(), "mkfifo " + label);
        Path stdout = scratch.resolve(label + ".out");
        Path stderr = scratch.resolve(label + ".err");
        var process = new ProcessBuilder(extractCommand(fifo)).directory(root.toFile())
                .redirectOutput(stdout.toFile()).redirectError(stderr.toFile());
        process.environment().clear();
        process.environment().putAll(environment);
        Process extract = process.start();
        Map<String, String> actual = awaitExactEnvironment(extract, stderr);
        assertEquals(Map.of("LANG", "C.UTF-8", "TZ", "UTC", "JAVA_HOME", realHome.toString()), actual, label);

        Path captured = scratch.resolve("document-" + label + ".json");
        Process reader = new ProcessBuilder("/bin/cat", fifo.toString()).redirectOutput(captured.toFile()).start();
        assertTrue(extract.waitFor(30, TimeUnit.SECONDS), "extract did not finish: " + label);
        assertTrue(reader.waitFor(30, TimeUnit.SECONDS), "FIFO reader did not finish: " + label);
        assertEquals(0, extract.exitValue(), Files.readString(stderr));
        assertEquals(0, reader.exitValue(), "FIFO reader: " + label);
        assertArrayEquals(Files.readAllBytes(golden), Files.readAllBytes(captured), label);
        assertTrue(Files.readString(stdout).contains("6 method(s), 0 refused, compiler javac"), label);
    }

    private static List<String> extractCommand(Path output) {
        var command = new ArrayList<>(List.of(root.resolve("bin/achates").toString(), "extract", "--compiler", "javac",
                "--classpath", classpath.toString(), "--out", output.toString()));
        for (String entry : ENTRIES) {
            command.add("--entry");
            command.add(entry);
        }
        return command;
    }

    private static Map<String, String> awaitExactEnvironment(Process process, Path stderr) throws Exception {
        Instant deadline = Instant.now().plus(Duration.ofSeconds(10));
        Map<String, String> last = Map.of();
        while (Instant.now().isBefore(deadline)) {
            if (!process.isAlive()) {
                throw new AssertionError("extract stopped before writing: " + Files.readString(stderr));
            }
            try {
                last = processEnvironment(process.pid());
                if (last.equals(Map.of("LANG", "C.UTF-8", "TZ", "UTC", "JAVA_HOME", realHome.toString()))) return last;
            } catch (IOException ignored) {
                // /proc can momentarily expose neither side while exec replaces the launcher.
            }
            Thread.sleep(10);
        }
        process.destroyForcibly();
        throw new AssertionError("extract environment never became exact; last=" + last);
    }

    private static Map<String, String> processEnvironment(long pid) throws IOException {
        byte[] bytes = Files.readAllBytes(Path.of("/proc", Long.toString(pid), "environ"));
        var environment = new LinkedHashMap<String, String>();
        int first = 0;
        for (int at = 0; at <= bytes.length; at++) {
            if (at != bytes.length && bytes[at] != 0) continue;
            if (at > first) {
                String entry = new String(Arrays.copyOfRange(bytes, first, at), StandardCharsets.UTF_8);
                int equals = entry.indexOf('=');
                if (equals > 0) environment.put(entry.substring(0, equals), entry.substring(equals + 1));
            }
            first = at + 1;
        }
        return environment;
    }

    private static Map<String, String> controlEnvironment() {
        var environment = new HashMap<String, String>();
        environment.put("PATH", "/usr/bin:/bin");
        environment.put("HOME", scratch.toString());
        environment.put("LANG", "C.UTF-8");
        environment.put("TZ", "UTC");
        environment.put("JAVA_HOME", realHome.toString());
        environment.put("ACHATES_NO_REBUILD", "1");
        environment.put("ACHATES_CACHE", scratch.resolve("caller-cache").toString());
        return environment;
    }

    private static void plant(Map<String, String> environment, String variable) {
        switch (variable) {
            case "LANG" -> environment.put(variable, "en_US.UTF-8");
            case "LC_ALL" -> environment.put(variable, "C");
            case "TZ" -> environment.put(variable, "Pacific/Honolulu");
            case "JAVA_HOME" -> environment.put(variable, stubHome.toString());
            case "PATH" -> environment.put(variable, stubHome.resolve("bin") + ":/usr/bin:/bin");
            case "ACHATES_CACHE" -> environment.put(variable, scratch.resolve("polluted-cache").toString());
            default -> environment.put(variable, BAD_OPTION);
        }
    }

    private static Result capture(List<String> command, Map<String, String> environment, Path log) throws Exception {
        var builder = new ProcessBuilder(command).directory(root.toFile())
                .redirectOutput(Path.of(log + ".out").toFile()).redirectError(Path.of(log + ".err").toFile());
        builder.environment().clear();
        builder.environment().putAll(environment);
        Process process = builder.start();
        assertTrue(process.waitFor(30, TimeUnit.SECONDS), "command did not finish: " + command);
        return new Result(process.exitValue(), Files.readString(Path.of(log + ".out")), Files.readString(Path.of(log + ".err")));
    }
}
