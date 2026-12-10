package achates.conformance;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.tools.ToolProvider;

/**
 * M6-flake4-f1's plant (docs/reviews/M6-flake4-f1.md; not run by run.sh): Batch7's batch for a mode, n times, the same
 * call (BatchProcess.runJvm over Harness.jvmCommand for iadd). For each run it prints the rows, where the diagnostics
 * window (Result.stderr(), the runner's last 2,000 characters) holds the dump's "JNI global refs:" (Batch7's string since
 * M6-flake4-f1) and the last "java.lang.Thread.State" (its string before), the characters from "JNI global refs:" to
 * the window's end, and the 1-minute load. A string's margin is its offset in the window: what more could be written after
 * it before it falls out. Each window is kept as <scratch>/window-<mode>-<run>.txt. Mode "plain" is the control: no
 * SIGQUIT, so no dump and neither string; mode "sigquit-deep" is the failure of the string named before, made without
 * load.
 *
 * usage: Margin7 <scratch> <mode> <n>
 */
public final class Margin7 {
  private static final Pattern OK = Pattern.compile("\"ok\":(-?[0-9]+)");

  public static void main(String[] args) throws Exception {
    Path scratch = Path.of(args[0]);
    String mode = args[1];
    int n = Integer.parseInt(args[2]);
    Path src = Files.createDirectories(scratch.resolve("src-" + mode));
    Path classes = Files.createDirectories(scratch.resolve("classes-" + mode));
    Path file = Files.writeString(src.resolve("Conf.java"), """
        public class Conf {
          public static int run(int a, int b) throws Exception {
            %s
            return a + b;
          }
          public static void warm() { }
        }
        """.formatted(Batch7.plant(mode)));
    if (ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-nowarn", "-d", classes.toString(), file.toString()) != 0)
      throw new IllegalStateException("javac Conf.java for " + mode);
    Op op = Ops.find("iadd").orElseThrow();
    List<String> inputs = new ArrayList<>();
    for (int k = 1; k <= 5; k++) inputs.add("{\"v\":\"achates-value/0.1\",\"args\":[" + k + "," + k + "]}");
    var command = Harness.jvmCommand(Path.of(System.getProperty("java.home")), op, classes, false);
    int newHeld = 0, oldHeld = 0, rowsRight = 0;
    for (int i = 1; i <= n; i++) {
      String loadBefore = Files.readString(Path.of("/proc/loadavg")).split(" ")[0];
      var r = BatchProcess.runJvm(command, null, inputs, 20_000, 30_000, BatchProcess.MAX_FAILURES, BatchProcess.NO_ADDRESS_SPACE_LIMIT);
      String loadAfter = Files.readString(Path.of("/proc/loadavg")).split(" ")[0];
      boolean rows = r.lines().size() == inputs.size() && r.timeouts() == 0 && r.notRun() == 0 && r.crashes() == 0;
      for (int k = 0; rows && k < r.lines().size(); k++) {
        Matcher m = OK.matcher(r.lines().get(k));
        rows = m.find() && m.group(1).equals(Integer.toString(2 * (k + 1)));
      }
      String w = r.stderr();
      Files.writeString(scratch.resolve("window-" + mode + "-" + i + ".txt"), w);
      int jni = w.indexOf("JNI global refs:");
      int state = w.lastIndexOf("java.lang.Thread.State");
      if (rows) rowsRight++;
      if (jni >= 0) newHeld++;
      if (state >= 0) oldHeld++;
      String head = w.substring(0, Math.min(24, w.length())).replace("\n", "|");
      System.out.println("run " + i + ": rows " + (rows ? "right" : "WRONG " + r.lines()) + ", crashes " + r.crashes()
          + ", window " + w.length() + " chars; \"JNI global refs:\" " + (jni >= 0 ? "at " + jni + " (" + (w.length() - jni) + " to the end)" : "absent")
          + "; last \"java.lang.Thread.State\" " + (state >= 0 ? "at " + state : "absent") + "; heap block "
          + (w.contains("\nHeap\n") ? "present" : "absent") + "; window opens \"" + head + "\"; load " + loadBefore + " / " + loadAfter);
    }
    System.out.println("summary " + mode + ": " + n + " runs, rows right " + rowsRight + ", \"JNI global refs:\" held " + newHeld
        + ", \"java.lang.Thread.State\" held " + oldHeld);
  }
}
