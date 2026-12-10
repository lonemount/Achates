package achates.adapt;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** The pin of the public programs' source: {@code versions.toml}, table {@code [sv_benchmarks]}. */
@Tag("fast")
class PinTest {
  @TempDir Path tmp;

  @Test
  void versionsTomlPinsTheCommitAndTheSetsOfTheCatalog() throws Exception {
    Pin p = Pin.read(Path.of(System.getProperty("achates.adapt.versions")));
    assertEquals("https://gitlab.com/sosy-lab/benchmarking/sv-benchmarks", p.url());
    assertTrue(p.commit().matches("[0-9a-f]{40}"), p.commit());
    assertEquals(List.of("jbmc-regression", "jpf-regression", "algorithms"), p.sets());
  }

  @Test
  void aMissingTableOrKeyOrAShortCommitIsAnError() throws Exception {
    Path v = tmp.resolve("versions.toml");
    Files.writeString(v, "[java]\njdk = \"21\"\n");
    assertThrows(IOException.class, () -> Pin.read(v));
    Files.writeString(v, "[sv_benchmarks]\nurl = \"u\"\ncommit = \"abc123\"\nsets = \"a\"\n");
    assertThrows(IOException.class, () -> Pin.read(v));
    Files.writeString(v, "[sv_benchmarks]\nurl = \"u\"\ncommit = \"" + "a".repeat(40) + "\"\n");
    assertThrows(IOException.class, () -> Pin.read(v));
    Files.writeString(v, "[sv_benchmarks]\nurl = \"u\"\ncommit = \"" + "a".repeat(40) + "\"  # c\nsets = \"a, b\"\n[x]\nsets = \"z\"\n");
    assertEquals(List.of("a", "b"), Pin.read(v).sets());
  }
}
