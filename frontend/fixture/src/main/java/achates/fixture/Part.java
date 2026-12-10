package achates.fixture;

import java.util.List;
import java.util.Set;

/**
 * One judged part of a fixture header after the file part and the method part are merged
 * (docs/fixture-format.md section 4). {@code selector} is {@code null} for the implicit entry.
 */
public record Part(
    String selector,
    int line,
    String source,
    String feature,
    List<String> compilers,
    int milestone,
    String verdict,
    List<Reason> reasons,
    Set<String> evidence,
    List<Witness> witnesses,
    List<String> covers,
    List<Bound> bounds) {

  public boolean accept() {
    return verdict.equals("ACCEPT");
  }

  /** {@code <path>::<selector>} spelling used by the deferred lines; {@code *} for the implicit entry. */
  public String selectorText() {
    return selector == null ? "*" : selector;
  }

  /** {@code CODE} or {@code CODE:detail}; {@code detail} is {@code null} for a bare code. */
  public record Reason(String code, String detail) {
    @Override
    public String toString() {
      return detail == null ? code : code + ":" + detail;
    }
  }

  /** A witness: {@code kind} is {@code null} in the single-kind form. */
  public record Witness(String kind, String cls, String method) {}

  /** {@code <target> in <lo>..<hi>}; the target is a parameter name, {@code #<i>}, or {@code len(...)} of either. */
  public record Bound(String target, long lo, long hi) {}
}
