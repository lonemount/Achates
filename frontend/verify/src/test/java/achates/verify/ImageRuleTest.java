package achates.verify;

import static org.junit.jupiter.api.Assertions.*;
import java.io.IOException;
import java.math.BigInteger;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

@Tag("fast")
class ImageRuleTest {
  private static final Path HOME = Path.of("/image");
  private static JdkImage.Entry entry(JdkImage.Kind kind, long uid, int mode) {
    return new JdkImage.Entry(kind, uid, mode);
  }
  @Test void pinnedWalkAcceptsAllKindsIncluding205Mode777Links() throws Exception {
    Path home = Path.of(System.getProperty("java.home")).toRealPath();
    int directories = 0, files = 0, links = 0;
    try (var walk = Files.walk(home)) {
      for (Path p : walk.toList()) {
        if (Files.isSymbolicLink(p)) {
          links++;
          assertEquals(0777, ((Number) Files.getAttribute(p, "unix:mode", java.nio.file.LinkOption.NOFOLLOW_LINKS)).intValue() & 0777);
        } else if (Files.isDirectory(p)) directories++;
        else if (Files.isRegularFile(p)) files++;
        else fail("unexpected kind: " + p);
      }
    }
    assertEquals(205, links); assertEquals(248, files); assertEquals(88, directories);
    assertEquals(JdkImage.pin(), JdkImage.checked());
    assertEquals(JdkImage.pin(), JdkImage.checkedTool());
  }
  @Test void directoryRow() {
    JdkImage.entryRule(HOME, HOME, entry(JdkImage.Kind.DIRECTORY, 0, 0755));
    for (int mode : new int[] {0775, 0757, 01777})
      assertThrows(JdkImage.Writable.class, () -> JdkImage.entryRule(HOME, HOME, entry(JdkImage.Kind.DIRECTORY, 0, mode)));
    assertThrows(JdkImage.Writable.class, () -> JdkImage.entryRule(HOME, HOME, entry(JdkImage.Kind.DIRECTORY, 1000, 0555)));
  }
  @Test void fileRow() {
    JdkImage.entryRule(HOME, HOME, entry(JdkImage.Kind.FILE, 0, 0644));
    JdkImage.entryRule(HOME, HOME, new JdkImage.Entry(JdkImage.Kind.FILE, 0, 0644, 2));
    for (int mode : new int[] {0664, 0646})
      assertThrows(JdkImage.Writable.class, () -> JdkImage.entryRule(HOME, HOME, entry(JdkImage.Kind.FILE, 0, mode)));
    assertThrows(JdkImage.Writable.class, () -> JdkImage.entryRule(HOME, HOME, entry(JdkImage.Kind.FILE, 1000, 0444)));
  }
  static class World implements JdkImage.Access {
    final Map<Path, JdkImage.Entry> entries = new HashMap<>();
    final Map<Path, Path> links = new HashMap<>();
    final Map<Path, String> stores = new HashMap<>();
    World() {
      entries.put(Path.of("/"), ImageRuleTest.entry(JdkImage.Kind.DIRECTORY, 0, 0755));
      entries.put(HOME, ImageRuleTest.entry(JdkImage.Kind.DIRECTORY, 0, 0755));
      entries.put(Path.of("/end"), ImageRuleTest.entry(JdkImage.Kind.FILE, 0, 0444));
      entries.put(HOME.resolve("link"), ImageRuleTest.entry(JdkImage.Kind.LINK, 0, 0777));
      links.put(HOME.resolve("link"), Path.of("/end"));
    }
    public JdkImage.Entry entry(Path path) throws IOException {
      if (!entries.containsKey(path)) throw new IOException("missing " + path);
      return entries.get(path);
    }
    public Path link(Path path) { return links.get(path); }
    public String mountinfo() throws IOException {
      var text = new StringBuilder("1 0 0:1 / / rw - overlay overlay rw\n");
      int id = 2;
      for (var store : stores.entrySet())
        text.append(id++).append(" 1 0:2 / ").append(store.getKey()).append(" rw - ")
            .append(store.getValue()).append(" none rw\n");
      return text.toString();
    }
    Path resolve(String path) { return new JdkImage.Rule(HOME, this).resolve(Path.of(path)); }
  }
  @Test void linkRow() {
    World w = new World();
    assertEquals(Path.of("/end"), w.resolve("/image/link"));
    w.entries.put(HOME.resolve("link"), entry(JdkImage.Kind.LINK, 1000, 0777));
    assertThrows(JdkImage.Writable.class, () -> w.resolve("/image/link"));
  }
  @ParameterizedTest @ValueSource(ints = {0775, 0757, 01777})
  void linkDirectoryRow(int mode) {
    World w = new World();
    w.entries.put(HOME, entry(JdkImage.Kind.DIRECTORY, 0, mode));
    assertThrows(JdkImage.Writable.class, () -> w.resolve("/image/link"));
  }
  @Test void linkResolutionRows() {
    World w = new World();
    w.entries.put(Path.of("/writable"), entry(JdkImage.Kind.DIRECTORY, 0, 0777));
    w.links.put(HOME.resolve("link"), Path.of("/writable/../end"));
    assertThrows(JdkImage.Writable.class, () -> w.resolve("/image/link"));
    w.entries.put(Path.of("/writable"), entry(JdkImage.Kind.DIRECTORY, 0, 0755));
    assertEquals(Path.of("/end"), w.resolve("/image/link"));
    w.entries.put(Path.of("/end"), entry(JdkImage.Kind.FILE, 0, 0666));
    assertThrows(JdkImage.Writable.class, () -> w.resolve("/image/link"));
    w.entries.put(Path.of("/end"), entry(JdkImage.Kind.FILE, 0, 0664));
    assertThrows(JdkImage.Writable.class, () -> w.resolve("/image/link"));
    w.entries.put(Path.of("/end"), entry(JdkImage.Kind.LINK, 1000, 0777));
    w.links.put(Path.of("/end"), Path.of("/"));
    assertThrows(JdkImage.Writable.class, () -> w.resolve("/image/link"));
  }
  @Test void danglingAndLoopLinks() {
    World w = new World();
    w.links.put(HOME.resolve("link"), Path.of("/absent"));
    assertThrows(JdkImage.Writable.class, () -> w.resolve("/image/link"));
    w.links.put(HOME.resolve("link"), HOME.resolve("link"));
    assertThrows(JdkImage.Writable.class, () -> w.resolve("/image/link"));
  }
  @ParameterizedTest @ValueSource(ints = {0010000, 0140000, 0020000, 0060000})
  void otherKindRow(int mode) {
    assertThrows(JdkImage.Writable.class, () -> JdkImage.entryRule(HOME, HOME, entry(JdkImage.Kind.OTHER, 0, mode)));
  }
  @ParameterizedTest @ValueSource(strings = {"uid_map", "gid_map"})
  void ownersMap(String name) {
    JdkImage.ownerMap(HOME, name, "         0          0 4294967295\n");
    for (String map : new String[] {"0 100000 65536\n", "0 1000 1\n", "0 0 1000\n1000 1000 4294966295\n", "0 0 4294967294\n", "0\n0\n4294967295", ""})
      assertThrows(JdkImage.Writable.class, () -> JdkImage.ownerMap(HOME, name, map));
  }
  @ParameterizedTest @ValueSource(strings = {"fuse", "fuseblk", "fuse.sshfs"})
  void storeRows(String type) {
    JdkImage.storeType(HOME, HOME, "overlay");
    JdkImage.storeType(HOME, HOME, "ext4");
    assertThrows(JdkImage.Writable.class, () -> JdkImage.storeType(HOME, HOME, type));
    World w = new World(); w.stores.put(HOME, type);
    assertThrows(JdkImage.Writable.class, () -> w.resolve("/image/link"));
    w.stores.clear(); w.stores.put(Path.of("/end"), type);
    assertThrows(JdkImage.Writable.class, () -> w.resolve("/image/link"));
  }
  @Test void processRights() {
    JdkImage.processRights(HOME, 1000, BigInteger.ZERO);
    assertThrows(JdkImage.Writable.class, () -> JdkImage.processRights(HOME, 0, BigInteger.ZERO));
    for (int bit = 0; bit < 64; bit++) {
      BigInteger cap = BigInteger.ONE.shiftLeft(bit);
      assertThrows(JdkImage.Writable.class, () -> JdkImage.processRights(HOME, 1000, cap));
    }
  }
}
