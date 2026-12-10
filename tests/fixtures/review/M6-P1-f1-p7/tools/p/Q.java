package p;
/** The JVM's own thread dump (SIGQUIT, sent to this process), which HotSpot prints to standard output. */
public class Q {
  public static int quit(int x) throws Exception {
    long pid = ProcessHandle.current().pid();
    new ProcessBuilder("/bin/kill", "-QUIT", Long.toString(pid)).inheritIO().start().waitFor();
    Thread.sleep(500);
    return x + 1;
  }
}
