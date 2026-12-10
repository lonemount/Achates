package achates.conformance;

import static org.junit.jupiter.api.Assertions.*;

import achates.verify.MemoCache;
import achates.verify.Profile;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** P5 control: a real Lean runner's failure on a bad vector remains a stored failure. */
@Tag("gate")
class RealVectorFailureTest {
  @Test
  void aRealVectorFailureStillStoresAndReplays() throws Exception {
    Path root = Path.of("").toAbsolutePath();
    while (!Files.exists(root.resolve("versions.toml"))) root = root.getParent();
    Path tmp = Files.createTempDirectory(Files.createDirectories(root.resolve("build/m6-p1-f1/part7/real-vectors")), "fail-");
    Files.createSymbolicLink(tmp.resolve("lean"), root.resolve("lean"));
    Files.createDirectories(tmp.resolve("tests/values"));
    // Derived from the value-format's input grammar: canonical input {}, instead of the valid input we supplied.
    Files.writeString(tmp.resolve(Harness.VECTOR_FILE), """
        {"name":"bad","dir":"in","sig":"(I)I","line":"{\\\"v\\\":\\\"achates-value/0.1\\\",\\\"args\\\":[0]}","canonical":"{}"}
        """);
    Harness harness = new Harness(new Harness.Config(tmp, tmp, Path.of(System.getProperty("java.home")), Profile.SMOKE, 7,
        new MemoCache(tmp.resolve("results")), 2000, 10_000, 1, root.resolve("lean/.lake/build/bin/conformance"), List.of()));
    OpResult first = harness.runVectors();
    assertEquals(OpResult.Status.FAIL, first.status(), first.note());
    assertTrue(first.mismatchCount() > 0);
    assertFalse(first.cached());
    assertEquals(first.asCached(), harness.runVectors());
  }
}
