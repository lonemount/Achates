package achates.diff;

import achates.conformance.Verdict;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

/**
 * The result of the differential run of one method under one profile: what the report prints, and what is stored under the
 * memo key.
 *
 * @param unit the fixture and compiler ({@code javac/review/M1-T1a/Bools}), or the generated set
 * @param method the method id
 * @param status {@link Status}
 * @param rows how many inputs were compared, including rows not run on a side
 * @param mismatchCount every pair that was not equal, also the ones {@code mismatches} leaves out. A timeout, a crash and a
 *     {@code fail} line are mismatches (D13)
 * @param bothDiverge pairs of a JVM {@code timeout} and a model {@code div}: mismatches to investigate, counted apart
 * @param mismatches the first {@link #KEPT} pairs, in row order
 * @param jvmTimeouts rows where the JVM gave no outcome in time
 * @param modelTimeouts rows where the model gave no outcome in time
 * @param crashes rows where the model's process died
 * @param jvmMillis wall time of the JVM side, from the run that computed the result (a memoized result keeps it)
 * @param modelMillis the same for the model side, its process start included
 * @param cached whether this run took the result from the memo store (not stored)
 * @param note the message of an {@code ERROR} or {@code NOT_MODELED}
 * @param modelNotRun rows left unattempted after the model batch's cap
 * @param modelStoppedAfterFailures failures that stopped the model batch (zero without a stop)
 */
public record MethodResult(String unit, String method, Status status, int rows, int mismatchCount, int bothDiverge,
    List<Mismatch> mismatches, int jvmTimeouts, int modelTimeouts, int crashes, long jvmMillis, long modelMillis, boolean cached,
    String note, int modelNotRun, int modelStoppedAfterFailures) {

  public MethodResult(String unit, String method, Status status, int rows, int mismatchCount, int bothDiverge,
      List<Mismatch> mismatches, int jvmTimeouts, int modelTimeouts, int crashes, long jvmMillis, long modelMillis,
      boolean cached, String note) {
    this(unit, method, status, rows, mismatchCount, bothDiverge, mismatches, jvmTimeouts, modelTimeouts, crashes,
        jvmMillis, modelMillis, cached, note, 0, 0);
  }

  /** How many mismatches a result keeps. */
  public static final int KEPT = 20;

  public enum Status {
    /** Every row equal. */
    PASS,
    /** A mismatch, a timeout or a crash. */
    FAIL,
    /** The method is judged ACCEPT and the model has no function for it: the IR refused it, or the registry lacks it. */
    NOT_MODELED,
    /** The run could not be made (a build failure, a pin that does not read, a JVM that died). */
    ERROR
  }

  /** One row that was not equal. */
  public record Mismatch(int row, Verdict verdict, String input, String jvm, String model) {}

  public boolean passed() {
    return status == Status.PASS;
  }

  /** The same result marked as taken from the memo store. */
  public MethodResult asCached() {
    return new MethodResult(unit, method, status, rows, mismatchCount, bothDiverge, mismatches, jvmTimeouts, modelTimeouts, crashes, jvmMillis,
        modelMillis, true, note, modelNotRun, modelStoppedAfterFailures);
  }

  /** A method that could not be run. */
  public static MethodResult error(String unit, String method, String note) {
    return new MethodResult(unit, method, Status.ERROR, 0, 0, 0, List.of(), 0, 0, 0, 0, 0, false, note);
  }

  /** A judged ACCEPT method with no function in the model. */
  public static MethodResult notModeled(String unit, String method, String note) {
    return new MethodResult(unit, method, Status.NOT_MODELED, 0, 0, 0, List.of(), 0, 0, 0, 0, 0, false, note);
  }

  /** The bytes stored under the memo key: lines of tab-separated fields. */
  public byte[] serialize() {
    StringBuilder sb = new StringBuilder("achates-diff-result/2\n");
    sb.append("status\t").append(status).append('\n');
    sb.append("rows\t").append(rows).append('\n');
    sb.append("counts\t").append(mismatchCount).append('\t').append(bothDiverge).append('\t').append(jvmTimeouts).append('\t')
        .append(modelTimeouts).append('\t').append(crashes).append('\t').append(modelNotRun).append('\t')
        .append(modelStoppedAfterFailures).append('\n');
    sb.append("millis\t").append(jvmMillis).append('\t').append(modelMillis).append('\n');
    sb.append("note\t").append(note.replace('\n', ' ').replace('\t', ' ')).append('\n');
    for (Mismatch m : mismatches) {
      sb.append("mismatch\t").append(m.row).append('\t').append(m.verdict.id()).append('\t').append(m.input).append('\t').append(m.jvm)
          .append('\t').append(m.model).append('\n');
    }
    return sb.toString().getBytes(StandardCharsets.UTF_8);
  }

  /** Reads what {@link #serialize()} wrote, for {@code unit} and {@code method}. */
  public static MethodResult deserialize(String unit, String method, byte[] bytes) {
    String[] lines = new String(bytes, StandardCharsets.UTF_8).split("\n", -1);
    if (lines.length < 6 || !lines[0].equals("achates-diff-result/2")) {
      throw new IllegalArgumentException("not a stored diff result");
    }
    Status status = Status.valueOf(field(lines[1], 1));
    int rows = Integer.parseInt(field(lines[2], 1));
    String[] c = lines[3].split("\t", -1);
    String[] t = lines[4].split("\t", -1);
    String note = field(lines[5], 1);
    List<Mismatch> ms = new ArrayList<>();
    for (int k = 6; k < lines.length; k++) {
      if (lines[k].isEmpty()) {
        continue;
      }
      String[] f = lines[k].split("\t", -1);
      ms.add(new Mismatch(Integer.parseInt(f[1]), Verdict.byId(f[2]), f[3], f[4], f[5]));
    }
    return new MethodResult(unit, method, status, rows, Integer.parseInt(c[1]), Integer.parseInt(c[2]), ms, Integer.parseInt(c[3]),
        Integer.parseInt(c[4]), Integer.parseInt(c[5]), Long.parseLong(t[1]), Long.parseLong(t[2]), false, note,
        Integer.parseInt(c[6]), Integer.parseInt(c[7]));
  }

  private static String field(String line, int index) {
    String[] f = line.split("\t", -1);
    return index < f.length ? f[index] : "";
  }
}
