package achates.license;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * The record of what rule 3 read, in a {@code SOURCE.md} ({@code docs/promise/licenses.md} section 3; {@code docs/fixture-format.md} section 13.3): the section
 * {@value #HEADING}, with one line for each text that rule 3 read, and one line for each statement or entry that names a license no covering license file states
 * and that rule 3 let through, with the case that let it through. This class writes the lines (the adapter) and reads them back (the gate's check), so that the two
 * agree on the format; {@link #check} validates the cases against shared reviewed readings using its own code. It
 * does not read upstream: the adapter reads the texts, and its tests and the reviewer's stand-in trees run in the gate.
 */
public final class Rule3Record {
  private Rule3Record() {}

  /** The heading of the section. */
  public static final String HEADING = "## What rule 3 read";
  private static final String DESCRIPTION = "`licenses.md` rule 3: the texts read for the copied files, and each statement or entry in them that names a license no covering license file states, with the case that let it through.";
  private static final String NONE_READ = "No README, `COPYRIGHT`, `NOTICE`, metadata or by-path file was read.";

  /** The three cases that let a statement or an entry through, in the words of the promise. */
  public enum Kind {
    SHARE_OF_TREE("share of the tree, at its root"),
    PATHS_HOLD_NONE("paths that hold none of the files"),
    LICENSEREF("LicenseRef that adds nothing");

    final String words;

    Kind(String words) {
      this.words = words;
    }
  }

  /**
   * A statement or an entry that names such a license and that rule 3 let through.
   *
   * @param path the upstream path of the text
   * @param line the line of the statement in it, from 1
   * @param kind the case
   * @param argument for {@link Kind#PATHS_HOLD_NONE} the paths (as upstream has them), for {@link Kind#LICENSEREF} the text of the {@code LicenseRef}, as a
   *     one-element list; empty for {@link Kind#SHARE_OF_TREE}
   * @param statement the statement or entry, verbatim
   * @param readWith the headings, list labels and table cells it is read with, verbatim
   */
  public record Passed(String path, int line, Kind kind, List<String> argument, String statement, List<String> readWith) {}

  /** What the section holds: the texts read, by upstream path, and the statements and entries let through. */
  public record Record(List<String> read, List<Passed> passed) {}

  /** Thrown when the record is missing or a line of it is not of the form. */
  public static final class Invalid extends Exception {
    private static final long serialVersionUID = 1L;

    Invalid(String message) {
      super(message);
    }
  }

  // ---- writing -----------------------------------------------------------------------------------------------------------------------------------------

  /** The section, with its heading and a final line break. */
  public static String render(Record r) {
    StringBuilder sb = new StringBuilder();
    sb.append(HEADING).append("\n\n");
    sb.append(DESCRIPTION).append("\n\n");
    if (r.read().isEmpty()) {
      sb.append(NONE_READ).append('\n');
    }
    for (String p : r.read()) {
      sb.append("- Rule 3 read: `").append(p).append("`\n");
    }
    for (Passed s : r.passed()) {
      sb.append("- Rule 3 statement: `").append(s.path()).append("`, line ").append(s.line()).append(", ").append(s.kind().words);
      switch (s.kind()) {
        case SHARE_OF_TREE -> {}
        case PATHS_HOLD_NONE -> sb.append(' ').append(array(s.argument()));
        case LICENSEREF -> sb.append(' ').append(string(s.argument().isEmpty() ? "" : s.argument().get(0)));
      }
      sb.append(": ").append(string(s.statement())).append(" (read with ").append(array(s.readWith())).append(")\n");
    }
    return sb.toString();
  }

  private static String string(String s) {
    StringBuilder sb = new StringBuilder("\"");
    for (int i = 0; i < s.length(); i++) {
      char c = s.charAt(i);
      switch (c) {
        case '"' -> sb.append("\\\"");
        case '\\' -> sb.append("\\\\");
        case '\n' -> sb.append("\\n");
        case '\r' -> sb.append("\\r");
        case '\t' -> sb.append("\\t");
        // JSON strings are inline Markdown text, not code spans. Encode Markdown metacharacters.
        case '<', '>', '&', '`', '*', '_', '[', ']' -> sb.append(String.format("\\u%04x", (int) c));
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

  private static String array(List<String> l) {
    StringBuilder sb = new StringBuilder("[");
    for (int i = 0; i < l.size(); i++) {
      sb.append(i == 0 ? "" : ", ").append(string(l.get(i)));
    }
    return sb.append(']').toString();
  }

  // ---- reading -----------------------------------------------------------------------------------------------------------------------------------------

  /** A cursor over one line. */
  private static final class Cursor {
    final String s;
    int i;

    Cursor(String s, int i) {
      this.s = s;
      this.i = i;
    }

    boolean eat(String t) {
      if (s.startsWith(t, i)) {
        i += t.length();
        return true;
      }
      return false;
    }

    void expect(String t) throws Invalid {
      if (!eat(t)) {
        throw new Invalid("expected '" + t + "' at column " + (i + 1));
      }
    }

    String string() throws Invalid {
      expect("\"");
      StringBuilder sb = new StringBuilder();
      while (i < s.length()) {
        char c = s.charAt(i++);
        if (c == '"') {
          return sb.toString();
        }
        if (c != '\\') {
          sb.append(c);
          continue;
        }
        if (i >= s.length()) {
          break;
        }
        char e = s.charAt(i++);
        switch (e) {
          case '"', '\\', '/' -> sb.append(e);
          case 'n' -> sb.append('\n');
          case 'r' -> sb.append('\r');
          case 't' -> sb.append('\t');
          case 'u' -> {
            if (i + 4 > s.length()) {
              throw new Invalid("a short \\u escape");
            }
            try {
              sb.append((char) Integer.parseInt(s.substring(i, i + 4), 16));
            } catch (NumberFormatException x) {
              throw new Invalid("a bad \\u escape");
            }
            i += 4;
          }
          default -> throw new Invalid("a bad escape \\" + e);
        }
      }
      throw new Invalid("a string that does not end");
    }

    List<String> array() throws Invalid {
      expect("[");
      List<String> out = new ArrayList<>();
      if (eat("]")) {
        return out;
      }
      while (true) {
        out.add(string());
        if (eat("]")) {
          return out;
        }
        expect(", ");
      }
    }
  }

  private static final Pattern READ = Pattern.compile("^- Rule 3 read: `([^`]+)`$");

  /** The record in a {@code SOURCE.md}: every line from {@link #HEADING} to EOF. */
  public static Record parse(String sourceMd) throws Invalid {
    String normalized = sourceMd.replace("\r\n", "\n");
    if (normalized.indexOf('\r') >= 0) {
      throw new Invalid("SOURCE.md has a CR that is not part of a CRLF");
    }
    String[] lines = normalized.split("\n", -1);
    int at = -1;
    for (int i = 0; i < lines.length; i++) {
      if (lines[i].matches(" {0,3}" + Pattern.quote(HEADING))) {
        if (at >= 0) {
          throw new Invalid("more than one section '" + HEADING + "'");
        }
        at = i;
      }
    }
    if (at < 0) {
      throw new Invalid("no record of what rule 3 read (the section '" + HEADING + "')");
    }
    List<String> read = new ArrayList<>();
    List<Passed> passed = new ArrayList<>();
    for (int i = at + 1; i < lines.length; i++) {
      String l = lines[i];
      Matcher m = READ.matcher(l);
      if (m.matches()) {
        read.add(m.group(1));
      } else if (l.startsWith("- Rule 3 statement:")) {
        try {
          passed.add(statement(l));
        } catch (Invalid e) {
          throw new Invalid("a statement line is not of the form (" + e.getMessage() + "): " + l);
        }
      } else if (!l.isEmpty() && !l.equals(DESCRIPTION) && !l.equals(NONE_READ)) {
        throw new Invalid("a line of the record that is neither a text read nor a statement: " + l);
      }
    }
    return new Record(List.copyOf(read), List.copyOf(passed));
  }

  private static Passed statement(String line) throws Invalid {
    Cursor c = new Cursor(line, 0);
    c.expect("- Rule 3 statement: `");
    int end = line.indexOf('`', c.i);
    if (end < 0) {
      throw new Invalid("no path");
    }
    String path = line.substring(c.i, end);
    c.i = end + 1;
    c.expect(", line ");
    int from = c.i;
    while (c.i < line.length() && Character.isDigit(line.charAt(c.i))) {
      c.i++;
    }
    if (c.i == from || c.i - from > 9) {
      throw new Invalid("no line number");
    }
    int n = Integer.parseInt(line.substring(from, c.i));
    c.expect(", ");
    Kind kind = null;
    for (Kind k : Kind.values()) {
      if (c.eat(k.words)) {
        kind = k;
        break;
      }
    }
    if (kind == null) {
      throw new Invalid("the case is none of: " + String.join("; ", List.of(Kind.SHARE_OF_TREE.words, Kind.PATHS_HOLD_NONE.words, Kind.LICENSEREF.words)));
    }
    List<String> argument = List.of();
    switch (kind) {
      case SHARE_OF_TREE -> {}
      case PATHS_HOLD_NONE -> {
        c.expect(" ");
        argument = c.array();
      }
      case LICENSEREF -> {
        c.expect(" ");
        argument = List.of(c.string());
      }
    }
    c.expect(": ");
    String statement = c.string();
    c.expect(" (read with ");
    List<String> readWith = c.array();
    c.expect(")");
    if (c.i != line.length()) {
      throw new Invalid("text after the line's end");
    }
    return new Passed(path, n, kind, List.copyOf(argument), statement, List.copyOf(readWith));
  }

  // ---- the check ---------------------------------------------------------------------------------------------------------------------------------------

  /** Checks only attestations present in a reviewed reading. No prose grammar can authorize a line. */
  public static List<String> check(String sourceMd) {
    Record r;
    try {
      r = parse(sourceMd);
    } catch (Invalid e) {
      return List.of(e.getMessage());
    }
    List<String> errors = new ArrayList<>();
    SourceDocument document = null;
    try {
      document = SourceDocument.parse(sourceMd);
    } catch (Invalid e) {
      errors.add(e.getMessage());
    }
    List<String> copied = new ArrayList<>();
    if (document != null) {
      copied.add(document.path());
      document.licenses().forEach(f -> copied.add(f.path()));
    }
    for (Passed p : r.passed()) {
      String where = p.path() + " line " + p.line() + ": ";
      if (!r.read().contains(p.path()) || p.line() < 1) {
        errors.add(where + "statement is not a text read, or has no positive line");
      }
      switch (p.kind()) {
        case SHARE_OF_TREE -> {
          if (!ReviewedReadings.rootProsePath(p.path())) {
            errors.add(where + "a share of the tree, at its root, from a text that is not at the root README, COPYRIGHT or NOTICE");
          } else if (!p.argument().isEmpty() || !ReviewedReadings.all().stream()
              .filter(a -> a.kind() == ReviewedReadings.Kind.PROSE)
              .flatMap(a -> a.statements().stream())
              .anyMatch(a -> a.target() == ReviewedReadings.Target.SHARE && !a.restricted() && !a.choice()
                  && a.line() == p.line() && a.words().equals(p.statement()) && a.context().containsAll(p.readWith()))) {
            // Historical diagnostic labels only; none can permit a line.
            errors.add(where + "a share of the tree, at its root, but the statement has the word or context which bounds the share or points to a place,"
                + " or has no word of quantity attested: no reviewed case-1 statement");
          }
        }
        case PATHS_HOLD_NONE -> {
          errors.add(where + "case 2 is unsupported by reviewed readings; a path or its context may hold the copied file (holds the copied file)");
          // Retain the old rejection diagnostic for an explicitly recorded path that demonstrably holds the copy.
          // This check cannot permit case 2, whose unconditional rejection above is independent of it.
          if (document != null) {
            for (String path : p.argument()) {
              try {
                String target = java.nio.file.Path.of(path).normalize().toString();
                String file = document.path();
                if (target.isEmpty() || file.equals(target) || file.startsWith(target + "/")) {
                  errors.add(where + "the recorded path '" + path + "' holds the copied file " + file);
                }
              } catch (IllegalArgumentException e) {
                errors.add(where + "the recorded path cannot be resolved");
              }
            }
          }
        }
        case LICENSEREF -> {
          if (!p.readWith().isEmpty() || !byPath(p.path(), copied) || p.argument().size() != 1 || !ReviewedReadings.all().stream()
              .anyMatch(a -> a.kind() == ReviewedReadings.Kind.LICENSE_REF && a.addsNothing()
                  && a.text().equals(p.argument().get(0)))) {
            errors.add(where + "no reviewed LicenseRef that adds nothing, or text is not from a by-path file");
          } else {
            try {
              List<String> ids = RecordedByPath.licenses(p.path(), p.statement(), copied);
              List<String> covering = SourceMd.parse(sourceMd).effective();
              boolean attested = false;
              for (String id : ids) {
                if (id.startsWith("LicenseRef-")) {
                  String refPath = "LICENSES/" + id + ".txt";
                  var reading = ReviewedReadings.all().stream()
                      .filter(a -> a.kind() == ReviewedReadings.Kind.LICENSE_REF && a.addsNothing()
                          && a.path().equals(refPath) && r.read().contains(refPath))
                      .findFirst().orElse(null);
                  if (reading == null || r.passed().stream().noneMatch(other -> other.kind() == Kind.LICENSEREF
                      && other.path().equals(p.path()) && other.line() == p.line() && other.statement().equals(p.statement())
                      && other.argument().equals(List.of(reading.text())))) {
                    errors.add(where + "recorded entry names a LicenseRef without its reviewed text: " + id);
                  } else if (reading.text().equals(p.argument().getFirst())) {
                    attested = true;
                  }
                } else if (!covering.contains(id)) {
                  errors.add(where + "recorded entry names a non-covering license: " + id);
                }
              }
              if (!attested) errors.add(where + "recorded entry names no LicenseRef for the attested text");
            } catch (Invalid | SourceMd.Invalid e) {
              errors.add(where + "invalid recorded LicenseRef entry: " + e.getMessage());
            }
          }
        }
      }
    }
    return errors;
  }

  private static boolean byPath(String path, List<String> copied) {
    if (path.startsWith("/") || path.contains("\\") || path.contains("//") || List.of(path.split("/")).contains("..")
        || List.of(path.split("/")).contains(".")) return false;
    if (copied.isEmpty()) return false;
    if (path.equals(".reuse/dep5") || path.equals("debian/copyright") || path.equals("REUSE.toml")) return true;
    if (path.endsWith("/REUSE.toml")) {
      String directory = path.substring(0, path.length() - "REUSE.toml".length());
      return copied.stream().anyMatch(file -> file.startsWith(directory));
    }
    return copied.stream().anyMatch(file -> path.equals(file + ".license"));
  }
}
