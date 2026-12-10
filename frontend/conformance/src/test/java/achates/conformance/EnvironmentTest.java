package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertEquals;

import achates.launch.LaunchPlants;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.io.TempDir;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;

@Tag("fast")
class EnvironmentTest {
  @TempDir Path directory;
  static Stream<LaunchPlants.Plant> plants() { return LaunchPlants.plants(); }

  @ParameterizedTest(name = "batch {0}") @MethodSource("plants")
  void batchesIgnoreCallerEnvironment(LaunchPlants.Plant plant) throws Exception {
    for (String mode : List.of("interpreted", "compiled")) {
      LaunchPlants.runParent(Parent.class, directory, plant, mode);
      assertEquals("éπ\néπ", Files.readString(directory.resolve("result.txt")));
      var options = new ArrayList<>(LaunchPlants.BATCH_OPTIONS);
      options.addAll(mode.equals("interpreted") ? List.of("-Xint")
          : List.of("-XX:-TieredCompilation", "-XX:CompileThreshold=1000", "-Xbatch",
              "-XX:CompileCommand=quiet", "-XX:CompileCommand=dontinline,Conf.run"));
      LaunchPlants.assertObserved(directory, options);
    }
  }

  public static final class Parent {
    private Parent() {}
    public static void main(String[] args) throws Exception {
      Path directory = Path.of(args[0]);
      var command = new ArrayList<>(Harness.jvmCommand(Path.of(System.getProperty("java.home")),
          new Op("jdk_math_abs_i", List.of(Ty.INT), null, Ty.INT), directory, args[1].equals("compiled")));
      int cp = command.indexOf("-cp");
      command.set(cp + 1, LaunchPlants.batchClasspath(directory));
      command.subList(cp + 2, command.size()).clear();
      command.addAll(List.of(LaunchPlants.Observer.class.getName(), directory.resolve("observed.properties").toString()));
      var result = BatchProcess.runJvm(command, null, List.of("one", "two"), 5000, 5000,
          BatchProcess.MAX_FAILURES, BatchProcess.NO_ADDRESS_SPACE_LIMIT);
      assertEquals(0, result.crashes(), result.stderr());
      assertEquals(0, result.timeouts());
      Files.writeString(directory.resolve("result.txt"), String.join("\n", result.lines()));
    }
  }
}
