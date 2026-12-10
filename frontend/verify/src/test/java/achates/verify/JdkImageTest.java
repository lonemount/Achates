package achates.verify;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.nio.file.Files;
import java.nio.file.Path;
import java.math.BigInteger;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class JdkImageTest {
  @Test
  void treeIdentityFollowsLinksAndReadsAllFilesButArchives(@TempDir Path tmp) throws Exception {
    Path a = Files.createDirectory(tmp.resolve("a"));
    Path b = Files.createDirectory(tmp.resolve("b"));
    Files.writeString(a.resolve("release"), "same label");
    Files.writeString(a.resolve("extra"), "a");
    Files.createSymbolicLink(b.resolve("release"), a.resolve("release"));
    Files.createSymbolicLink(b.resolve("extra"), a.resolve("extra"));
    assertEquals(JdkImage.hash(a), JdkImage.hash(b));
    Files.writeString(a.resolve("classes.jsa"), "archive one");
    Files.writeString(b.resolve("classes.jsa"), "archive two");
    assertEquals(JdkImage.hash(a), JdkImage.hash(b));
    Files.delete(b.resolve("extra"));
    Files.writeString(b.resolve("extra"), "b");
    assertNotEquals(JdkImage.hash(a), JdkImage.hash(b));
    Files.delete(b.resolve("extra"));
    Files.createSymbolicLink(b.resolve("extra"), Path.of("missing"));
    Files.writeString(a.resolve("extra"), "missing");
    assertEquals(JdkImage.hash(a), JdkImage.hash(b), "dangling links contribute the target text");
    Files.move(b.resolve("extra"), b.resolve("renamed"));
    assertNotEquals(JdkImage.hash(a), JdkImage.hash(b), "relative paths are part of the identity");
  }

  @Test
  void theInstalledPinChecksAndMissingOrDifferentHomesStop(@TempDir Path tmp) {
    assertEquals(JdkImage.pin(), JdkImage.checked());
    assertThrows(JdkImage.Writable.class, () -> JdkImage.checked(tmp));
    assertThrows(JdkImage.Mismatch.class, () -> JdkImage.checked(tmp.resolve("absent")));
  }

  @Test void theRuleItselfRejectsRootAndEveryCapability() {
    Path home = Path.of(System.getProperty("java.home"));
    JdkImage.processRights(home, 1000, BigInteger.ZERO);
    assertThrows(JdkImage.Writable.class, () -> JdkImage.processRights(home, 0, BigInteger.ZERO));
    assertThrows(JdkImage.Writable.class, () -> JdkImage.processRights(home, 1000, BigInteger.ONE));
    assertThrows(JdkImage.Writable.class, () -> JdkImage.processRights(home, 1000, BigInteger.ONE.shiftLeft(63)));
    assertEquals(JdkImage.pin(), JdkImage.checkedTool());
  }

  @Test void aReplaceableSelectionResolvesToTheImmutableHome(@TempDir Path tmp) throws Exception {
    Path home = Path.of(System.getProperty("java.home")).toRealPath();
    Path link = Files.createSymbolicLink(tmp.resolve("selected"), home);
    assertEquals(JdkImage.pin(), JdkImage.checked(link));
    assertEquals(home.resolve("bin/java").toString(), EvidenceJvm.command(link, java.util.List.of()).getFirst());
    Files.delete(link);
    Files.createSymbolicLink(link, tmp);
    assertEquals(home.resolve("bin/java").toString(), EvidenceJvm.command(link, java.util.List.of()).getFirst());
  }
}
