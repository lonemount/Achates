// Reviewer step 0 of M5-mutdeep-f2, round 5: a helper of probes5.sh, not a fixture. It reads the output (both streams, merged, as
// RunCatalog's `run` reads them) and the exit of one `achates diff` and prints what main's RunCatalog gives for it (mutation/RunCatalog.java,
// compiled beside it into the unnamed package), and what f5's item (i) and round 5's MC7 would give:
//   - one(), the `diff:` suite of a replace-def or runtime entry (lines `if (r.exit == 1) { ... "caught"`): exit 1 is `caught`;
//   - judge(), a rewrite entry, with a report that matched one place (`rewrite=... places=1`);
//   - judgePatch(), a java-patch entry whose dump changed one part;
//   - howCaught(), the detection;
//   - f5 (i): exit 1 counts toward a catch with the summary line and something failed (p below n); f5 (iii): a catch whose output has a
//     pack's L2 message is a harness error in one() and judgePatch (the decision names those two; judge keeps its reading);
//   - MC7 with MC6: a pack's L2 (here: Lake's "exited with code" line) ends the command with exit 2, else the closing line `diff` would write
//     (fail with exit 1 and n units when the run's Report.passed is false), and the table's reading.
//
//   java -cp <RunCatalog classes>:<this class> Judge5 <merged output file> <exit>
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class Judge5 {
  public static void main(String[] a) throws Exception {
    String out = Files.readString(Path.of(a[0]));
    int exit = Integer.parseInt(a[1]);
    RunCatalog.Result r = new RunCatalog.Result(exit, out);
    RunCatalog.Suite su = new RunCatalog.Suite("diff", "smoke");
    RunCatalog.Mutant rewrite = new RunCatalog.Mutant("probe-rw", "emit", "", "ir-rewrite", "", "", "diff:smoke", "swap-arms");
    RunCatalog.Mutant patch = new RunCatalog.Mutant("probe-jp", "lift", "", "java-patch", "", "", "diff:smoke", null);
    Matcher x = Pattern.compile("(\\d+) method\\(s\\) in (\\d+) unit\\(s\\): (\\d+) pass, (\\d+) fail, (\\d+) not modeled, (\\d+) error\\(s\\)").matcher(out);
    long n = -1;
    long p = -1;
    String summary = "none";
    while (x.find()) {
      n = Long.parseLong(x.group(1));
      p = Long.parseLong(x.group(3));
      summary = x.group();
    }
    String one = exit == 0 ? "survived (this suite passes)" : exit == 1 ? "caught" : "harness error";
    String f5 = exit == 1 ? (n >= 1 && p < n ? "caught" : "harness error") : exit == 0 ? (n >= 1 && p == n ? "passes" : "harness error") : "harness error";
    boolean l2 = out.contains("exited with code");
    String close = l2 ? "failed (MC6: the pack's L2), exit 2" : exit == 0 ? "pass" : exit == 1 ? "fail" : "(none: exit " + exit + ")";
    String mc7 = l2 ? "harness error" : exit == 1 && n >= 1 ? "caught (one() has no further reading)" : exit == 0 && n >= 1 ? "passes" : "harness error";
    String judged = RunCatalog.judge(new RunCatalog.Mutant("probe-rw", "emit", "", "ir-rewrite", "", "", "diff:smoke", "swap-arms"), su, r,
        new RunCatalog.Matched("swap-arms", 1, 1, 1, 0), 0).status();
    if (l2 && f5.equals("caught")) f5 = "harness error (iii); judge, not named in (iii): " + judged;
    System.out.println("  exit " + exit + "; summary: " + summary + "; detection (howCaught): " + RunCatalog.howCaught(su, out));
    System.out.println("  main today, one()'s diff (replace-def or runtime): " + one + "; judge (a rewrite that matched one place): "
        + RunCatalog.judge(rewrite, su, r, new RunCatalog.Matched("swap-arms", 1, 1, 1, 0), 0).status()
        + "; judgePatch (a java patch, one part changed): " + RunCatalog.judgePatch(patch, List.of(su), List.of(r), 1, 0).status());
    System.out.println("  f5, one()'s diff: " + f5 + "; MC7: diff's closing line `" + close + "` with " + n + " unit(s), one(): " + mc7);
  }
}
