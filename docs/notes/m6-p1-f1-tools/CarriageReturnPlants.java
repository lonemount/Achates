import java.io.File;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import javax.tools.ToolProvider;

/** M6-G9: compile main's unchanged reader in an isolated overlay, then judge the same two tests on both transports. */
public final class CarriageReturnPlants {
  public static void main(String[] args) throws Exception {
    Path root = Path.of(args[0]).toAbsolutePath();
    String revision = args[1];
    Path scratch = Files.createTempDirectory(root.resolve("build/m6-p1-f1/merge-window"), "reader-plants-");
    String cp = Files.readString(root.resolve("build/m6-p1-f1/cli-test-classpath.txt"));
    Path overlay = Files.createDirectory(scratch.resolve("main-classes"));
    Path current = root.resolve("frontend/jvmrun/build/classes/java/main");
    try (var paths = Files.walk(current)) {
      for (Path path : paths.sorted().toList()) {
        Path dest = overlay.resolve(current.relativize(path));
        if (Files.isDirectory(path)) Files.createDirectories(dest); else Files.copy(path, dest);
      }
    }
    List<String> compiler = new ArrayList<>(List.of("--release", "21", "-cp", cp, "-d", overlay.toString()));
    for (String name : List.of("Worker", "WorkerMain", "JvmRunner")) {
      Path source = scratch.resolve(name + ".java");
      var git = new ProcessBuilder("git", "show", revision + ":frontend/jvmrun/src/main/java/achates/jvmrun/" + name + ".java")
          .directory(root.toFile()).redirectOutput(source.toFile()).redirectError(ProcessBuilder.Redirect.INHERIT).start();
      if (!git.waitFor(60, TimeUnit.SECONDS) || git.exitValue() != 0) throw new AssertionError("git show " + name);
      compiler.add(source.toString());
    }
    if (ToolProvider.getSystemJavaCompiler().run(null, null, null, compiler.toArray(String[]::new)) != 0)
      throw new AssertionError("main reader compilation failed");
    for (String transport : List.of("main", "part7b")) {
      String classpath = transport.equals("main") ? overlay + File.pathSeparator + cp : cp;
      Path log = scratch.resolve(transport + ".log");
      var command = List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(),
          "-Xmx512m", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-cp", classpath,
          root.resolve("docs/notes/m6-p1-f1-tools/PlantJudge.java").toString(), "achates.cli.CarriageReturnFindingTest");
      var builder = new ProcessBuilder(command).directory(root.toFile()).redirectErrorStream(true).redirectOutput(log.toFile());
      builder.environment().put("ACHATES_CACHE", scratch.resolve(transport + "-image-store").toString());
      long started = System.nanoTime();
      Process process = builder.start();
      if (!process.waitFor(120, TimeUnit.SECONDS)) { process.destroyForcibly(); throw new AssertionError("plant timed out: " + transport); }
      String output = Files.readString(log);
      int expected = transport.equals("main") ? 1 : 0;
      if (process.exitValue() != expected || !output.contains("2 tests found")
          || (expected == 1 && (!output.contains("2 tests failed") || !output.contains("and was A")))
          || (expected == 0 && !output.contains("2 tests successful")))
        throw new AssertionError("unexpected " + transport + " verdict: " + process.exitValue() + "\n" + output);
      System.out.printf("%s %s revision=%s exit=%d wall=%.3f log=%s%n", transport,
          expected == 1 ? "RED" : "GREEN", transport.equals("main") ? revision : "working-tree", process.exitValue(),
          (System.nanoTime() - started) / 1e9, log);
    }
  }
}
