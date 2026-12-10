package achates.verify;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
@Tag("solo")
class ImageRecordTest {
  private static final String PIN = "1".repeat(64), CODE = "code-one";
  private static final Path HOME = Path.of("/image");
  private static Path scratch() throws Exception {
    return Files.createTempDirectory(Files.createDirectories(Path.of("build/image-record-tests")), "case-").toAbsolutePath();
  }
  private static JdkImage.View view() throws Exception {
    Path root = scratch();
    Path file = Files.writeString(root.resolve("file"), "content");
    Path link = Files.createSymbolicLink(root.resolve("link"), Path.of("file"));
    var attributes = new LinkedHashMap<Path, Map<String, Object>>();
    for (Path path : List.of(link, root, file))
      attributes.put(path, Map.copyOf(Files.readAttributes(path, "unix:*", LinkOption.NOFOLLOW_LINKS)));
    return new JdkImage.View(HOME, attributes, Map.of(link, Path.of("file")), "1 0 0:1 / / rw - overlay none rw\n", "boot-one");
  }
  private static String check(JdkImage.View view, String pin, String code, MemoCache store, AtomicInteger hashes) throws Exception {
    return JdkImage.checkWithRecord(() -> view, pin, () -> code, store, () -> { hashes.incrementAndGet(); return pin; });
  }
  private static MemoCache records(MemoCache store) { return new MemoCache(store.root().resolve("jdk-image-check")); }

  @Test void foundAndNoCacheAndUnavailableStore() throws Exception {
    var view = view(); var store = new MemoCache(scratch().resolve("store")); var hashes = new AtomicInteger();
    assertEquals(PIN, check(view, PIN, CODE, store, hashes));
    assertEquals(1, hashes.get());
    assertEquals(PIN, check(view, PIN, CODE, store, hashes));
    assertEquals(1, hashes.get(), "found record hashes no image bytes");
    assertEquals(PIN, check(view, PIN, CODE, null, hashes));
    assertEquals(2, hashes.get(), "--no-cache hashes even with a matching record elsewhere");
    var unavailable = new MemoCache(Files.writeString(scratch().resolve("file"), "not a directory"));
    assertEquals(PIN, check(view, PIN, CODE, unavailable, hashes));
    assertEquals(3, hashes.get());
    assertArrayEquals(PIN.getBytes(StandardCharsets.US_ASCII), records(store).get(JdkImage.recordKey(view, PIN, CODE)).orElseThrow());
  }

  @Test void everyUnixAttributeFromTheViewExceptAccessTimeMovesTheKey() throws Exception {
    var view = view(); var store = new MemoCache(scratch()); var hashes = new AtomicInteger();
    check(view, PIN, CODE, store, hashes);
    int fields = 0;
    for (var path : view.attributes().entrySet()) {
      // Enumerate the view's names, never a typed list that can omit a future unix attribute.
      for (String name : path.getValue().keySet()) {
        var attributes = new HashMap<>(view.attributes());
        var changed = new HashMap<>(path.getValue());
        changed.put(name, "changed:" + changed.get(name));
        attributes.put(path.getKey(), changed);
        var next = new JdkImage.View(view.home(), attributes, view.links(), view.mountinfo(), view.boot());
        int before = hashes.get();
        check(next, PIN, CODE, store, hashes);
        assertEquals(before + (name.equals("lastAccessTime") ? 0 : 1), hashes.get(), path.getKey() + ":" + name);
        fields++;
      }
    }
    System.out.println("record attribute plants=" + fields + " names=" + new java.util.TreeSet<>(view.attributes().values().iterator().next().keySet()));
  }

  @Test void homePathsLinkMountBootPinCodeAndCanonicalPathOrder() throws Exception {
    var view = view(); var store = new MemoCache(scratch()); var hashes = new AtomicInteger();
    check(view, PIN, CODE, store, hashes);
    var attributes = new HashMap<>(view.attributes());
    Path moved = attributes.keySet().iterator().next();
    attributes.put(Path.of(moved + "-moved"), attributes.remove(moved));
    var links = new HashMap<>(view.links());
    links.replaceAll((p, v) -> Path.of("other-end"));
    var changed = List.of(
        new JdkImage.View(Path.of("/other-home"), view.attributes(), view.links(), view.mountinfo(), view.boot()),
        new JdkImage.View(view.home(), attributes, view.links(), view.mountinfo(), view.boot()),
        new JdkImage.View(view.home(), view.attributes(), links, view.mountinfo(), view.boot()),
        new JdkImage.View(view.home(), view.attributes(), view.links(), view.mountinfo() + "\n", view.boot()),
        new JdkImage.View(view.home(), view.attributes(), view.links(), view.mountinfo(), "boot-two"));
    for (var next : changed) { int before = hashes.get(); check(next, PIN, CODE, store, hashes); assertEquals(before + 1, hashes.get()); }
    int before = hashes.get();
    check(view, "2".repeat(64), CODE, store, hashes); assertEquals(++before, hashes.get());
    check(view, PIN, "code-two", store, hashes); assertEquals(++before, hashes.get());
    var reversed = new LinkedHashMap<Path, Map<String, Object>>();
    view.attributes().keySet().stream().sorted(java.util.Comparator.reverseOrder()).forEach(p -> reversed.put(p, view.attributes().get(p)));
    var reordered = new JdkImage.View(view.home(), reversed, view.links(), view.mountinfo(), view.boot());
    assertArrayEquals(JdkImage.recordKey(view, PIN, CODE).canonical(), JdkImage.recordKey(reordered, PIN, CODE).canonical());
    String encoded = new String(JdkImage.recordKey(view, PIN, CODE).canonical(), StandardCharsets.UTF_8);
    assertTrue(encoded.contains("jdk-image-check/1"));
    // The encoded paths are in unsigned UTF-8 order, independent of the map's iteration order.
    var paths = view.attributes().keySet().stream().sorted((a, b) -> java.util.Arrays.compareUnsigned(
        a.toString().getBytes(StandardCharsets.UTF_8), b.toString().getBytes(StandardCharsets.UTF_8))).toList();
    for (int i = 1; i < paths.size(); i++) assertTrue(encoded.indexOf(paths.get(i - 1).toString()) < encoded.indexOf(paths.get(i).toString()));
  }

  @Test void wrongAndMalformedRecordsHashAndMismatchIsNeverWritten() throws Exception {
    var view = view();
    for (byte[] value : List.of("2".repeat(64).getBytes(StandardCharsets.US_ASCII), new byte[] {(byte) 255}, (PIN + "\n").getBytes(StandardCharsets.US_ASCII))) {
      var store = new MemoCache(scratch()); var hashes = new AtomicInteger();
      records(store).put(JdkImage.recordKey(view, PIN, CODE), value);
      assertEquals(PIN, check(view, PIN, CODE, store, hashes)); assertEquals(1, hashes.get());
    }
    var store = new MemoCache(scratch());
    assertThrows(JdkImage.Mismatch.class, () -> JdkImage.checkWithRecord(() -> view, PIN, () -> CODE, store, () -> "2".repeat(64)));
    assertTrue(records(store).get(JdkImage.recordKey(view, PIN, CODE)).isEmpty());
  }

  @Test void ruleBeforeRecordForWritableCopyAndAllStoreRows() throws Exception {
    var view = view(); var store = new MemoCache(scratch());
    records(store).put(JdkImage.recordKey(view, PIN, CODE), PIN.getBytes(StandardCharsets.US_ASCII));
    var tables = Map.of(
        "S1", "bad\n",
        "S2", "1 0 0:1 / / rw - overlay none rw\n2 0 0:2 / / rw - overlay none rw\n",
        "S3", view.mountinfo() + "2 1 0:2 / /image rw - ext4 none rw\n",
        "S4", "1 0 0:1 / / rw - nfs none rw\n",
        "S5", "1 0 0:1 / / rw,idmapped - overlay none rw\n");
    for (var table : tables.entrySet()) {
      var failure = assertThrows(JdkImage.Writable.class, () -> JdkImage.checkWithRecord(() -> {
        var rule = new JdkImage.StoreRule(HOME, table.getValue()); rule.judge(HOME); return view;
      }, PIN, () -> CODE, store, () -> { fail("refusal must precede hashing"); return PIN; }));
      assertTrue(failure.getMessage().contains("store=" + table.getKey()), failure.getMessage());
    }
    Path copy = scratch().resolve("copy"); Files.createDirectory(copy); Files.writeString(copy.resolve("release"), "same bytes");
    String expected = JdkImage.hash(copy);
    var captured = new JdkImage.View(copy, Map.of(copy, Files.readAttributes(copy, "unix:*", LinkOption.NOFOLLOW_LINKS)), Map.of(), view.mountinfo(), view.boot());
    records(store).put(JdkImage.recordKey(captured, expected, CODE), expected.getBytes(StandardCharsets.US_ASCII));
    var failure = assertThrows(JdkImage.Writable.class, () -> JdkImage.checkWithRecord(() -> {
      JdkImage.walkImage(copy, new java.util.ArrayList<>()); return captured;
    }, expected, () -> CODE, store, () -> JdkImage.hash(copy)));
    assertTrue(failure.getMessage().contains("JDK_IMAGE_WRITABLE"), failure.getMessage());
    // No store is opened at all on refusal, even if a caller supplied an unusable store.
    Path absent = scratch().resolve("absent");
    assertThrows(JdkImage.Writable.class, () -> JdkImage.checkWithRecord(() -> {
      JdkImage.entryRule(copy, copy, new JdkImage.Entry(JdkImage.Kind.DIRECTORY, 1000, 0755)); return captured;
    }, expected, () -> { fail("key code must follow the rule"); return CODE; }, new MemoCache(absent), () -> expected));
    assertFalse(Files.exists(absent));
  }

  @Test void productionPassRetainsEveryUnixNameAndLinkText() throws Exception {
    Path home = Path.of(System.getProperty("java.home")).toRealPath();
    var rule = JdkImage.walkImage(home, new java.util.ArrayList<>()); var view = rule.view();
    assertEquals(544, view.attributes().size()); assertEquals(205, view.links().size());
    for (var path : view.attributes().entrySet())
      assertEquals(Files.readAttributes(path.getKey(), "unix:*", LinkOption.NOFOLLOW_LINKS).keySet(), path.getValue().keySet());
    for (var link : view.links().entrySet()) assertEquals(Files.readSymbolicLink(link.getKey()), link.getValue());
    assertEquals(Files.readString(Path.of("/proc/self/mountinfo")), view.mountinfo());
    assertEquals(Files.readString(Path.of("/proc/sys/kernel/random/boot_id")), view.boot());
  }

  @Test void twoFreshProcessesHashOnceAndNoCacheHashesAgain() throws Exception {
    Path store = scratch().resolve("store");
    String cp = Path.of(JdkImage.class.getProtectionDomain().getCodeSource().getLocation().toURI())
        + java.io.File.pathSeparator + Path.of(ImageRecordTest.class.getProtectionDomain().getCodeSource().getLocation().toURI());
    // The packaged pin is a separate resources directory when running Gradle tests.
    var pin = JdkImage.class.getResource("/achates-versions.toml");
    if (pin.getProtocol().equals("file")) cp += java.io.File.pathSeparator + Path.of(pin.toURI()).getParent();
    for (int i = 0; i < 3; i++) {
      Path log = store.getParent().resolve("process-" + i + ".log");
      var pb = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/java").toString(),
          "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-cp", cp, Probe.class.getName(), i == 2 ? "--no-cache" : "cached")
          .redirectErrorStream(true).redirectOutput(log.toFile());
      pb.environment().put("ACHATES_CACHE", store.toString());
      Process process = pb.start();
      assertTrue(process.waitFor(30, java.util.concurrent.TimeUnit.SECONDS));
      String output = Files.readString(log);
      assertEquals(0, process.exitValue(), output);
      assertTrue(output.contains("hashes=" + (i == 1 ? 0 : 1)), output);
      System.out.println("fresh process " + i + " " + output.strip());
    }
    try (var files = Files.walk(store.resolve("jdk-image-check"))) {
      assertEquals(1, files.filter(Files::isRegularFile).count(), "one hash, one record across processes");
    }
  }

  public static final class Probe {
    public static void main(String[] args) throws Exception {
      Path home = Path.of(System.getProperty("java.home")).toRealPath();
      MemoCache store = args[0].equals("--no-cache") ? null : MemoCache.fromEnvironment(System.getenv(), Path.of("."));
      var hashes = new AtomicInteger();
      long[] bytes = {0};
      String actual = JdkImage.checkWithRecord(() -> JdkImage.walkImage(home, new java.util.ArrayList<>()).view(),
          JdkImage.pin(), JdkImage::codeIdentity, store, () -> {
            hashes.incrementAndGet();
            try (var paths = Files.walk(home, java.nio.file.FileVisitOption.FOLLOW_LINKS)) {
              for (Path path : paths.filter(Files::isRegularFile).filter(p -> !p.toString().endsWith(".jsa")).toList()) bytes[0] += Files.size(path);
            }
            return JdkImage.hash(home);
          });
      System.out.println("hashes=" + hashes.get() + " bytes=" + bytes[0] + " pin=" + actual);
    }
  }
}
