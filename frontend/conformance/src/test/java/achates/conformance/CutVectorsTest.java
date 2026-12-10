package achates.conformance;

import static org.junit.jupiter.api.Assertions.*;

import achates.verify.MemoCache;
import achates.verify.Profile;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.PosixFilePermissions;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

@Tag("fast")
class CutVectorsTest {
  private static Path repoRoot() {
    Path root = Path.of("").toAbsolutePath();
    while (!Files.exists(root.resolve("versions.toml"))) root = root.getParent();
    return root;
  }

  private static Path scratch() throws Exception {
    Path root = repoRoot();
    Path parent = root.resolve("build/m6-p1-f1/part7/vector-plants");
    Files.createDirectories(parent);
    return Files.createTempDirectory(parent, "vectors-");
  }

  static Harness.Config config(Path tmp, String body) throws Exception {
    LakeTree.plant(repoRoot(), tmp);
    Files.createDirectories(tmp.resolve("tests/values"));
    Files.writeString(tmp.resolve(Harness.VECTOR_FILE), "{}\n");
    Path runner = Files.writeString(tmp.resolve("runner"), "#!/bin/bash\n" + body + "\n");
    Files.setPosixFilePermissions(runner, PosixFilePermissions.fromString("rwx------"));
    return new Harness.Config(tmp, tmp, Path.of(System.getProperty("java.home")), Profile.SMOKE, 7,
        new MemoCache(tmp.resolve("result-store")), 2000, 5000, 1, runner, List.of());
  }

  @ParameterizedTest
  @ValueSource(strings = {"before-count", "inside-count", "missing-newline", "bad-status", "bad-count", "bad-diagnostics"})
  void anIncompleteVectorRunIsAnErrorAndIsNeverStored(String plant) throws Exception {
    Path tmp = scratch();
    String body = switch (plant) {
      case "before-count" -> "echo 'vector 1 x: wrong'; kill -9 $$";
      case "inside-count" -> "printf 'vectors: 1 read, '; kill -9 $$";
      case "missing-newline" -> "printf 'vectors: 1 read, 0 failed'; exit 0";
      case "bad-status" -> "echo 'vectors: 1 read, 0 failed'; exit 1";
      case "bad-count" -> "echo 'vectors: 1 read, 1 failed'; exit 0";
      default -> "echo 'vectors: 1 read, 1 failed'; exit 1";
    };
    Harness harness = new Harness(config(tmp, body));
    var result = harness.runVectors();
    long files;
    try (var paths = Files.walk(tmp)) { files = paths.filter(Files::isRegularFile).filter(p -> p.startsWith(tmp.resolve("result-store"))).count(); }
    assertAll(plant,
        () -> assertEquals(OpResult.Status.ERROR, result.status(), result.note()),
        () -> assertTrue(result.note().contains("runner") && result.note().contains("exit"), result.note()),
        () -> assertEquals(0, files, "no vector result entry"),
        () -> assertFalse(harness.runVectors().cached(), "a failed record is retried"));
  }

  @Test
  void aTimedOutVectorRunHasNoRunnerVerdictAndIsNeverStored() throws Exception {
    Path tmp = scratch();
    Harness.Config ordinary = config(tmp, "exec sleep infinity");
    Harness.Config shortWait = new Harness.Config(ordinary.root(), ordinary.cases(), ordinary.jdkHome(), ordinary.profile(),
        ordinary.seed(), ordinary.cache(), 1, 1, ordinary.jobs(), ordinary.runner(), ordinary.buildCommand());
    Harness harness = new Harness(shortWait);
    var result = harness.runVectors();
    long files;
    try (var paths = Files.walk(tmp)) { files = paths.filter(Files::isRegularFile).filter(p -> p.startsWith(tmp.resolve("result-store"))).count(); }
    assertAll(
        () -> assertEquals(OpResult.Status.ERROR, result.status(), result.note()),
        () -> assertTrue(result.note().contains("runner timeout") && result.note().contains("no closing verdict"), result.note()),
        () -> assertEquals(0, files, "no vector result entry"),
        () -> assertFalse(harness.runVectors().cached(), "a timeout is retried"));
  }

  @ParameterizedTest
  @ValueSource(strings = {"pass", "fail"})
  void completePassesAndFailuresStillStoreAndReplay(String mode) throws Exception {
    Path tmp = scratch();
    String body = mode.equals("pass") ? "echo 'vectors: 1 read, 0 failed'"
        : "echo 'vector 1 x: wrong'; echo 'vectors: 1 read, 1 failed'; exit 1";
    Harness harness = new Harness(config(tmp, body));
    var first = harness.runVectors();
    assertEquals(mode.equals("pass") ? OpResult.Status.PASS : OpResult.Status.FAIL, first.status(), first.note());
    assertFalse(first.cached());
    assertEquals(first.asCached(), harness.runVectors());
  }
}
