package achates.cli;   // P43 (architect, M5-mutdeep-f2 round 15): compiled into a scratch directory with Compile15, never installed

import achates.verify.CacheKey;
import achates.verify.MemoCache;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.FileTime;
import java.nio.file.attribute.PosixFilePermissions;
import java.nio.file.attribute.UserDefinedFileAttributeView;
import java.util.Map;
import java.util.concurrent.Callable;

/**
 * Rows 57 and 58's costs, against the code that reads a store's entries: each kind of entry the CLI keeps (a result through
 * {@code MemoCache}, an extraction through {@code ExtractionMemo}, compiled classes through {@code CompileCache}), changed only in what Landlock
 * at ABI 6 lets a process of the domain change (a file's or a directory's mode, its times, an extended attribute), then read and written as
 * the next run reads and writes it. Section {@code meta} (row 57): in a private store. Section {@code denied} (row 58): the same readers, run
 * inside a domain that denies reading the store (as K (d)'s denies S2) but not its metadata.
 */
public final class Costs15 {
  static String outcome(Callable<Object> c) {
    try {
      Object r = c.call();
      return String.valueOf(r);
    } catch (Exception e) {
      return "error " + e.getClass().getSimpleName();
    }
  }

  static void mode(Path p, String m) throws Exception {
    Files.setPosixFilePermissions(p, PosixFilePermissions.fromString(m));
  }

  static final byte[] RESULT = "achates-diff-result/2\nbytes\n".getBytes();
  static final Map<String, byte[]> PARTS = Map.of("unit.lean", "def x := 1\n".getBytes());

  /** One reader, one change: the next run's read, its write of the same entry again, and the run after it. */
  static void result(Path store, String change) throws Exception {
    MemoCache m = new MemoCache(store.resolve("diff-" + change));
    CacheKey k = new CacheKey().string("kind", "r15-result").string("change", change);
    m.put(k, RESULT);
    Path e = m.entry(k);
    apply(e, change);
    String get = outcome(() -> m.get(k).map(b -> java.util.Arrays.equals(b, RESULT) ? "read, the same bytes" : "read, other bytes").orElse("miss"));
    String put = outcome(() -> m.put(k, RESULT) ? "kept" : "not kept (an entry is there)");
    String again = outcome(() -> m.get(k).map(b -> "read").orElse("miss"));
    System.out.println("result (MemoCache), " + change + ": get " + get + "; put again " + put + "; the next run's get " + again);
    undo(e, change);
  }

  static void extraction(Path store, String change) throws Exception {
    MemoCache root = new MemoCache(store.resolve("x-" + change));
    ExtractionMemo memo = new ExtractionMemo(root, "r15-code");
    CacheKey k = new CacheKey().string("kind", "r15-extract").string("change", change);
    memo.write(k, PARTS);
    Path e = new MemoCache(root.root().resolve("extract")).entry(k);
    apply(e, change);
    String read = outcome(() -> memo.read(k).map(p -> "read").orElse("miss"));
    String write = outcome(() -> { memo.write(k, PARTS); return "returned"; });
    String again = outcome(() -> memo.read(k).map(p -> "read").orElse("miss"));
    undo(e, change);
    System.out.println("extraction (ExtractionMemo), " + change + ": read " + read + "; write again " + write + "; the next run's read " + again
        + "; the entry " + (Files.exists(e, java.nio.file.LinkOption.NOFOLLOW_LINKS) ? "still there" : "gone") + " (looked at once its mode is undone)");
  }

  static void apply(Path e, String change) throws Exception {
    switch (change) {
      case "file mode 000" -> mode(e, "---------");
      case "directory mode 000" -> mode(e.getParent(), "---------");
      case "times set back 20 days" -> Files.setLastModifiedTime(e, FileTime.fromMillis(System.currentTimeMillis() - 20L * 86_400_000));
      case "times set forward 20 days" -> Files.setLastModifiedTime(e, FileTime.fromMillis(System.currentTimeMillis() + 20L * 86_400_000));
      case "an extended attribute" -> Files.getFileAttributeView(e, UserDefinedFileAttributeView.class).write("r15", java.nio.ByteBuffer.wrap("x".getBytes()));
      default -> throw new IllegalArgumentException(change);
    }
  }

  static void undo(Path e, String change) throws Exception {
    if (change.equals("directory mode 000")) mode(e.getParent(), "rwx------");
    if (Files.exists(e, java.nio.file.LinkOption.NOFOLLOW_LINKS) && !Files.isDirectory(e)) mode(e, "rw-------");
  }

  public static void main(String[] a) throws Exception {
    Path store = Path.of(a[1]);
    String[] changes = {"file mode 000", "directory mode 000", "times set back 20 days", "times set forward 20 days", "an extended attribute"};
    if (a[0].equals("meta")) {
      for (String c : changes) result(store, c);
      for (String c : changes) extraction(store, c);
      for (String c : changes) achates.fixture.Compile15.run(store, c);
    } else if (a[0].equals("fill")) {   // outside the domain: one entry of each kind, for "denied"
      new MemoCache(store.resolve("d")).put(new CacheKey().string("kind", "r15-denied"), RESULT);
      new ExtractionMemo(new MemoCache(store.resolve("x")), "r15-code").write(new CacheKey().string("kind", "r15-denied"), PARTS);
      achates.fixture.Compile15.fill(store);
    } else if (a[0].equals("denied")) {   // inside a domain that denies reading the store: what the readers do
      MemoCache m = new MemoCache(store.resolve("d"));
      CacheKey k = new CacheKey().string("kind", "r15-denied");
      System.out.println("denied, the entry seen to exist (stat): " + Files.exists(m.entry(k)));
      System.out.println("denied, result (MemoCache): get " + outcome(() -> m.get(k).map(b -> "read").orElse("miss"))
          + "; put " + outcome(() -> m.put(k, RESULT) ? "kept" : "not kept (an entry is there)"));
      ExtractionMemo memo = new ExtractionMemo(new MemoCache(store.resolve("x")), "r15-code");
      System.out.println("denied, extraction (ExtractionMemo): read " + outcome(() -> memo.read(k).map(p -> "read").orElse("miss"))
          + "; write " + outcome(() -> { memo.write(k, PARTS); return "returned"; }));
      achates.fixture.Compile15.denied(store);
    }
  }
}
