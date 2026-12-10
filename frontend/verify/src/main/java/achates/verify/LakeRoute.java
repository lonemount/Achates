package achates.verify;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;

/**
 * The one Java place that builds a Lake command line (M8-T5s; decision "M8-T5b", round 9, item 96): every Lake or Lean command of the Java code is
 * {@code <root>/scripts/lake.sh --root <root> -C <dir> <lake arguments>}, which checks the checkout {@code root} before Lake starts
 * ({@code scripts/lake.sh}, "THE CHECK") and then runs {@code lake} in {@code dir}. No other method of this class starts a process; the callers do.
 *
 * <p>The directory Lake reads and the directory the check reads are one tree: {@link #rootOf} takes the parent of the real path of the {@code lean/}
 * directory a run reads, and refuses a real path that is not a directory named {@code lean}. A Lean directory whose real path a Lake configuration
 * names ({@link #checkedLeanDir}) has only printable ASCII in it, without a quote or a backslash, so that the JVM, the shell and TOML name one directory
 * without an escape (the rule {@code frontend/emit}'s {@code LeanScratch} applies to its scratch packages).
 */
public final class LakeRoute {
  private LakeRoute() {}

  /** The script of a checkout, relative to its root. */
  private static final String SCRIPT = "scripts/lake.sh";

  /**
   * The command line that runs Lake with {@code args} in {@code dir}, after the check of the checkout {@code root}: absolute paths, as the caller gave them
   * (never {@link Path#normalize}: a {@code ..} after a link is the kernel's to resolve, as the script and Lake resolve it).
   *
   * @throws IOException naming the script, before any process starts, when {@code <root>/scripts/lake.sh} is no regular file (links followed)
   */
  public static List<String> command(Path root, Path dir, String... args) throws IOException {
    Path script = root.toAbsolutePath().resolve(SCRIPT);
    if (!Files.isRegularFile(script)) {
      throw new IOException("the Lake route " + script + " is not a regular file: no checkout to check at " + root);
    }
    List<String> command = new ArrayList<>(List.of(script.toString(), "--root", root.toAbsolutePath().toString(), "-C", dir.toAbsolutePath().toString()));
    command.addAll(List.of(args));
    return List.copyOf(command);
  }

  /**
   * The checkout whose {@code lean/} a run reads: the parent of the real path of {@code leanDir}. The real path, not the text: a test's {@code tmp/lean}
   * may be a link to the checkout's {@code lean/}, which is what Lake reads, so it is what the check must read.
   *
   * @throws IOException when {@code leanDir} does not exist, its real path is not a printable-ASCII path ({@link #checkedLeanDir}) or its last name is
   *     not {@code lean} (Lake would read one directory and the check another)
   */
  public static Path rootOf(Path leanDir) throws IOException {
    Path real = checkedLeanDir(leanDir);
    Path name = real.getFileName();
    if (name == null || !name.toString().equals("lean") || real.getParent() == null) {
      throw new IOException("the Lake route needs a Lean directory whose real path ends in lean: " + printable(leanDir.toString())
          + " resolves to " + printable(real.toString()));
    }
    return real.getParent();
  }

  /**
   * The real path of {@code leanDir}, which a Lake configuration may name as it is (a TOML basic string needs no escape): every character is in
   * U+0020 to U+007E, and none is a {@code "} or a {@code \}.
   *
   * @throws IOException naming the directory, its real path and the first character that is not allowed, before any Lake process starts
   */
  public static Path checkedLeanDir(Path leanDir) throws IOException {
    Path real = leanDir.toRealPath();
    String text = real.toString();
    for (int i = 0; i < text.length(); i++) {
      char c = text.charAt(i);
      if (c < 0x20 || c > 0x7e || c == '"' || c == '\\') {
        throw new IOException("the Lake route needs a Lean directory whose real path is printable ASCII without a quote or a backslash: " + printable(leanDir.toString())
            + " resolves to " + printable(text) + ", whose character " + (i + 1) + " is U+" + String.format("%04X", (int) c));
      }
    }
    return real;
  }

  /** The text with each character outside U+0020 to U+007E, and each backslash, as a Unicode escape: a message names the path without printing it raw. */
  private static String printable(String text) {
    StringBuilder out = new StringBuilder();
    for (int i = 0; i < text.length(); i++) {
      char c = text.charAt(i);
      if (c < 0x20 || c > 0x7e || c == '\\') {
        out.append(String.format("\\u%04X", (int) c));
      } else {
        out.append(c);
      }
    }
    return out.toString();
  }
}
