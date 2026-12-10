package achates.conformance;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.tools.ToolProvider;

/**
 * Parts 7/7b, a conformance JVM batch: the branch's own BatchProcess.runJvm over Harness.jvmCommand for iadd (the command
 * line the harness builds), on a planted Conf.run(int, int) that returns a + b and, on its second row, does one thing that
 * the class names: the JVM's warning (P7b), System.out (P8b), whole frames of the channel's own form on both standard
 * streams, the JVM's thread dump (SIGQUIT; also with a deep last thread), a read of the process's standard input; and on
 * its third row System.exit (the row's crash, the rows after it in a fresh process). Each row must be its own sum (or that
 * one crash); the writer's bytes must be in the diagnostics, so the plant is known to have written.
 *
 * The diagnostics are the runner's last 2,000 characters (Result.stderr()), so a writer's named bytes must sit near the
 * end of what it writes. For the thread dump they are "JNI global refs:" (M6-flake4-f1): HotSpot prints that line after
 * every thread and before the heap block, 765 characters before the end (offset 1,235 of the window, quiet and loaded),
 * and nothing else in this process prints it (its one format string is in libjvm.so; attach is off). The string named
 * before, "java.lang.Thread.State", is the last Java thread's: when that thread's stack was deeper it fell out. The mode
 * sigquit-deep makes that so without load: the process reaper started first, then a daemon thread parked 60 frames deep,
 * the last Java thread of the dump, then the SIGQUIT; the string named before was in none of its windows.
 *
 * usage: Batch7 <scratch> <mode>[/compiled] ...
 */
public final class Batch7 {
  private static final Pattern OK = Pattern.compile("\"ok\":(-?[0-9]+)");
  private static final String OUTCOME = "{\\\"v\\\":\\\"achates-value/0.1\\\",\\\"ok\\\":99}";

  static String plant(String mode) {
    return switch (mode) {
      case "plain" -> "";
      case "warn" -> "if (a == 2) try { new Thread(null, () -> {}, \"w\", 1L << 47).start(); } catch (Throwable t) { }";
      case "sysout" -> "if (a == 2) System.out.println(\"" + OUTCOME + "\");";
      case "frames" -> """
          if (a == 2) {
            String body = "%s";
            StringBuilder s = new StringBuilder();
            for (int serial = 1; serial <= 8; serial++) s.append(serial).append(' ').append(body.length()).append('\\n').append(body).append('\\n');
            for (java.io.FileDescriptor fd : new java.io.FileDescriptor[] {java.io.FileDescriptor.out, java.io.FileDescriptor.err}) {
              var o = new java.io.FileOutputStream(fd); o.write(s.toString().getBytes()); o.flush();
            }
          }""".formatted(OUTCOME);
      case "sigquit" -> "if (a == 2) { new ProcessBuilder(\"/bin/kill\", \"-QUIT\", Long.toString(ProcessHandle.current().pid())).start().waitFor(); Thread.sleep(500); }";
      case "sigquit-deep" -> """
          if (a == 2) {
            new ProcessBuilder("/bin/true").start().waitFor();
            class Deep { static void down(int n, java.util.concurrent.CountDownLatch at) throws InterruptedException {
              if (n == 0) { at.countDown(); Thread.sleep(600_000); } else down(n - 1, at); } }
            var at = new java.util.concurrent.CountDownLatch(1);
            Thread t = new Thread(() -> { try { Deep.down(60, at); } catch (InterruptedException e) { } }, "deep");
            t.setDaemon(true); t.start(); at.await();
          }
          """ + plant("sigquit");
      case "stdin" -> "if (a == 2) { try { new java.io.FileInputStream(java.io.FileDescriptor.in).read(new byte[4096]); } catch (Throwable t) { } try { System.in.read(); } catch (Throwable t) { } }";
      case "exit" -> "if (a == 3) System.exit(0);";
      default -> throw new IllegalArgumentException(mode);
    };
  }

  static String written(String mode) {
    return switch (mode) {
      case "warn" -> "[warning][os,thread]";
      case "sysout" -> "\"ok\":99";
      case "frames" -> "2 33";
      case "sigquit", "sigquit-deep" -> "JNI global refs:";
      default -> "";
    };
  }

  public static void main(String[] args) throws Exception {
    Path scratch = Path.of(args[0]);
    int failures = 0;
    for (int i = 1; i < args.length; i++) {
      String mode = args[i].replace("/compiled", "");
      boolean compiled = args[i].endsWith("/compiled");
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
          """.formatted(plant(mode)));
      if (ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-nowarn", "-d", classes.toString(), file.toString()) != 0)
        throw new IllegalStateException("javac Conf.java for " + mode);
      Op op = Ops.find("iadd").orElseThrow();
      List<String> inputs = new ArrayList<>();
      for (int k = 1; k <= 5; k++) inputs.add("{\"v\":\"achates-value/0.1\",\"args\":[" + k + "," + k + "]}");
      var command = Harness.jvmCommand(Path.of(System.getProperty("java.home")), op, classes, compiled);
      var r = BatchProcess.runJvm(command, null, inputs, 20_000, 30_000, BatchProcess.MAX_FAILURES, BatchProcess.NO_ADDRESS_SPACE_LIMIT);
      boolean bad = r.lines().size() != inputs.size() || r.timeouts() != 0 || r.notRun() != 0
          || r.crashes() != (mode.equals("exit") ? 1 : 0) || !r.stderr().contains(written(mode));
      var shown = new ArrayList<String>();
      for (int k = 0; k < r.lines().size(); k++) {
        String line = r.lines().get(k);
        Matcher m = OK.matcher(line);
        if (mode.equals("exit") && k == 2) {
          if (!line.contains("crash")) bad = true;
          shown.add(line.contains("crash") ? "crash" : line + " (expected the row's crash)");
        } else if (m.find() && m.group(1).equals(Integer.toString(2 * (k + 1)))) {
          shown.add(m.group(1));
        } else {
          bad = true;
          shown.add(line + " (ANOTHER'S, own " + 2 * (k + 1) + ")");
        }
      }
      if (bad) failures++;
      String diag = r.stderr().replace("\n", " | ");
      System.out.println((bad ? "FAIL " : "ok   ") + "batch " + mode + (compiled ? " (compiled)" : "") + ": rows " + shown + ", crashes "
          + r.crashes() + ", timeouts " + r.timeouts() + "; the writer's bytes in the diagnostics: "
          + (written(mode).isEmpty() ? "(none written)" : r.stderr().contains(written(mode))
              ? "yes, at " + r.stderr().indexOf(written(mode)) + " of " + r.stderr().length() : "NO")
          + " (" + diag.length() + " chars)");
    }
    System.exit(failures == 0 ? 0 : 1);
  }
}
