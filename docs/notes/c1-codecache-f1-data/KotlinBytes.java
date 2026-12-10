import achates.fixture.Compilers;
import java.nio.file.*;
import java.util.*;
import java.lang.management.*;
/** Untimed per-file comparison, same source list and output names for both installs. */
public class KotlinBytes {
  public static void main(String[] args) throws Exception {
    List<String> files = Files.readAllLines(Path.of(args[0]));
    Path root = Files.createDirectories(Path.of(args[1]));
    long heap = 0;
    int bad = 0, count = 0;
    for (String file : files) {
      Path dir = Files.createDirectories(root.resolve(String.format("%04d", count++)));
      var problems = Compilers.compile("kotlinc", Path.of(file), dir);
      if (!problems.isEmpty()) { bad++; System.out.println(file + ": " + problems); }
      heap = Math.max(heap, ManagementFactory.getMemoryMXBean().getHeapMemoryUsage().getUsed());
    }
    System.out.println("sources=" + count + " problems=" + bad + " sampled-parent-heap=" + heap);
    System.out.println("parent CPU seconds=" + ProcessHandle.current().info().totalCpuDuration().orElseThrow().toNanos() / 1e9);
    try {
      var field = Compilers.class.getDeclaredField("server"); field.setAccessible(true);
      Object server = field.get(null);
      var processField = server.getClass().getDeclaredField("process"); processField.setAccessible(true);
      Process process = (Process) processField.get(server);
      System.out.println("server PID=" + process.pid() + " CPU seconds=" + process.info().totalCpuDuration().orElseThrow().toNanos() / 1e9);
    } catch (NoSuchFieldException inProcessMain) { /* main has no server */ }
  }
}
