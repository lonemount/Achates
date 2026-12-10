package achates.conformance;

import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

/**
 * The result of one operation under one profile: what the harness prints, and what it stores under the memo key.
 *
 * @param op the operation, or {@code value-vectors}
 * @param status {@link Status}
 * @param rows the rows of each part of the profile (for {@code value-vectors}, only the total: the vectors read)
 * @param mismatchCount every pair that was not equal, also the ones {@code mismatches} leaves out
 * @param mismatches the first {@link #KEPT} pairs, in row order
 * @param jvmTimeouts rows where the JVM side gave no outcome in time
 * @param modelTimeouts rows where the model side gave no outcome in time
 * @param crashes rows where a process died
 * @param jvmMillis wall time of the JVM side, from the first run (a cached result keeps it)
 * @param modelMillis wall time of the model side, from the first run: the process, its start included
 * @param cached whether this run took the result from the memo store (not stored)
 * @param note a message for {@code ERROR}
 * @param jvmNotRun rows left unattempted after the JVM batch's cap
 * @param modelNotRun rows left unattempted after the model batch's cap
 * @param jvmStoppedAfterFailures failures that stopped the JVM batch (zero without a stop)
 * @param modelStoppedAfterFailures failures that stopped the model batch (zero without a stop)
 */
public record OpResult(String op, Status status, Rows.Counts rows, int mismatchCount, List<Mismatch> mismatches, int jvmTimeouts,
    int modelTimeouts, int crashes, long jvmMillis, long modelMillis, boolean cached, String note,
    int jvmNotRun, int modelNotRun, int jvmStoppedAfterFailures, int modelStoppedAfterFailures) {

  public OpResult(String op, Status status, Rows.Counts rows, int mismatchCount, List<Mismatch> mismatches, int jvmTimeouts,
      int modelTimeouts, int crashes, long jvmMillis, long modelMillis, boolean cached, String note) {
    this(op, status, rows, mismatchCount, mismatches, jvmTimeouts, modelTimeouts, crashes, jvmMillis, modelMillis,
        cached, note, 0, 0, 0, 0);
  }

  /** How many mismatches a result keeps. */
  public static final int KEPT = 20;

  public enum Status {
    /** Every row equal. */
    PASS,
    /** A mismatch, a timeout or a crash. */
    FAIL,
    /** No case file: listed, not failed. */
    NO_CASE,
    /** The run could not be made (a build failure, a signature that differs). */
    ERROR
  }

  /** One row that was not equal. */
  public record Mismatch(int row, Verdict verdict, String input, String jvm, String model) {}

  public boolean passed() {
    return status == Status.PASS;
  }

  /** The same result marked as taken from the memo store. */
  public OpResult asCached() {
    return new OpResult(op, status, rows, mismatchCount, mismatches, jvmTimeouts, modelTimeouts, crashes, jvmMillis, modelMillis, true,
        note, jvmNotRun, modelNotRun, jvmStoppedAfterFailures, modelStoppedAfterFailures);
  }

  /** The same result with {@code cached} set as given. */
  public OpResult withCached(boolean value) {
    return new OpResult(op, status, rows, mismatchCount, mismatches, jvmTimeouts, modelTimeouts, crashes, jvmMillis, modelMillis, value,
        note, jvmNotRun, modelNotRun, jvmStoppedAfterFailures, modelStoppedAfterFailures);
  }

  /** The result for an operation without a case file. */
  public static OpResult noCase(String op) {
    return new OpResult(op, Status.NO_CASE, new Rows.Counts(0, 0, 0), 0, List.of(), 0, 0, 0, 0, 0, false, "");
  }

  /** The result of a run that could not be made. */
  public static OpResult error(String op, String note) {
    return new OpResult(op, Status.ERROR, new Rows.Counts(0, 0, 0), 0, List.of(), 0, 0, 0, 0, 0, false, note);
  }

  /** The bytes stored under the memo key: lines of tab-separated fields. */
  public byte[] serialize() {
    StringBuilder sb = new StringBuilder("achates-conformance-result/2\n");
    sb.append("op\t").append(op).append('\n');
    sb.append("status\t").append(status).append('\n');
    sb.append("rows\t").append(rows.curated()).append('\t').append(rows.exhaustive()).append('\t').append(rows.random()).append('\n');
    sb.append("counts\t").append(mismatchCount).append('\t').append(jvmTimeouts).append('\t').append(modelTimeouts).append('\t')
        .append(crashes).append('\t').append(jvmNotRun).append('\t').append(modelNotRun).append('\t')
        .append(jvmStoppedAfterFailures).append('\t').append(modelStoppedAfterFailures).append('\n');
    sb.append("millis\t").append(jvmMillis).append('\t').append(modelMillis).append('\n');
    sb.append("note\t").append(note.replace('\n', ' ').replace('\t', ' ')).append('\n');
    for (Mismatch m : mismatches) {
      sb.append("mismatch\t").append(m.row).append('\t').append(m.verdict.id()).append('\t').append(m.input).append('\t').append(m.jvm)
          .append('\t').append(m.model).append('\n');
    }
    return sb.toString().getBytes(StandardCharsets.UTF_8);
  }

  /** Reads what {@link #serialize()} wrote. */
  public static OpResult deserialize(byte[] bytes) {
    String[] lines = new String(bytes, StandardCharsets.UTF_8).split("\n");
    if (lines.length < 7 || !lines[0].equals("achates-conformance-result/2")) {
      throw new IllegalArgumentException("not a stored conformance result");
    }
    String op = lines[1].split("\t", -1)[1];
    Status status = Status.valueOf(lines[2].split("\t", -1)[1]);
    String[] r = lines[3].split("\t", -1);
    String[] c = lines[4].split("\t", -1);
    String[] t = lines[5].split("\t", -1);
    String note = lines[6].split("\t", -1)[1];
    List<Mismatch> ms = new ArrayList<>();
    for (int k = 7; k < lines.length; k++) {
      String[] f = lines[k].split("\t", -1);
      ms.add(new Mismatch(Integer.parseInt(f[1]), Verdict.byId(f[2]), f[3], f[4], f[5]));
    }
    return new OpResult(op, status, new Rows.Counts(Integer.parseInt(r[1]), Integer.parseInt(r[2]), Integer.parseInt(r[3])),
        Integer.parseInt(c[1]), ms, Integer.parseInt(c[2]), Integer.parseInt(c[3]), Integer.parseInt(c[4]), Long.parseLong(t[1]),
        Long.parseLong(t[2]), false, note, Integer.parseInt(c[5]), Integer.parseInt(c[6]), Integer.parseInt(c[7]),
        Integer.parseInt(c[8]));
  }
}
