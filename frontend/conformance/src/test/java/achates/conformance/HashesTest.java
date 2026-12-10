package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;

import java.io.IOException;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class HashesTest {
  private static void jar(Path file, long time, String... entries) throws IOException {
    try (OutputStream out = Files.newOutputStream(file); ZipOutputStream zip = new ZipOutputStream(out)) {
      for (int i = 0; i < entries.length; i += 2) {
        ZipEntry e = new ZipEntry(entries[i]);
        e.setTime(time);
        zip.putNextEntry(e);
        zip.write(entries[i + 1].getBytes());
        zip.closeEntry();
      }
    }
  }

  @Test
  void aJarsCodeIsItsEntriesNotTheTimesTheyWereWritten(@TempDir Path tmp) throws IOException {
    Path a = tmp.resolve("a/x.jar");
    Path b = tmp.resolve("b/x.jar");
    Path c = tmp.resolve("c/x.jar");
    Path d = tmp.resolve("d/x.jar");
    for (Path p : new Path[] {a, b, c, d}) {
      Files.createDirectories(p.getParent());
    }
    jar(a, 1_000_000_000_000L, "A.class", "one", "B.class", "two");
    jar(b, 1_700_000_000_000L, "B.class", "two", "A.class", "one");
    jar(c, 1_000_000_000_000L, "A.class", "one", "B.class", "three");
    jar(d, 1_000_000_000_000L, "A.class", "one", "C.class", "two");
    assertEquals(Hashes.jarContents(a), Hashes.jarContents(b), "the same entries written at another time, in another order");
    assertNotEquals(Hashes.jarContents(a), Hashes.jarContents(c), "an entry's bytes");
    assertNotEquals(Hashes.jarContents(a), Hashes.jarContents(d), "an entry's name");
  }
}
