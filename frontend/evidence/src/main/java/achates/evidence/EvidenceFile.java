package achates.evidence;

import java.util.List;

/**
 * The result of {@code achates evidence} for one fixture under one compiler: one entry for each judged method of each active part, in the order of the
 * parts and of the class file. The text is the file under {@code tests/fixtures/expected/evidence/<compiler>/<stem>.evidence.json}. It holds nothing that
 * depends on the profile, the seed or the machine (not the rows of a differential run, not a time), so a result that did not change gives the same bytes.
 *
 * <pre>
 * {
 *   "schema": "achates-evidence/0.1",
 *   "fixture": "java/spec/Arith.java",
 *   "compiler": "javac",
 *   "methods": [
 *     {"id": "spec.Arith#add(II)I", "verdict": "ACCEPT", "manifest": "ACCEPTED", "reasons": [], "evidence": [{"kind": "diff+monitor", "status": "pass"}]}
 *   ]
 * }
 * </pre>
 *
 * A check's {@code status} is {@code pass} or {@code fail} ({@code pending} is retained for historical results); a result with a {@code fail} is never written as an
 * expected result.
 */
public final class EvidenceFile {
  private EvidenceFile() {}

  public static final String SCHEMA = "achates-evidence/0.1";

  /** One evidence kind of one method: {@code detail} is empty when there is nothing to say. */
  public record Check(String kind, String status, String detail) {
    public static final String PASS = "pass";
    public static final String FAIL = "fail";
    public static final String PENDING = "pending";

    public boolean passed() {
      return status.equals(PASS);
    }
  }

  /**
   * A judged method. {@code verdict} is the header's, {@code manifest} the checker's ({@code ACCEPTED}, {@code REJECTED}, or {@code NONE} when its manifest has no
   * entry for the method), {@code reasons} the manifest's reasons as {@code CODE} or {@code CODE:detail}, {@code problems} what is wrong with the verdict
   * or the reasons (empty when they equal the manifest's).
   */
  public record Judged(String id, String verdict, String manifest, List<String> reasons, List<String> problems, List<Check> checks) {
    public Judged {
      reasons = List.copyOf(reasons);
      problems = List.copyOf(problems);
      checks = List.copyOf(checks);
    }

    /** True when the verdict and reasons equal the manifest's and every check passed (a pending one is not a pass). */
    public boolean passed() {
      return problems.isEmpty() && checks.stream().allMatch(Check::passed);
    }

    /** True when nothing failed: the checks pass or are pending. */
    public boolean failed() {
      return !problems.isEmpty() || checks.stream().anyMatch(c -> c.status().equals(Check.FAIL));
    }
  }

  /** The text of the file for {@code methods}. */
  public static String render(String fixture, String compiler, List<Judged> methods) {
    StringBuilder sb = new StringBuilder();
    sb.append("{\n  \"schema\": ").append(quote(SCHEMA)).append(",\n  \"fixture\": ").append(quote(fixture)).append(",\n  \"compiler\": ").append(quote(compiler))
        .append(",\n  \"methods\": [");
    for (int i = 0; i < methods.size(); i++) {
      Judged j = methods.get(i);
      sb.append(i == 0 ? "\n" : ",\n").append("    {\"id\": ").append(quote(j.id())).append(", \"verdict\": ").append(quote(j.verdict()))
          .append(", \"manifest\": ").append(quote(j.manifest())).append(", \"reasons\": ").append(array(j.reasons())).append(", \"evidence\": [");
      for (int k = 0; k < j.checks().size(); k++) {
        Check c = j.checks().get(k);
        sb.append(k == 0 ? "" : ", ").append("{\"kind\": ").append(quote(c.kind())).append(", \"status\": ").append(quote(c.status()));
        if (!c.detail().isEmpty()) {
          sb.append(", \"detail\": ").append(quote(c.detail()));
        }
        sb.append('}');
      }
      sb.append("]}");
    }
    return sb.append(methods.isEmpty() ? "]\n}\n" : "\n  ]\n}\n").toString();
  }

  private static String array(List<String> items) {
    StringBuilder sb = new StringBuilder("[");
    for (int i = 0; i < items.size(); i++) {
      sb.append(i == 0 ? "" : ", ").append(quote(items.get(i)));
    }
    return sb.append(']').toString();
  }

  static String quote(String s) {
    StringBuilder sb = new StringBuilder("\"");
    for (int i = 0; i < s.length(); i++) {
      char c = s.charAt(i);
      switch (c) {
        case '"' -> sb.append("\\\"");
        case '\\' -> sb.append("\\\\");
        case '\n' -> sb.append("\\n");
        case '\r' -> sb.append("\\r");
        case '\t' -> sb.append("\\t");
        default -> {
          if (c < 0x20) {
            sb.append(String.format("\\u%04x", (int) c));
          } else {
            sb.append(c);
          }
        }
      }
    }
    return sb.append('"').toString();
  }
}
