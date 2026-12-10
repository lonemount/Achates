package achates.adapt;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.CodingErrorAction;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.stream.Stream;

/** A checkout of the upstream tree: its root, the commit it is at, and reads that cannot leave it (a symbolic link may point to a license file, not out of the tree). */
final class Upstream {
  final Path root;

  Upstream(Path root) throws IOException {
    this.root = root.toRealPath();
  }

  /** The commit the checkout is at ({@code git rev-parse HEAD}), or an {@link IOException} when it cannot be read. */
  String commit() throws IOException {
    Process p = new ProcessBuilder("git", "-C", root.toString(), "rev-parse", "HEAD").redirectErrorStream(true).start();
    String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8).strip();
    try {
      if (!p.waitFor(30, TimeUnit.SECONDS)) {
        p.destroyForcibly();
        throw new IOException("git rev-parse HEAD in " + root + " did not end");
      }
    } catch (InterruptedException e) {
      Thread.currentThread().interrupt();
      throw new IOException(e);
    }
    if (p.exitValue() != 0 || !out.matches("[0-9a-f]{40}")) {
      throw new IOException(root + " is not a git checkout (git rev-parse HEAD: " + out + ")");
    }
    return out;
  }


  private Map<String, List<Path>> treeDirectories;

  /** Paths in the commit, grouped by immediate parent; absent sparse-checkout texts still require readings. */
  List<Path> committedFiles(Path directory) throws IOException {
    if (treeDirectories == null) {
      treeDirectories = new HashMap<>();
      List<String> paths = tree();
      if (paths != null) {
        for (String file : paths) {
          int slash = file.lastIndexOf('/');
          String parent = slash < 0 ? "" : file.substring(0, slash);
          treeDirectories.computeIfAbsent(parent, ignored -> new ArrayList<>()).add(root.resolve(file));
        }
      }
    }
    return treeDirectories.getOrDefault(rel(directory), List.of());
  }

  boolean holdsFile(String path) throws IOException {
    Path file = root.resolve(path);
    return committedFiles(file.getParent()).contains(file);
  }

  /** The files of the commit's tree when {@code root} is the top of a git checkout; null otherwise. */
  private List<String> tree() throws IOException {
    String top = git("rev-parse", "--show-toplevel");
    if (top == null || !Path.of(top.strip()).toRealPath().equals(root)) {
      return null;
    }
    String out = git("ls-tree", "-r", "--name-only", "-z", "HEAD");
    if (out == null) {
      return null;
    }
    List<String> files = new ArrayList<>();
    for (String f : out.split("\0")) {
      if (!f.isEmpty()) {
        files.add(f);
      }
    }
    return files;
  }

  private String git(String... args) throws IOException {
    List<String> cmd = new ArrayList<>(List.of("git", "-C", root.toString()));
    cmd.addAll(List.of(args));
    Process p = new ProcessBuilder(cmd).redirectError(ProcessBuilder.Redirect.DISCARD).start();
    String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
    try {
      if (!p.waitFor(120, TimeUnit.SECONDS)) {
        p.destroyForcibly();
        throw new IOException("git " + String.join(" ", args) + " in " + root + " did not end");
      }
    } catch (InterruptedException e) {
      Thread.currentThread().interrupt();
      throw new IOException(e);
    }
    return p.exitValue() == 0 ? out : null;
  }

  /** The path relative to the root, with {@code /}. */
  String rel(Path p) {
    return root.relativize(p.toAbsolutePath().normalize()).toString().replace('\\', '/');
  }

  /** The bytes of a file; a link is followed, and a link that leaves the tree is an error. */
  byte[] read(Path file) throws IOException {
    Path real = file.toRealPath();
    if (!real.startsWith(root)) {
      throw new IOException(rel(file) + " is a link to a file outside the upstream tree");
    }
    return Files.readAllBytes(real);
  }

  /** The text of a file, or null when it is not valid UTF-8. */
  String readText(Path file) throws IOException {
    try {
      return StandardCharsets.UTF_8.newDecoder().onMalformedInput(CodingErrorAction.REPORT).onUnmappableCharacter(CodingErrorAction.REPORT)
          .decode(ByteBuffer.wrap(read(file))).toString();
    } catch (CharacterCodingException e) {
      return null;
    }
  }

  /** The directories from the root down to {@code dir}, the root first. */
  List<Path> chain(Path dir) {
    List<Path> out = new ArrayList<>();
    for (Path d = dir.toAbsolutePath().normalize(); d != null && d.startsWith(root); d = d.getParent()) {
      out.add(0, d);
    }
    return out;
  }

  /** The regular files (or links to them) of a directory, sorted by name, that satisfy the test on the file name. */
  List<Path> files(Path dir, java.util.function.Predicate<String> name) throws IOException {
    try (Stream<Path> s = Files.list(dir)) {
      return s.filter(p -> (Files.isRegularFile(p) || Files.isSymbolicLink(p)) && name.test(p.getFileName().toString())).sorted().toList();
    }
  }
}
