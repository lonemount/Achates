import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import javax.tools.ToolProvider;

/** Round 14: one extra entry on selected-home refusal, only in a scratch overlay. */
public final class StoreRefusalPlants {
  public static void main(String[] args) throws Exception {
    Path root = Path.of(args[0]).toAbsolutePath();
    Path out = Files.createDirectories(root.resolve("build/m6-p1-f1/round14/refusal-plant"));
    String original = Files.readString(root.resolve("frontend/verify/src/main/java/achates/verify/JdkImage.java"));
    String anchor = "    } catch (IOException | UncheckedIOException | SecurityException e) {";
    if (original.indexOf(anchor) != original.lastIndexOf(anchor) || !original.contains(anchor))
      throw new AssertionError("refusal catch anchor is not unique");
    String planted = original.replace(anchor, """
        } catch (Failure failure) {
          if (!home.equals(Path.of(System.getProperty("java.home"))) && recordStore != null)
            recordStore.put(new CacheKey().string("plant", "selected-home-refusal"),
                "refused-home-entry".getBytes(StandardCharsets.US_ASCII));
          throw failure;
        } catch (IOException | UncheckedIOException | SecurityException e) {
        """);
    Path classes = Files.createDirectories(out.resolve("classes"));
    Path source = Files.writeString(out.resolve("JdkImage.java"), planted);
    String verifyCp = Files.readString(root.resolve("build/m6-p1-f1/verify-test-classpath.txt"));
    compile(verifyCp, classes, source);
    Path installed = root.resolve("frontend/cli/build/install/achates");
    Path distribution = Files.createDirectories(out.resolve("achates"));
    try (var paths = Files.walk(installed)) {
      for (Path path : paths.toList()) {
        Path target = distribution.resolve(installed.relativize(path));
        if (Files.isDirectory(path)) Files.createDirectories(target);
        else Files.copy(path, target, StandardCopyOption.REPLACE_EXISTING);
      }
    }
    Path launcher = distribution.resolve("bin/achates");
    if (!launcher.toFile().setExecutable(true)) throw new AssertionError("launcher not executable");
    Path jar;
    try (var jars = Files.list(distribution.resolve("lib"))) {
      jar = jars.filter(p -> p.getFileName().toString().startsWith("verify-")).findFirst().orElseThrow();
    }
    Process update = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/jar").toString(),
        "--update", "--file", jar.toString(), "-C", classes.toString(), ".").inheritIO().start();
    if (!update.waitFor(30, TimeUnit.SECONDS) || update.exitValue() != 0) throw new AssertionError("jar overlay failed");
    Path judge = Files.writeString(out.resolve("RefusalJudge.java"), """
        import java.io.PrintWriter;
        import org.junit.platform.engine.discovery.DiscoverySelectors;
        import org.junit.platform.launcher.core.*;
        import org.junit.platform.launcher.listeners.SummaryGeneratingListener;
        public final class RefusalJudge {
          public static void main(String[] args) {
            var request = LauncherDiscoveryRequestBuilder.request()
                .selectors(DiscoverySelectors.selectMethod(args[0], args[1])).build();
            var listener = new SummaryGeneratingListener();
            var launcher = LauncherFactory.create(); launcher.registerTestExecutionListeners(listener); launcher.execute(request);
            var summary = listener.getSummary(); var writer = new PrintWriter(System.out, true);
            summary.printTo(writer); summary.printFailuresTo(writer);
            if (summary.getTestsFoundCount() != 1 || summary.getTestsSkippedCount() != 0) System.exit(3);
            System.exit(summary.getTotalFailureCount() == 0 ? 0 : 1);
          }
        }
        """);
    for (String module : List.of("cli", "jvmrun")) {
      String cp = Files.readString(root.resolve("build/m6-p1-f1/" + module + "-test-classpath.txt"));
      Path judgeClasses = Files.createDirectories(out.resolve(module + "-judge")); compile(cp, judgeClasses, judge);
      String test = module.equals("cli") ? "ImageRoutesTest" : "ImmutableRoutesTest";
      String method = module.equals("cli") ? "conformanceChecksItsExplicitHomeBeforeRunning" : "aHomeOfLinksIsRefused";
      var command = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(),
          "-Xmx512m", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC",
          "-Dachates.lean.dir=" + root.resolve("lean"),
          "-Dachates.launch.scratch=" + root.resolve("build/m6-p1-f1/round14"),
          "-Dachates.launch.jvmrun.sources=" + root.resolve("frontend/jvmrun/src/main/java"),
          "-cp", judgeClasses + java.io.File.pathSeparator
              + (module.equals("jvmrun") ? classes + java.io.File.pathSeparator : "") + cp,
          "RefusalJudge", "achates." + module + "." + test, method));
      Path log = out.resolve(module + "-red.log");
      var pb = new ProcessBuilder(command).directory(root.toFile()).redirectErrorStream(true).redirectOutput(log.toFile());
      pb.environment().put("ACHATES_CACHE", out.resolve(module + "-judge-store").toString());
      if (module.equals("cli")) pb.environment().put("ACHATES_IMAGE_BASELINE", launcher.toString());
      Process process = pb.start();
      if (!process.waitFor(60, TimeUnit.SECONDS)) {
        process.descendants().forEach(ProcessHandle::destroyForcibly); process.destroyForcibly();
        throw new AssertionError("plant timeout " + module);
      }
      String output = Files.readString(log);
      if (process.exitValue() != 1 || !output.contains(method) || !output.contains("AssertionFailedError")
          || !output.contains("refused run must leave exactly the tool-only reference paths")
          || !output.contains("jdk-image-check") || !output.contains("[         1 tests failed"))
        throw new AssertionError("extra entry not caught by its store assertion " + module + "\n" + output);
      System.out.println(module + " RED exit=1 method=" + method + " (extra selected-home entry)");
    }
  }
  static void compile(String cp, Path classes, Path source) {
    if (ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-cp", cp,
        "-d", classes.toString(), source.toString()) != 0) throw new AssertionError("overlay compilation failed");
  }
}
