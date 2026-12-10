// A helper of probes15r.sh (reviewer, M5-mutdeep-f2 step 0, round 15), not a fixture: one Harness.runOperation into a fresh private store
// (a miss, so the harness computes: it makes its class directory with Files.createTempDirectory, in java.io.tmpdir, whatever TMPDIR says),
// with a runner stand-in that sleeps, so that the JVM can be ended by SIGTERM while the directory exists, as the gate's `timeout` ends a step.
//   java -cp <this dir>:<install lib>/* Kill15 <checkout root> <store> <runner stand-in>
import achates.conformance.Harness;
import achates.conformance.Rows;
import achates.verify.MemoCache;
import achates.verify.Profile;
import java.nio.file.Path;
import java.util.List;

public class Kill15 {
  public static void main(String[] a) throws Exception {
    Path root = Path.of(a[0]), store = Path.of(a[1]), stub = Path.of(a[2]);
    Harness h = new Harness(new Harness.Config(root, root.resolve("conformance/cases"), Path.of(System.getProperty("java.home")), Profile.SMOKE,
        Rows.DEFAULT_SEED, new MemoCache(store), 500, 500, 1, stub, List.of()));
    System.out.println(h.runOperation("iadd").status());
  }
}
