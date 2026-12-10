package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertEquals;

import achates.verify.InputGenerator;
import achates.value.ValueCodec;
import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("gate")
class RowsSnapshotTest {
  private static Path cases() {
    for (Path root = Path.of("").toAbsolutePath(); root != null; root = root.getParent()) {
      if (Files.isRegularFile(root.resolve("versions.toml"))) {
        return root.resolve(CaseLint.DIRECTORY);
      }
    }
    throw new IllegalStateException("no repository above the test directory");
  }

  @Test
  void everyCaseKeepsItsRowsPoolsAndInputBytesAtEveryProfile(@TempDir Path temporary) throws Exception {
    Path cases = cases();
    List<String> recorded = Files.readAllLines(Path.of(getClass().getResource("/rows-main-4522a122.tsv").toURI()));
    List<String> expected = RowsSnapshot.select(cases, recorded);
    Path selectionFile = temporary.resolve("selection.tsv");
    Files.write(selectionFile, expected);
    // Deep generation uses a long-lived worker with the CLI's default compiler, rather than the short test JVM's C1.
    Set<String> locations = new LinkedHashSet<>();
    for (Class<?> type : List.of(RowsSnapshot.class, Rows.class, ValueCodec.class, InputGenerator.class,
        org.objectweb.asm.ClassWriter.class)) {
      locations.add(Path.of(type.getProtectionDomain().getCodeSource().getLocation().toURI()).toString());
    }
    String classpath = String.join(File.pathSeparator, locations);
    Path actualFile = temporary.resolve("rows.tsv");
    Process worker = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin", "java").toString(),
        "-Xmx512m", "-XX:+UseSerialGC", "-cp", classpath, RowsSnapshot.class.getName(), cases.toString(),
        actualFile.toString(), selectionFile.toString())
        .inheritIO().start();
    try {
      assertEquals(0, worker.waitFor(), "snapshot worker");
    } finally {
      worker.destroyForcibly();
    }
    List<String> actual = Files.readAllLines(actualFile);
    assertEquals(expected.size(), actual.size(), "snapshot line count");
    for (int at = 0; at < expected.size(); at++) {
      assertEquals(expected.get(at), actual.get(at), "recorded snapshot line " + (at + 1));
    }
  }
}
