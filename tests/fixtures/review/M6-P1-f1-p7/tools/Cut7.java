import achates.jvmrun.JvmRunException;
import achates.jvmrun.JvmRunner;
import achates.verify.MemoCache;
import java.nio.file.Path;
import java.util.List;

/**
 * The round-15 F1 call (its Cut15's shape): p.K2#big([IIII)[I, heap-checked, under a summary that writes no parameter, timeout
 * 60 s, on the store named. run.sh holds this process and kills the worker around it. Prints one line: the result (cached or
 * not, the monitor's findings, workers started) or the runner's error.
 *
 * usage: Cut7 <classes> <store> <n>
 */
public final class Cut7 {
  public static void main(String[] args) throws Exception {
    try (var runner = new JvmRunner(new MemoCache(Path.of(args[1])))) {
      try {
        var r = runner.run(List.of(Path.of(args[0])), null, "p.K2#big([IIII)[I", List.of(),
            List.of("{\"v\":\"achates-value/0.1\",\"args\":[[0]," + args[2] + ",10,1]}"), 60_000, true);
        System.out.println("RESULT cached=" + r.cached() + " findings=" + r.violations() + " workers=" + runner.workersStarted()
            + " length=" + r.lines().getFirst().length());
      } catch (JvmRunException e) {
        String m = e.getMessage().replace("\n", "\\n");
        System.out.println("ERROR " + (m.length() > 160 ? m.substring(0, 160) + "..." : m) + " workers=" + runner.workersStarted());
      }
    }
  }
}
