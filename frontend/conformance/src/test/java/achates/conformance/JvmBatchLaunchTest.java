package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.verify.EvidenceJvm;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
@Tag("solo")
class JvmBatchLaunchTest {
  @Test
  void aCappedJvmUsesTheAbsoluteShellAndTheFixedEnvironment() throws Exception {
    var command = EvidenceJvm.command(Path.of(System.getProperty("java.home")), List.of("-Xmx64m",
        "-XX:CompressedClassSpaceSize=32m", "-XX:ReservedCodeCacheSize=32m", "-XX:+UseSerialGC", "-cp",
        System.getProperty("java.class.path"), Echo.class.getName()));
    var result = BatchProcess.runJvm(command, null, List.of("die", "one", "two"), 5000, 5000,
        BatchProcess.MAX_FAILURES, BatchProcess.ADDRESS_SPACE_KIB);
    assertEquals(List.of("{\"v\":\"achates-value/0.1\",\"fail\":\"crash\"}", "C.UTF-8 UTC", "C.UTF-8 UTC"), result.lines(), result.stderr());
    assertEquals(1, result.crashes());
    assertEquals(0, result.timeouts());
  }

  @Test
  void interpretedAndCompiledHarnessCommandsUseTheConstruction() throws Exception {
    Path home = Path.of(System.getProperty("java.home"));
    var op = new Op("jdk_math_abs_i", List.of(Ty.INT), null, Ty.INT);
    for (boolean compiled : List.of(false, true)) {
      var command = Harness.jvmCommand(home, op, Path.of("classes"), compiled);
      assertEquals(home.toAbsolutePath().resolve("bin/java").toString(), command.getFirst());
      var options = new java.util.ArrayList<>(List.of("-Xmx512m", "-XX:+UseSerialGC", "-Xshare:off", "-XX:+DisableAttachMechanism"));
      options.addAll(compiled ? List.of("-XX:-TieredCompilation", "-XX:CompileThreshold=1000", "-Xbatch",
          "-XX:CompileCommand=quiet", "-XX:CompileCommand=dontinline,Conf.run") : List.of("-Xint"));
      assertEquals(options, command.subList(1, command.indexOf("-cp")));
    }
  }

  @Test
  void aFakeShellOnTheCallerPathCannotChangeACappedBatch(@TempDir Path tmp) throws Exception {
    Path sh = tmp.resolve("sh");
    java.nio.file.Files.writeString(sh, "#!/bin/sh\necho FAKE_SH_MARKER >&2\nexport JAVA_TOOL_OPTIONS=-XX:MaxJavaStackTraceDepth=4\nexec /bin/sh \"$@\"\n");
    assertTrue(sh.toFile().setExecutable(true));
    var command = List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(), "-cp",
        System.getProperty("java.class.path"), ShellParent.class.getName());
    var pb = new ProcessBuilder(command).redirectErrorStream(true).redirectOutput(tmp.resolve("log").toFile());
    pb.environment().clear();
    pb.environment().putAll(java.util.Map.of("LANG", "C.UTF-8", "TZ", "UTC"));
    pb.environment().put("PATH", tmp + ":" + System.getenv("PATH"));
    Process p = pb.start();
    assertTrue(p.waitFor(15, java.util.concurrent.TimeUnit.SECONDS));
    assertEquals(0, p.exitValue(), java.nio.file.Files.readString(tmp.resolve("log")));
    assertEquals("", java.nio.file.Files.readString(tmp.resolve("log")), "no fake shell marker or environment injection");
  }

  public static final class ShellParent {
    private ShellParent() {}
    public static void main(String[] args) throws Exception {
      var command = EvidenceJvm.command(Path.of(System.getProperty("java.home")), List.of("-Xmx64m",
          "-XX:CompressedClassSpaceSize=32m", "-XX:ReservedCodeCacheSize=32m", "-XX:+UseSerialGC",
          "-Xshare:off", "-XX:+DisableAttachMechanism", "-cp", System.getProperty("java.class.path"), Echo.class.getName()));
      var result = BatchProcess.runJvm(command, null, List.of("one"), 5000, 5000,
          BatchProcess.MAX_FAILURES, BatchProcess.ADDRESS_SPACE_KIB);
      assertEquals("", result.stderr(), "the fake shell must not print its marker or inject a variable");
      assertEquals(0, result.crashes(), result.stderr());
      assertEquals(List.of("C.UTF-8 UTC"), result.lines(), result.stderr());
      assertEquals("", result.stderr());
    }
  }

  public static final class Echo {
    private Echo() {}
    public static void main(String[] args) throws Exception {
      if (!System.getenv().equals(java.util.Map.of("LANG", "C.UTF-8", "TZ", "UTC"))) {
        throw new IllegalStateException("unexpected environment: " + System.getenv());
      }
      try (var frames = achates.value.EvidenceFrames.child()) {
        for (long serial = 1; ; serial++) {
          var frame = frames.read(serial);
          if (frame == null) break;
          if (frame.payload().equals("die")) System.exit(3);
          frames.write(serial, System.getenv("LANG") + " " + System.getenv("TZ"));
        }
      }
    }
  }
}
