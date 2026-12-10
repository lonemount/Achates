package achates.gen;

import static org.junit.jupiter.api.Assertions.*;

import achates.gen.Ast.*;
import achates.fixture.SourceSet;
import achates.verify.MemoCache;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class ReductionTest {
  @TempDir Path tmp;

  @Test void selectedProgramHasExactlyItsWholeRunBytesAndAnIndependentMemoKey() throws Exception {
    for (String features : List.of("m1", "m2", "m3", "m4", "m5", "m6")) {
      var options = new Generator.Options(42, 3, "both", features, false);
      var all = Generator.generate(options);
      var one = Generator.generate(options, 2);
      assertEquals(2, one.files().keySet().stream().filter(n -> n.startsWith("src/")).count());
      for (String language : List.of("java", "kotlin")) {
        String extension = language.equals("java") ? ".java" : ".kt";
        String name = "src/gen/G0002" + extension;
        assertArrayEquals(all.files().get(name), one.files().get(name), features);
        var program = Reduction.original(options, 2);
        assertEquals(new String(one.files().get(name), java.nio.charset.StandardCharsets.UTF_8), program.source(language));
        assertEquals(program.source(language), Reduction.decode(program.encode()).source(language));
      }
    }
    var options = new Generator.Options(1, 3, "java", "m1", false);
    var cache = new MemoCache(tmp.resolve("cache"));
    assertFalse(GenRun.run(options, tmp.resolve("all"), cache).cacheHit());
    assertFalse(GenRun.run(options, tmp.resolve("one"), cache, 2).cacheHit());
    assertTrue(GenRun.run(options, tmp.resolve("one"), cache, 2).cacheHit());
    assertFalse(Files.exists(tmp.resolve("one/src/gen/G0000.java")));
    assertThrows(Generator.GenException.class, () -> Generator.generate(options, 3));
  }

  @Test void passesShrinkTheTreeAndNeverSwallowAnOracleFailure() throws Exception {
    var x = new Var(Type.INT, "x");
    var tree = new Ast.Program("G0000", List.of(new Method("f", List.of(new Param(Type.INT, "x")), Type.INT,
        List.of(new Decl(Type.INT, "unused", new Const(Type.INT, 98765)),
            new Return(new Bin(Op.ADD, new Bin(Op.USHR, x, new Const(Type.INT, 12345)), new Const(Type.INT, 0)))))));
    var program = new Reduction.Program(1, tree, null, null);
    for (Reduction.Phase phase : Reduction.Phase.values()) {
      int before = program.size("java");
      while (true) {
        var next = program.shrink(phase, "java", candidate -> {
          String source = candidate.source("java");
          if (!source.contains(">>>")) return false;
          try {
            Path dir = Files.createTempDirectory(tmp, "candidate");
            Path file = dir.resolve("G0000.java"); Files.writeString(file, source);
            return SourceSet.compile("javac", List.of(file), dir.resolve("classes"), null).errors().isEmpty();
          } catch (java.io.IOException e) { throw new java.io.UncheckedIOException(e); }
        });
        if (next == program) break;
        assertTrue(next.size("java") < program.size("java"));
        program = next;
      }
      assertTrue(program.size("java") < before, phase.toString());
    }
    assertFalse(program.source("java").contains("unused"));
    assertTrue(program.source("java").contains(">>>"));
    assertEquals(program.source("java"), Reduction.decode(program.encode()).source("java"));
    var minimal = program;
    assertThrows(IllegalArgumentException.class, () -> minimal.shrink(Reduction.Phase.STATEMENTS, "java", p -> { throw new IllegalArgumentException("oracle failed"); }));
    byte[] artifact = program.encode(); artifact[2] = 0;
    assertThrows(java.io.IOException.class, () -> Reduction.decode(artifact));
  }
}
