package review;
import picocli.CommandLine;
import java.util.concurrent.Callable;
public final class ErrEscape {
  @CommandLine.Command(name = "t") static final class T implements Callable<Integer> {
    public Integer call() { throw new StackOverflowError("planted"); }
  }
  public static void main(String[] a) {
    CommandLine cl = new CommandLine(new T());
    Throwable[] rec = new Throwable[1];
    cl.setExecutionExceptionHandler((ex, cmd, p) -> { rec[0] = ex; return 7; });
    try { int x = cl.execute(); System.out.println("returned " + x + ", recorded " + rec[0]); }
    catch (Throwable t) { System.out.println("escaped execute: " + t + ", recorded " + rec[0]); }
  }
}
