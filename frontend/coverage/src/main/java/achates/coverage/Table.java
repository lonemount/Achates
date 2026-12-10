package achates.coverage;

import achates.fixture.Milestone;
import achates.fixture.ReasonCodes;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.objectweb.asm.util.Printer;

/**
 * One table of {@code plan/coverage.toml}: the requirements a milestone adds. The file is a small subset of TOML (tables
 * named {@code M<n>}, or {@code M<n>.<name>} for a sub-table that keeps its compilers to itself, keys whose values are arrays of strings, {@code #} comments), read here by hand; anything else is an error
 * with its line, and so is an unknown key, a name that is no opcode, or a token the format of {@code docs/fixture-format.md}
 * section 3.3 would not accept.
 */
public record Table(
    int milestone, String name, List<String> compilers, List<String> opcodes, List<String> descriptors, List<String> constructs, List<String> reasons, List<String> conformance) {

  /** The key names, in the order the file lists them. */
  static final List<String> KEYS = List.of("compilers", "opcodes", "descriptors", "constructs", "reasons", "conformance");

  private static final Pattern HEADER = Pattern.compile("\\[(M[0-9]+)(?:\\.([a-z][a-z0-9-]*))?]");
  private static final Pattern DESCRIPTOR = Pattern.compile("(param|return):(.+)");
  private static final Pattern FIELD_DESCRIPTOR = Pattern.compile("[IJZBSCFD]|\\[+[IJZBSCFD]|\\[*L[^;\\[\\s]+;");
  private static final Pattern CONSTRUCT = Pattern.compile("(pitfall|corner|tricky|rule):[a-z][a-z0-9-]*(?:@(int|long|byte|short|char|boolean|ref))?");
  /** A `rule:` requirement may ask for the part's verdict instead of a width: `rule:<name>@accept`, `rule:<name>@reject`. */
  private static final Pattern RULE_VERDICT = Pattern.compile("rule:[a-z][a-z0-9-]*@(accept|reject)");
  private static final Pattern LDC = Pattern.compile("LDC:[IJFDSC]");
  private static final Set<String> OPCODE_NAMES = opcodeNames();

  private static Set<String> opcodeNames() {
    Set<String> names = new TreeSet<>();
    for (String n : Printer.OPCODES) {
      if (!n.isEmpty()) {
        names.add(n.toUpperCase(Locale.ROOT));
      }
    }
    return names;
  }

  /** {@code M2} for the table {@code [M2]}, {@code M2.kotlin} for the sub-table {@code [M2.kotlin]}. */
  public String key() {
    return "M" + milestone + (name == null ? "" : "." + name);
  }

  /** True for a sub-table {@code [M<n>.<name>]}: its requirements hold under its own compilers only. */
  public boolean sub() {
    return name != null;
  }

  /** What is wrong with the table file, with the line. */
  public static final class TableException extends RuntimeException {
    private static final long serialVersionUID = 1L;

    TableException(String where, int line, String message) {
      super(where + (line > 0 ? ":" + line : "") + ": " + message);
    }
  }

  /** The tables of {@code text} by {@link #key()}, in file order. {@code where} names the file in messages. */
  public static Map<String, Table> parse(String where, String text) {
    Map<String, Table> tables = new LinkedHashMap<>();
    int milestone = -1;
    String name = null;
    Map<String, List<String>> values = new LinkedHashMap<>();
    String[] lines = text.split("\n", -1);
    for (int i = 0; i < lines.length; i++) {
      String line = stripComment(lines[i]).strip();
      if (line.isEmpty()) {
        continue;
      }
      int no = i + 1;
      Matcher h = HEADER.matcher(line);
      if (line.startsWith("[") && !line.contains("=")) {
        if (!h.matches()) {
          throw new TableException(where, no, "'" + line + "' is not a table name [M<n>] or [M<n>.<name>] (name: [a-z][a-z0-9-]*)");
        }
        finish(where, tables, milestone, name, values, no);
        milestone = Milestone.parse(h.group(1));
        if (milestone < 0) {
          throw new TableException(where, no, "'" + h.group(1) + "' is not a milestone on PLAN section 14's road");
        }
        name = h.group(2);
        String key = "M" + milestone + (name == null ? "" : "." + name);
        if (tables.containsKey(key)) {
          throw new TableException(where, no, "table [" + key + "] appears twice");
        }
        values = new LinkedHashMap<>();
        continue;
      }
      int eq = line.indexOf('=');
      if (eq < 0 || milestone < 0) {
        throw new TableException(where, no, milestone < 0 ? "a key before the first table" : "'" + line + "' is not 'key = [...]'");
      }
      String key = line.substring(0, eq).strip();
      if (!KEYS.contains(key)) {
        throw new TableException(where, no, "unknown key '" + key + "' (keys: " + String.join(", ", KEYS) + ")");
      }
      if (values.containsKey(key)) {
        throw new TableException(where, no, "'" + key + "' appears twice in [M" + milestone + "]");
      }
      StringBuilder value = new StringBuilder(line.substring(eq + 1).strip());
      int start = no;
      while (depth(value) > 0) {
        if (++i >= lines.length) {
          throw new TableException(where, start, "the array of '" + key + "' is not closed");
        }
        value.append(' ').append(stripComment(lines[i]).strip());
      }
      values.put(key, array(where, start, key, value.toString()));
    }
    finish(where, tables, milestone, name, values, lines.length);
    return tables;
  }

  private static void finish(String where, Map<String, Table> tables, int milestone, String name, Map<String, List<String>> v, int line) {
    if (milestone < 0) {
      return;
    }
    if (!v.containsKey("compilers") || v.get("compilers").isEmpty()) {
      throw new TableException(where, line, "[" + "M" + milestone + (name == null ? "" : "." + name) + "] has no 'compilers'");
    }
    Table t =
        new Table(
            milestone, name, v.get("compilers"), v.getOrDefault("opcodes", List.of()), v.getOrDefault("descriptors", List.of()), v.getOrDefault("constructs", List.of()), v.getOrDefault("reasons", List.of()),
            v.getOrDefault("conformance", List.of()));
    for (String o : t.opcodes) {
      if (!OPCODE_NAMES.contains(o) && !LDC.matcher(o).matches()) {
        throw new TableException(where, 0, "[" + t.key() + "] opcodes: '" + o + "' is not an ASM opcode name (or LDC:I, LDC:J, ...)");
      }
    }
    for (String d : t.descriptors) {
      Matcher m = DESCRIPTOR.matcher(d);
      if (!m.matches() || !FIELD_DESCRIPTOR.matcher(m.group(2)).matches()) {
        throw new TableException(where, 0, "[" + t.key() + "] descriptors: '" + d + "' is not param:<field descriptor> or return:<field descriptor>");
      }
    }
    for (String c : t.constructs) {
      if (!CONSTRUCT.matcher(c).matches() && !RULE_VERDICT.matcher(c).matches()) {
        throw new TableException(where, 0, "[" + t.key() + "] constructs: '" + c + "' is not <kind>:<name>[@<width>] (docs/fixture-format.md section 3.3) or rule:<name>@accept|reject");
      }
    }
    for (String r : t.reasons) {
      if (!ReasonCodes.table().containsKey(r)) {
        throw new TableException(where, 0, "[" + t.key() + "] reasons: '" + r + "' is not a reason code of docs/fixture-format.md section 6.1");
      }
    }
    tables.put(t.key(), t);
  }

  /** The line without its {@code #} comment; a {@code #} inside a string stays. */
  private static String stripComment(String line) {
    boolean quoted = false;
    for (int i = 0; i < line.length(); i++) {
      char c = line.charAt(i);
      if (c == '"') {
        quoted = !quoted;
      } else if (c == '#' && !quoted) {
        return line.substring(0, i);
      }
    }
    return line;
  }

  private static int depth(CharSequence s) {
    int d = 0;
    boolean quoted = false;
    for (int i = 0; i < s.length(); i++) {
      char c = s.charAt(i);
      if (c == '"') {
        quoted = !quoted;
      } else if (!quoted && c == '[') {
        d++;
      } else if (!quoted && c == ']') {
        d--;
      }
    }
    return d;
  }

  private static List<String> array(String where, int line, String key, String value) {
    if (!value.startsWith("[") || !value.endsWith("]")) {
      throw new TableException(where, line, "'" + key + "' is an array of strings");
    }
    String body = value.substring(1, value.length() - 1);
    List<String> out = new ArrayList<>();
    int i = 0;
    while (true) {
      while (i < body.length() && Character.isWhitespace(body.charAt(i))) {
        i++;
      }
      if (i == body.length()) {
        return out;
      }
      if (body.charAt(i) != '"') {
        throw new TableException(where, line, "'" + key + "': expected a string at '" + body.substring(i, Math.min(body.length(), i + 12)) + "'");
      }
      int end = body.indexOf('"', i + 1);
      if (end < 0) {
        throw new TableException(where, line, "'" + key + "': a string is not closed");
      }
      String item = body.substring(i + 1, end);
      if (item.isEmpty() || item.indexOf('\\') >= 0) {
        throw new TableException(where, line, "'" + key + "': '" + item + "' is empty or has an escape");
      }
      out.add(item);
      i = end + 1;
      while (i < body.length() && Character.isWhitespace(body.charAt(i))) {
        i++;
      }
      if (i < body.length()) {
        if (body.charAt(i) != ',') {
          throw new TableException(where, line, "'" + key + "': expected ',' after \"" + item + "\"");
        }
        i++;
      }
    }
  }
}
