package achates.fixture;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.AtomicMoveNotSupportedException;
import java.nio.file.FileAlreadyExistsException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Stream;

/**
 * The memo of one compile (PLAN §10.3, docs/fixture-format.md section 5): the class files that a compiler wrote for one source
 * file, kept under the SHA-256 of everything the compile depends on: the file's name and bytes, the compiler and its version, its
 * flags, and its class path. Only a compile that succeeded is stored. An entry is a directory that appears whole (written beside
 * its place, then renamed), so a reader in another process never sees a partial one; it is never changed afterwards.
 */
final class CompileCache {
  private final Path root;

  CompileCache(Path root) {
    this.root = root.resolve("compile");
  }

  /** The key of compiling {@code source} with {@code compiler}. */
  static String key(String compiler, Path source) {
    return key(compiler, source, achates.verify.JdkImage.checkedTool());
  }

  /** Identity boundary for fixed-code tests; all three in-process compilers read this JDK. */
  static String key(String compiler, Path source, String jdk) {
    try {
      StringBuilder sb = new StringBuilder("achates-compile/1\n");
      sb.append("jdk ").append(jdk).append('\n');
      sb.append("compiler ").append(Compilers.version(compiler)).append('\n');
      sb.append("flags ").append(String.join(" ", Compilers.flags(compiler))).append('\n');
      sb.append("classpath");
      for (Path p : Compilers.compileClassPath(compiler)) {
        sb.append(' ').append(p.getFileName()).append(':').append(Compilers.kotlinStdlibHash());
      }
      sb.append('\n');
      sb.append("file ").append(source.getFileName()).append('\n');
      byte[] head = sb.toString().getBytes(StandardCharsets.UTF_8);
      byte[] body = Files.readAllBytes(source);
      byte[] all = new byte[head.length + body.length];
      System.arraycopy(head, 0, all, 0, head.length);
      System.arraycopy(body, 0, all, head.length, body.length);
      return Compilers.sha256(all);
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  private Path entry(String key) {
    return root.resolve(key.substring(0, 2)).resolve(key);
  }

  /** Copies the entry for {@code key} into the empty directory {@code dir}; false when there is none. */
  boolean restore(String key, Path dir) {
    Path e = entry(key);
    if (!Files.isDirectory(e)) {
      return false;
    }
    copyTree(e, dir);
    return true;
  }

  /** Stores the class files in {@code dir} under {@code key}, unless an entry exists. */
  void store(String key, Path dir) {
    Path target = entry(key);
    if (Files.exists(target)) {
      return;
    }
    try {
      Files.createDirectories(target.getParent());
      Path tmp = Files.createTempDirectory(target.getParent(), ".tmp-");
      copyTree(dir, tmp);
      try {
        Files.move(tmp, target, StandardCopyOption.ATOMIC_MOVE);
      } catch (FileAlreadyExistsException | java.nio.file.DirectoryNotEmptyException e) {
        deleteTree(tmp);   // another writer was first
      } catch (AtomicMoveNotSupportedException e) {
        deleteTree(tmp);
        throw new UncheckedIOException("the cache directory does not support atomic renames: " + root, e);
      }
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  static void copyTree(Path from, Path to) {
    try (Stream<Path> s = Files.walk(from)) {
      for (Path p : (Iterable<Path>) s.sorted()::iterator) {
        Path q = to.resolve(from.relativize(p).toString());
        if (Files.isDirectory(p)) {
          Files.createDirectories(q);
        } else {
          Files.copy(p, q, StandardCopyOption.REPLACE_EXISTING);
        }
      }
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  static void deleteTree(Path dir) {
    try (Stream<Path> s = Files.walk(dir)) {
      List<Path> all = s.sorted(Comparator.reverseOrder()).toList();
      for (Path p : all) {
        Files.deleteIfExists(p);
      }
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }
}
