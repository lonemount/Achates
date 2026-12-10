package achates.diff;

import static org.junit.jupiter.api.Assertions.*;

import achates.conformance.Harness;
import achates.verify.MemoCache;
import achates.verify.Profile;
import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.PosixFilePermissions;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.concurrent.TimeUnit;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;

/** P4: the harness's environment lives in a child JVM; its PATH has the planted lake. */
@Tag("fast")
@Tag("solo")
class CutIdentityTest {
  @ParameterizedTest
  @CsvSource({"conformance,kill", "conformance,exit1", "diff,kill", "diff,exit1"})
  void aCutOrFailedIdentityCannotFormAKeyOrStoreAResult(String side, String end) throws Exception {
    Path root = Path.of("").toAbsolutePath();
    while (!Files.exists(root.resolve("versions.toml"))) root = root.getParent();
    Path scratch = Files.createDirectories(root.resolve("build/m6-p1-f1/part7/identity"));
    Path tmp = Files.createTempDirectory(scratch, side + "-" + end + "-");
    plantAdmittedTree(root, tmp);
    Path bin = Files.createDirectories(tmp.resolve("bin"));
    Path lake = Files.writeString(bin.resolve("lake"), "#!/bin/bash\n"
        + (end.equals("kill") ? "printf 'Lake version cut'; kill -9 $$\n" : "echo 'Lake version whole'; exit 1\n"));
    Files.setPosixFilePermissions(lake, PosixFilePermissions.fromString("rwx------"));
    List<String> entries = new ArrayList<>();
    for (Class<?> c : List.of(Probe.class, Diff.class, Harness.class, achates.jvmrun.JvmRunner.class,
        achates.value.ValueCodec.class, MemoCache.class, org.objectweb.asm.ClassWriter.class)) {
      entries.add(Path.of(c.getProtectionDomain().getCodeSource().getLocation().toURI()).toString());
    }
    Path log = tmp.resolve("probe.log");
    var pb = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/java").toString(),
        "-Xmx512m", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-cp", String.join(File.pathSeparator, entries),
        Probe.class.getName(), tmp.toString(), side).redirectErrorStream(true).redirectOutput(log.toFile());
    pb.environment().put("ACHATES_CACHE", tmp.resolve("image-store").toString());
    pb.environment().put("PATH", bin + File.pathSeparator + System.getenv("PATH"));
    Process child = pb.start();
    assertTrue(child.waitFor(60, TimeUnit.SECONDS));
    String output = Files.readString(log);
    long files;
    try (var paths = Files.walk(tmp)) { files = paths.filter(Files::isRegularFile).filter(p -> p.startsWith(tmp.resolve("results"))).count(); }
    assertAll(side + " " + end,
        () -> assertEquals(2, child.exitValue(), output),
        () -> assertTrue(output.contains("ERROR") && output.contains("scripts/lake.sh") && output.contains("--version") && output.contains("exit"), output),
        () -> assertEquals(0, files, "no key/result formed under the failed identity"));
  }

  /**
   * A tree the Lake route admits (M8-T5s): the checkout's script, and the three configuration files of {@code lean/} with their copies under
   * {@code lean/AchatesProof/BuildConfig/}, so that the route reaches the stand-in {@code lake} on the child's PATH and the identity is what the stand-in says.
   */
  private static void plantAdmittedTree(Path checkout, Path tmp) throws java.io.IOException {
    Files.createDirectories(tmp.resolve("scripts"));
    Files.copy(checkout.resolve("scripts/lake.sh"), tmp.resolve("scripts/lake.sh"), java.nio.file.StandardCopyOption.COPY_ATTRIBUTES);
    Files.createDirectories(tmp.resolve("lean/AchatesProof/BuildConfig"));
    for (String name : List.of("lakefile.toml", "lake-manifest.json", "lean-toolchain")) {
      Files.copy(checkout.resolve("lean").resolve(name), tmp.resolve("lean").resolve(name));
      Files.copy(checkout.resolve("lean").resolve(name), tmp.resolve("lean/AchatesProof/BuildConfig").resolve(name));
    }
  }

  public static final class Probe {
    public static void main(String[] args) throws Exception {
      Path tmp = Path.of(args[0]);
      try {
        MemoCache cache = new MemoCache(tmp.resolve("results"));
        if (args[1].equals("conformance")) {
          Files.createDirectories(tmp.resolve("tests/values"));
          Files.writeString(tmp.resolve(Harness.VECTOR_FILE), "{}\n");
          Path runner = Files.writeString(tmp.resolve("runner"), "#!/bin/bash\necho 'vectors: 1 read, 0 failed'\n");
          Files.setPosixFilePermissions(runner, PosixFilePermissions.fromString("rwx------"));
          var c = new Harness.Config(tmp, tmp, Path.of(System.getProperty("java.home")), Profile.SMOKE, 7, cache,
              2000, 5000, 1, runner, List.of());
          System.out.println(new Harness(c).runVectors());
        } else {
          String identity = Fingerprints.leanIdentity(tmp);
          String method = "p.K#value()I";
          Path classes = Files.createDirectories(tmp.resolve("classes"));
          Files.writeString(classes.resolve("K.class"), "stand-in class bytes");
          Unit unit = new Unit("plant", List.of(classes), "model", List.of(method), () -> new Unit.Prepared(tmp.resolve("runner"), Set.of(method)));
          Sides sides = new Sides() {
            public Answers jvm(List<Path> cp, String id, List<Integer> w, List<String> in, long ms) {
              return new Answers(java.util.Collections.nCopies(in.size(), "{\"v\":\"achates-value/0.1\",\"ok\":0,\"post\":[]}"), 1, 0, "");
            }
            public Answers model(Path exe, String id, List<String> in, long ms, long startup) { return jvm(List.of(), id, List.of(), in, ms); }
            public void close() {}
          };
          System.out.println(new Diff(new Diff.Config(Profile.SMOKE, 7, cache, null, "exec", identity, "jdk", 2000, 5000, 1), sides)
              .run(List.of(unit)));
        }
      } catch (RuntimeException e) {
        System.out.println("ERROR " + e);
        System.exit(2);
      }
    }
  }
}
