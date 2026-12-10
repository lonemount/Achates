package achates.cli;

import achates.conformance.Verdict;
import achates.diff.MethodResult;
import achates.diff.Sides;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.util.List;

/**
 * The mutation-record boundary of a differential row (M6-G9; docs/reviews/M6-P1-f1.md, the merge-window round). Diff keeps a
 * mismatch row as {@code Mismatch(row, verdict, input, jvm, model)}, and when the heap monitor found something in that call it
 * appends {@code "  [heap-shape: <finding>]"} to {@code jvm}, whatever the verdict (Diff.java, the kept-mismatch line): the verdict
 * is HEAP_VIOLATION when the values agree, and the value verdict (MISMATCH, ...) when they do not. MutationRows.differential
 * must label every such row's detection {@code oracle}: the differential caught it. Only a row whose outcome is a timeout, a
 * crash or an unreadable line is the harness's ({@code error}). A raw carriage return never reaches a row.
 */
public final class Rows {
  static int failures = 0;

  static void check(String what, boolean ok) {
    System.out.println((ok ? "ok   " : "FAIL ") + what);
    if (!ok) failures++;
  }

  static MethodResult one(String method, Verdict verdict, String jvm, String model) {
    return new MethodResult("javac/java/spec/G9", method, MethodResult.Status.FAIL, 2, 1, 0,
        List.of(new MethodResult.Mismatch(1, verdict, "{\"v\":\"achates-value/0.1\",\"args\":[[65]]}", jvm, model)),
        0, 0, 0, 0, 0, false, "");
  }

  static String rows(MethodResult... results) {
    StringWriter text = new StringWriter();
    MutationRows.differential(List.of(results), new PrintWriter(text));
    return text.toString();
  }

  public static void main(String[] args) {
    String ok65 = "{\"v\":\"achates-value/0.1\",\"ok\":65,\"post\":[]}";
    String ok66 = "{\"v\":\"achates-value/0.1\",\"ok\":66,\"post\":[]}";
    String finding = "  [heap-shape: rule 4: arg0[0] is \r and was A, and the summary says arg0 is not written]";

    String heap = rows(one("spec.G9#heap([C)I", Verdict.HEAP_VIOLATION, ok65 + finding, ok65));
    check("1. equal values and a finding (HEAP_VIOLATION): detection oracle, status fail: " + shown(heap),
        heap.contains("\tspec.G9#heap([C)I\tjavac/java/spec/G9\t2\t1\toracle\tfail"));
    check("1. the row carries no raw carriage return", !heap.contains("\r"));

    String plain = rows(one("spec.G9#plain([C)I", Verdict.MISMATCH, ok65, ok66));
    check("2. different values, no finding (MISMATCH): detection oracle: " + shown(plain),
        plain.contains("\tspec.G9#plain([C)I\tjavac/java/spec/G9\t2\t1\toracle\tfail"));

    String both = rows(one("spec.G9#both([C)I", Verdict.MISMATCH, ok65 + finding, ok66));
    check("3. different values and a finding (MISMATCH with the heap-shape annotation): detection oracle, not error: " + shown(both),
        both.contains("\tspec.G9#both([C)I\tjavac/java/spec/G9\t2\t1\toracle\tfail"));

    String timeout = rows(one("spec.G9#timeout([C)I", Verdict.MISMATCH, Sides.TIMEOUT_LINE, ok66));
    check("4. a JVM timeout row stays the harness's: detection error: " + shown(timeout),
        timeout.contains("\tspec.G9#timeout([C)I\tjavac/java/spec/G9\t2\t1\terror\tfail"));

    System.out.println(failures == 0 ? "rows: all ok" : "rows: " + failures + " FAIL");
    System.exit(failures == 0 ? 0 : 1);
  }

  static String shown(String text) { return text.strip().replace("\r", "\\r").replace("\t", " | "); }
}
