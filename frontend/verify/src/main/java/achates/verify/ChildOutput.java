package achates.verify;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.function.BiPredicate;

/** One whole child record, accepted only with its own closing line, LF, and exit status (M6-P1-f1, R2). */
public final class ChildOutput {
  private ChildOutput() {}

  /** Build output is a diagnostic, not a record; its caller decides from the status alone. */
  public record Diagnostic(String text, int status) {}

  public static Diagnostic drain(Process process) throws IOException, InterruptedException {
    String output = new String(process.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
    return new Diagnostic(output, process.waitFor());
  }

  /** Drain before waiting so an output larger than a pipe cannot deadlock its producer. */
  public static String read(Process process, List<String> command, BiPredicate<Integer, String> closing)
      throws IOException, InterruptedException {
    Diagnostic result = drain(process);
    String output = result.text();
    int status = result.status();
    int last = output.lastIndexOf('\n', output.length() - 2);
    String finalLine = output.endsWith("\n") ? output.substring(last + 1, output.length() - 1) : "";
    if (!output.endsWith("\n") || !closing.test(status, finalLine)) {
      String first = output.lines().findFirst().orElse("");   // a refusal of the Lake route is its one line (M8-T5s)
      throw new IOException(String.join(" ", command) + " failed (exit " + status + "): incomplete or invalid closing record"
          + (first.isBlank() ? "" : ": " + (first.length() > 300 ? first.substring(0, 300) + "..." : first)));
    }
    return output;
  }
}
