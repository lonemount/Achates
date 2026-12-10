package achates.license;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * The licensing lines of a {@code SOURCE.md} (`docs/licenses.md`, "SOURCE.md"): a line {@code SPDX: <expression>} that says what upstream states, and,
 * when the expression is a choice ({@code A OR B}), a line {@code Taken: <id>} that names the one this copy is under. A list marker ({@code -}, {@code *})
 * and {@code **bold**} around the label are allowed in standalone license-line inputs. In a complete adapter document only the header is read.
 *
 * @param ids the identifiers of the expression, in order
 * @param choice whether the expression is a choice ({@code OR}); with one identifier it is neither
 * @param taken the identifier taken, for a choice; null otherwise
 */
public record SourceMd(List<String> ids, boolean choice, String taken) {

  /** The identifiers the copy is under: the taken one for a choice, every one of the expression otherwise. */
  public List<String> effective() {
    return choice ? List.of(taken) : ids;
  }

  private static final Pattern LINE = Pattern.compile("^\\s*(?:[-*+]\\s+)?(?:\\*\\*)?(SPDX|Taken)(?:\\*\\*)?:(?:\\*\\*)?\\s*(.*?)\\s*$");
  private static final Pattern HEADER_LINE = Pattern.compile("^- (SPDX|Taken): (.+)$");
  private static final Pattern ID = Pattern.compile("[A-Za-z0-9][A-Za-z0-9.+-]*");

  /** Thrown for a {@code SOURCE.md} whose licensing lines are missing, repeated or unreadable. */
  public static final class Invalid extends Exception {
    private static final long serialVersionUID = 1L;

    Invalid(String message) {
      super(message);
    }
  }

  /** Reads the licensing lines of a {@code SOURCE.md}. */
  public static SourceMd parse(String text) throws Invalid {
    String spdx = null;
    String taken = null;
    String[] lines = text.split("\n", -1);
    boolean document = text.startsWith("# ");
    int start = document ? 4 : 0;
    for (int i = start; i < lines.length; i++) {
      String line = lines[i];
      if (line.isEmpty()) break;
      Matcher m = (document ? HEADER_LINE : LINE).matcher(line);
      if (!m.matches()) {
        continue;
      }
      String value = m.group(2).replace("`", "");
      if (m.group(1).equals("SPDX")) {
        if (spdx != null) {
          throw new Invalid("more than one SPDX line");
        }
        spdx = value;
      } else {
        if (taken != null) {
          throw new Invalid("more than one Taken line");
        }
        taken = value;
      }
    }
    if (spdx == null) {
      throw new Invalid("no line 'SPDX: <identifier>'");
    }
    List<String> ids = new ArrayList<>();
    Boolean choice = null;
    String rest = spdx;
    while (true) {
      Matcher id = ID.matcher(rest);
      if (!id.lookingAt()) {
        throw new Invalid("the SPDX expression '" + spdx + "' is not a list of identifiers joined by one of AND, OR");
      }
      ids.add(id.group());
      rest = rest.substring(id.end());
      if (rest.isEmpty()) {
        break;
      }
      Matcher op = Pattern.compile("^ (AND|OR) ").matcher(rest);
      if (!op.find()) {
        throw new Invalid("the SPDX expression '" + spdx + "' is not a list of identifiers joined by one of AND, OR (no parentheses, no WITH)");
      }
      boolean or = op.group(1).equals("OR");
      if (choice != null && choice != or) {
        throw new Invalid("the SPDX expression '" + spdx + "' mixes AND and OR");
      }
      choice = or;
      rest = rest.substring(op.end());
    }
    boolean isChoice = Boolean.TRUE.equals(choice);
    if (isChoice) {
      if (taken == null) {
        throw new Invalid("the SPDX expression '" + spdx + "' is a choice: a line 'Taken: <identifier>' names the one taken");
      }
      if (!ids.contains(taken)) {
        throw new Invalid("'Taken: " + taken + "' is not one of the choices of '" + spdx + "'");
      }
    } else if (taken != null) {
      throw new Invalid("a 'Taken' line, but '" + spdx + "' is not a choice");
    }
    return new SourceMd(List.copyOf(ids), isChoice, isChoice ? taken : null);
  }
}
