package achates.fixture;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class DocumentFixtureTest {
  @TempDir Path root;
  private static final String HEADER = "// achates-fixture\n// source: ir-document\n// feature: D\n// compilers: document\n// milestone: M6\n// method: f\n// verdict: ACCEPT\n";

  @Test void lintClosesTheKindAndForbidsEvidenceFields() throws Exception {
    assertTrue(HeaderParser.parse("D.ir", HEADER + "{}", "ir").errors().isEmpty());
    assertTrue(HeaderParser.parse("D.ir", HEADER + "\r\n{}\r\n", "ir").errors().isEmpty());
    assertTrue(HeaderParser.parse("D.ir", HEADER.replace("\n", "\r\n") + "{}", "ir").errors().stream().anyMatch(e -> e.rule().equals("line-ending")));
    for (String field : List.of("evidence: none", "witness: D#run", "covers: rule:static-read", "bound: #0 in 0..2"))
      assertTrue(HeaderParser.parse("D.ir", HEADER + "// " + field + "\n{}", "ir").errors().stream().anyMatch(e -> e.rule().equals("document-field")), field);
    for (String compiler : List.of("javac", "ecj", "kotlinc", "assembler"))
      assertFalse(HeaderParser.parse("D.ir", HEADER.replace("compilers: document", "compilers: " + compiler), "ir").errors().isEmpty());
    for (String ext : List.of("java", "kt", "asm")) {
      assertFalse(HeaderParser.parse("D." + ext, HEADER, ext).errors().isEmpty());
      assertFalse(HeaderParser.parse("D." + ext, HEADER.replace("compilers: document", "compilers: " + (ext.equals("kt") ? "kotlinc" : ext.equals("asm") ? "assembler" : "javac")), ext).errors().isEmpty());
    }
    assertFalse(HeaderParser.parse("D.ir", HEADER.replace("ir-document", "jvm-spec"), "ir").errors().isEmpty());
    assertTrue(HeaderParser.parse("D.ir", HEADER.replace("// method: f\n", ""), "ir").errors().stream().anyMatch(e -> e.rule().equals("document-method")));
    for (String path : List.of("java/spec/D.ir", "kotlin/tricky/D.ir", "public/set/D/D.ir", "review/task/D.ir")) {
      Path file = root.resolve("tests/fixtures/" + path);
      Files.createDirectories(file.getParent()); Files.writeString(file, HEADER + "{}");
      assertTrue(FixtureSet.load(root, List.of(file)).errors().stream().anyMatch(e -> e.rule().equals("location") && e.line() == 1), path);
      Files.delete(file);
    }
    Path own = root.resolve("tests/fixtures/review/task/D.ir");
    Files.writeString(own, "{}");
    assertEquals(0, FixtureSet.load(root, List.of()).files());
    Path doc = root.resolve("tests/fixtures/java/document/D.ir");
    Files.createDirectories(doc.getParent()); Files.writeString(doc, HEADER + "{}");
    assertEquals(1, FixtureSet.load(root, List.of()).fixtures().size());
    Files.writeString(doc.resolveSibling("D.java"), "package document; class D {}\n");
    assertTrue(FixtureSet.load(root, List.of(doc)).errors().stream().anyMatch(e -> e.rule().equals("stem")));
    Files.delete(doc.resolveSibling("D.java"));
    assertArrayEquals("\n{\"x\":1}\n".getBytes(java.nio.charset.StandardCharsets.UTF_8), DocumentFixture.body((HEADER + "\n{\"x\":1}\n").getBytes(java.nio.charset.StandardCharsets.UTF_8)));
  }

  @Test void compilerAndResolverChokePointsRefuseCodeExecution() throws Exception {
    for (String name : List.of("document", "unknown")) {
      assertFalse(Compilers.known(name));
      assertThrows(IllegalArgumentException.class, () -> Compilers.version(name));
      assertThrows(IllegalArgumentException.class, () -> Compilers.flags(name));
      assertThrows(IllegalArgumentException.class, () -> Compilers.memoized(name));
      assertThrows(IllegalArgumentException.class, () -> Compilers.classPath(name, root));
      assertThrows(IllegalArgumentException.class, () -> Compilers.compileClassPath(name));
      assertThrows(IllegalArgumentException.class, () -> Compilers.compile(name, root, root));
    }
    var header = HeaderParser.parse("D.ir", HEADER, "ir").header().orElseThrow();
    var fixture = new Fixture("java/document/D.ir", root.resolve("D.ir"), "ir", "document", null, header, List.of());
    Files.writeString(root.resolve(DocumentFixture.INDEX), "lifted\tdocument.Actual#f()I\nrefused\tdocument.Other#g()V\n");
    Resolver resolver = new Resolver(fixture, root);
    assertEquals("document/Actual", resolver.primary());
    var errors = new java.util.ArrayList<FixtureError>();
    assertEquals("document.Actual#f()I", resolver.resolve("D.ir", 6, errors).getFirst().entries().getFirst().id());
    assertTrue(errors.isEmpty());
    assertThrows(IllegalArgumentException.class, () -> resolver.load("document/Actual"));
    assertThrows(IllegalArgumentException.class, () -> resolver.witnesses("D.ir", header.parts().getFirst(), errors));
    var indexedEntry = resolver.resolve("D.ir", 6, errors).getFirst().entries().getFirst();
    for (String name : List.of("checkBounds", "checkObjectInputs")) {
      var method = Resolver.class.getDeclaredMethod(name, String.class, Part.class, Resolver.Entry.class, List.class);
      method.setAccessible(true);
      var failure = assertThrows(java.lang.reflect.InvocationTargetException.class,
          () -> method.invoke(resolver, "D.ir", header.parts().getFirst(), indexedEntry, errors));
      assertInstanceOf(IllegalArgumentException.class, failure.getCause());
    }
  }
}
