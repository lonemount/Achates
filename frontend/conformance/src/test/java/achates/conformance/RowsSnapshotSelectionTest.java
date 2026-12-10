package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.HexFormat;
import java.util.List;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

class RowsSnapshotSelectionTest {
  private static String record(String profile, String name, byte[] bytes) throws Exception {
    return profile + "\t" + name + "\tcounts\trows\tpools\tinputs\t"
        + HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes));
  }

  @Test
  void judgesOriginalBytesAndProfilesWhileLeavingNewChangedAndGoneCasesOutside(@TempDir Path cases) throws Exception {
    byte[] original = "original\n".getBytes(java.nio.charset.StandardCharsets.UTF_8);
    Files.write(cases.resolve("kept.case"), original);
    Files.writeString(cases.resolve("changed.case"), "changed\n");
    Files.writeString(cases.resolve("new.case"), "new\n");
    String smoke = record("smoke", "kept.case", original);
    String deep = record("deep", "kept.case", original);
    assertEquals(List.of(smoke.substring(0, smoke.lastIndexOf('\t')), deep.substring(0, deep.lastIndexOf('\t'))),
        RowsSnapshot.select(cases, List.of(smoke, record("quick", "changed.case", original),
            record("deep", "gone.case", original), deep)));
  }

  @Test
  void failsWhenNoOriginalCaseBytesRemain(@TempDir Path cases) throws Exception {
    byte[] original = new byte[] {1};
    Files.write(cases.resolve("changed.case"), new byte[] {2});
    assertThrows(IllegalStateException.class, () -> RowsSnapshot.select(cases,
        List.of(record("smoke", "changed.case", original), record("deep", "gone.case", original))));
  }
}
