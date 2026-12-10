package achates.evidence;

import java.util.List;
import java.util.Map;

/**
 * Which checks of the heap-shape monitor (PLAN §9.2, {@code docs/notes/heap-monitor.md}) are evidence for a sharing code (docs/fixture-format.md 6.1, "Why"):
 * {@code ALIAS_STORE}: (1) or (2); {@code ALIAS_RETURN}: (3) or (1); {@code ALIAS_ARGS}: (5), at a call.
 */
public final class SharingChecks {
  private SharingChecks() {}

  private static final Map<String, List<Integer>> TABLE = Map.of("ALIAS_STORE", List.of(1, 2), "ALIAS_RETURN", List.of(3, 1), "ALIAS_ARGS", List.of(5));

  /** The checks that are evidence for {@code code}, or {@code null} when {@code code} is not a sharing code. */
  public static List<Integer> of(String code) {
    return TABLE.get(code);
  }
}
