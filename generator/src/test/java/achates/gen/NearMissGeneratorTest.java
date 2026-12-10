package achates.gen;

import static org.junit.jupiter.api.Assertions.*;
import achates.verify.MemoCache;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class NearMissGeneratorTest {
  @TempDir Path tmp;

  @Test void deterministicTwinsAndPrefixIncludeAcceptedCounterparts() throws Exception {
    var options = new Generator.Options(1, 11, "both", "m4", true);
    var result = Generator.generate(options);
    var again = Generator.generate(options);
    var prefix = Generator.generate(new Generator.Options(1, 2, "both", "m4", true));
    for (String file : result.files().keySet()) assertArrayEquals(result.files().get(file), again.files().get(file), file);
    for (var e : prefix.files().entrySet()) {
      if (e.getKey().contains("src/")) assertArrayEquals(e.getValue(), result.files().get(e.getKey()), e.getKey());
    }
    for (String lang : List.of("java", "kotlin")) {
      var single = Generator.generate(new Generator.Options(1, 11, lang, "m4", true));
      for (var e : single.files().entrySet()) {
        if (e.getKey().contains("src/")) assertArrayEquals(e.getValue(), result.files().get(e.getKey()), e.getKey());
      }
    }
    String manifest = new String(result.files().get(Generator.MANIFEST), StandardCharsets.UTF_8);
    for (var e : NearMissPrograms.expectations(1, 11)) {
      assertTrue(manifest.contains("\"id\": \"" + e.id() + "\""), manifest);
      assertTrue(manifest.contains("\"code\": \"" + e.code() + "\""), manifest);
    }
    assertEquals(result.files().size() - 1, GenRun.listedFiles(manifest).size());
    assertTrue(NearMissPrograms.expectations(1, 11).stream().anyMatch(e -> e.rule().equals("type-classes:leaf")));
    assertEquals(11, NearMissPrograms.expectations(Long.MIN_VALUE, 11).size());
  }

  @Test void nearMissFlagSeparatesCacheAndReplacesBothSourceTrees() throws Exception {
    MemoCache cache = new MemoCache(tmp.resolve("cache"));
    Path out = tmp.resolve("out");
    var valid = new Generator.Options(1, 11, "both", "m4", false);
    var bad = new Generator.Options(1, 11, "both", "m4", true);
    assertFalse(GenRun.run(valid, out, cache).cacheHit());
    assertFalse(GenRun.run(bad, out, cache).cacheHit());
    assertTrue(Files.exists(out.resolve("valid/src/gen/G0010.java")));
    assertTrue(GenRun.run(bad, out, cache).cacheHit());
    GenRun.run(new Generator.Options(1, 2, "java", "m4", true), out, cache);
    assertFalse(Files.exists(out.resolve("valid/src/gen/G0010.java")));
    assertFalse(Files.exists(out.resolve("valid/src/gen/G0000.kt")));
    assertTrue(GenRun.run(valid, out, cache).cacheHit());
    assertFalse(Files.exists(out.resolve("valid/src/gen/G0000.java")));
  }
}
