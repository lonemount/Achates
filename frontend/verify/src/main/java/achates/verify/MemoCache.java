package achates.verify;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.file.AtomicMoveNotSupportedException;
import java.nio.file.FileAlreadyExistsException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.Map;
import java.util.Optional;
import java.util.function.Supplier;

/**
 * A directory of memoized results, keyed by {@link CacheKey#hex()} (PLAN §10.3, D8).
 *
 * <p>The directory is {@code $ACHATES_CACHE}, or {@code .achates-cache/} at the repository root when it is unset.
 * In the agent image {@code /cache/achates} is shared by every worktree, so an entry is immutable and appears
 * atomically: it is written to a temporary file in the same directory and then linked into place, which fails when
 * the entry exists. The first writer wins and readers never see a partial entry.
 */
public final class MemoCache {
  public static final String ENV = "ACHATES_CACHE";
  public static final String DEFAULT_DIR = ".achates-cache";

  private final Path root;

  public MemoCache(Path root) {
    this.root = root;
  }

  /** The cache that {@code env} selects; {@code repoRoot} is used only when {@code ACHATES_CACHE} is unset or empty. */
  public static MemoCache fromEnvironment(Map<String, String> env, Path repoRoot) {
    var dir = env.get(ENV);
    return new MemoCache(dir == null || dir.isEmpty() ? repoRoot.resolve(DEFAULT_DIR) : Path.of(dir));
  }

  public Path root() {
    return root;
  }

  /** The file that holds the entry for {@code key}. Entries fan out over two-character subdirectories. */
  public Path entry(CacheKey key) {
    var hex = key.hex();
    return root.resolve(hex.substring(0, 2)).resolve(hex);
  }

  public Optional<byte[]> get(CacheKey key) {
    try {
      return Optional.of(Files.readAllBytes(entry(key)));
    } catch (java.nio.file.NoSuchFileException e) {
      return Optional.empty();
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  /**
   * Stores {@code value} under {@code key} unless an entry exists.
   *
   * @return true when this call created the entry
   */
  public boolean put(CacheKey key, byte[] value) {
    var target = entry(key);
    try {
      Files.createDirectories(target.getParent());
      var tmp = Files.createTempFile(target.getParent(), ".tmp-", ".part");
      try {
        Files.write(tmp, value);
        try {
          Files.createLink(target, tmp);
          return true;
        } catch (FileAlreadyExistsException e) {
          return false;
        } catch (UnsupportedOperationException | IOException e) {
          // No hard links here (or the link failed): fall back to a rename, still atomic.
          if (Files.exists(target)) {
            return false;
          }
          try {
            Files.move(tmp, target, StandardCopyOption.ATOMIC_MOVE);
            return true;
          } catch (AtomicMoveNotSupportedException e2) {
            throw new UncheckedIOException("cache directory supports neither links nor atomic renames: " + root, e2);
          }
        }
      } finally {
        Files.deleteIfExists(tmp);
      }
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  /** The entry for {@code key}, computed and stored first when missing. */
  public byte[] getOrCompute(CacheKey key, Supplier<byte[]> compute) {
    var hit = get(key);
    if (hit.isPresent()) {
      return hit.get();
    }
    var value = compute.get();
    put(key, value);
    // If another writer won the race, its entry is the one every reader sees.
    return get(key).orElse(value);
  }
}
