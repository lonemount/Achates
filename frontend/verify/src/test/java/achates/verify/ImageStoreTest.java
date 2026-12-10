package achates.verify;

import static org.junit.jupiter.api.Assertions.*;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

@Tag("fast")
class ImageStoreTest {
  private static final Path HOME = Path.of("/opt/java/openjdk");
  private static final List<Path> PATHS = List.of(Path.of("/"), Path.of("/opt"), Path.of("/opt/java"),
      HOME, HOME.resolve("lib"), HOME.resolve("release"), Path.of("/outside"), Path.of("/outside/end"));
  private static String root(String type, String options) {
    return "1 0 0:1 / / " + options + " - " + type + " none rw\n";
  }
  private static String mount(String device, String point, String type, String options) {
    return "2 1 " + device + " / " + point + " " + options + " shared:3 future:4 - " + type + " none rw\n";
  }
  private static JdkImage.StoreRule check(String table, List<Path> paths) {
    var rule = new JdkImage.StoreRule(HOME, table);
    paths.forEach(rule::judge);
    return rule;
  }
  private static void refused(String row, String table, List<Path> paths) {
    var failure = assertThrows(JdkImage.Writable.class, () -> check(table, paths));
    assertTrue(failure.getMessage().contains("JDK_IMAGE_WRITABLE home=" + HOME + " entry=store=" + row), failure.getMessage());
  }
  @ParameterizedTest @ValueSource(strings = {"ext4", "xfs", "btrfs", "tmpfs", "overlay"})
  void acceptedRootTypes(String type) {
    assertEquals(Set.of("S1", "S2", "S3", "S4", "S5"), check(root(type, "rw,relatime"), PATHS).rows);
  }
  @Test void otherStoresOffTheWay() {
    check(root("overlay", "rw") + mount("0:2", "/mnt/u", "cifs", "rw,idmapped"), PATHS);
    check(root("overlay", "rw") + mount("0:2", "/mnt/u", "ext4", "rw"), PATHS);
    // S5 reads exactly the own-options tokens, neither optional fields nor super options.
    check(root("overlay", "rw") + "2 1 0:1 / /mnt/u rw idmapped - ext4 none rw,idmapped\n", PATHS);
    check(root("overlay", "rw,notidmapped"), PATHS);
  }
  @ParameterizedTest @ValueSource(strings = {"fuse", "fuseblk", "fuse.sshfs", "nfs", "nfs4", "cifs", "smb3", "9p", "virtiofs", "vfat", "zfs", "rootfs", "exfat", "ntfs3", "f2fs"})
  void refusedRootTypesS4(String type) { refused("S4", root(type, "rw"), PATHS); }
  @Test void idmappedRootAndSameStoreOffTheWayS5() {
    refused("S5", root("overlay", "rw,idmapped"), PATHS);
    refused("S5", root("overlay", "rw") + mount("0:1", "/mnt/u", "ext4", "rw,idmapped"), PATHS);
    // Numeric device identity must not depend on its spelling.
    refused("S5", root("overlay", "rw") + mount("00:01", "/mnt/u", "ext4", "rw,idmapped"), PATHS);
  }
  @ParameterizedTest @ValueSource(strings = {"/opt", "/opt/java/openjdk", "/opt/java/openjdk/lib", "/opt/java/openjdk/release", "/outside", "/outside/end"})
  void everyJudgedMountS3(String point) {
    refused("S3", root("overlay", "rw") + mount("0:2", point, "ext4", "rw"), PATHS);
  }
  @Test void cifsAtOptS3() {
    refused("S3", root("overlay", "rw") + mount("0:2", "/opt", "cifs", "rw,nounix,uid=0,gid=0,file_mode=0755,dir_mode=0755,noperm"), PATHS);
  }
  @Test void escapedMountAndRootPaths() {
    String table = root("overlay", "rw") + "2 1 0:2 /a\\040b\\011c\\012d\\134e /opt/a\\040b rw - ext4 none rw\n";
    Path spacedHome = Path.of("/opt/a b");
    var rule = new JdkImage.StoreRule(spacedHome, table);
    var mount = rule.mounts.get(1);
    assertEquals(Path.of("/a b\tc\nd\\e"), mount.root());
    assertEquals(spacedHome, mount.point());
    var failure = assertThrows(JdkImage.Writable.class,
        () -> List.of(Path.of("/"), Path.of("/opt"), spacedHome).forEach(rule::judge));
    assertTrue(failure.getMessage().contains("home=" + spacedHome + " entry=store=S3 mount=" + spacedHome), failure.getMessage());
  }
  @Test void missingAndDuplicateRootS2() {
    // The disabled-S2 red must reach two roots before a missing-root lookup can crash.
    refused("S2", root("overlay", "rw") + "2 1 0:2 / / rw - ext4 none rw\n", PATHS);
    refused("S2", "", PATHS);
    refused("S2", mount("0:2", "/mnt/u", "ext4", "rw"), PATHS);
  }
  @Test void unreadableAndMalformedTableS1() {
    refused("S1", null, PATHS);
    for (String bad : List.of("2 1 0:2 / /mnt/u rw ext4 none rw", "bad", "", "2 1 dev / /mnt/u rw - ext4 none rw",
        "2 1 0:2 / /mnt/u rw - ext4", "2 1 0:2 /bad\\04 /mnt/u rw - ext4 none rw",
        "2 1 0:2 relative /mnt/u rw - ext4 none rw", "2 1 0:2 / /mnt/u rw - ext4 none rw extra"))
      refused("S1", root("overlay", "rw") + bad + "\n", PATHS);
    var world = new ImageRuleTest.World() {
      @Override public String mountinfo() throws IOException { throw new IOException("planted unreadable table"); }
    };
    var failure = assertThrows(JdkImage.Writable.class, () -> new JdkImage.Rule(HOME, world));
    assertTrue(failure.getMessage().contains("store=S1"), failure.getMessage());
  }
  @Test void mountedEntryStopsBeforeItsAttributes() {
    var world = new ImageRuleTest.World();
    world.stores.put(Path.of("/image/link"), "ext4");
    var failure = assertThrows(JdkImage.Writable.class, () -> world.resolve("/image/link"));
    assertTrue(failure.getMessage().contains("store=S3 mount=/image/link"), failure.getMessage());
  }
  @Test void mountedDirectoryOnOutsideLinkResolutionS3() {
    var world = new ImageRuleTest.World();
    world.entries.put(Path.of("/outside"), new JdkImage.Entry(JdkImage.Kind.DIRECTORY, 0, 0755));
    world.entries.put(Path.of("/outside/end"), new JdkImage.Entry(JdkImage.Kind.FILE, 0, 0444));
    world.links.put(Path.of("/image/link"), Path.of("/outside/end"));
    world.stores.put(Path.of("/outside"), "ext4");
    var failure = assertThrows(JdkImage.Writable.class, () -> world.resolve("/image/link"));
    assertTrue(failure.getMessage().contains("store=S3 mount=/outside"), failure.getMessage());
  }
  @Test void containerTableAndProductionWalkRunAllFiveRows() throws Exception {
    Path home = Path.of("/opt/java/openjdk");
    var walk = JdkImage.walkImage(home, new java.util.ArrayList<>());
    assertEquals(Set.of("S1", "S2", "S3", "S4", "S5"), walk.store.rows);
    assertEquals(544, walk.judged.size());
    assertEquals(1, walk.store.mounts.stream().filter(m -> walk.judged.containsKey(m.point())).count());
    String table = Files.readString(Path.of("/proc/self/mountinfo"));
    assertEquals(Set.of("S1", "S2", "S3", "S4", "S5"), check(table, List.copyOf(walk.judged.keySet())).rows);
    assertEquals(JdkImage.pin(), JdkImage.checked(home));
    assertEquals(JdkImage.pin(), JdkImage.checkedTool());
    System.out.printf("store census mounts=%d root=%s device=%s own_options=%s paths=%d rows=%s\n",
        walk.store.mounts.size(), walk.store.root.type(), walk.store.root.device(), walk.store.root.options(),
        walk.judged.size(), new java.util.TreeSet<>(walk.store.rows));
  }
}
