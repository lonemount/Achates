// A load for probes.sh (reviewer step 0 of M5-cpubudget): <seconds> <threads>, each thread filling and dropping small hash maps,
// so that the JVM allocates, collects and compiles as the gate's JVMs do. A helper, not a fixture.
import java.util.HashMap;

public class Burn {
  public static void main(String[] a) throws Exception {
    long end = System.nanoTime() + Long.parseLong(a[0]) * 1_000_000_000L;
    int n = Integer.parseInt(a[1]);
    Thread[] ts = new Thread[n];
    for (int i = 0; i < n; i++) {
      ts[i] = new Thread(() -> {
        long s = 0;
        while (System.nanoTime() < end) {
          HashMap<Integer, String> m = new HashMap<>();
          for (int k = 0; k < 2000; k++) m.put(k, Integer.toString(k * 31));
          s += m.size();
        }
        System.out.println(s);
      });
      ts[i].start();
    }
    for (Thread t : ts) t.join();
  }
}
