package achates.verify;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("gate")
class ImageRecordCopyTest {
  @Test void equalWritableHomeWithItsOwnPlantedRecordIsRefused() throws Exception {
    Path scratch = Files.createTempDirectory(Files.createDirectories(Path.of("build/image-record-copy")), "case-").toAbsolutePath();
    Path copy = scratch.resolve("home");
    var process = new ProcessBuilder("/bin/cp", "-a", "--reflink=auto", System.getProperty("java.home"), copy.toString()).start();
    assertEquals(0, process.waitFor());
    String pin = JdkImage.pin();
    assertEquals(pin, JdkImage.hash(copy), "the entire copy is equal byte for byte under the unchanged tree hash");
    // Capture exactly the view the walk would give if those non-root entries passed the rule.
    // Only the judged uid/mode are synthetic; the key's full unix attributes and link text are the copy's own.
    var capture = new JdkImage.Access() {
      public JdkImage.Entry entry(Path path) throws java.io.IOException {
        var actual = JdkImage.SYSTEM.entry(path);
        return new JdkImage.Entry(actual.kind(), 0, actual.mode() & ~0022, actual.linkCount(), actual.attributes());
      }
      public Path link(Path path) throws java.io.IOException { return JdkImage.SYSTEM.link(path); }
      public String mountinfo() throws java.io.IOException {
        return JdkImage.SYSTEM.mountinfo().lines().filter(line -> JdkImage.parseMount(line).point().equals(Path.of("/")))
            .findFirst().orElseThrow() + "\n";
      }
    };
    var captured = JdkImage.walkImage(copy, new java.util.ArrayList<>(), capture).view();
    var view = new JdkImage.View(copy, captured.attributes(), captured.links(), JdkImage.SYSTEM.mountinfo(), captured.boot());
    var store = new MemoCache(scratch.resolve("store"));
    var records = new MemoCache(store.root().resolve("jdk-image-check"));
    String code = JdkImage.codeIdentity();
    records.put(JdkImage.recordKey(view, pin, code), pin.getBytes(StandardCharsets.US_ASCII));
    var failure = assertThrows(JdkImage.Writable.class, () -> JdkImage.checkWithRecord(
        () -> JdkImage.walkImage(copy, new java.util.ArrayList<>()).view(), pin, () -> code, store, () -> {
          fail("a planted record must not skip the rule"); return pin;
        }));
    assertTrue(failure.getMessage().contains("JDK_IMAGE_WRITABLE"), failure.getMessage());
    System.out.println("equal writable copy: planted pin refused " + failure.getMessage());
  }
}
