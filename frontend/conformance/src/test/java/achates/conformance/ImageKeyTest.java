package achates.conformance;

import static org.junit.jupiter.api.Assertions.*;
import achates.verify.JdkImage;
import achates.verify.CacheKey;
import achates.verify.MemoCache;
import achates.verify.Profile;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.charset.StandardCharsets;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.io.TempDir;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

@Tag("fast")
class ImageKeyTest {
  private static CacheKey key(String kind, Path file, String image) {
    return kind.equals("result") ? Harness.resultKey("op", file, "rows", Profile.SMOKE, 1, image, "lean", "sources", "fixed-code")
        : Harness.truthKey("op", "rows", image, "fixed-code");
  }
  @ParameterizedTest @ValueSource(strings = {"result", "truth"})
  void fixedCodeKeysCarryTheMeasuredImage(String kind, @TempDir Path tmp) throws Exception {
    Path file = Files.writeString(tmp.resolve("case"), "unchanged");
    String image = JdkImage.checked();
    var first = key(kind, file, image);
    assertNotEquals(first.hex(), key(kind, file, "b".repeat(64)).hex());
    assertTrue(new String(first.canonical(), StandardCharsets.UTF_8).contains(image));
  }
  @ParameterizedTest @ValueSource(strings = {"result", "truth"})
  void sameBuildCannotReplayAnotherImage(String kind, @TempDir Path tmp) throws Exception {
    Path file = Files.writeString(tmp.resolve("case"), "unchanged");
    MemoCache store = new MemoCache(tmp.resolve("store"));
    var wrong = key(kind, file, "b".repeat(64));
    store.put(wrong, "throw java.lang.ArrayIndexOutOfBoundsException\n".getBytes(StandardCharsets.UTF_8));
    assertTrue(store.get(wrong).isPresent());
    assertTrue(store.get(key(kind, file, JdkImage.checked())).isEmpty());
  }
}
