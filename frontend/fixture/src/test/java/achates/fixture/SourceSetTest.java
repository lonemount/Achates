package achates.fixture;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** The build of a set of sources, each file on its own (the generated programs of docs/generator.md section 8). */
@Tag("fast")
class SourceSetTest {
  @TempDir Path tmp;

  private Path source(String name, String body) throws IOException {
    Path p = tmp.resolve("src").resolve(name);
    Files.createDirectories(p.getParent());
    Files.writeString(p, body);
    return p;
  }

  private static String klass(String name) {
    return "package gen;\npublic final class " + name + " {\n  public static int f(int x) { return x + 1; }\n}\n";
  }

  private static List<String> classFiles(Path dir) throws IOException {
    try (Stream<Path> s = Files.walk(dir)) {
      return s.filter(p -> p.toString().endsWith(".class")).map(p -> dir.relativize(p).toString()).sorted().toList();
    }
  }

  @Test
  void everyFileIsCompiledAndTheSecondRunIsFromTheMemo() throws IOException {
    List<Path> sources = List.of(source("G0000.java", klass("G0000")), source("G0001.java", klass("G0001")), source("G0002.java", klass("G0002")));
    Path cache = tmp.resolve("cache");
    for (String compiler : List.of("javac", "ecj")) {
      Path first = Files.createDirectories(tmp.resolve("first-" + compiler));
      SourceSet.Outcome a = SourceSet.compile(compiler, sources, first, cache);
      assertEquals(List.of(), a.errors());
      assertEquals(3, a.compiled(), compiler);
      assertEquals(List.of("gen/G0000.class", "gen/G0001.class", "gen/G0002.class"), classFiles(first));
      Path second = Files.createDirectories(tmp.resolve("second-" + compiler));
      SourceSet.Outcome b = SourceSet.compile(compiler, sources, second, cache);
      assertEquals(3, b.cached(), compiler);
      assertEquals(0, b.compiled());
      assertEquals(Files.readAllBytes(first.resolve("gen/G0001.class")).length, Files.readAllBytes(second.resolve("gen/G0001.class")).length);
    }
  }

  @Test
  void aFileThatDoesNotCompileIsNamedAndTheOthersAreStillBuilt() throws IOException {
    List<Path> sources = List.of(source("Good.java", klass("Good")), source("Bad.java", "package gen;\npublic final class Bad {\n  int f() { return missing; }\n}\n"));
    Path out = Files.createDirectories(tmp.resolve("out"));
    SourceSet.Outcome r = SourceSet.compile("javac", sources, out, null);
    assertEquals(1, r.errors().size(), r.errors().toString());
    assertTrue(r.errors().get(0).startsWith("Bad.java: javac: line 3: "), r.errors().get(0));
    assertEquals(List.of("gen/Good.class"), classFiles(out));
    assertEquals(0, r.cached());
  }

  @Test
  void aCompilerNotInTheBuildIsRefused() throws IOException {
    Path out = Files.createDirectories(tmp.resolve("out"));
    try {
      SourceSet.compile("gcc", List.of(source("A.java", klass("A"))), out, null);
    } catch (IllegalArgumentException | IllegalStateException e) {
      return;
    }
    throw new AssertionError("gcc is not a compiler of the build");
  }
}
