import achates.jvmrun.HeapMonitor;
import java.util.List;
public class StaticMonitor {
  static final class Tables { static final int[] T = {1}; }
  static final class Consumer { static int[] table() { return Tables.T; } }
  public static void main(String[] args) {
    int[] before = Tables.T;
    var monitor = HeapMonitor.before(new Object[0], Consumer.class, List.of());
    int[] result = Consumer.table();
    if (result != before) throw new AssertionError("scenario changed");
    System.out.println("result was reachable from read static Tables.T at entry: true");
    System.out.println("monitor findings: " + monitor.after(result));
  }
}
