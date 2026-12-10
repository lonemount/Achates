package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.TimeUnit;
import java.util.jar.Attributes;
import java.util.jar.JarEntry;
import java.util.jar.JarOutputStream;
import java.util.jar.Manifest;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** M12-T2 section 4: launch the pinned java and read the whole self-check, including its refusal order. */
@Tag("gate")
class LaunchFrameProcessTest {
    @TempDir Path temp;
    private static final String CLASSPATH = System.getProperty("java.class.path");
    private static final String EXPORT = "--add-exports=java.base/sun.security.util=ALL-UNNAMED";
    private static final String R1 = "the JVM's launch frame: exports and opens differ from the boot layer's descriptors: ";
    private static final String R1_END = " (a main jar's Add-Exports or Add-Opens, or an agent)";

    private String launch(List<String> options, Map<String, String> environment) throws Exception {
        List<String> command = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(),
                "-XX:ActiveProcessorCount=1", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData", "-Xmx256m"));
        command.addAll(options);
        Path out = Files.createTempFile(temp, "launch", ".out");
        Path err = Files.createTempFile(temp, "launch", ".err");
        ProcessBuilder builder = new ProcessBuilder(command).redirectOutput(out.toFile()).redirectError(err.toFile());
        builder.environment().keySet().removeAll(Set.of("JAVA_TOOL_OPTIONS", "JDK_JAVA_OPTIONS", "_JAVA_OPTIONS"));
        builder.environment().putAll(environment);
        Process process = builder.start();
        try {
            assertTrue(process.waitFor(180, TimeUnit.SECONDS), "did not finish: " + command);
        } finally {
            if (process.isAlive()) {
                process.descendants().forEach(ProcessHandle::destroyForcibly);
                process.destroyForcibly();
            }
        }
        assertEquals(0, process.exitValue(), Files.readString(err));
        return Files.readString(out);
    }

    /** Match LinkProcessTest's jar launches, with runtime class-path entries expressed as relative URLs. */
    private Path mainJar(String name, Map<String, String> attributes) throws Exception {
        Manifest manifest = new Manifest();
        var a = manifest.getMainAttributes();
        a.put(Attributes.Name.MANIFEST_VERSION, "1.0");
        a.put(Attributes.Name.MAIN_CLASS, LaunchFrameProbe.class.getName());
        Path directory = temp.toRealPath();
        List<String> entries = new ArrayList<>();
        for (String e : CLASSPATH.split(File.pathSeparator)) {
            Path entry = Path.of(e).toRealPath();
            String relative = directory.relativize(entry).toString().replace(File.separatorChar, '/');
            entries.add(new java.net.URI(null, null, relative + (Files.isDirectory(entry) ? "/" : ""), null).toASCIIString());
        }
        a.put(Attributes.Name.CLASS_PATH, String.join(" ", entries));
        attributes.forEach(a::putValue);
        Path file = directory.resolve(name + ".jar");
        try (JarOutputStream jar = new JarOutputStream(Files.newOutputStream(file), manifest)) {
            for (Class<?> type : List.of(LaunchFrameProbe.class, LaunchFrameProbe.Agent.class)) {
                String resource = type.getName().replace('.', '/') + ".class";
                jar.putNextEntry(new JarEntry(resource));
                try (var in = type.getResourceAsStream("/" + resource)) {
                    assertNotNull(in);
                    jar.write(in.readAllBytes());
                }
                jar.closeEntry();
            }
        }
        return file;
    }

    private String jar(String name, Map<String, String> attributes) throws Exception {
        return launch(List.of("-jar", mainJar(name, attributes).toString()), Map.of());
    }

    private static void decided(String message, String output) {
        assertEquals(message + "\ninternal=false\n", output);
    }

    @Test
    void theToolsClasspathFormAndAMainJarWithNoEffectsPass() throws Exception {
        assertEquals("none\n", launch(List.of("-cp", CLASSPATH, LaunchFrameProbe.class.getName()), Map.of()));
        assertEquals("none\n", jar("plain", Map.of()));
    }

    @Test
    void manifestExportsAreReadAsState() throws Exception {
        decided(R1 + "java.base/sun.security.util exported to the unnamed module: actual=true declared=false" + R1_END,
                jar("exports", Map.of("Add-Exports", "java.base/sun.security.util")));
    }

    @Test
    void manifestOpensAreReadAsState() throws Exception {
        decided(R1 + "java.base/java.lang opened to the unnamed module: actual=true declared=false" + R1_END,
                jar("opens", Map.of("Add-Opens", "java.base/java.lang")));
    }

    @Test
    void everyMismatchIsReportedInTheDesignsOrderBeforeTheAgentReading() throws Exception {
        decided(R1 + "java.base/java.lang opened to the unnamed module: actual=true declared=false; "
                        + "java.base/jdk.internal.misc exported to the unnamed module: actual=true declared=false; "
                        + "java.base/sun.security.util exported to the unnamed module: actual=true declared=false" + R1_END,
                jar("combined", Map.of("Add-Exports", "java.base/sun.security.util java.base/jdk.internal.misc",
                        "Add-Opens", "java.base/java.lang", "Launcher-Agent-Class", LaunchFrameProbe.Agent.class.getName())));
    }

    @Test
    void openingAnUnexportedPackageReportsExportedBeforeOpened() throws Exception {
        decided(R1 + "java.base/jdk.internal.misc exported to the unnamed module: actual=true declared=false; "
                        + "java.base/jdk.internal.misc opened to the unnamed module: actual=true declared=false" + R1_END,
                jar("open-internal", Map.of("Add-Opens", "java.base/jdk.internal.misc")));
    }

    @Test
    void aManifestAgentThatDoesNothingStillMapsInstrumentation() throws Exception {
        Path library = Path.of(System.getProperty("java.home"), "lib/libinstrument.so").toRealPath();
        decided("the JVM's launch frame: the process maps " + library
                        + ", the JDK's instrumentation library, so an agent ran before main",
                jar("agent", Map.of("Launcher-Agent-Class", LaunchFrameProbe.Agent.class.getName())));
    }

    @Test
    void anArgfileMeetsTheInputArgumentRefusalBeforeTheFrame() throws Exception {
        Path argfile = temp.resolve("options.txt");
        Files.writeString(argfile, EXPORT + "\n");
        decided("the JVM's verifier refuses this JVM input argument: " + EXPORT,
                launch(List.of("@" + argfile, "-jar", mainJar("argfile-main", Map.of("Add-Opens", "java.base/java.lang")).toString()), Map.of()));
    }

    @Test
    void theLauncherEnvironmentOptionMeetsTheInputArgumentRefusal() throws Exception {
        decided("the JVM's verifier refuses this JVM input argument: " + EXPORT,
                launch(List.of("-cp", CLASSPATH, LaunchFrameProbe.class.getName()), Map.of("JDK_JAVA_OPTIONS", EXPORT)));
    }

    @Test
    void aModuleLaunchMeetsTheInputArgumentRefusal() throws Exception {
        Path module = Files.createDirectory(temp.resolve("module"));
        Path descriptor = temp.resolve("module-info.java");
        Path main = temp.resolve("Main.java");
        Files.writeString(descriptor, "module launch.plant {}\n");
        // The module's main invokes the class-path probe, so the entire verifier still runs in its own unnamed module.
        Files.writeString(main, """
                package plant;
                public class Main {
                    public static void main(String[] args) throws Exception {
                        Class.forName("%s").getMethod("main", String[].class).invoke(null, (Object) args);
                    }
                }
                """.formatted(LaunchFrameProbe.class.getName()));
        assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-d", module.toString(),
                descriptor.toString(), main.toString()));
        decided("the JVM's verifier refuses this JVM input argument: --module-path=" + module,
                launch(List.of("--module-path", module.toString(), "-cp", CLASSPATH, "-m", "launch.plant/plant.Main"), Map.of()));
    }
}
