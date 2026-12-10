package achates.fixture;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * The fixtures that wait for a task (docs/fixture-format.md section 3.1): the entries of the {@code ## Waiting fixtures} section of
 * {@code STATUS.md}, and the tasks that have a line in {@code ## Done this milestone}. A fixture whose file matches an entry is judged
 * once every task the entries name is done, a task being done when it has a Done line or belongs to an earlier milestone.
 *
 * <p>{@code entries} are the parsed lines; {@code done} the ids of the Done lines; {@code errors} the lines that start with {@code "- "} in
 * the section and do not parse (rule {@code waiting-syntax}, file {@code STATUS.md}).
 */
public record Waiting(List<Entry> entries, Set<String> done, List<FixtureError> errors) {
  public static final String STATUS = "STATUS.md";
  static final String SECTION = "## Waiting fixtures";
  static final String DONE_SECTION = "## Done this milestone";

  /** {@code path} is relative to the repository root ({@code tests/fixtures/...}); a directory ends in {@code /}. */
  public record Entry(String path, List<String> ids, int line) {
    /** True when the fixture file {@code tests/fixtures/<key>} is the entry's file or under its directory. */
    public boolean matches(String key) {
      String file = FixtureSet.DIRECTORY + "/" + key;
      return path.endsWith("/") ? file.startsWith(path) : file.equals(path);
    }
  }

  private static final String ID = "M[0-9]+-[A-Za-z0-9]+(?:-[A-Za-z0-9]+)*";
  private static final Pattern ID_PATTERN = Pattern.compile(ID);
  private static final Pattern ENTRY = Pattern.compile("- `([^`]+)` · (" + ID + "(?:, " + ID + ")*)(?: · .*)?");
  private static final Pattern DONE = Pattern.compile("- (" + ID + ") · .*");

  /** Nothing waits: no {@code STATUS.md}, or none of the section. */
  public static Waiting none() {
    return new Waiting(List.of(), Set.of(), List.of());
  }

  public static Waiting read(Path repo) {
    Path status = repo.resolve(STATUS);
    if (!Files.isRegularFile(status)) {
      return none();
    }
    List<String> lines;
    try {
      lines = Files.readAllLines(status, StandardCharsets.UTF_8);
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
    List<Entry> entries = new ArrayList<>();
    Set<String> done = new HashSet<>();
    List<FixtureError> errors = new ArrayList<>();
    String section = null;
    boolean comment = false;
    for (int i = 0; i < lines.size(); i++) {
      String line = lines.get(i);
      if (line.startsWith("## ")) {
        section = line.strip();
        comment = false;
        continue;
      }
      boolean inComment = comment;
      if (comment) {
        comment = !line.contains("-->");
      } else if (line.strip().startsWith("<!--")) {
        comment = !line.contains("-->");
        inComment = true;
      }
      if (inComment || !line.startsWith("- ")) {
        continue;
      }
      if (DONE_SECTION.equals(section)) {
        Matcher m = DONE.matcher(line);
        if (m.matches() && validMilestone(m.group(1))) {
          done.add(m.group(1));
        }
      } else if (SECTION.equals(section)) {
        Matcher m = ENTRY.matcher(line);
        String why = null;
        if (!m.matches()) {
          why = "an entry is - `<path>` · <task id>, <task id>… [· <text>], a task id being M<n>-<name> (docs/fixture-format.md section 3.1)";
        } else if (!m.group(1).startsWith(FixtureSet.DIRECTORY + "/") || m.group(1).equals(FixtureSet.DIRECTORY + "/") || m.group(1).contains("//") || m.group(1).contains("..")) {
          why = "the path is a file or a directory (ending in /) under " + FixtureSet.DIRECTORY + "/, relative to the repository root";
        } else if (List.of(m.group(2).split(", ")).stream().anyMatch(id -> !validMilestone(id))) {
          why = "a task id's M<n> is a token on PLAN section 14's road (docs/fixture-format.md section 3.1)";
        }
        if (why != null) {
          errors.add(new FixtureError(STATUS, i + 1, "waiting-syntax", why));
        } else {
          entries.add(new Entry(m.group(1), List.of(m.group(2).split(", ")), i + 1));
        }
      }
    }
    return new Waiting(List.copyOf(entries), Set.copyOf(done), List.copyOf(errors));
  }

  /** The milestone number of a task id {@code M<n>-<name>}. */
  public static int milestoneOf(String id) {
    Matcher m = ID_PATTERN.matcher(id);
    if (!m.matches()) {
      throw new IllegalArgumentException("not a task id: " + id);
    }
    int milestone = Milestone.parse(id.substring(0, id.indexOf('-')));
    if (milestone < 0) {
      throw new IllegalArgumentException("task id has no milestone on the road: " + id);
    }
    return milestone;
  }

  private static boolean validMilestone(String id) {
    return Milestone.parse(id.substring(0, id.indexOf('-'))) >= 0;
  }

  /** Every task named by an entry that matches {@code key}, in the order of the entries, once each. */
  public List<String> named(String key) {
    Set<String> ids = new LinkedHashSet<>();
    for (Entry e : entries) {
      if (e.matches(key)) {
        ids.addAll(e.ids());
      }
    }
    return List.copyOf(ids);
  }

  /** The tasks {@link #named} for {@code key} that have no Done line. A task of an earlier milestone is done as well, but that depends on the milestone: see {@link Fixture#waitingFor}. */
  public List<String> awaited(String key) {
    return named(key).stream().filter(id -> !done.contains(id)).toList();
  }
}
