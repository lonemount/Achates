package achates.verify;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.FileVisitOption;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HexFormat;
import java.util.List;
import java.util.stream.Stream;

/**
 * The runtime part of every key that reads the Lean runtime (PLAN §10.3; decision "M3-T13a split", item 3): the one function, called by the
 * differential, by conformance and, through {@code achates affected --runtime-key}, by the scripts that key a build or a check.
 *
 * <p>Today it is the hash of the whole runtime: {@code lean/AchatesExec.lean}, the {@code .lean} files under {@code lean/AchatesExec/}, and
 * what they import. They import only each other and Lean core, so "what they import" is the toolchain and the Lake files
 * ({@code lean-toolchain}, {@code lakefile.toml}, {@code lake-manifest.json}); {@code RuntimeKeyTest} asks Lean ({@code lake env lean --deps})
 * and fails if a runtime module imports a module outside the runtime. Any change to the runtime moves the key. The text of a file is hashed
 * whole and never read as Lean: no part of a key cuts, tokenizes or searches Lean source.
 *
 * <p>M4-T10 replaces the body, and nothing else should need to change then.
 */
public final class RuntimeKey {
  private RuntimeKey() {}

  /** The files under {@code lean/} outside {@code AchatesExec/} that decide what the runtime computes and how a package builds against it. */
  static final List<String> LEAN_FILES = List.of("lakefile.toml", "lean-toolchain", "lake-manifest.json", "AchatesExec.lean");

  /**
   * SHA-256 of the paths and contents of {@code AchatesExec.lean}, of every {@code .lean} file under {@code AchatesExec/} and of the Lake files.
   *
   * @param lean the Lean library directory ({@code lean/} of the repository)
   */
  public static String of(Path lean) {
    MessageDigest md = sha256();
    try {
      for (String f : LEAN_FILES) {
        add(md, lean, lean.resolve(f));
      }
      Path dir = lean.resolve("AchatesExec");
      if (Files.isDirectory(dir)) {
        // A module under a symbolic link to a directory is read by Lean (the import is resolved by path) and built by Lake: follow links, as for the files above.
        // A link loop is a FileSystemLoopException, an UncheckedIOException here: no key, a miss.
        try (Stream<Path> s = Files.walk(dir, FileVisitOption.FOLLOW_LINKS)) {
          for (Path p : s.filter(Files::isRegularFile).filter(p -> p.toString().endsWith(".lean")).sorted().toList()) {
            add(md, lean, p);
          }
        }
      }
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
    return HexFormat.of().formatHex(md.digest());
  }

  private static void add(MessageDigest md, Path base, Path file) throws IOException {
    md.update(base.relativize(file).toString().getBytes(StandardCharsets.UTF_8));
    md.update((byte) 0);
    if (Files.isRegularFile(file)) {
      md.update(Files.readAllBytes(file));
    } else {
      md.update((byte) 1);   // a file that the layout names and is absent is a different input from an empty one
    }
    md.update((byte) 0);
  }

  private static MessageDigest sha256() {
    try {
      return MessageDigest.getInstance("SHA-256");
    } catch (NoSuchAlgorithmException e) {
      throw new IllegalStateException(e);
    }
  }
}
