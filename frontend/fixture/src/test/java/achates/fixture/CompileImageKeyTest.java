package achates.fixture;

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.Files;
import java.nio.file.Path;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.io.TempDir;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

@Tag("fast")
class CompileImageKeyTest {
  @ParameterizedTest @ValueSource(strings = {"javac", "ecj", "kotlinc"})
  void fixedCodeKeysCarryTheMeasuredImage(String compiler, @TempDir Path tmp) throws Exception {
    Path source = Files.writeString(tmp.resolve("K.java"), "public class K {}\n");
    String pin = achates.verify.JdkImage.checkedTool();
    assertEquals(CompileCache.key(compiler, source, pin), CompileCache.key(compiler, source));
    assertNotEquals(CompileCache.key(compiler, source, pin), CompileCache.key(compiler, source, "b".repeat(64)));
  }

  @ParameterizedTest @ValueSource(strings = {"javac", "ecj", "kotlinc"})
  void sameBuildCannotReplayAnotherImage(String compiler, @TempDir Path tmp) throws Exception {
    Path source = tmp.resolve("K.java");
    Files.writeString(source, "public class K {}\n");
    String first = CompileCache.key(compiler, source, "a".repeat(64));
    String second = CompileCache.key(compiler, source, "b".repeat(64));
    CompileCache cache = new CompileCache(tmp.resolve("store"));
    Path wrong = Files.createDirectory(tmp.resolve("wrong"));
    Files.writeString(wrong.resolve("K.class"), "wrong-image-result");
    cache.store(first, wrong);
    Path output = Files.createDirectory(tmp.resolve("output"));
    assertFalse(cache.restore(second, output), "another image must miss in this same build");
    assertTrue(cache.restore(first, output), "control: seeded image is retrievable");
    assertEquals("wrong-image-result", Files.readString(output.resolve("K.class")));
  }
}
