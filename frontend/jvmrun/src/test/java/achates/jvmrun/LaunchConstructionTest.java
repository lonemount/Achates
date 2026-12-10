package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.launch.LaunchPlants;
import achates.verify.EvidenceJvm;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.regex.Pattern;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class LaunchConstructionTest {
  // Evidence modules must delegate executable naming, including the old split "bin", "java" form.
  private static final Pattern JAVA_EXECUTABLE = Pattern.compile("\"(?:[^\"\\n]*/)?java\"");

  @Test
  void theEnvironmentBeforeNativeLaunchIsExactlyTheFixedMap() {
    var command = EvidenceJvm.command(Path.of(System.getProperty("java.home")), List.of("-Xmx512m", "Example"));
    var builder = EvidenceJvm.process(command);
    assertEquals(LaunchPlants.ENVIRONMENT, builder.environment());
    // _JAVA_VERSION_SET is consumed by the native launcher; this checks its absence before that consumption.
    LaunchPlants.plants().forEach(plant -> {
      if (!LaunchPlants.ENVIRONMENT.containsKey(plant.variable())) assertFalse(builder.environment().containsKey(plant.variable()));
    });
    assertEquals(command, builder.command());
    assertTrue(Path.of(command.getFirst()).isAbsolute());
    assertEquals(List.of("-Xmx512m", "Example"), command.subList(1, command.size()));
  }

  @Test
  void evidenceModulesNameJavaOnlyInsideTheConstruction() throws Exception {
    for (String module : List.of("jvmrun", "conformance", "verify")) {
      Path sourceDirectory = Path.of(System.getProperty("achates.launch." + module + ".sources"));
      try (var sources = Files.walk(sourceDirectory)) {
        for (Path file : sources.filter(p -> p.toString().endsWith(".java")).toList()) {
          if (file.endsWith("achates/verify/EvidenceJvm.java")) continue;
          assertFalse(JAVA_EXECUTABLE.matcher(Files.readString(file)).find(), () -> "Java executable outside EvidenceJvm: " + file);
        }
      }
    }
    Path jvmrun = Path.of(System.getProperty("achates.launch.jvmrun.sources"));
    String worker = Files.readString(jvmrun.resolve("achates/jvmrun/Worker.java"));
    assertTrue(worker.contains("EvidenceJvm.process(EvidenceJvm.command("));
    Path conformance = Path.of(System.getProperty("achates.launch.conformance.sources"));
    String harness = Files.readString(conformance.resolve("achates/conformance/Harness.java"));
    assertTrue(harness.contains("EvidenceJvm.command(jdk, command)"));
    assertEquals(2, harness.split("BatchProcess\\.runJvm\\(", -1).length - 1, "both interpreted and compiled JVM batches");
    assertFalse(Pattern.compile("BatchProcess\\.run\\(\\s*jvmCommand").matcher(harness).find());
    assertTrue(JAVA_EXECUTABLE.matcher("Path.of(System.getProperty(\"java.home\"), \"bin\", \"java\")").find());
    assertTrue(JAVA_EXECUTABLE.matcher("jdk.resolve(\"bin/java\")").find());
  }
}
