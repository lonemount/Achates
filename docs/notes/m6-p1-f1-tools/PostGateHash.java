package achates.verify;

import java.lang.management.ManagementFactory;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;

/** Post-gate measurement only: the installed checker, one walk and one full hash. */
public final class PostGateHash {
  public static void main(String[] args) throws Exception {
    var cpu = ManagementFactory.getThreadMXBean();
    Path home = Path.of("/opt/java/openjdk");
    var walk = JdkImage.class.getDeclaredMethod("walkImage", Path.class, List.class);
    var hash = JdkImage.class.getDeclaredMethod("hashLeaves", Path.class, List.class);
    walk.setAccessible(true);
    hash.setAccessible(true);
    var leaves = new ArrayList<>();
    long start = cpu.getCurrentThreadCpuTime();
    walk.invoke(null, home, leaves);
    double walkCpu = (cpu.getCurrentThreadCpuTime() - start) / 1e9;
    start = cpu.getCurrentThreadCpuTime();
    String value = (String) hash.invoke(null, home, leaves);
    double hashCpu = (cpu.getCurrentThreadCpuTime() - start) / 1e9;
    if (!value.equals(JdkImage.pin())) throw new AssertionError("hash differs from pin");
    start = cpu.getCurrentThreadCpuTime();
    String code = JdkImage.codeIdentity();
    double codeCpu = (cpu.getCurrentThreadCpuTime() - start) / 1e9;
    System.out.printf("mode=%s leaves=%d full_hashes=1 walk_thread_cpu=%.6f hash_thread_cpu=%.6f code_hash_thread_cpu=%.6f pin=%s code=%s%n",
        args[0], leaves.size(), walkCpu, hashCpu, codeCpu, value, code);
  }
}
