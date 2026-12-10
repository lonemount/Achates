package achates.cli;   // reviewer's probe (M5-mutdeep-f2, step 0, round 14): compiled into a scratch directory, never installed

import achates.verify.CacheKey;
import achates.verify.MemoCache;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.PosixFilePermissions;
import java.util.Map;

/**
 * Row 57's cost ("a mode that forbids reading makes other runs' reads of that entry fail, an error"), against the readers' own code, in a
 * private store given as the argument: an extraction entry and a differential result entry, each kept, then made unreadable by its mode
 * alone (what Landlock at ABI 6 lets a process of the domain do beneath S2), then read as the next run reads it.
 */
public final class Rows14 {
  public static void main(String[] a) throws Exception {
    Path store = Path.of(a[0]);
    MemoCache root = new MemoCache(store);
    CacheKey key = new CacheKey().string("kind", "review-row-57").string("n", "1");
    ExtractionMemo memo = new ExtractionMemo(root, "review-code");
    memo.write(key, Map.of("unit.lean", "def x := 1\n".getBytes()));
    Path entry = new MemoCache(store.resolve("extract")).entry(key);
    System.out.println("extract: kept " + Files.isRegularFile(entry) + "; read " + memo.read(key).isPresent());
    Files.setPosixFilePermissions(entry, PosixFilePermissions.fromString("---------"));
    String first;
    try {
      first = memo.read(key).isPresent() ? "read" : "miss";
    } catch (RuntimeException e) {
      first = "error " + e.getClass().getSimpleName();
    }
    memo.write(key, Map.of("unit.lean", "def x := 1\n".getBytes()));   // the run made it again and keeps it: the first writer wins
    String second;
    try {
      second = memo.read(key).isPresent() ? "read" : "miss";
    } catch (RuntimeException e) {
      second = "error " + e.getClass().getSimpleName();
    }
    System.out.println("extract, mode 000: this run " + first + "; kept again, the next run " + second + "; the entry still there, mode "
        + PosixFilePermissions.toString(Files.getPosixFilePermissions(entry)));
    MemoCache diff = new MemoCache(store.resolve("diff"));
    diff.put(key, "achates-diff-result/2\n".getBytes());
    Files.setPosixFilePermissions(diff.entry(key), PosixFilePermissions.fromString("---------"));
    String d;
    try {
      d = diff.get(key).isPresent() ? "read" : "miss";
    } catch (RuntimeException e) {
      d = "error " + e.getClass().getSimpleName();
    }
    System.out.println("diff, mode 000: MemoCache.get (Diff.runMethod's lookup, outside its try): " + d);
    for (Path p : new Path[] {entry, diff.entry(key)}) Files.setPosixFilePermissions(p, PosixFilePermissions.fromString("rw-------"));
  }
}
