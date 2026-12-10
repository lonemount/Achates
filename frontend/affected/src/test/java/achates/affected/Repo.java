package achates.affected;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

/** A scratch git repository for the tests: files are written, committed, and then changed. */
final class Repo {
  final Path root;

  Repo(Path root) throws IOException, InterruptedException {
    this.root = root;
    git("init", "-q", ".");
    git("config", "user.email", "t@example.org");
    git("config", "user.name", "t");
    git("config", "commit.gpgsign", "false");
  }

  void write(String path, String text) throws IOException {
    Path p = root.resolve(path);
    Files.createDirectories(p.getParent());
    Files.writeString(p, text, StandardCharsets.UTF_8);
  }

  String read(String path) throws IOException {
    return Files.readString(root.resolve(path), StandardCharsets.UTF_8);
  }

  /** Replaces {@code from} by {@code to} in a file, which must contain it. */
  void edit(String path, String from, String to) throws IOException {
    String s = read(path);
    if (!s.contains(from)) {
      throw new AssertionError(path + " has no '" + from + "'");
    }
    write(path, s.replace(from, to));
  }

  void commit(String message) throws IOException, InterruptedException {
    git("add", "-A");
    git("commit", "-q", "-m", message);
  }

  Affected since(String rev) throws Git.GitException {
    return Affected.since(root, rev);
  }

  private void git(String... args) throws IOException, InterruptedException {
    List<String> command = new java.util.ArrayList<>(List.of("git"));
    command.addAll(List.of(args));
    Process p = Git.process(root, command).redirectErrorStream(true).start();
    String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
    if (p.waitFor() != 0) {
      throw new IOException(String.join(" ", command) + ": " + out);
    }
  }
}
