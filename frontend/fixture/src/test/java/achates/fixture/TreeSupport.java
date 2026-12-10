package achates.fixture;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.net.URISyntaxException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.stream.Stream;

/** The fixture-shaped tree under the test resources (never tests/fixtures: builders may not write fixtures), copied to a scratch root. */
final class TreeSupport {
  private TreeSupport() {}

  static Path copyTree(Path into) {
    try {
      Path src = Path.of(TreeSupport.class.getResource("/tree").toURI());
      try (Stream<Path> s = Files.walk(src)) {
        for (Path p : s.toList()) {
          Path to = into.resolve(src.relativize(p).toString());
          if (Files.isDirectory(p)) {
            Files.createDirectories(to);
          } else {
            Files.copy(p, to, java.nio.file.StandardCopyOption.REPLACE_EXISTING);
          }
        }
      }
      return into;
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    } catch (URISyntaxException e) {
      throw new IllegalStateException(e);
    }
  }

  static Path file(Path root, String key) {
    return root.resolve(FixtureSet.DIRECTORY).resolve(key);
  }

  static void write(Path root, String key, String text) {
    try {
      Path f = file(root, key);
      Files.createDirectories(f.getParent());
      Files.writeString(f, text);
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  static String read(Path root, String key) {
    try {
      return Files.readString(file(root, key));
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  /** Replaces {@code from} by {@code to} in the file; fails if {@code from} does not occur. */
  static void edit(Path root, String key, String from, String to) {
    String t = read(root, key);
    if (!t.contains(from)) {
      throw new AssertionError(key + " has no '" + from + "'");
    }
    write(root, key, t.replace(from, to));
  }

  static List<String> rules(List<FixtureError> errors) {
    return errors.stream().map(FixtureError::rule).toList();
  }
}
