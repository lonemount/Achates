package achates.fixture;   // P43 (architect, M5-mutdeep-f2 round 15): CompileCache's entries under rows 57 and 58; compiled into a scratch directory, never installed

import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.FileTime;
import java.nio.file.attribute.PosixFilePermissions;
import java.nio.file.attribute.UserDefinedFileAttributeView;
import java.util.concurrent.Callable;

/** CompileCache (package-private) kept, changed as Costs15 changes an entry, restored as the next run restores it, and stored again. */
public final class Compile15 {
  static String outcome(Callable<Object> c) {
    try {
      return String.valueOf(c.call());
    } catch (Exception e) {
      return "error " + e.getClass().getSimpleName();
    }
  }

  static Path classes(Path dir) throws Exception {
    Files.createDirectories(dir);
    Files.write(dir.resolve("A.class"), new byte[] {(byte) 0xca, (byte) 0xfe, (byte) 0xba, (byte) 0xbe});
    return dir;
  }

  static final String KEY = "ab" + "0".repeat(62);

  public static void run(Path store, String change) throws Exception {
    Path root = store.resolve("c-" + change.replace(' ', '-'));
    CompileCache cc = new CompileCache(root);
    cc.store(KEY, classes(root.resolve("src")));
    Path entry = root.resolve("compile").resolve(KEY.substring(0, 2)).resolve(KEY), file = entry.resolve("A.class");
    switch (change) {
      case "file mode 000" -> Files.setPosixFilePermissions(file, PosixFilePermissions.fromString("---------"));
      case "directory mode 000" -> Files.setPosixFilePermissions(entry, PosixFilePermissions.fromString("---------"));
      case "times set back 20 days" -> Files.setLastModifiedTime(file, FileTime.fromMillis(System.currentTimeMillis() - 20L * 86_400_000));
      case "times set forward 20 days" -> Files.setLastModifiedTime(file, FileTime.fromMillis(System.currentTimeMillis() + 20L * 86_400_000));
      case "an extended attribute" -> Files.getFileAttributeView(file, UserDefinedFileAttributeView.class).write("r15", java.nio.ByteBuffer.wrap("x".getBytes()));
      default -> throw new IllegalArgumentException(change);
    }
    Path out = Files.createDirectories(root.resolve("out"));
    String restore = outcome(() -> cc.restore(KEY, out) ? "restored, " + (Files.exists(out.resolve("A.class")) ? "its class file there" : "no class file") : "miss");
    String again = outcome(() -> { cc.store(KEY, classes(root.resolve("src2"))); return "returned"; });
    Path out2 = Files.createDirectories(root.resolve("out2"));
    String next = outcome(() -> cc.restore(KEY, out2) ? "restored" : "miss");
    System.out.println("compiled classes (CompileCache), " + change + ": restore " + restore + "; store again " + again + "; the next run's restore " + next);
    Files.setPosixFilePermissions(entry, PosixFilePermissions.fromString("rwx------"));
    if (Files.exists(file)) Files.setPosixFilePermissions(file, PosixFilePermissions.fromString("rw-------"));
  }

  public static void fill(Path store) throws Exception {
    new CompileCache(store.resolve("c")).store(KEY, classes(store.resolve("csrc")));
  }

  public static void denied(Path store) throws Exception {
    CompileCache cc = new CompileCache(store.resolve("c"));
    Path out = Files.createTempDirectory(Path.of(System.getProperty("java.io.tmpdir")), "r15-out");
    try {
      System.out.println("denied, compiled classes (CompileCache): restore " + outcome(() -> cc.restore(KEY, out) ? "restored" : "miss")
          + "; store " + outcome(() -> { cc.store(KEY, classes(out.resolve("src"))); return "returned"; }));
    } finally {
      try (var s = Files.walk(out)) {
        for (Path p : s.sorted(java.util.Comparator.reverseOrder()).toList()) Files.deleteIfExists(p);
      }
    }
  }
}
