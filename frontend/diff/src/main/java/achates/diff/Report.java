package achates.diff;

import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * The text of a differential run: one line per method with its inputs, mismatches, timeouts and the wall time of each side, then
 * each mismatch with its input and the two outcome lines, then totals. A run of more than {@link #METHOD_LINES} methods (the
 * generator at scale) prints a line per unit and a line for each method that did not pass.
 */
public final class Report {
  private Report() {}

  /** At most this many methods get a line each. */
  public static final int METHOD_LINES = 400;

  /** Whether every method passed. */
  public static boolean passed(List<MethodResult> results) {
    return results.stream().allMatch(MethodResult::passed);
  }

  /**
   * Prints the table and the totals to {@code out}, the mismatches and errors to {@code err}.
   *
   * @param show mismatches to print for each method
   */
  public static void print(List<MethodResult> results, String profile, int show, PrintWriter out, PrintWriter err) {
    out.printf("diff, profile %s%n", profile);
    boolean perMethod = results.size() <= METHOD_LINES;
    if (perMethod) {
      out.printf("%-12s %7s %9s %8s %8s %9s %9s %9s  %s%n", "result", "rows", "mismatch", "timeouts", "not run", "stop fail", "jvm ms", "model ms", "method (unit)");
      for (MethodResult r : results) {
        out.printf("%-12s %7d %9d %8d %8d %9d %9d %9d  %s (%s)%s%n", status(r), r.rows(), r.mismatchCount(), timeouts(r), r.modelNotRun(), r.modelStoppedAfterFailures(), r.jvmMillis(), r.modelMillis(),
            r.method(), r.unit(), r.cached() ? " (memoized)" : "");
      }
    } else {
      out.printf("%-8s %8s %7s %9s %8s %8s %9s %9s %9s  %s%n", "methods", "pass", "rows", "mismatch", "timeouts", "not run", "stop fail", "jvm ms", "model ms", "unit");
      Map<String, List<MethodResult>> byUnit = new LinkedHashMap<>();
      for (MethodResult r : results) {
        byUnit.computeIfAbsent(r.unit(), k -> new ArrayList<>()).add(r);
      }
      for (Map.Entry<String, List<MethodResult>> u : byUnit.entrySet()) {
        List<MethodResult> rs = u.getValue();
        out.printf("%-8d %8d %7d %9d %8d %8d %9d %9d %9d  %s%n", rs.size(), rs.stream().filter(MethodResult::passed).count(),
            rs.stream().mapToLong(MethodResult::rows).sum(), rs.stream().mapToLong(MethodResult::mismatchCount).sum(),
            rs.stream().mapToLong(Report::timeouts).sum(), rs.stream().mapToLong(MethodResult::modelNotRun).sum(),
            rs.stream().mapToLong(MethodResult::modelStoppedAfterFailures).sum(), rs.stream().mapToLong(MethodResult::jvmMillis).sum(),
            rs.stream().mapToLong(MethodResult::modelMillis).sum(), u.getKey());
      }
      for (MethodResult r : results) {
        if (!r.passed()) {
          out.printf("%-12s %7d %9d %8d %8d %9d %9d %9d  %s (%s)%n", status(r), r.rows(), r.mismatchCount(), timeouts(r), r.modelNotRun(), r.modelStoppedAfterFailures(), r.jvmMillis(), r.modelMillis(),
              r.method(), r.unit());
        }
      }
    }
    for (MethodResult r : results) {
      if (r.status() == MethodResult.Status.ERROR || r.status() == MethodResult.Status.NOT_MODELED) {
        err.println(r.method() + " (" + r.unit() + "): " + r.status().name().toLowerCase(Locale.ROOT).replace('_', ' ') + ": " + r.note());
      }
      int shown = 0;
      for (MethodResult.Mismatch m : r.mismatches()) {
        if (shown++ >= show) {
          break;
        }
        err.printf("  %s (%s) row %d %s: %s%n    jvm:   %s%n    model: %s%n", r.method(), r.unit(), m.row(), m.verdict().id(), m.input(), m.jvm(), m.model());
      }
      if (r.mismatchCount() > Math.min(show, r.mismatches().size()) && !r.mismatches().isEmpty()) {
        err.printf("  %s (%s): %d mismatch(es) in all%n", r.method(), r.unit(), r.mismatchCount());
      }
      if (timeouts(r) > 0) {
        err.printf("  %s (%s): %d JVM timeout(s), %d model timeout(s), %d crash(es): a timeout is never a pass (D13)%n", r.method(), r.unit(),
            r.jvmTimeouts(), r.modelTimeouts(), r.crashes());
      }
      if (r.bothDiverge() > 0) {
        err.printf("  %s (%s): %d input(s) where both diverge (the JVM timed out, the model says div): to investigate%n", r.method(), r.unit(),
            r.bothDiverge());
      }
      if (r.modelNotRun() > 0) {
        err.printf("  %s (%s): %d model row(s) not run; batch stopped after %d failure(s)%n",
            r.method(), r.unit(), r.modelNotRun(), r.modelStoppedAfterFailures());
      }
      if (r.note().startsWith("sem-diff classification:")) {
        err.println("  " + r.method() + " (" + r.unit() + "): " + r.note());
      }
      if (r.crashes() > 0 && !r.note().isEmpty()) {
        err.println("  " + r.note());
      }
    }
    long pass = results.stream().filter(MethodResult::passed).count();
    long memo = results.stream().filter(MethodResult::cached).count();
    out.printf("%d method(s) in %d unit(s): %d pass, %d fail, %d not modeled, %d error(s); %d row(s), %d mismatch(es); %d memoized%n", results.size(),
        results.stream().map(MethodResult::unit).distinct().count(), pass, count(results, MethodResult.Status.FAIL),
        count(results, MethodResult.Status.NOT_MODELED), count(results, MethodResult.Status.ERROR),
        results.stream().mapToLong(MethodResult::rows).sum(), results.stream().mapToLong(MethodResult::mismatchCount).sum(), memo);
    out.printf("%d JVM timeout(s), %d model timeout(s), %d crash(es); %d model row(s) not run; %d failure(s) stopped batches%n",
        results.stream().mapToLong(MethodResult::jvmTimeouts).sum(), results.stream().mapToLong(MethodResult::modelTimeouts).sum(),
        results.stream().mapToLong(MethodResult::crashes).sum(), results.stream().mapToLong(MethodResult::modelNotRun).sum(),
        results.stream().mapToLong(MethodResult::modelStoppedAfterFailures).sum());
  }

  private static long count(List<MethodResult> results, MethodResult.Status s) {
    return results.stream().filter(r -> r.status() == s).count();
  }

  private static String status(MethodResult r) {
    return r.status().name().toLowerCase(Locale.ROOT).replace('_', '-');
  }

  private static long timeouts(MethodResult r) {
    return r.jvmTimeouts() + r.modelTimeouts() + r.crashes();
  }
}
