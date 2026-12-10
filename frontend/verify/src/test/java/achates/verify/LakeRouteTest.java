package achates.verify;

import static org.junit.jupiter.api.Assertions.*;
import static org.junit.jupiter.api.Assumptions.assumeTrue;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.InvalidPathException;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** The one Java place that builds a Lake command line (M8-T5s): the line, the refusal before any process, and the real-path rules. */
@Tag("fast")
class LakeRouteTest {
  @TempDir Path tmp;

  private Path checkout(String name) throws IOException {
    Path root = Files.createDirectories(tmp.resolve(name));
    Files.createDirectories(root.resolve("scripts"));
    Files.writeString(root.resolve("scripts/lake.sh"), "#!/usr/bin/env bash\n");
    Files.createDirectories(root.resolve("lean"));
    return root;
  }

  @Test
  void theCommandLineIsTheScriptTheRootTheDirectoryAndTheArguments() throws Exception {
    Path root = checkout("c");
    Path pkg = Files.createDirectories(tmp.resolve("pkg"));
    assertEquals(List.of(root + "/scripts/lake.sh", "--root", root.toString(), "-C", pkg.toString(), "build", "AchatesExec", "AchatesExec:static.export"),
        LakeRoute.command(root, pkg, "build", "AchatesExec", "AchatesExec:static.export"));
    assertEquals(List.of(root + "/scripts/lake.sh", "--root", root.toString(), "-C", root + "/lean", "--version"),
        LakeRoute.command(root, root.resolve("lean"), "--version"));
  }

  @Test
  void aRelativeRootAndDirectoryAreMadeAbsoluteButNeverNormalized() throws Exception {
    Path cwd = Path.of("").toAbsolutePath();
    Path root = Files.createTempDirectory(cwd, "lake-route-");
    try {
      Files.createDirectories(root.resolve("scripts"));
      Files.writeString(root.resolve("scripts/lake.sh"), "");
      Path relative = cwd.relativize(root);
      List<String> command = LakeRoute.command(relative, Path.of("a/../b"), "x");
      assertEquals(cwd.resolve(relative) + "/scripts/lake.sh", command.get(0));
      assertEquals(cwd.resolve(relative).toString(), command.get(2));
      assertEquals(cwd.resolve("a/../b").toString(), command.get(4), "a .. is the kernel's to resolve, after a link: not dropped by text");
    } finally {
      Files.delete(root.resolve("scripts/lake.sh"));
      Files.delete(root.resolve("scripts"));
      Files.delete(root);
    }
  }

  @Test
  void aRootWithoutTheScriptAsARegularFileIsRefusedNamingItBeforeAnyProcess() throws Exception {
    Path none = Files.createDirectories(tmp.resolve("none"));
    IOException missing = assertThrows(IOException.class, () -> LakeRoute.command(none, none.resolve("lean"), "build"));
    assertTrue(missing.getMessage().contains(none.resolve("scripts/lake.sh").toString()), missing.getMessage());

    Path dir = checkout("dir");
    Files.delete(dir.resolve("scripts/lake.sh"));
    Files.createDirectory(dir.resolve("scripts/lake.sh"));
    assertThrows(IOException.class, () -> LakeRoute.command(dir, dir.resolve("lean"), "build"));

    Path dangling = checkout("dangling");
    Files.delete(dangling.resolve("scripts/lake.sh"));
    Files.createSymbolicLink(dangling.resolve("scripts/lake.sh"), tmp.resolve("nowhere-at-all"));
    assertThrows(IOException.class, () -> LakeRoute.command(dangling, dangling.resolve("lean"), "build"));

    Path linked = checkout("linked");
    Files.delete(linked.resolve("scripts/lake.sh"));
    Files.writeString(tmp.resolve("real-script"), "#!/usr/bin/env bash\n");
    Files.createSymbolicLink(linked.resolve("scripts/lake.sh"), tmp.resolve("real-script"));
    assertEquals(linked + "/scripts/lake.sh", LakeRoute.command(linked, linked.resolve("lean"), "build").get(0),
        "a link to a regular file is a regular file: the script's own check is the one that reads the tree");
  }

  @Test
  void rootOfIsTheParentOfTheRealPathAThroughALinkToo() throws Exception {
    Path root = checkout("checkout");
    assertEquals(root.toRealPath(), LakeRoute.rootOf(root.resolve("lean")));
    // a test's tmp/lean is a link to the checkout's lean/: Lake reads the target, so the check reads the target's checkout
    Path scratch = Files.createDirectories(tmp.resolve("scratch"));
    Files.createSymbolicLink(scratch.resolve("lean"), root.resolve("lean"));
    assertEquals(root.toRealPath(), LakeRoute.rootOf(scratch.resolve("lean")));
    assertEquals(root.toRealPath(), LakeRoute.rootOf(scratch.resolve("../checkout/lean")));
  }

  @Test
  void aLeanDirectoryWhoseRealPathIsNotNamedLeanIsRefused() throws Exception {
    Path root = checkout("named");
    Path other = Files.createDirectories(root.resolve("other"));
    IOException named = assertThrows(IOException.class, () -> LakeRoute.rootOf(other));
    assertTrue(named.getMessage().contains(other.toRealPath().toString()), named.getMessage());
    // a link named lean to a directory that is not: the real path decides
    Path scratch = Files.createDirectories(tmp.resolve("scratch2"));
    Files.createSymbolicLink(scratch.resolve("lean"), other);
    IOException linked = assertThrows(IOException.class, () -> LakeRoute.rootOf(scratch.resolve("lean")));
    assertTrue(linked.getMessage().contains(other.toRealPath().toString()), linked.getMessage());
    assertThrows(IOException.class, () -> LakeRoute.rootOf(tmp.resolve("absent/lean")));
  }

  @Test
  void aSpaceAndEveryOtherPrintableAsciiCharacterButTheQuoteAndTheBackslashAreAdmitted() throws Exception {
    Path dir = Files.createDirectories(tmp.resolve("a b'c$d`e;f&g|h(i)j~k#l%m=n+o,p@q[r]s{t}u"));
    assertEquals(dir.toRealPath(), LakeRoute.checkedLeanDir(dir));
  }

  @Test
  void aRealPathWithACharacterOutsidePrintableAsciiAQuoteOrABackslashIsRefusedNamingIt() throws Exception {
    for (String bad : List.of("q\"uote", "back\\slash", "new\nline", "tab\tstop", "del\u007fete", "nul\u0001ctl")) {
      Path dir = Files.createDirectories(tmp.resolve(bad));
      IOException refused = assertThrows(IOException.class, () -> LakeRoute.checkedLeanDir(dir), bad);
      assertTrue(refused.getMessage().contains("printable ASCII"), refused.getMessage());
      assertFalse(refused.getMessage().contains("\n") || refused.getMessage().contains("\t"), "the message names the path, it does not print it raw");
      Files.createDirectory(dir.resolve("lean"));
      assertThrows(IOException.class, () -> LakeRoute.rootOf(dir.resolve("lean")), bad + ": the root is not a printable-ASCII path");
    }
  }

  @Test
  void aLetterBeyondAsciiIsRefusedByTheRealPathNotByTheTextOfALink() throws Exception {
    Path beyond;
    try {
      beyond = Files.createDirectories(tmp.resolve("café"));
    } catch (InvalidPathException e) {
      assumeTrue(false, "this JVM cannot name a letter beyond ASCII in a path: " + e.getMessage());
      return;
    }
    IOException refused = assertThrows(IOException.class, () -> LakeRoute.checkedLeanDir(beyond));
    assertTrue(refused.getMessage().contains("caf\\u00E9"), refused.getMessage());
    // an ASCII-named link to it: the real path is the one that is checked
    Path link = tmp.resolve("ascii-link");
    Files.createSymbolicLink(link, beyond);
    assertThrows(IOException.class, () -> LakeRoute.checkedLeanDir(link));
    // and the reverse: a link with a quote in its name to an ASCII directory is no refusal, the real path is plain
    Path plain = Files.createDirectories(tmp.resolve("plain"));
    Path quoted = tmp.resolve("q\"link");
    Files.createSymbolicLink(quoted, plain);
    assertEquals(plain.toRealPath(), LakeRoute.checkedLeanDir(quoted));
  }
}
