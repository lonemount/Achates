package achates.conformance;

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;

/** P3: EOF in a last/middle row and a row missing only LF are deaths of that row. */
@Tag("fast")
class CutBatchTest {
  @ParameterizedTest
  @CsvSource({"2,false", "2,true", "3,false", "3,true"})
  void aCutRowCrashesAndTheNextRowStartsAFreshProcess(int cut, boolean complete) throws Exception {
    Path root = Path.of("").toAbsolutePath();
    while (!Files.exists(root.resolve("versions.toml"))) root = root.getParent();
    Path tmp = Files.createTempDirectory(Files.createDirectories(root.resolve("build/m6-p1-f1/part7/batch")), "cut-");
    String crash = "{\"v\":\"achates-value/0.1\",\"fail\":\"crash\"}";
      Path starts = tmp.resolve("starts-" + cut + "-" + complete);
      String body = "test -f '" + starts + "' && fresh=1; echo start >> '" + starts + "'; "
          + "while IFS= read -r row; do if [ -z \"$fresh\" ] && [ \"$row\" = " + cut + " ]; then printf '%s' "
          + (complete ? "\"answer-$row\"" : "'ans'") + "; kill -9 $$; fi; echo \"answer-$row\"; done";
      var result = BatchProcess.run(List.of("/bin/bash", "-c", body), null, List.of("1", "2", "3"), 2000, 5000,
          BatchProcess.MAX_FAILURES, BatchProcess.NO_ADDRESS_SPACE_LIMIT);
      assertEquals(List.of("answer-1", cut == 2 ? crash : "answer-2", cut == 3 ? crash : "answer-3"), result.lines());
      assertEquals(1, result.crashes());
      assertEquals(0, result.timeouts());
      assertEquals(cut == 2 ? 2 : 1, Files.readAllLines(starts).size());
  }
}
