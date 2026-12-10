package achates.affected;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.TreeSet;

/** The few questions {@code achates affected} asks git: which files differ from a revision, and what a file said there. */
public final class Git {
  private final Path root;

  public Git(Path root) {
    this.root = root;
  }

  /**
   * A git process in the root. The variables git sets for a hook ({@code GIT_DIR}, {@code GIT_INDEX_FILE}, {@code GIT_WORK_TREE}, ...) are
   * removed, so the answer is for the repository that contains the root and does not depend on who started the command: a pre-commit hook
   * sees the same as a shell.
   */
  static ProcessBuilder process(Path root, List<String> command) {
    ProcessBuilder pb = new ProcessBuilder(command).directory(root.toFile());
    pb.environment().keySet().removeIf(k -> k.startsWith("GIT_") && !k.startsWith("GIT_CONFIG"));
    return pb;
  }

  /** Thrown when git cannot answer: no repository, or a revision that does not name a commit. */
  public static final class GitException extends Exception {
    private static final long serialVersionUID = 1L;

    GitException(String message) {
      super(message);
    }
  }

  /**
   * The paths, relative to the root of the repository and with {@code /}, that differ between {@code rev} and the working tree: tracked
   * files that were added, changed or deleted (a rename is its old and its new path), and untracked files that git does not ignore.
   */
  public Set<String> changedSince(String rev) throws GitException {
    String commit = run(List.of("rev-parse", "--verify", "--quiet", rev + "^{commit}"), true).strip();
    if (commit.isEmpty()) {
      throw new GitException("'" + rev + "' is not a commit");
    }
    Set<String> out = new TreeSet<>();
    addAll(out, run(List.of("diff", "--name-only", "-z", "--no-renames", "--no-ext-diff", commit, "--"), false));
    addAll(out, run(List.of("ls-files", "-z", "--others", "--exclude-standard"), false));
    return out;
  }

  /**
   * The content of {@code path} at {@code rev}, or empty when the file did not exist there. The answers come from one {@code git cat-file --batch} process that
   * stays open: a selection over every unit of the tree asks for thousands of golden files (a process each was most of the seconds of its run). When that process
   * cannot answer, one {@code git show} does.
   */
  public synchronized Optional<String> show(String rev, String path) {
    Optional<Optional<String>> batched = batchShow(rev + ":" + path);
    if (batched.isPresent()) {
      return batched.get();
    }
    try {
      Process p = process(root, List.of("git", "show", rev + ":" + path)).redirectError(ProcessBuilder.Redirect.DISCARD).start();
      byte[] bytes = p.getInputStream().readAllBytes();
      return p.waitFor() == 0 ? Optional.of(new String(bytes, StandardCharsets.UTF_8)) : Optional.empty();
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    } catch (InterruptedException e) {
      Thread.currentThread().interrupt();
      throw new IllegalStateException(e);
    }
  }

  private static final Set<Process> LIVE = Collections.newSetFromMap(new IdentityHashMap<>());

  static {
    Runtime.getRuntime().addShutdownHook(new Thread(() -> {
      synchronized (LIVE) {
        LIVE.forEach(Process::destroy);
      }
    }));
  }

  private Process batch;
  private OutputStream batchIn;
  private InputStream batchOut;
  private boolean batchBroken;

  /**
   * One question to the batch process: {@code Optional.of(answer)} when it answered with a file or said the object is missing, empty when it could not (the
   * caller asks {@code git show}). A process that fails is not started again.
   */
  private Optional<Optional<String>> batchShow(String name) {
    if (batchBroken || name.indexOf('\n') >= 0) {
      return Optional.empty();
    }
    try {
      if (batch == null) {
        batch = process(root, List.of("git", "cat-file", "--batch")).redirectError(ProcessBuilder.Redirect.DISCARD).start();
        synchronized (LIVE) {
          LIVE.add(batch);
        }
        batchIn = new BufferedOutputStream(batch.getOutputStream());
        batchOut = new BufferedInputStream(batch.getInputStream());
      }
      batchIn.write((name + "\n").getBytes(StandardCharsets.UTF_8));
      batchIn.flush();
      StringBuilder header = new StringBuilder();
      for (int c = batchOut.read(); c != '\n'; c = batchOut.read()) {
        if (c < 0) {
          throw new IOException("git cat-file ended");
        }
        header.append((char) c);
      }
      String[] fields = header.toString().split(" ");
      if (fields.length == 3 && fields[2].chars().allMatch(Character::isDigit)) {
        byte[] bytes = batchOut.readNBytes(Math.toIntExact(Long.parseLong(fields[2])));
        if (batchOut.read() != '\n') {
          throw new IOException("git cat-file answered out of step");
        }
        return fields[1].equals("blob") ? Optional.of(Optional.of(new String(bytes, StandardCharsets.UTF_8))) : Optional.empty();
      }
      return header.toString().endsWith(" missing") ? Optional.of(Optional.empty()) : Optional.empty();
    } catch (IOException | RuntimeException e) {
      close();
      batchBroken = true;
      return Optional.empty();
    }
  }

  /** Ends the process that answers {@link #show}; a later {@code show} starts another (one that failed is not started again: {@code git show} answers). */
  public synchronized void close() {
    if (batch != null) {
      batch.destroy();
      synchronized (LIVE) {
        LIVE.remove(batch);
      }
      batch = null;
    }
  }

  /** The files under {@code dir} at {@code rev}, relative to the root of the repository. */
  public List<String> list(String rev, String dir) throws GitException {
    List<String> out = new ArrayList<>();
    addAll(out, run(List.of("ls-tree", "-r", "--name-only", "-z", rev, "--", dir), true));
    return out;
  }

  private static void addAll(java.util.Collection<String> to, String zSeparated) {
    for (String s : zSeparated.split("\0")) {
      if (!s.isEmpty()) {
        to.add(s);
      }
    }
  }

  private String run(List<String> args, boolean failureIsEmpty) throws GitException {
    List<String> command = new ArrayList<>();
    command.add("git");
    command.addAll(args);
    try {
      Process p = process(root, command).redirectError(ProcessBuilder.Redirect.DISCARD).start();
      String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
      int rc = p.waitFor();
      if (rc != 0 && !failureIsEmpty) {
        throw new GitException("`" + String.join(" ", command) + "` failed (exit " + rc + ") in " + root);
      }
      return rc == 0 ? out : "";
    } catch (IOException e) {
      throw new GitException("cannot run git in " + root + ": " + e.getMessage());
    } catch (InterruptedException e) {
      Thread.currentThread().interrupt();
      throw new IllegalStateException(e);
    }
  }
}
