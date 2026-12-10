import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import javax.tools.ToolProvider;

/** Round 13's two unsound shortcuts, in scratch overlays only. */
public final class RecordPlants {
  record Plant(String name, String before, String after, String test) {}
  public static void main(String[] args) throws Exception {
    Path root = Path.of(args[0]).toAbsolutePath();
    Path out = Files.createDirectories(root.resolve("build/m6-p1-f1/round13/record-plants"));
    String cp = Files.readString(root.resolve("build/m6-p1-f1/verify-test-classpath.txt"));
    String original = Files.readString(root.resolve("frontend/verify/src/main/java/achates/verify/JdkImage.java"));
    var plants = List.of(
        new Plant("skip-rule-on-record", "View view = pass.read();", """
            if (store != null && Files.isDirectory(store.root().resolve("jdk-image-check"))) {
              try (var files = Files.walk(store.root().resolve("jdk-image-check"))) {
                for (Path file : files.filter(Files::isRegularFile).toList())
                  if (Files.readString(file).equals(expected)) return expected;
              }
            }
            View view = pass.read();
            """, "ruleBeforeRecordForWritableCopyAndAllStoreRows"),
        new Plant("omit-attributes", "new java.util.TreeMap<>(view.attributes().get(path)).entrySet()",
            "new java.util.TreeMap<String, Object>().entrySet()", "everyUnixAttributeFromTheViewExceptAccessTimeMovesTheKey"));
    for (Plant plant : plants) {
      if (!original.contains(plant.before())) throw new AssertionError("missing anchor " + plant.name());
      Path dir = Files.createDirectories(out.resolve(plant.name()));
      Path classes = Files.createDirectories(dir.resolve("classes"));
      Path source = Files.writeString(dir.resolve("JdkImage.java"), original.replace(plant.before(), plant.after()));
      if (ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-cp", cp, "-d", classes.toString(), source.toString()) != 0)
        throw new AssertionError("plant does not compile " + plant.name());
      var pb = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/java").toString(), "-Xmx512m", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC",
          "-cp", classes + java.io.File.pathSeparator + cp, root.resolve("docs/notes/m6-p1-f1-tools/PlantJudge.java").toString(), "achates.verify.ImageRecordTest")
          .directory(root.toFile()).redirectErrorStream(true).redirectOutput(dir.resolve("red.log").toFile());
      pb.environment().put("ACHATES_CACHE", dir.resolve("store").toString());
      Process process = pb.start();
      if (!process.waitFor(45, TimeUnit.SECONDS)) { process.destroyForcibly(); throw new AssertionError("plant timeout " + plant.name()); }
      String log = Files.readString(dir.resolve("red.log"));
      if (process.exitValue() != 1 || !log.contains(plant.test()) || !log.contains("AssertionFailedError"))
        throw new AssertionError("plant not caught " + plant.name() + "\n" + log);
      System.out.println(plant.name() + " RED exit=1 test=" + plant.test());
    }
  }
}
