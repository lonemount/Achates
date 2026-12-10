package achates.cli;

import achates.conformance.Harness;
import achates.conformance.OpResult;
import achates.verify.MemoCache;
import achates.verify.Profile;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.PosixFilePermissions;
import java.util.List;

/**
 * M12-T7m's review driver, the command's side: what {@code achates conformance} reports, and what its hidden
 * {@code --mutation-rows} records say, for a vector run that timed out and for the real runner's failure on the bad vector.
 *
 * <p>Usage: {@code Cli7m <repo root> <scratch dir>}. Exit 0 when every check holds; one line a check.
 */
public final class Cli7m {
  private Cli7m() {}

  static final String BAD_VECTOR =
      "{\"name\":\"bad\",\"dir\":\"in\",\"sig\":\"(I)I\",\"line\":\"{\\\"v\\\":\\\"achates-value/0.1\\\",\\\"args\\\":[0]}\",\"canonical\":\"{}\"}\n";

  record Shown(int exit, String out, String err, String rows) {}

  static Shown report(OpResult r, boolean mutationRows) {
    ConformanceCommand command = new ConformanceCommand();
    command.mutationRows = mutationRows;
    StringWriter out = new StringWriter();
    StringWriter err = new StringWriter();
    StringWriter rows = new StringWriter();
    PrintWriter o = new PrintWriter(out);
    PrintWriter e = new PrintWriter(err);
    PrintWriter w = new PrintWriter(rows);
    MutationRows.conformance(List.of(r), w);
    int exit = command.report(List.of(r), Profile.SMOKE, o, e);
    o.flush();
    e.flush();
    w.flush();
    return new Shown(exit, out.toString(), err.toString(), rows.toString());
  }

  static Path root(Path repo, Path scratch, String name) throws Exception {
    Path tmp = Files.createDirectories(scratch.resolve(name));
    Files.createSymbolicLink(tmp.resolve("lean"), repo.resolve("lean"));
    Files.createDirectories(tmp.resolve("tests/values"));
    Files.writeString(tmp.resolve(Harness.VECTOR_FILE), BAD_VECTOR);
    return tmp;
  }

  public static void main(String[] args) throws Exception {
    Path repo = Path.of(args[0]).toAbsolutePath().normalize();
    Path scratch = Path.of(args[1]).toAbsolutePath().normalize();
    Path java = Path.of(System.getProperty("java.home"));
    int failures = 0;

    // a run that timed out: one process that sleeps, a limit of 300 ms
    Path a = root(repo, scratch, "cli-timeout");
    Path sleeper = Files.writeString(a.resolve("runner"), "#!/bin/bash\nexec sleep 60\n");
    Files.setPosixFilePermissions(sleeper, PosixFilePermissions.fromString("rwx------"));
    OpResult timeout = new Harness(new Harness.Config(a, a, java, Profile.SMOKE, 7, new MemoCache(a.resolve("results")), 0, 300, 1,
        sleeper, List.of())).runVectors();
    Shown t = report(timeout, true);
    String close = t.out().lines().reduce((x, y) -> y).orElse("");
    String wrong = "";
    if (t.exit() != 1) wrong += "exit " + t.exit() + "; ";
    if (!t.out().lines().anyMatch(l -> l.matches("value-vectors +error .*"))) wrong += "no 'value-vectors error' row; ";
    if (!t.out().contains("1 operation(s) run, 1 failed")) wrong += "not counted as failed; ";
    if (!(t.err().contains("value-vectors: runner timeout") && t.err().contains("a timeout is never a pass"))) wrong += "stderr '" + t.err().strip() + "'; ";
    if (!close.startsWith("mutation-close\tconformance\terror\t1\t1\t0\t0\t1\t")) wrong += "closing record '" + close + "'; ";
    if (!t.rows().startsWith("mutation-result\tvalue-vectors\t\t0\t-1\terror\terror")) wrong += "result record '" + t.rows().strip() + "'; ";
    if (!report(timeout, false).out().lines().noneMatch(l -> l.startsWith("mutation-"))) wrong += "a mutation record without the option; ";
    failures += wrong.isEmpty() ? 0 : 1;
    System.out.println(wrong.isEmpty()
        ? "ok cli-timeout-is-the-harness's: exit 1, row error, the note and D13's line on stderr, closing record error (0 fail, 1 error): never a catch"
        : "FAIL cli-timeout-is-the-harness's: " + wrong);

    // the real runner's failure on the bad vector
    Path b = root(repo, scratch, "cli-verdict");
    OpResult verdict = new Harness(new Harness.Config(b, b, java, Profile.SMOKE, 7, new MemoCache(b.resolve("results")), 2000, 10_000, 1,
        repo.resolve("lean/.lake/build/bin/conformance"), List.of())).runVectors();
    Shown v = report(verdict, true);
    close = v.out().lines().reduce((x, y) -> y).orElse("");
    wrong = "";
    if (v.exit() != 1) wrong += "exit " + v.exit() + "; ";
    if (!v.out().lines().anyMatch(l -> l.matches("value-vectors +fail +1 +2 +0 .*"))) wrong += "no 'value-vectors fail 1 2 0' row; ";
    if (!close.startsWith("mutation-close\tconformance\tfail\t1\t1\t0\t1\t0\t")) wrong += "closing record '" + close + "'; ";
    if (!v.rows().startsWith("mutation-result\tvalue-vectors\t\t1\t0\t")) wrong += "result record '" + v.rows().strip() + "'; ";
    if (v.err().contains("timeout")) wrong += "stderr names a timeout; ";
    failures += wrong.isEmpty() ? 0 : 1;
    System.out.println(wrong.isEmpty()
        ? "ok cli-verdict-is-the-code's: exit 1, row fail with 2 mismatches of 1 vector, closing record fail (1 fail, 0 error)"
        : "FAIL cli-verdict-is-the-code's: " + wrong);
    System.exit(failures == 0 ? 0 : 1);
  }
}
