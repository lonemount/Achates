import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import javax.tools.ToolProvider;

/** Each plant compiles one changed untrusted class into build/, then runs both tests in that one fixed build. */
public final class KeyPlants {
  record Plant(String name, String module, String file, String before, String after) {}
  static String literal(String text) {
    return "\"" + text.replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", "\\n").replace("\r", "\\r") + "\"";
  }
  public static void main(String[] args) throws Exception {
    Path root = Path.of(args[0]).toAbsolutePath();
    Path out = Files.createDirectories(root.resolve("build/m6-p1-f1/round10-key-plants"));
    var plants = new ArrayList<Plant>();
    plants.add(new Plant("JvmRunner", "jvmrun", "JvmRunner", ".string(\"jdk\", jdk)", ".string(\"jdk\", \"same-version-and-release\")"));
    plants.add(new Plant("DiffUnits", "cli", "DiffUnits", "Fingerprints.leanIdentity(repo), jdk, timeoutMs", "Fingerprints.leanIdentity(repo), \"same-version-and-release\", timeoutMs"));
    plants.add(new Plant("DiffCommand", "cli", "DiffCommand", "Fingerprints.leanIdentity(repo), jdk, timeoutMs", "Fingerprints.leanIdentity(repo), \"same-version-and-release\", timeoutMs"));
    plants.add(new Plant("EvidenceJudge", "cli", "EvidenceJudge", ".string(\"jdk\", jdk)", ".string(\"jdk\", \"same-version-and-release\")"));
    String harness = Files.readString(root.resolve("frontend/conformance/src/main/java/achates/conformance/Harness.java"));
    String jdkPart = ".string(\"jdk\", jdk)";
    int result = harness.indexOf(jdkPart), truth = harness.indexOf(jdkPart, result + 1);
    plants.add(new Plant("Harness-result", "conformance", "Harness", harness.substring(0, truth), harness.substring(0, truth).replace(jdkPart, ".string(\"jdk\", \"same-version-and-release\")")));
    plants.add(new Plant("Harness-truth", "conformance", "Harness", harness.substring(truth), harness.substring(truth).replace(jdkPart, ".string(\"jdk\", \"same-version-and-release\")")));
    String extraction = Files.readString(root.resolve("frontend/cli/src/main/java/achates/cli/ExtractionMemo.java"));
    int unit = extraction.indexOf(jdkPart), pack = extraction.indexOf(jdkPart, unit + 1);
    plants.add(new Plant("Extraction-unit", "cli", "ExtractionMemo", extraction.substring(0, pack), extraction.substring(0, pack).replace(jdkPart, ".string(\"jdk\", \"same-version-and-release\")")));
    plants.add(new Plant("Extraction-pack", "cli", "ExtractionMemo", extraction.substring(pack), extraction.substring(pack).replace(jdkPart, ".string(\"jdk\", \"same-version-and-release\")")));
    for (String compiler : List.of("javac", "ecj", "kotlinc"))
      plants.add(new Plant("compile-" + compiler, "fixture", "CompileCache", "append(jdk)", "append(compiler.equals(\"" + compiler + "\") ? \"same-version-and-release\" : jdk)"));
    for (Plant plant : plants) {
      Path dir = Files.createDirectories(out.resolve(plant.name));
      Path classes = Files.createDirectories(dir.resolve("classes"));
      String cp = Files.readString(root.resolve("build/m6-p1-f1/" + plant.module + "-test-classpath.txt"));
      Path source = dir.resolve(plant.file + ".java");
      String original = Files.readString(root.resolve("frontend/" + plant.module + "/src/main/java/achates/" + plant.module + "/" + plant.file + ".java"));
      if (!original.contains(plant.before)) throw new AssertionError("plant anchor absent: " + plant.name);
      String label = plant.module.equals("conformance") ? Files.readString(Path.of(System.getProperty("java.home"), "release"))
          : Runtime.version() + "|" + System.getProperty("java.vm.name") + "|" + System.getProperty("java.vm.version");
      Files.writeString(source, original.replace(plant.before, plant.after.replace("\"same-version-and-release\"", literal(label))));
      int compile = ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-cp", cp, "-d", classes.toString(), source.toString());
      if (compile != 0) throw new AssertionError("plant did not compile: " + plant.name);
      String test = "achates." + plant.module + "." + (plant.module.equals("fixture") ? "CompileImageKeyTest" : "ImageKeyTest");
      Path judge = root.resolve("docs/notes/m6-p1-f1-tools/PlantJudge.java");
      var command = List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(), "-Xmx512m", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC",
          "-Dachates.lean.dir=" + root.resolve("lean"), "-Dachates.launch.root=" + root, "-cp", classes + java.io.File.pathSeparator + cp,
          judge.toString(), test);
      long start = System.nanoTime();
      var pb = new ProcessBuilder(command).directory(root.toFile()).redirectErrorStream(true).redirectOutput(dir.resolve("red.log").toFile());
      pb.environment().put("ACHATES_CACHE", dir.resolve("store").toString());
      Process p = pb.start();
      if (!p.waitFor(60, TimeUnit.SECONDS)) { p.destroyForcibly(); throw new AssertionError("plant timed out: " + plant.name); }
      String log = Files.readString(dir.resolve("red.log"));
      if (p.exitValue() != 1 || !log.contains("AssertionFailedError")) throw new AssertionError("not discriminating: " + plant.name + "\n" + log);
      if (!log.contains("fixedCodeKeysCarryTheMeasuredImage") || !log.contains("sameBuildCannotReplayAnotherImage"))
        throw new AssertionError("both key and replay must fail: " + plant.name + "\n" + log);
      System.out.printf("%s RED exit=%d wall=%.3f\n", plant.name, p.exitValue(), (System.nanoTime()-start)/1e9);
    }
  }
}
