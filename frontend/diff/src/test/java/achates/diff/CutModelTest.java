package achates.diff;

import static org.junit.jupiter.api.Assertions.*;

import achates.verify.MemoCache;
import achates.verify.Profile;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.PosixFilePermissions;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** P3 end to end through Diff: the actual model process is cut, including only its LF. */
@Tag("fast")
class CutModelTest {
  @ParameterizedTest
  @ValueSource(booleans = {false, true})
  void aCutModelRowIsACrashAndNoDifferentialResultIsStored(boolean missingOnlyNewline) throws Exception {
    Path root = Path.of("").toAbsolutePath();
    while (!Files.exists(root.resolve("versions.toml"))) root = root.getParent();
    Path tmp = Files.createTempDirectory(Files.createDirectories(root.resolve("build/m6-p1-f1/part7/diff-model")), "cut-");
    String answer = "{\"v\":\"achates-value/0.1\",\"ok\":0,\"post\":[]}";
    Path exe = Files.writeString(tmp.resolve("runner"), "#!/bin/bash\nread -r row; printf '%s' '"
        + (missingOnlyNewline ? answer : answer.substring(0, answer.length() - 2)) + "'; kill -9 $$\n");
    Files.setPosixFilePermissions(exe, PosixFilePermissions.fromString("rwx------"));
    Path classes = Files.createDirectory(tmp.resolve("classes"));
    Files.writeString(classes.resolve("K.class"), "stand-in class bytes");
    String method = "p.K#value()I";
    Unit unit = new Unit("cut-model", List.of(classes), "model", List.of(method), () -> new Unit.Prepared(exe, Set.of(method)));
    try (Sides.Real real = new Sides.Real(null)) {
      Sides sides = new Sides() {
        public Answers jvm(List<Path> cp, String id, List<Integer> writes, List<String> in, long ms) {
          return new Answers(java.util.Collections.nCopies(in.size(), answer), 1, 0, "");
        }
        public Answers model(Path exe, String id, List<String> in, long ms, long startup) throws Exception {
          return real.model(exe, id, in, ms, startup);
        }
        public void close() {}
      };
      MemoCache cache = new MemoCache(tmp.resolve("results"));
      Diff diff = new Diff(new Diff.Config(Profile.SMOKE, 7, cache, null, "exec", "lean", "jdk", 2000, 5000, 1), sides);
      MethodResult first = diff.run(List.of(unit)).getFirst();
      MethodResult second = diff.run(List.of(unit)).getFirst();
      long entries;
      try (var files = Files.walk(tmp)) { entries = files.filter(Files::isRegularFile).filter(p -> p.startsWith(tmp.resolve("results"))).count(); }
      assertAll("cut model",
          () -> assertEquals(MethodResult.Status.FAIL, first.status()),
          () -> assertEquals(1, first.crashes()),
          () -> assertFalse(second.cached()),
          () -> assertEquals(0, entries, "no differential result entry"));
    }
  }
}
