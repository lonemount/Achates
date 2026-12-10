package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.assertEquals;

import achates.launch.LaunchPlants;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.stream.Stream;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.io.TempDir;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;

@Tag("fast")
class EnvironmentTest {
  @TempDir static Path directory;
  @BeforeAll static void compile() throws Exception { LaunchPlants.compile(directory); }
  static Stream<LaunchPlants.Plant> plants() { return LaunchPlants.plants(); }

  @ParameterizedTest(name = "worker {0}") @MethodSource("plants")
  void workerIgnoresCallerEnvironment(LaunchPlants.Plant plant) throws Exception {
    LaunchPlants.runParent(Parent.class, directory, plant);
    assertEquals(LaunchPlants.THROWN, Files.readString(directory.resolve("result.txt")));
    LaunchPlants.assertObserved(directory, LaunchPlants.WORKER_OPTIONS);
  }

  public static final class Parent {
    private Parent() {}
    public static void main(String[] args) throws Exception {
      Path directory = Path.of(args[0]);
      try (var runner = new JvmRunner(null)) {
        var classpath = List.of(directory, LaunchPlants.classesOf(LaunchPlants.class),
            LaunchPlants.classesOf(kotlin.jvm.internal.Intrinsics.class));
        var result = runner.run(classpath, "p.K#param(I)I", List.of(), List.of(LaunchPlants.INPUT), 5000, true);
        Files.writeString(directory.resolve("result.txt"), result.lines().getFirst());
      }
    }
  }
}
