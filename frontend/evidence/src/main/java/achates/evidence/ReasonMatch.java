package achates.evidence;

import achates.fixture.Part;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * The comparison of a part's {@code reason} with the reasons of the checker's manifest entry for the method (docs/fixture-format.md 3.2):
 * <ol>
 *   <li>the set of codes is the same;
 *   <li>a code the header lists bare matches any number of manifest reasons of that code, with any details;
 *   <li>a code the header lists with details: each listed detail occurs in a manifest reason of that code, and the manifest has no reason of that code
 *       with another detail (a reason with no detail is another detail).
 * </ol>
 * The details are compared byte for byte.
 */
public final class ReasonMatch {
  private ReasonMatch() {}

  /** A reason of the manifest: {@code detail} is {@code null} when the reason has none. */
  public record Found(String code, String detail) {
    @Override
    public String toString() {
      return detail == null ? code : code + ":" + detail;
    }
  }

  /** The problems of {@code manifest} against {@code listed}: empty when they match, else one sentence for each difference. */
  public static List<String> compare(List<Part.Reason> listed, List<Found> manifest) {
    Map<String, Set<String>> want = new LinkedHashMap<>();   // code -> the listed details; an empty set is the bare code
    for (Part.Reason r : listed) {
      Set<String> details = want.computeIfAbsent(r.code(), k -> new LinkedHashSet<>());
      if (r.detail() != null) {
        details.add(r.detail());
      }
    }
    Map<String, List<String>> have = new LinkedHashMap<>();   // code -> the details in the manifest, "" for none
    for (Found f : manifest) {
      have.computeIfAbsent(f.code(), k -> new ArrayList<>()).add(f.detail() == null ? "" : f.detail());
    }
    List<String> problems = new ArrayList<>();
    for (String code : want.keySet()) {
      if (!have.containsKey(code)) {
        problems.add("the header lists " + code + ", the manifest does not (it has " + show(manifest) + ")");
      }
    }
    for (String code : have.keySet()) {
      if (!want.containsKey(code)) {
        problems.add("the manifest has " + code + " (" + String.join(", ", have.get(code).stream().distinct().map(d -> d.isEmpty() ? code : code + ":" + d).toList()) + "), the header does not list it");
      }
    }
    for (Map.Entry<String, Set<String>> w : want.entrySet()) {
      List<String> there = have.get(w.getKey());
      if (there == null || w.getValue().isEmpty()) {
        continue;
      }
      for (String d : w.getValue()) {
        if (!there.contains(d)) {
          problems.add("the header lists " + w.getKey() + ":" + d + ", the manifest has no such reason (its " + w.getKey() + " reasons: " + shown(w.getKey(), there) + ")");
        }
      }
      for (String d : new LinkedHashSet<>(there)) {
        if (!w.getValue().contains(d)) {
          problems.add("the manifest has " + (d.isEmpty() ? w.getKey() + " with no detail" : w.getKey() + ":" + d) + ", which the header does not list");
        }
      }
    }
    return problems;
  }

  private static String shown(String code, List<String> details) {
    return String.join(", ", details.stream().distinct().map(d -> d.isEmpty() ? code : code + ":" + d).toList());
  }

  private static String show(List<Found> manifest) {
    return manifest.isEmpty() ? "no reason" : String.join(", ", manifest.stream().map(Found::toString).distinct().toList());
  }
}
