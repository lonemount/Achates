package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** Each route is a fresh bin/achates invocation; every cache is below build/. */
@Tag("gate")
@Tag("solo")
class ImageRoutesTest {
    static Path root;
    static Path scratch;
    static Path image;
    static Path changed;
    static Path home;
    static Path launcher;
    static Path baseline;
    static Path reference;
    static String fixtureClasspath;
    private static final String NPE = "{\"v\":\"achates-value/0.1\",\"throw\":\"java.lang.NullPointerException\"}\n";
    private static final String CHANGED = NPE.replace("NullPointerException", "ArrayIndexOutOfBoundsException");

    @BeforeAll static void setup() throws Exception {
        root = Path.of(System.getProperty("achates.lean.dir")).getParent();
        scratch = Files.createTempDirectory(Files.createDirectories(root.resolve("build/m6-p1-f1")), "image-routes-");
        home = Path.of(System.getProperty("java.home"));
        baseline = System.getenv("ACHATES_IMAGE_BASELINE") == null ? null : Path.of(System.getenv("ACHATES_IMAGE_BASELINE"));
        launcher = baseline == null ? root.resolve("bin/achates") : baseline;
        reference = baseline == null ? mainRunner() : baseline;
        image = scratch.resolve("image");
        var link = capture(List.of(home.resolve("bin/jlink").toString(), "--module-path", home.resolve("jmods").toString(),
                "--add-modules", "java.se,jdk.unsupported,jdk.management,jdk.zipfs,jdk.compiler,jdk.jfr",
                "--add-options=-XX:MaxJavaStackTraceDepth=4", "--no-header-files", "--no-man-pages", "--output", image.toString()),
                Map.of(), scratch.resolve("jlink"));
        assertEquals(0, link.exit, link.err);
        changed = Files.createDirectory(scratch.resolve("changed"));
        try (var files = Files.walk(home)) {
            for (Path file : files.toList()) {
                Path copy = changed.resolve(home.relativize(file));
                if (Files.isDirectory(file)) Files.createDirectories(copy);
                else Files.createSymbolicLink(copy, file);
            }
        }
        Path one = changed.resolve("conf/net.properties");
        Files.delete(one);
        byte[] bytes = Files.readAllBytes(home.resolve("conf/net.properties"));
        bytes[bytes.length - 1] ^= 1;
        Files.write(one, bytes);
        Path classes = Files.createDirectory(scratch.resolve("classes"));
        Path source = scratch.resolve("K.java");
        Files.writeString(source, """
                package p;
                public final class K {
                  public static int param(int x) {
                    int[] b = null;
                    kotlin.jvm.internal.Intrinsics.checkNotNullParameter(b, "b");
                    return x;
                  }
                }
                """);
        String kotlin = Path.of(kotlin.jvm.internal.Intrinsics.class.getProtectionDomain().getCodeSource().getLocation().toURI()).toString();
        assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-g", "-cp", kotlin,
                "-d", classes.toString(), source.toString()));
        fixtureClasspath = classes + java.io.File.pathSeparator + kotlin;
        Files.writeString(scratch.resolve("inputs.ndjson"), "{\"v\":\"achates-value/0.1\",\"args\":[1]}\n");
        System.out.println("image routes scratch: " + scratch);
    }

    record Result(int exit, String out, String err) {}

    /** Pinned original evidence modules, compiled unchanged in build/, over the current CLI distribution. */
    static Path mainRunner() throws Exception {
        Path base = Files.createDirectories(scratch.resolve("main-runner"));
        var env = environment(scratch.resolve("cache-build-reference"));
        Path archive = base.resolve("sources.tar.gz");
        try (var in = ImageRoutesTest.class.getResourceAsStream("baselines/4927fbcd.tar.gz")) {
            assertNotNull(in, "missing image-routes baseline");
            Files.copy(in, archive);
        }
        assertEquals(0, capture(List.of("/bin/tar", "-xf", archive.toString(), "-C", base.toString()), env, base.resolve("unpack")).exit);
        Path installed = root.resolve("frontend/cli/build/install/achates");
        Path lib = Files.createDirectories(base.resolve("lib"));
        Files.createDirectory(base.resolve("bin"));
        Path script = Files.copy(installed.resolve("bin/achates"), base.resolve("bin/achates"));
        assertTrue(script.toFile().setExecutable(true));
        try (var jars = Files.list(installed.resolve("lib"))) {
            for (Path jar : jars.toList()) Files.createSymbolicLink(lib.resolve(jar.getFileName()), jar);
        }
        for (String module : List.of("verify", "fixture", "jvmrun", "conformance", "diff", "cli")) {
            Path classes = Files.createDirectory(base.resolve(module + "-classes"));
            String classpath;
            try (var jars = Files.list(lib)) {
                classpath = String.join(java.io.File.pathSeparator, jars.map(Path::toString).toList());
            }
            var args = new ArrayList<>(List.of("--release", "21", "-cp", classpath, "-d", classes.toString()));
            try (var sources = Files.walk(base.resolve("frontend/" + module + "/src/main/java"))) {
                args.addAll(sources.filter(p -> p.toString().endsWith(".java")).map(Path::toString).toList());
            }
            assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, null, null, args.toArray(String[]::new)));
            Path jar;
            try (var jars = Files.list(lib)) {
                jar = jars.filter(p -> p.getFileName().toString().startsWith(module + "-")).findFirst().orElseThrow();
            }
            // Preserve packaged version and command-registration resources beside the freshly compiled baseline classes.
            try (var zip = new java.util.zip.ZipFile(jar.toFile())) {
                for (var entry : zip.stream().filter(e -> !e.isDirectory() && !e.getName().endsWith(".class")).toList()) {
                    Path destination = classes.resolve(entry.getName());
                    Files.createDirectories(destination.getParent());
                    try (var in = zip.getInputStream(entry)) { Files.copy(in, destination); }
                }
            }
            Files.delete(jar);
            assertEquals(0, capture(List.of(home.resolve("bin/jar").toString(), "--create", "--file", jar.toString(), "-C", classes.toString(), "."),
                    env, base.resolve("jar-" + module)).exit);
        }
        return script;
    }

    static Map<String, String> environment(Path cache) {
        var env = new HashMap<String, String>();
        for (String name : List.of("PATH", "HOME", "ELAN_HOME")) {
            if (System.getenv(name) != null) env.put(name, System.getenv(name));
        }
        env.put("JAVA_HOME", home.toString());
        env.put("LANG", "C.UTF-8");
        env.put("TZ", "UTC");
        env.put("ACHATES_NO_REBUILD", "1");
        env.put("ACHATES_CACHE", cache.toString());
        return env;
    }

    static Result capture(List<String> command, Map<String, String> env, Path log) throws Exception {
        var pb = new ProcessBuilder(command).directory(root.toFile())
                .redirectOutput(Path.of(log + ".out").toFile()).redirectError(Path.of(log + ".err").toFile());
        pb.environment().clear();
        pb.environment().putAll(env);
        Process p = pb.start();
        boolean ended = p.waitFor(30, TimeUnit.SECONDS);
        if (!ended) {
            p.descendants().forEach(ProcessHandle::destroyForcibly);
            p.destroyForcibly();
        }
        assertTrue(ended, "command did not finish: " + command);
        return new Result(p.exitValue(), Files.readString(Path.of(log + ".out")), Files.readString(Path.of(log + ".err")));
    }

    private static List<String> worker(Path executable, boolean noCache) {
        var cmd = new ArrayList<>(List.of(executable.toString(), "jvm-run", "--heap-check", "--classpath", fixtureClasspath,
                "--method", "p.K#param(I)I", "--inputs", scratch.resolve("inputs.ndjson").toString()));
        if (noCache) cmd.add("--no-cache");
        return cmd;
    }

    static void refused(Result result, Path cache) throws Exception {
        assertEquals(2, result.exit, result.out + result.err);
        assertEquals("", result.out);
        assertEquals(1, result.err.lines().count(), result.err);
        assertTrue(result.err.contains("JDK_IMAGE_MISMATCH home=") || result.err.contains("JDK_IMAGE_WRITABLE home="), result.err);
        if (Files.exists(cache)) {
            try (var files = Files.walk(cache)) {
                assertEquals(0, files.filter(Files::isRegularFile).count(), "refusal must write no store entry");
            }
        }
    }

    @ParameterizedTest @ValueSource(strings = {"JAVA_HOME", "PATH", "JAVA_TOOL_OPTIONS", "JDK_JAVA_OPTIONS", "_JAVA_OPTIONS", "JAVA_OPTS", "ACHATES_OPTS"})
    void aSameLabelImageIsRefusedByEveryWorkerRoute(String route) throws Exception {
        Path cache = scratch.resolve("cache-" + route);
        var env = environment(cache);
        if (route.equals("JAVA_HOME")) env.put(route, image.toString());
        else if (route.equals("PATH")) {
            env.remove("JAVA_HOME");
            env.put(route, image.resolve("bin") + ":" + env.get(route));
        } else env.put(route, "-Djava.home=" + image);
        Result result = capture(worker(launcher, true), env, scratch.resolve(route));
        // JAVA_TOOL_OPTIONS is printed by the tool's own native launcher, outside the evidence launch.
        result = new Result(result.exit, result.out, result.err.replaceAll("(?m)^(?:Picked up (?:JAVA_TOOL_OPTIONS|_JAVA_OPTIONS):|NOTE: Picked up JDK_JAVA_OPTIONS:).*\\R", ""));
        refused(result, cache);
    }

    @Test void conformanceChecksItsExplicitHomeBeforeRunning() throws Exception {
        Path cache = scratch.resolve("cache-conformance");
        Path toolStore = scratch.resolve("cache-conformance-reference");
        Result tool = capture(List.of(launcher.toString(), "--version"), environment(toolStore), scratch.resolve("conformance-reference"));
        assertEquals(0, tool.exit, tool.err);
        refused(capture(List.of(launcher.toString(), "conformance", "--root", root.toString(), "--jdk", image.toString(),
                "--ops", "jdk_math_abs_i", "--profile", "smoke"), environment(cache), scratch.resolve("conformance")), cache, toolStore);
    }

    static void refused(Result result, Path cache, Path toolStore) throws Exception {
        assertEquals(2, result.exit, result.out + result.err);
        assertEquals("", result.out);
        assertEquals(1, result.err.lines().count(), result.err);
        assertTrue(result.err.contains("JDK_IMAGE_MISMATCH home=") || result.err.contains("JDK_IMAGE_WRITABLE home="), result.err);
        List<Path> expected;
        try (var files = Files.walk(toolStore)) {
            expected = files.filter(Files::isRegularFile).map(toolStore::relativize).sorted().toList();
        }
        assertEquals(1, expected.size(), "tool-only reference must hold exactly its image record");
        org.junit.jupiter.api.Assertions.assertArrayEquals(achates.verify.JdkImage.pin().getBytes(java.nio.charset.StandardCharsets.US_ASCII),
                Files.readAllBytes(toolStore.resolve(expected.getFirst())), "reference bytes must be the pin");
        try (var files = Files.walk(cache)) {
            assertEquals(expected, files.filter(Files::isRegularFile).map(cache::relativize).sorted().toList(),
                    "refused run must leave exactly the tool-only reference paths");
        }
        for (Path path : expected) org.junit.jupiter.api.Assertions.assertArrayEquals(
                Files.readAllBytes(toolStore.resolve(path)), Files.readAllBytes(cache.resolve(path)),
                "refused run must leave exactly the tool-only reference bytes: " + path);
    }

    @Test void aOneByteChangeOutsideTheModulesIsRefused() throws Exception {
        Path cache = scratch.resolve("cache-byte");
        var env = environment(cache);
        env.put("JAVA_OPTS", "-Djava.home=" + changed);
        refused(capture(worker(launcher, true), env, scratch.resolve("one-byte")), cache);
    }

    @Test void anOldImageResultCannotReplayAsPinnedEvidence() throws Exception {
        Path cache = scratch.resolve("cache-replay");
        // The baseline launcher is an isolated copy of main's installed distribution, with no production source edits.
        Path old = reference;
        var env = environment(cache);
        env.put("JAVA_HOME", image.toString());
        Result seed = capture(worker(old, false), env, scratch.resolve("replay-seed"));
        assertEquals(0, seed.exit, seed.err);
        assertEquals(CHANGED, seed.out);
        Result pinned = capture(worker(launcher, false), environment(cache), scratch.resolve("replay-pinned"));
        assertEquals(0, pinned.exit, pinned.err);
        assertEquals(NPE, pinned.out);
    }

    @Test void thePinnedPlainRunStillThrowsNpe() throws Exception {
        Result result = capture(worker(launcher, true), environment(scratch.resolve("cache-plain")), scratch.resolve("plain"));
        assertEquals(0, result.exit, result.err);
        assertEquals(NPE, result.out);
    }
}
