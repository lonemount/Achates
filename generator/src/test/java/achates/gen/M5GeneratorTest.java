package achates.gen;

import static org.junit.jupiter.api.Assertions.*;
import achates.verify.MemoCache;
import achates.fixture.HeaderParser;
import achates.fixture.Part;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.List;
import java.util.Set;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.MethodNode;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class M5GeneratorTest {
  @TempDir Path tmp;

  @Test
  void unboundedSizeParameterFailsTheAllocationAudit() throws Exception {
    var method = new MethodNode(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "allocate", "(I)[I", null, null);
    method.visitVarInsn(Opcodes.ILOAD, 0);
    method.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT);
    method.visitInsn(Opcodes.ARETURN);
    method.visitMaxs(1, 1);
    assertThrows(AssertionError.class, () -> AllocationBounds.checkMethod("gen/Plant", method, Set.of()));
    AllocationBounds.checkMethod("gen/Plant", method, Set.of(0));
  }

  private static Generator.Result gen(long seed, int count, String lang) throws Exception {
    return Generator.generate(new Generator.Options(seed, count, lang, Generator.FEATURES_M5, false));
  }

  @Test
  void deterministicPrefixesLanguageTwinsAndCompleteBins() throws Exception {
    for (long seed : new long[] {20261009, 1, -7, Long.MIN_VALUE, Long.MAX_VALUE}) {
      var both = gen(seed, 50, "both");
      var again = gen(seed, 50, "both");
      assertEquals(List.of(), both.histogram().zeroBins(), "seed " + seed);
      assertEquals(both.methods().size(), both.histogram().methods());
      assertEquals(both.files().keySet(), again.files().keySet());
      for (String f : both.files().keySet()) assertArrayEquals(both.files().get(f), again.files().get(f), f);
      for (var file : both.files().entrySet()) {
        if (!file.getKey().startsWith("src/")) continue;
        String ext = file.getKey().endsWith(".kt") ? "kt" : "java";
        var parsed = HeaderParser.parse(file.getKey(), new String(file.getValue(), StandardCharsets.UTF_8), ext);
        assertEquals(List.of(), parsed.errors(), file.getKey());
        var parts = parsed.header().orElseThrow().parts();
        assertEquals(1, parts.size(), file.getKey());
        assertTrue(parts.getFirst().selector().startsWith("jdkCopy("));
        assertEquals(List.of(new Part.Bound("#2", -3, 40)), parts.getFirst().bounds(), file.getKey());
      }
      for (String lang : List.of("java", "kotlin", "both")) {
        for (var e : gen(seed, 4, lang).files().entrySet()) {
          if (e.getKey().startsWith("src/")) assertArrayEquals(e.getValue(), both.files().get(e.getKey()), e.getKey());
        }
      }
      assertEquals(29, both.histogram().counts().keySet().stream().filter(b -> b.startsWith("jdk:")).count());
    }
  }

  @Test
  void m5UsesTheBoundedBaseAndSmallExtras() throws Exception {
    assertTrue(MethodSize.fits(M5Programs.ENVELOPE));
    var m4 = Generator.generate(new Generator.Options(12, 4, "both", Generator.FEATURES_M4, false));
    var m5 = gen(12, 4, "both");
    assertTrue(m5.methods().containsAll(m4.methods()));
    assertEquals(m4.methods().size() + 4 * 11, m5.methods().size());
    for (int i = 0; i < 50; i++) {
      assertEquals(11, M5Programs.extras(12, i, "G").methods().size());
      for (var method : M3Programs.program(12, i).program().methods()) assertTrue(MethodSize.fits(method, true, true));
    }
    assertThrows(Generator.GenException.class,
        () -> Generator.generate(new Generator.Options(1, 1, "both", "m5", true)));
  }

  @Test
  void memoReplaysM5BytesAndDoesNotReplayM4() throws Exception {
    var cache = new MemoCache(tmp.resolve("cache"));
    var options = new Generator.Options(20261009, 50, "both", "m5", false);
    var first = GenRun.run(options, tmp.resolve("out"), cache);
    assertFalse(first.cacheHit());
    assertEquals(List.of(), first.zeroBins());
    assertTrue(GenRun.run(options, tmp.resolve("out"), cache).cacheHit());
    assertFalse(GenRun.run(new Generator.Options(20261009, 50, "both", "m4", false), tmp.resolve("out"), cache).cacheHit());
  }
}
