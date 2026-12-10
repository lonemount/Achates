// A helper of probes9r.sh (review of M5-mutdeep-f2, step 0, round 9), not a fixture. MC4's conformance pool as the decision's item 5 words it:
// Harness.runOperation for each operation on config.jobs daemon threads, submitted in order, results collected in that order, and "an
// operation's --mutation-rows line ... as each returns" (here: the operation's name, appended as its runOperation returns). Two runs over one
// store: the first computes (as MC2's stand-in, from an empty store), the second reads every result kept (as MC1's control).
//   java --class-path '<install>/lib/*' tests/fixtures/review/M5-mutdeep-f2/tools/Order9.java <checkout> <empty store> <op,op,...> <jobs>
// The Lean runner is the checkout's built lean/.lake/build/bin/conformance; Harness builds nothing (an empty build command, as MC6 has it).
import achates.conformance.Harness;
import achates.conformance.OpResult;
import achates.conformance.Rows;
import achates.verify.MemoCache;
import achates.verify.Profile;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

public class Order9 {
  public static void main(String[] args) throws Exception {
    Path root = Path.of(args[0]).toAbsolutePath(), store = Path.of(args[1]).toAbsolutePath();
    List<String> ops = List.of(args[2].split(","));
    int jobs = Integer.parseInt(args[3]);
    List<List<String>> lineOrders = new ArrayList<>();
    for (int run = 1; run <= 2; run++) {
      Harness.Config config = new Harness.Config(root, root.resolve("conformance/cases"), Path.of(System.getProperty("java.home")), Profile.byName("smoke"),
          Rows.DEFAULT_SEED, new MemoCache(store.resolve("conformance")), 2000, 10_000, jobs, null, List.of());
      Harness h = new Harness(config);
      List<String> lines = Collections.synchronizedList(new ArrayList<>());
      ExecutorService pool = Executors.newFixedThreadPool(jobs, r -> Thread.ofPlatform().daemon().unstarted(r));
      List<Future<OpResult>> futures = new ArrayList<>();
      for (String op : ops) {
        futures.add(pool.submit(() -> {
          OpResult r = h.runOperation(op);
          lines.add(op);
          return r;
        }));
      }
      List<String> results = new ArrayList<>();
      int kept = 0, failed = 0;
      for (Future<OpResult> f : futures) {
        OpResult r = f.get();
        results.add(r.op());
        kept += r.cached() ? 1 : 0;
        failed += r.passed() ? 0 : 1;
      }
      pool.shutdownNow();
      System.out.println("run " + run + " (" + (run == 1 ? "computed, as a stand-in" : "kept, as the control") + "): " + kept + " of " + ops.size() + " kept, " + failed + " not passed");
      System.out.println("  results, in the order given:  " + results);
      System.out.println("  lines, as each returns:       " + lines);
      System.out.println("  the lines' order is the results' order: " + results.equals(lines));
      lineOrders.add(List.copyOf(lines));
    }
    System.out.println("the two runs' line orders are the same: " + lineOrders.get(0).equals(lineOrders.get(1)));
  }
}
