import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import javax.tools.ToolProvider;

/** Part 7's reproducible baseline/current judges. Only the baseline's launch seam is instrumented, never its readers. */
public final class Part7Plants {
  public static void main(String[] args) throws Exception {
    Path root = Path.of(args[0]).toAbsolutePath();
    Path scratch = Files.createDirectories(root.resolve("build/m6-p1-f1/part7"));
    Path records = Files.createDirectories(root.resolve("docs/notes/m6-p1-f1-data/part7"));
    Path baseline = scratch.resolve("baseline"); // git archive 5595469b, by the command in the census note
    Path classes = Files.createDirectories(scratch.resolve("baseline-classes"));
    String cp = Files.readString(root.resolve("build/m6-p1-f1/diff-test-classpath.txt"));
    Path worker = baseline.resolve("frontend/jvmrun/src/main/java/achates/jvmrun/Worker.java");
    String original = Files.readString(worker);
    String signature = "  Worker(List<Path> classpath) throws JvmRunException {";
    String launch = "    try {\n      process = EvidenceJvm.process(EvidenceJvm.command(";
    if (!original.contains(signature) || !original.contains(launch)) throw new AssertionError("baseline anchors moved");
    String instrumented = original.replace(signature, """
          Worker(List<Path> classpath) throws JvmRunException {
            this(classpath, workerCommand(classpath));
          }
          private static List<String> workerCommand(List<Path> classpath) throws JvmRunException {
        """).replace(launch, """
            return command;
          }
          Worker(List<Path> classpath, List<String> command) throws JvmRunException {
            try {
              process = EvidenceJvm.process(EvidenceJvm.command(
        """);
    Path seam = Files.writeString(scratch.resolve("Worker.java"), instrumented);
    Files.writeString(records.resolve("baseline-worker-seam.txt"), instrumented);
    List<String> compile = new ArrayList<>(List.of("--release", "21", "-cp", cp, "-d", classes.toString()));
    for (String module : List.of("jvmrun", "conformance", "diff", "verify")) {
      try (var sources = Files.walk(baseline.resolve("frontend/" + module + "/src/main/java"))) {
        sources.filter(p -> p.toString().endsWith(".java")).filter(p -> !p.equals(worker)).sorted().forEach(p -> compile.add(p.toString()));
      }
    }
    compile.add(seam.toString());
    if (ToolProvider.getSystemJavaCompiler().run(null, null, null, compile.toArray(String[]::new)) != 0)
      throw new AssertionError("baseline compilation failed");
    Files.copy(baseline.resolve("versions.toml"), classes.resolve("achates-versions.toml"), StandardCopyOption.REPLACE_EXISTING);
    for (String phase : args.length > 1 ? List.of(args[1]) : List.of("red", "green")) {
      for (String test : List.of("jvmrun.CutCallTest", "jvmrun.CutReplyTest", "conformance.CutBatchTest",
          "conformance.CutHarnessTest", "diff.CutModelTest", "diff.CutIdentityTest", "conformance.CutVectorsTest",
          "conformance.RealVectorFailureTest", "jvmrun.OutputConstructionTest")) {
        if (args.length > 2 && !test.equals(args[2])) continue;
        String module = test.substring(0, test.indexOf('.'));
        String testCp = Files.readString(root.resolve("build/m6-p1-f1/" + module + "-test-classpath.txt"));
        int status = judge(root, scratch, records, phase + "-" + test,
            (phase.equals("red") ? classes + java.io.File.pathSeparator : "") + testCp,
            phase.equals("red") ? baseline : root, "achates." + test, null);
        boolean control = test.equals("conformance.RealVectorFailureTest");
        int expected = phase.equals("red") && !control ? 1 : 0;
        if (status != expected) throw new AssertionError(phase + " " + test + " exit=" + status + " expected=" + expected);
        System.out.println(phase + " " + test + " exit=" + status);
      }
    }
    if (args.length > 2) return;
    Path copy = Files.createDirectories(scratch.resolve("census-plant/frontend/conformance/src/main/java"));
    Path sourceDir = root.resolve("frontend/conformance/src/main/java");
    try (var sources = Files.walk(sourceDir)) {
      for (Path source : sources.toList()) {
        Path target = copy.resolve(sourceDir.relativize(source));
        if (Files.isDirectory(source)) Files.createDirectories(target);
        else Files.copy(source, target, StandardCopyOption.REPLACE_EXISTING);
      }
    }
    Files.writeString(copy.resolve("Bypass.java"), "class Bypass { void read(Process p) throws Exception { p.inputReader().readLine(); } }\n");
    int census = judge(root, scratch, records, "census-bypass-red",
        Files.readString(root.resolve("build/m6-p1-f1/jvmrun-test-classpath.txt")), root,
        "achates.jvmrun.OutputConstructionTest", copy);
    if (census != 1) throw new AssertionError("census bypass not caught: " + census);
    System.out.println("census-bypass red exit=1");
  }

  static int judge(Path root, Path scratch, Path records, String label, String cp, Path sources, String test, Path conformance)
      throws Exception {
    List<String> command = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(),
        "-Xmx512m", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC",
        "-Dachates.launch.scratch=" + Files.createDirectories(scratch.resolve(label))));
    for (String module : List.of("jvmrun", "conformance", "diff", "verify")) {
      Path directory = module.equals("conformance") && conformance != null ? conformance : sources.resolve("frontend/" + module + "/src/main/java");
      command.add("-Dachates.output." + module + ".sources=" + directory);
    }
    command.addAll(List.of("-cp", cp, root.resolve("docs/notes/m6-p1-f1-tools/PlantJudge.java").toString(), test));
    var pb = new ProcessBuilder(command).directory(root.toFile()).redirectErrorStream(true)
        .redirectOutput(records.resolve(label + ".log").toFile());
    pb.environment().put("ACHATES_CACHE", scratch.resolve(label + "-image-store").toString());
    Process child = pb.start();
    if (!child.waitFor(120, TimeUnit.SECONDS)) {
      child.descendants().forEach(ProcessHandle::destroyForcibly);
      child.destroyForcibly();
      throw new AssertionError(label + " timed out");
    }
    String log = Files.readString(records.resolve(label + ".log"));
    if (!log.contains("tests found") || log.contains("tests skipped     ]") && !log.contains("0 tests skipped"))
      throw new AssertionError(label + " did not judge every selected test");
    return child.exitValue();
  }
}
