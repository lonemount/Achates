package achates.conformance;

import static org.junit.jupiter.api.Assertions.*;

import achates.verify.MemoCache;
import achates.verify.Profile;
import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.PosixFilePermissions;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** P3: real harness/cache paths with a cut on either side; only the test's JVM entry is overlaid. */
@Tag("fast")
@Tag("solo")
class CutHarnessTest {
  @ParameterizedTest
  @ValueSource(strings = {"jvm", "model"})
  void aCutOperationStoresNeitherItsResultNorCutGroundTruth(String side) throws Exception {
    Path root = Path.of("").toAbsolutePath();
    while (!Files.exists(root.resolve("versions.toml"))) root = root.getParent();
    Path tmp = Files.createTempDirectory(Files.createDirectories(root.resolve("build/m6-p1-f1/part7/harness")), side + "-");
    LakeTree.plant(root, tmp);
    Files.writeString(tmp.resolve("iadd.case"), "format: achates-conformance/0.1\nop: iadd\noperands: int int\nedge.0: 1\nedge.1: 2\nrow: 1 2\n");
    String answer = "{\"v\":\"achates-value/0.1\",\"ok\":3,\"post\":[]}";
    Path runner = Files.writeString(tmp.resolve("runner"), "#!/bin/bash\nread -r row; printf '%s" + (side.equals("model") ? "" : "\\n")
        + "' '" + answer + "'; " + (side.equals("model") ? "kill -9 $$" : "exit 0") + "\n");
    Files.setPosixFilePermissions(runner, PosixFilePermissions.fromString("rwx------"));
    Path overlay = Files.createDirectories(tmp.resolve("overlay"));
    List<String> cp = new ArrayList<>(List.of(overlay.toString()));
    for (Class<?> c : List.of(Probe.class, Harness.class, achates.value.ValueCodec.class, MemoCache.class,
        org.objectweb.asm.ClassWriter.class, kotlin.Unit.class)) {
      cp.add(Path.of(c.getProtectionDomain().getCodeSource().getLocation().toURI()).toString());
    }
    if (side.equals("jvm")) {
      // The parent's axisTypes helper has Op in its signature. Preserve its module beside the child entry,
      // just as jvmClasspath() normally supplies it; a class-loading death would not plant a cut line.
      Path origin = Path.of(Harness.class.getProtectionDomain().getCodeSource().getLocation().toURI());
      if (Files.isDirectory(origin)) {
        try (var paths = Files.walk(origin)) {
          for (Path file : paths.toList()) {
            Path target = overlay.resolve(origin.relativize(file));
            if (Files.isDirectory(file)) Files.createDirectories(target);
            else Files.copy(file, target);
          }
        }
      } else {
        try (var jar = new java.util.zip.ZipFile(origin.toFile())) {
          for (var entry : java.util.Collections.list(jar.entries())) {
            Path target = overlay.resolve(entry.getName());
            if (entry.isDirectory()) Files.createDirectories(target);
            else {
              Files.createDirectories(target.getParent());
              try (var bytes = jar.getInputStream(entry)) { Files.copy(bytes, target); }
            }
          }
        }
      }
      Path source = Files.writeString(tmp.resolve("JvmBatch.java"), """
          package achates.conformance;
          public final class JvmBatch {
            public static java.util.List<achates.value.ValueType> axisTypes(Op op) { return op.axisTypes(); }
            public static void main(String[] args) throws Exception {
              var in = new java.io.BufferedReader(new java.io.InputStreamReader(System.in));
              String path = in.readLine(); String secret = in.readLine();
              var socket = java.nio.channels.SocketChannel.open(java.net.StandardProtocolFamily.UNIX);
              socket.connect(java.net.UnixDomainSocketAddress.of(path));
              var auth = java.nio.ByteBuffer.wrap((secret + (char)10).getBytes(java.nio.charset.StandardCharsets.US_ASCII));
              while (auth.hasRemaining()) socket.write(auth);
              var frames = new achates.value.EvidenceFrames(socket);
              frames.read(1);
              String body = achates.value.ValueCodec.encodeOutcome(new achates.value.Outcome.Ok(new achates.value.Value.Int(3), java.util.List.of()));
              String wire = "1 " + body.getBytes(java.nio.charset.StandardCharsets.UTF_8).length + (char)10 + body;
              var bytes = java.nio.ByteBuffer.wrap(wire.getBytes(java.nio.charset.StandardCharsets.UTF_8));
              while (bytes.hasRemaining()) socket.write(bytes);
              new ProcessBuilder("/bin/kill", "-KILL", Long.toString(ProcessHandle.current().pid())).start().waitFor();
            }
          }
          """);
      assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-cp",
          String.join(File.pathSeparator, cp), "-d", overlay.toString(), source.toString()));
    }
    Path log = tmp.resolve("probe.log");
    var pb = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/java").toString(), "-Xmx512m", "-XX:TieredStopAtLevel=1",
        "-XX:+UseSerialGC", "-cp", String.join(File.pathSeparator, cp), Probe.class.getName(), tmp.toString())
        .redirectErrorStream(true).redirectOutput(log.toFile());
    pb.environment().put("ACHATES_CACHE", tmp.resolve("image-store").toString());
    Process child = pb.start();
    assertTrue(child.waitFor(60, TimeUnit.SECONDS));
    String output = Files.readString(log);
    long entries;
    try (var files = Files.walk(tmp)) { entries = files.filter(Files::isRegularFile).filter(p -> p.startsWith(tmp.resolve("results"))).count(); }
    assertAll(side,
        () -> assertEquals(0, child.exitValue(), output),
        () -> assertFalse(output.contains("NoClassDefFoundError") || output.contains("ClassNotFoundException"), output),
        () -> assertTrue(output.contains("rows=1 crashes=1 cached=false"), output),
        () -> assertEquals(side.equals("jvm") ? 0 : 1, entries, "model cut may retain only whole JVM truth"));
  }

  public static final class Probe {
    public static void main(String[] args) throws Exception {
      Path tmp = Path.of(args[0]);
      Harness harness = new Harness(new Harness.Config(tmp, tmp, Path.of(System.getProperty("java.home")), Profile.SMOKE, 7,
          new MemoCache(tmp.resolve("results")), 2000, 5000, 1, tmp.resolve("runner"), List.of()));
      OpResult first = harness.runOperation("iadd");
      OpResult second = harness.runOperation("iadd");
      System.out.println("rows=" + first.rows().total() + " crashes=" + first.crashes() + " cached=" + second.cached() + " " + first);
    }
  }
}
