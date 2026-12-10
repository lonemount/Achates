package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;

import achates.value.Outcome;
import achates.value.Value;
import achates.value.ValueCodec;
import achates.verify.MemoCache;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Round-18 P6(c): the JVM's own error contains a class-file name with LF. */
@Tag("fast")
class MissingSuperclassPayloadTest {
  @Test
  void aPrepareErrorCannotShiftLaterCallsOrTheirStoredReplay() throws Exception {
    Path root = Path.of("").toAbsolutePath();
    while (!Files.exists(root.resolve("versions.toml"))) root = root.getParent();
    Path tmp = Files.createTempDirectory(Files.createDirectories(root.resolve("build/m6-p1-f1/part7b/missing-super")), "payload");
    Path classes = Files.createDirectory(tmp.resolve("classes"));
    Path gone = Files.writeString(tmp.resolve("Gone.java"), "package p; public class Gone {}");
    Path link = Files.writeString(tmp.resolve("L.java"),
        "package p; public class L extends Gone { public static int f(int x) { return x+1; } }");
    Path identity = Files.writeString(tmp.resolve("K.java"),
        "package p; public class K { public static int id(int x) { return x; } }");
    assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-d",
        classes.toString(), gone.toString(), link.toString(), identity.toString()));
    byte[] bytes = Files.readAllBytes(classes.resolve("p/L.class"));
    byte[] name = "p/Gone".getBytes(StandardCharsets.US_ASCII);
    int changed = 0;
    for (int offset = 0; offset <= bytes.length - name.length; offset++) {
      if (java.util.Arrays.equals(bytes, offset, offset + name.length, name, 0, name.length)) {
        bytes[offset + 3] = '\n';
        changed++;
      }
    }
    assertEquals(1, changed, "change exactly one byte in the javac superclass name");
    Files.write(classes.resolve("p/L.class"), bytes);
    Files.delete(classes.resolve("p/Gone.class"));
    Path store = Files.createDirectory(tmp.resolve("store"));
    var cache = new MemoCache(store);
    List<String> failures = new ArrayList<>();
    try (var runner = new JvmRunner(cache)) {
      var error = assertThrows(JvmRunException.class,
          () -> runner.run(List.of(classes), "p.L#f(I)I", List.of(), List.of(FramingPayloadTest.input(1)), 20000, true));
      System.out.println("L.f: " + error.getMessage());
      if (!error.getMessage().contains("NoClassDefFoundError: p/G\nne")) failures.add("cut prepare error: " + error);
      try (var files = Files.walk(store)) {
        assertEquals(0, files.filter(Files::isRegularFile).count(), "no failed prepare retained");
      }
      // The two one-row calls consume the old reader's stray name and prepare reply.
      check(runner, classes, List.of(10), false, failures);
      check(runner, classes, List.of(11), false, failures);
      check(runner, classes, List.of(12, 13), false, failures);
      check(runner, classes, List.of(15, 16), false, failures);
      check(runner, classes, List.of(12, 13), true, failures);
      check(runner, classes, List.of(15, 16), true, failures);
    }
    try (var runner = new JvmRunner(cache)) {
      check(runner, classes, List.of(12, 13), true, failures);
      check(runner, classes, List.of(15, 16), true, failures);
      assertEquals(0, runner.workersStarted(), "later runner replays only stored outcomes");
      System.out.println("later runner workers started: " + runner.workersStarted());
    }
    assertEquals(List.of(), failures);
  }

  private static void check(JvmRunner runner, Path classes, List<Integer> values, boolean cached,
      List<String> failures) {
    try {
      var result = runner.run(List.of(classes), "p.K#id(I)I", List.of(),
          values.stream().map(FramingPayloadTest::input).toList(), 20000, true);
      System.out.println("id" + values + ": " + result);
      assertEquals(cached, result.cached());
      assertEquals(0, result.violationCount());
      assertEquals(values.stream().map(n -> ValueCodec.encodeOutcome(new Outcome.Ok(new Value.Int(n), List.of()))).toList(),
          result.lines());
    } catch (Exception | AssertionError error) {
      System.out.println("id" + values + ": " + error);
      failures.add("id" + values + ": " + error);
    }
  }
}
