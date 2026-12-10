package achates.verify;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class CacheKeyTest {
  @TempDir Path tmp;

  private Path write(String name, String content) throws IOException {
    return Files.writeString(tmp.resolve(name), content);
  }

  private CacheKey base() throws IOException {
    var f = tmp.resolve("A.class");
    Files.writeString(f, "class bytes");
    return new CacheKey()
        .file("class", f)
        .string("jdk", "21.0.5")
        .string("lean", "v4.34.1")
        .profile(Profile.QUICK)
        .set("inputs", List.of("1", "2", "3"));
  }

  @Test
  void equalInputsGiveEqualKeys() throws IOException {
    assertEquals(base().hex(), base().hex());
    assertEquals(64, base().hex().length());
  }

  @Test
  void orderOfNamedInputsDoesNotMatter() throws IOException {
    var f = tmp.resolve("A.class");
    Files.writeString(f, "class bytes");
    var reordered =
        new CacheKey()
            .set("inputs", List.of("3", "1", "2", "2"))
            .profile(Profile.QUICK)
            .string("lean", "v4.34.1")
            .string("jdk", "21.0.5")
            .file("class", f);
    assertEquals(base().hex(), reordered.hex());
  }

  @Test
  void theFilePathIsNotPartOfTheKey() throws IOException {
    var copy = tmp.resolve("copy.class");
    Files.writeString(copy, "class bytes");
    var other =
        new CacheKey()
            .file("class", copy)
            .string("jdk", "21.0.5")
            .string("lean", "v4.34.1")
            .profile(Profile.QUICK)
            .set("inputs", List.of("1", "2", "3"));
    assertEquals(base().hex(), other.hex());
  }

  @Test
  void aChangedFileChangesTheKey() throws IOException {
    var before = base().hex();
    var changed =
        new CacheKey()
            .file("class", write("A2.class", "class byteS"))
            .string("jdk", "21.0.5")
            .string("lean", "v4.34.1")
            .profile(Profile.QUICK)
            .set("inputs", List.of("1", "2", "3"));
    assertNotEquals(before, changed.hex());
  }

  @Test
  void aChangedToolVersionChangesTheKey() throws IOException {
    var f = tmp.resolve("A.class");
    Files.writeString(f, "class bytes");
    var newer =
        new CacheKey()
            .file("class", f)
            .string("jdk", "21.0.6")
            .string("lean", "v4.34.1")
            .profile(Profile.QUICK)
            .set("inputs", List.of("1", "2", "3"));
    assertNotEquals(base().hex(), newer.hex());
  }

  @Test
  void aChangedProfileChangesTheKey() throws IOException {
    var f = tmp.resolve("A.class");
    Files.writeString(f, "class bytes");
    var deep =
        new CacheKey()
            .file("class", f)
            .string("jdk", "21.0.5")
            .string("lean", "v4.34.1")
            .profile(Profile.DEEP)
            .set("inputs", List.of("1", "2", "3"));
    assertNotEquals(base().hex(), deep.hex());
  }

  @Test
  void aChangedInputSetChangesTheKey() throws IOException {
    var f = tmp.resolve("A.class");
    Files.writeString(f, "class bytes");
    var smaller =
        new CacheKey()
            .file("class", f)
            .string("jdk", "21.0.5")
            .string("lean", "v4.34.1")
            .profile(Profile.QUICK)
            .set("inputs", List.of("1", "2"));
    assertNotEquals(base().hex(), smaller.hex());
  }

  @Test
  void aStringAndAFileOfTheSameBytesDiffer() throws IOException {
    var f = tmp.resolve("x");
    Files.writeString(f, "v");
    assertNotEquals(new CacheKey().file("x", f).hex(), new CacheKey().string("x", "v").hex());
  }

  @Test
  void valuesCannotBleedIntoNames() {
    assertNotEquals(
        new CacheKey().string("a", "bc").hex(), new CacheKey().string("ab", "c").hex());
    assertNotEquals(
        new CacheKey().string("a", "x").string("b", "y").hex(),
        new CacheKey().string("a", "xb\u0000y").hex());
  }

  @Test
  void aNameIsUsedOnce() {
    var key = new CacheKey().string("a", "1");
    assertThrows(IllegalArgumentException.class, () -> key.string("a", "2"));
  }

  @Test
  void profilesCarryThePlanCounts() {
    assertEquals(60, Profile.SMOKE.maxCuratedPerTarget());
    assertEquals(200, Profile.QUICK.randomPerOperation());
    assertEquals(100, Profile.QUICK.randomPerMethod());
    assertEquals(100_000, Profile.DEEP.randomPerOperation());
    assertEquals(5_000, Profile.DEEP.randomPerMethod());
    assertEquals(Profile.QUICK, Profile.byName("quick"));
    assertThrows(IllegalArgumentException.class, () -> Profile.byName("slow"));
  }

  // ---- a big file is hashed once per distinct content in a process (M4-t0cost) ---------------------------------------------------------

  private static boolean contains(byte[] haystack, byte[] needle) {
    outer:
    for (int i = 0; i + needle.length <= haystack.length; i++) {
      for (int j = 0; j < needle.length; j++) {
        if (haystack[i + j] != needle[j]) {
          continue outer;
        }
      }
      return true;
    }
    return false;
  }

  private static byte[] bytes(int n, int seed) {
    byte[] b = new byte[n];
    new java.util.Random(seed).nextBytes(b);
    return b;
  }

  @Test
  void aFileInputIsTheSha256OfItsBytesWhateverItsSize() throws Exception {
    for (int size : new int[] {0, 1, 100, 64 * 1024 - 1, 64 * 1024, 200_000, 33 * 1024 * 1024}) {
      byte[] content = bytes(size, size);
      Path f = tmp.resolve("f" + size);
      Files.write(f, content);
      byte[] want = java.security.MessageDigest.getInstance("SHA-256").digest(content);
      for (int times = 0; times < 2; times++) {   // the second time is the one a remembered file answers
        assertEquals(true, contains(new CacheKey().file("f", f).canonical(), want), "size " + size + ", read " + (times + 1));
      }
    }
  }

  @Test
  void aBigFileThatChangedIsHashedAgainWhateverItsSizeAndTime() throws Exception {
    Path f = tmp.resolve("lib.jar");
    byte[] content = bytes(300_000, 7);
    Files.write(f, content);
    var time = Files.getLastModifiedTime(f);
    String before = new CacheKey().file("f", f).hex();
    assertEquals(before, new CacheKey().file("f", f).hex());
    content[content.length - 1] ^= 1;   // the last byte, the same size
    Files.write(f, content);
    Files.setLastModifiedTime(f, time);   // and the same time: only the bytes say it changed
    String changed = new CacheKey().file("f", f).hex();
    assertNotEquals(before, changed);
    content[content.length - 1] ^= 1;
    Files.write(f, content);
    assertEquals(before, new CacheKey().file("f", f).hex(), "the old bytes are the old key again");
    Files.write(f, new byte[0]);
    assertNotEquals(before, new CacheKey().file("f", f).hex());
  }

  @Test
  void manyBigFilesAreStillEachHashedByItsBytes() throws Exception {
    java.util.List<Path> files = new java.util.ArrayList<>();
    java.util.List<String> keys = new java.util.ArrayList<>();
    for (int i = 0; i < 4; i++) {   // 4 x 20 MB is over what a process keeps: the eldest are let go
      Path f = tmp.resolve("big" + i);
      Files.write(f, bytes(20 * 1024 * 1024, i));
      files.add(f);
      keys.add(new CacheKey().file("f", f).hex());
    }
    for (int i = 0; i < 4; i++) {
      assertEquals(keys.get(i), new CacheKey().file("f", files.get(i)).hex());
      for (int j = i + 1; j < 4; j++) {
        assertNotEquals(keys.get(i), keys.get(j));
      }
    }
  }

  @Test
  void aMissingFileIsAnErrorWhateverItsSize() {
    assertThrows(java.io.UncheckedIOException.class, () -> new CacheKey().file("f", tmp.resolve("nowhere")));
    assertThrows(java.io.UncheckedIOException.class, () -> new CacheKey().file("f", tmp));
  }
}
