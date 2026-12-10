package p;
import java.nio.file.Files;
import java.nio.file.Path;
/**
 * The round-15 F1 call: writes a parameter that its summary does not write (the monitor's rule 4) and returns an array of n.
 * With ms > 0 it says "ready" beside its class directory and waits there for "go", so the driver holds the runner meanwhile.
 */
public class K2 {
  public static int[] big(int[] a, int n, int k, int ms) throws Exception {
    Path dir = Path.of(K2.class.getProtectionDomain().getCodeSource().getLocation().toURI()).getParent();
    if (ms > 0) {
      Files.writeString(dir.resolve("ready-" + n), "ready");
      long end = System.nanoTime() + 60_000_000_000L;
      while (!Files.exists(dir.resolve("go-" + n)) && System.nanoTime() < end) Thread.sleep(5);
    }
    a[0] = 7;
    int[] r = new int[n];
    if (n > 0) r[0] = k;
    return r;
  }
}
