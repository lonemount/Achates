import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import javax.tools.ToolProvider;

/** Round 11: one disabled store row per isolated overlay; production files never change. */
public final class StorePlants {
  record Plant(String row, String before, String after, String failingTest) {}
  public static void main(String[] args) throws Exception {
    Path root = Path.of(args[0]).toAbsolutePath();
    Path out = Files.createDirectories(root.resolve("build/m6-p1-f1/round11/store-plants"));
    String cp = Files.readString(root.resolve("build/m6-p1-f1/verify-test-classpath.txt"));
    String original = Files.readString(root.resolve("frontend/verify/src/main/java/achates/verify/JdkImage.java"));
    String s1 = "throw new Writable(home, \"store=S1 line=\" + lineNumber + \" text=\" + line, e);";
    var plants = List.of(
        new Plant("S1", s1, "continue; // planted: do not refuse a malformed table line", "unreadableAndMalformedTableS1"),
        new Plant("S2", "if (roots.size() != 1)", "if (false)", "missingAndDuplicateRootS2"),
        new Plant("S3", "if (mount != null)", "if (false)", "everyJudgedMountS3"),
        new Plant("S4", "if (!java.util.Set.of(\"ext4\", \"xfs\", \"btrfs\", \"tmpfs\", \"overlay\").contains(type))", "if (false)", "refusedRootTypesS4"),
        new Plant("S5", "mount.device().equals(root.device()) && mount.options().contains(\"idmapped\")", "false", "idmappedRootAndSameStoreOffTheWayS5"));
    for (Plant plant : plants) {
      if (!original.contains(plant.before)) throw new AssertionError("missing anchor: " + plant.row);
      Path dir = Files.createDirectories(out.resolve(plant.row));
      Path classes = Files.createDirectories(dir.resolve("classes"));
      Path source = Files.writeString(dir.resolve("JdkImage.java"), original.replace(plant.before, plant.after));
      if (ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-cp", cp, "-d", classes.toString(), source.toString()) != 0)
        throw new AssertionError("plant does not compile: " + plant.row);
      long start = System.nanoTime();
      var pb = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/java").toString(), "-Xmx512m", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC",
          "-cp", classes + java.io.File.pathSeparator + cp, root.resolve("docs/notes/m6-p1-f1-tools/PlantJudge.java").toString(), "achates.verify.ImageStoreTest")
          .directory(root.toFile()).redirectErrorStream(true).redirectOutput(dir.resolve("red.log").toFile());
      pb.environment().put("ACHATES_CACHE", dir.resolve("store").toString());
      Process process = pb.start();
      if (!process.waitFor(30, TimeUnit.SECONDS)) { process.destroyForcibly(); throw new AssertionError("plant timeout: " + plant.row); }
      String log = Files.readString(dir.resolve("red.log"));
      if (process.exitValue() != 1 || !log.contains(plant.failingTest) || !log.contains("AssertionFailedError"))
        throw new AssertionError("not discriminating: " + plant.row + "\n" + log);
      System.out.printf("%s RED exit=%d test=%s wall=%.3f\n", plant.row, process.exitValue(), plant.failingTest, (System.nanoTime() - start) / 1e9);
    }
  }
}
