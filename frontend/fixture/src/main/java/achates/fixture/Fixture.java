package achates.fixture;

import java.nio.file.Path;
import java.util.List;

/**
 * A fixture with a valid header. {@code key} is the path relative to {@code tests/fixtures} (docs/fixture-format.md
 * section 1); {@code pkg} is the package of the source ({@code null} when none was found); {@code primary} is the binary
 * name of the primary class, slash-separated, or {@code null} when the source is not Java or an assembler listing.
 */
public record Fixture(String key, Path file, String ext, String pkg, String primary, Header header, List<String> awaits) {

  /** The single classification of fixture kind, shared by every reader. */
  public Kind kind() {
    if (header.stop() != null) return Kind.STOP;
    if (ext.equals("ir")) return Kind.DOCUMENT;
    return Kind.EXECUTABLE;
  }

  public enum Kind { EXECUTABLE, STOP, DOCUMENT }

  public boolean stop() { return kind() == Kind.STOP; }

  /** A checker document, with no executable class files. */
  public boolean document() { return kind() == Kind.DOCUMENT; }

  public boolean executable() { return kind() == Kind.EXECUTABLE; }

  /** Readers that do not judge checker documents keep stop fixtures for their shared extraction judgment. */
  public static FixtureSet withoutDocuments(FixtureSet set) {
    return new FixtureSet(set.root(), set.fixtures().stream().filter(f -> !f.document()).toList(),
        set.errors(), set.files(), set.unmatched());
  }

  /**
   * The tasks this fixture waits for at milestone {@code current}: the {@code awaits} (named by an entry of "Waiting fixtures" and with no
   * Done line) that are not of an earlier milestone (section 3.1). Empty: nothing holds it back.
   */
  public List<String> waitingFor(int current) {
    return awaits.stream().filter(id -> Milestone.isAtLeast(Waiting.milestoneOf(id), current)).toList();
  }

  /** True when one of the parts is active at milestone {@code current}, and no task holds the fixture back (section 3.1). The one function that decides it. */
  public boolean active(int current) {
    return waitingFor(current).isEmpty() && header.parts().stream().anyMatch(p -> Milestone.isAtMost(p.milestone(), current));
  }

  /** True when {@code p} is held back by tasks alone: not of a later milestone (that is deferred), and {@link #waitingFor} is not empty. */
  public boolean waits(Part p, int current) {
    return Milestone.isAtMost(p.milestone(), current) && !waitingFor(current).isEmpty();
  }

  /** {@code waiting <key>::<selector> (<ids>)}, one per waiting part (section 3.1). */
  public List<String> waitingLines(int current) {
    List<String> ids = waitingFor(current);
    return header.parts().stream().filter(p -> waits(p, current)).map(p -> "waiting " + key + "::" + p.selectorText() + " (" + String.join(", ", ids) + ")").toList();
  }

  /** The compilers of the file part, in the order written. */
  public List<String> compilers() {
    return header.parts().get(0).compilers();
  }

  /** {@code key} without its extension: the name of the fixture's output directory. */
  public String stem() {
    int dot = key.lastIndexOf('.');
    return dot < 0 ? key : key.substring(0, dot);
  }
}
