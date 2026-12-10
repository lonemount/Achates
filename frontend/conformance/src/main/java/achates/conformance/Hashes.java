package achates.conformance;

import achates.verify.RuntimeKey;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HexFormat;
import java.util.List;
import java.util.stream.Stream;

/** Content hashes of what a conformance result depends on besides the case file (PLAN §10.3). */
public final class Hashes {
  private Hashes() {}

  /**
   * SHA-256 of what the model side of a conformance result reads of {@code root/lean}: the runtime ({@link RuntimeKey}) and the whole runner,
   * every {@code .lean} file of {@code lean/Conformance/}. The text is hashed, never read as Lean.
   */
  static String leanSources(Path root) {
    Path lean = root.resolve("lean");
    MessageDigest md = sha256();
    md.update(RuntimeKey.of(lean).getBytes(StandardCharsets.UTF_8));
    try {
      Path dir = lean.resolve("Conformance");
      if (Files.isDirectory(dir)) {
        try (Stream<Path> s = Files.walk(dir)) {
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

  /** SHA-256 of the code that {@code classes} were loaded from: a jar, or every class file of a directory. */
  public static String code(Class<?>... classes) {
    MessageDigest md = sha256();
    try {
      for (Class<?> c : classes) {
        Path location = Path.of(c.getProtectionDomain().getCodeSource().getLocation().toURI());
        if (Files.isDirectory(location)) {
          try (Stream<Path> s = Files.walk(location)) {
            for (Path p : s.filter(Files::isRegularFile).sorted().toList()) {
              add(md, location, p);
            }
          }
        } else if (location.getFileName().toString().endsWith(".jar")) {
          md.update(jarContents(location).getBytes(StandardCharsets.UTF_8));
        } else {
          md.update(location.getFileName().toString().getBytes(StandardCharsets.UTF_8));
          md.update(Files.readAllBytes(location));
        }
      }
    } catch (IOException | java.net.URISyntaxException e) {
      throw new IllegalStateException(e);
    }
    return HexFormat.of().formatHex(md.digest());
  }

  /**
   * The jar's name and, sorted by name, each entry's name and uncompressed bytes: not the bytes of the file, which hold the time each entry was written
   * and so change with every build of the same sources (a result kept under the code of a jar must not be lost to a rebuild, or kept apart in each worktree).
   */
  static String jarContents(Path jar) throws IOException {
    MessageDigest md = sha256();
    md.update(jar.getFileName().toString().getBytes(StandardCharsets.UTF_8));
    try (java.util.zip.ZipFile zip = new java.util.zip.ZipFile(jar.toFile())) {
      List<? extends java.util.zip.ZipEntry> entries = java.util.Collections.list(zip.entries()).stream()
          .filter(e -> !e.isDirectory()).sorted(java.util.Comparator.comparing(java.util.zip.ZipEntry::getName)).toList();
      for (java.util.zip.ZipEntry e : entries) {
        md.update((byte) 0);
        md.update(e.getName().getBytes(StandardCharsets.UTF_8));
        md.update((byte) 0);
        try (java.io.InputStream in = zip.getInputStream(e)) {
          md.update(in.readAllBytes());
        }
      }
    }
    return HexFormat.of().formatHex(md.digest());
  }

  /** SHA-256 of the lines, in order. */
  public static String lines(List<String> lines) {
    MessageDigest md = sha256();
    for (String l : lines) {
      md.update(l.getBytes(StandardCharsets.UTF_8));
      md.update((byte) '\n');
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
