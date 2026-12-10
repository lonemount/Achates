import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import javax.tools.ToolProvider;

/** Uncalled planted native/JFR method; the ordinary bytecode guard must reject it. */
public final class HarnessPlant {
  public static void main(String[] args) throws Exception {
    Path root = Path.of(args[0]).toAbsolutePath();
    Path scratch = Files.createDirectories(root.resolve("build/m6-p1-f1/round10-harness-plant"));
    Path mirror = Files.createDirectories(scratch.resolve("root"));
    String cp = Files.readString(root.resolve("build/m6-p1-f1/jvmrun-test-classpath.txt"));
    for (String module : List.of("jvmrun", "conformance", "verify", "value")) {
      Path target = mirror.resolve("frontend/" + module + "/build/classes/java/main");
      Files.createDirectories(target.getParent());
      Path original = root.resolve("frontend/" + module + "/build/classes/java/main");
      if (!module.equals("jvmrun")) Files.createSymbolicLink(target, original);
      else {
        Files.createDirectory(target);
        try (var files = Files.walk(original)) {
          for (Path file : files.toList()) {
            Path copy = target.resolve(original.relativize(file));
            if (Files.isDirectory(file)) Files.createDirectories(copy); else Files.copy(file, copy);
          }
        }
        String source = Files.readString(root.resolve("frontend/jvmrun/src/main/java/achates/jvmrun/WorkerMain.java"));
        int end = source.lastIndexOf('}');
        source = source.substring(0, end) + "\n private static void plant() { jdk.jfr.FlightRecorder.isAvailable(); System.loadLibrary(\"achates-plant\"); }\n" + source.substring(end);
        Path file = Files.writeString(scratch.resolve("WorkerMain.java"), source);
        if (ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-cp", cp, "-d", target.toString(), file.toString()) != 0) throw new AssertionError("plant does not compile");
      }
    }
    var pb = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/java").toString(), "-Xmx512m", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC",
        "-Dachates.launch.root=" + mirror, "-cp", cp, root.resolve("docs/notes/m6-p1-f1-tools/PlantJudge.java").toString(), "achates.jvmrun.PropertyWritesTest")
        .directory(root.toFile()).redirectErrorStream(true).redirectOutput(scratch.resolve("red.log").toFile());
    pb.environment().put("ACHATES_CACHE", scratch.resolve("store").toString());
    Process p = pb.start(); if (!p.waitFor(30, TimeUnit.SECONDS)) { p.destroyForcibly(); throw new AssertionError("plant timed out"); }
    String log = Files.readString(scratch.resolve("red.log"));
    if (p.exitValue() != 1 || !log.contains("names a jdk.jfr class") || !log.contains("native loader java/lang/System.loadLibrary"))
      throw new AssertionError("not discriminating: " + log);
    System.out.println("harness native/JFR RED exit=1; ordinary guard rejects both planted references");
  }
}
