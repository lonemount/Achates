package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;
import achates.verify.JdkImage;
import achates.verify.MemoCache;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class ImageKeyTest {
  private static final String NPE = "{\"v\":\"achates-value/0.1\",\"throw\":\"java.lang.NullPointerException\"}\n";
  @Test void fixedCodeKeysCarryTheMeasuredImage() {
    String image = JdkImage.checked();
    var first = JvmRunner.resultKey(image, "classes", "p.K#param(I)I", "-", true, RunShape.STATIC, List.of("input"), 2000);
    var second = JvmRunner.resultKey("b".repeat(64), "classes", "p.K#param(I)I", "-", true, RunShape.STATIC, List.of("input"), 2000);
    assertNotEquals(first.hex(), second.hex());
    assertTrue(new String(first.canonical(), java.nio.charset.StandardCharsets.UTF_8).contains(image));
  }
  @Test void sameBuildCannotReplayAnotherImage(@TempDir Path tmp) throws Exception {
    achates.launch.LaunchPlants.compile(tmp);
    Path classes = Files.createDirectory(tmp.resolve("classes"));
    Files.move(tmp.resolve("p"), classes.resolve("p"));
    List<Path> cp = List.of(classes, achates.launch.LaunchPlants.classesOf(kotlin.jvm.internal.Intrinsics.class),
        achates.launch.LaunchPlants.classesOf(achates.launch.LaunchPlants.class));
    String hash = JvmRunner.classpathHash(cp);
    List<String> inputs = List.of("{\"v\":\"achates-value/0.1\",\"args\":[1]}");
    MemoCache store = new MemoCache(tmp.resolve("store"));
    var wrong = JvmRunner.resultKey("b".repeat(64), hash, "p.K#param(I)I", "-", true, RunShape.STATIC, inputs, 2000);
    store.put(wrong, NPE.replace("NullPointerException", "ArrayIndexOutOfBoundsException").getBytes(java.nio.charset.StandardCharsets.UTF_8));
    try (var runner = new JvmRunner(store)) {
      var result = runner.run(cp, "p.K#param(I)I", List.of(), inputs, 2000, true);
      assertFalse(result.cached());
      assertEquals(NPE.strip(), result.lines().getFirst());
      assertTrue(runner.run(cp, "p.K#param(I)I", List.of(), inputs, 2000, true).cached());
    }
  }
}
