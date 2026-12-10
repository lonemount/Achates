package achates.gen;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.charset.StandardCharsets;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class M4GeneratorTest {
  private static Generator.Result gen(long seed, int count, String lang) throws Exception {
    return Generator.generate(new Generator.Options(seed, count, lang, Generator.FEATURES_M4, false));
  }

  @Test
  void deterministicPrefixAndLanguageTwins() throws Exception {
    var both = gen(1, 50, "both");
    var again = gen(1, 50, "both");
    var prefix = gen(1, 4, "both");
    assertEquals(both.files().keySet(), again.files().keySet());
    for (String f : both.files().keySet()) assertArrayEquals(both.files().get(f), again.files().get(f), f);
    for (var e : prefix.files().entrySet()) {
      if (e.getKey().startsWith("src/")) assertArrayEquals(e.getValue(), both.files().get(e.getKey()), e.getKey());
    }
    for (String lang : List.of("java", "kotlin")) {
      for (var e : gen(1, 4, lang).files().entrySet()) {
        if (e.getKey().startsWith("src/")) assertArrayEquals(e.getValue(), both.files().get(e.getKey()), e.getKey());
      }
    }
    assertEquals(both.methods().size(), both.histogram().methods());
  }

  @Test
  void featuresAndLeafShareHaveNoEmptyBins() throws Exception {
    for (long seed : new long[] {1, 2, 3, 42, -7, Long.MAX_VALUE, Long.MIN_VALUE}) {
      var result = gen(seed, 50, "both");
      assertEquals(List.of(), result.histogram().zeroBins(), "seed " + seed);
      int leaves = result.histogram().counts().get("object:leaf");
      assertTrue(leaves >= 12 && leaves <= 13);
      assertTrue(result.methods().stream().anyMatch(m -> m.id().contains("Obj#<init>")));
    }
  }

  @Test
  void m4KeepsTheM3BoundIncludingThePreviouslyOversizedProgram() {
    for (int i = 0; i < 600; i++) {
      var base = M3Programs.program(12, i).program();
      for (var m : base.methods()) assertTrue(MethodSize.fits(m, true, true), i + " " + m.name());
      assertFalse(M4Programs.objects(12, i, base.className()).methods().isEmpty());
    }
  }

  @Test
  void finalValueAndOpenKotlinClassesHaveTheDeclaredShapes() throws Exception {
    var r = gen(1, 4, "both");
    String java = new String(r.files().get("src/gen/G0000.java"), StandardCharsets.UTF_8);
    String kotlin = new String(r.files().get("src/gen/G0003.kt"), StandardCharsets.UTF_8);
    assertTrue(java.contains("final class G0000Obj"));
    assertTrue(java.contains("public final int n"));
    assertTrue(kotlin.contains("open class G0003Obj"));
    assertTrue(kotlin.contains("open fun bump"));
    assertFalse(kotlin.contains(" : G"));
  }
}
