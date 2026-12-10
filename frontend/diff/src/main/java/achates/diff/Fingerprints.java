package achates.diff;

import achates.verify.ChildOutput;
import achates.verify.LakeRoute;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HexFormat;
import java.util.List;

/** What a differential result depends on besides the classes, the generated Lean, the runtime ({@link achates.verify.RuntimeKey}) and the inputs (PLAN §10.3, D8). */
public final class Fingerprints {
  private Fingerprints() {}

  /** The identity of the Lean toolchain: {@code lean/lean-toolchain} and what {@code lake --version} says in {@code lean/}. */
  public static String leanIdentity(Path root) {
    Path lean = root.resolve("lean");
    String toolchain;
    try {
      toolchain = Files.readString(lean.resolve("lean-toolchain"), StandardCharsets.UTF_8).strip();
    } catch (IOException e) {
      throw new UncheckedIOException("cannot read lean/lean-toolchain under " + root, e);
    }
    return toolchain + "; " + capture(lean, "--version").strip();
  }

  /** The tool JVM's checked image, before extraction or store access (M6-P1-f1 part 4). */
  public static String jdkIdentity() {
    return achates.verify.JdkImage.checkedTool();
  }

  /** The evidence JDK's image, checked before any evidence result is read or stored. */
  public static String evidenceJdkIdentity() {
    return achates.verify.JdkImage.checked();
  }

  /** SHA-256 of the given texts, in order, each with its length. */
  public static String hashOf(List<String> texts) {
    MessageDigest md = sha256();
    for (String t : texts) {
      byte[] b = t.getBytes(StandardCharsets.UTF_8);
      md.update((b.length + ":").getBytes(StandardCharsets.UTF_8));
      md.update(b);
    }
    return HexFormat.of().formatHex(md.digest());
  }

  /**
   * {@code lake <args>} in {@code lean}, by the Lake route (M8-T5s): the script checks the checkout whose {@code lean/} Lake reads ({@link LakeRoute#rootOf}: the
   * parent of its real path) before Lake starts.
   */
  private static String capture(Path lean, String... args) {
    List<String> command = List.of();
    try {
      command = LakeRoute.command(LakeRoute.rootOf(lean), lean, args);
      Process p = new ProcessBuilder(command).redirectErrorStream(true).start();
      return ChildOutput.read(p, command, (status, last) -> status == 0 && !last.isBlank());
    } catch (IOException e) {
      String shown = command.isEmpty() ? "the Lake route (" + String.join(" ", args) + ")" : String.join(" ", command);
      throw new UncheckedIOException("cannot run " + shown + ": " + e.getMessage(), e);
    } catch (InterruptedException e) {
      Thread.currentThread().interrupt();
      throw new IllegalStateException(e);
    }
  }

  private static MessageDigest sha256() {
    try {
      return MessageDigest.getInstance("SHA-256");
    } catch (NoSuchAlgorithmException e) {
      throw new IllegalStateException(e);
    }
  }
}
