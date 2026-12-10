package achates.adapt;

import achates.license.LicenseMatcher;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Closed by-path grammars of decision M4-T8e, item 6. The entire file must fit before any entry applies. */
final class ByPath {
  private ByPath() {}

  record Entry(String path, int line, String text, String base, List<String> patterns,
               List<String> licenses, List<String> values) {}
  static final class Unreadable extends Exception {
    private static final long serialVersionUID = 1L;
    Unreadable(String message) { super(message); }
  }

  private record Field(int line, String value) {}
  private static final Pattern FIELD = Pattern.compile("^([A-Za-z0-9-]+):[ \\t]*(.*)$");

  private static String[] lines(String path, String text) throws Unreadable {
    if (text.indexOf('\r') >= 0 || text.indexOf('\u0000') >= 0) throw bad(path, "requires LF and no NUL");
    return text.split("\n", -1);
  }
  private static Unreadable bad(String path, String detail) {
    return new Unreadable(path + ": outside the closed by-path grammar: " + detail);
  }

  static List<Entry> debian(String path, String text) throws Unreadable {
    String[] lines = lines(path, text);
    List<Entry> entries = new ArrayList<>();
    boolean header = true;
    for (int i = 0; i < lines.length;) {
      if (lines[i].isEmpty()) { i++; continue; }
      int start = i;
      Map<String, Field> fields = new LinkedHashMap<>();
      String current = null;
      while (i < lines.length && !lines[i].isEmpty()) {
        String l = lines[i];
        if (l.isBlank()) throw bad(path, "whitespace-only line " + (i + 1));
        if (l.startsWith(" ") || l.startsWith("\t")) {
          if (current == null || current.equals("License")) throw bad(path, "continuation without a field, or multi-line License");
          Field f = fields.get(current);
          fields.put(current, new Field(f.line(), f.value() + "\n" + l));
        } else {
          Matcher m = FIELD.matcher(l);
          if (!m.matches() || fields.containsKey(m.group(1))) throw bad(path, "bad or duplicate field at line " + (i + 1));
          current = m.group(1);
          fields.put(current, new Field(i + 1, m.group(2)));
        }
        i++;
      }
      if (header) {
        if (!fields.containsKey("Format") || fields.keySet().stream()
            .anyMatch(k -> !List.of("Format", "Upstream-Name", "Upstream-Contact", "Source").contains(k))) {
          throw bad(path, "first paragraph must have Format and only header fields");
        }
        header = false;
      } else {
        if (!fields.keySet().equals(java.util.Set.of("Files", "Copyright", "License"))) {
          throw bad(path, "each Files paragraph must have exactly Files, Copyright and License");
        }
        Field lic = fields.get("License");
        List<String> patterns = List.of(fields.get("Files").value().strip().split("\\s+"));
        validatePatterns(path, patterns);
        expression(path, lic.value());
        entries.add(new Entry(path, lic.line(), String.join("\n", java.util.Arrays.copyOfRange(lines, start, i)),
            "", patterns, List.of(lic.value()), List.of(fields.get("Copyright").value())));
      }
    }
    if (header) throw bad(path, "no Format paragraph");
    return entries;
  }

  /** SPDX conjunctions only: no alternatives, exceptions, unknown operators or identifiers. */
  static List<String> expression(String path, String value) throws Unreadable {
    String[] ids = value.split(" AND ", -1);
    for (String id : ids) {
      if (!LicenseMatcher.ALLOWLIST.contains(id) && !id.matches("LicenseRef-[A-Za-z0-9.-]+")) {
        throw bad(path, "license expression is not a conjunction of pinned identifiers or LicenseRef identifiers");
      }
    }
    return List.of(ids);
  }

  static List<Entry> dotLicense(String path, String text, String file) throws Unreadable {
    List<String> licenses = new ArrayList<>();
    List<String> values = new ArrayList<>();
    for (String line : lines(path, text)) {
      if (line.isEmpty()) continue;
      Matcher m = FIELD.matcher(line);
      if (!m.matches()) throw bad(path, "not an SPDX field line");
      switch (m.group(1)) {
        case "SPDX-License-Identifier" -> { expression(path, m.group(2)); licenses.add(m.group(2)); }
        case "SPDX-FileCopyrightText" -> values.add(m.group(2));
        default -> throw bad(path, "unknown SPDX field " + m.group(1));
      }
    }
    if (licenses.isEmpty()) throw bad(path, "no SPDX-License-Identifier");
    return List.of(new Entry(path, 1, text, "", List.of(file), List.copyOf(licenses), List.copyOf(values)));
  }

  private static final Pattern KEY = Pattern.compile("^([A-Za-z][A-Za-z0-9-]*)[ \\t]*=[ \\t]*(.*)$");

  static List<Entry> reuse(String path, String base, String text) throws Unreadable {
    String[] lines = lines(path, text);
    List<Entry> entries = new ArrayList<>();
    Map<String, List<String>> fields = null;
    List<String> values = new ArrayList<>();
    StringBuilder body = new StringBuilder();
    boolean version = false;
    int start = 0;
    for (int i = 0; i < lines.length; i++) {
      String l = lines[i].strip();
      if (l.isEmpty()) continue;
      if (l.equals("[[annotations]]")) {
        if (!version) throw bad(path, "annotations precede version = 1");
        if (fields != null) entries.add(annotation(path, base, start, body.toString(), fields, values));
        fields = new LinkedHashMap<>();
        values = new ArrayList<>();
        start = i + 1;
        body = new StringBuilder(lines[i]);
        continue;
      }
      Matcher m = KEY.matcher(l);
      if (!m.matches()) throw bad(path, "not a key = value line at " + (i + 1));
      String key = m.group(1);
      String raw = m.group(2);
      if (fields == null) {
        if (version || !key.equals("version") || !raw.equals("1")) throw bad(path, "requires exactly version = 1");
        version = true;
        continue;
      }
      if (!List.of("path", "precedence", "SPDX-FileCopyrightText", "SPDX-License-Identifier").contains(key) || fields.containsKey(key)) {
        throw bad(path, "unknown or duplicate annotation key " + key);
      }
      int first = i;
      // A closed array may span LF lines; the cursor verifies every byte, including commas.
      if (raw.startsWith("[")) {
        while (!arrayEnded(raw)) {
          if (++i == lines.length) throw bad(path, "unterminated array");
          raw += "\n" + lines[i];
        }
      }
      List<String> decoded = new Strings(path, raw).parse();
      fields.put(key, decoded);
      if (key.equals("SPDX-FileCopyrightText") || key.equals("precedence")) values.add(raw);
      for (int j = first; j <= i; j++) body.append('\n').append(lines[j]);
    }
    if (!version) throw bad(path, "no version = 1");
    if (fields != null) entries.add(annotation(path, base, start, body.toString(), fields, values));
    return entries;
  }

  private static Entry annotation(String path, String base, int line, String text,
                                  Map<String, List<String>> fields, List<String> values) throws Unreadable {
    List<String> patterns = fields.get("path");
    List<String> licenses = fields.get("SPDX-License-Identifier");
    if (patterns == null || licenses == null || licenses.isEmpty()) throw bad(path, "annotation has no path or license");
    validatePatterns(path, patterns);
    for (String license : licenses) expression(path, license);
    return new Entry(path, line, text, base, List.copyOf(patterns), List.copyOf(licenses), List.copyOf(values));
  }

  private static boolean arrayEnded(String text) {
    char quote = 0;
    for (int i = 0; i < text.length(); i++) {
      char c = text.charAt(i);
      if (quote != 0) {
        if (c == '\\' && quote == '"') i++;
        else if (c == quote) quote = 0;
      } else if (c == '"' || c == '\'') quote = c;
      else if (c == ']') return true;
    }
    return false;
  }

  /** Deliberately supports a subset of TOML strings; unsupported escapes or multiline strings are unclear. */
  private static final class Strings {
    final String path, text;
    int at;
    Strings(String path, String text) { this.path = path; this.text = text; }
    void space() {
      while (at < text.length()) {
        char c = text.charAt(at);
        if (c == ' ' || c == '\t' || c == '\n') at++;
        else break;
      }
    }
    boolean eat(char c) { space(); if (at < text.length() && text.charAt(at) == c) { at++; return true; } return false; }
    String string() throws Unreadable {
      space();
      if (at == text.length() || text.charAt(at) != '"' && text.charAt(at) != '\'') throw bad(path, "a value is not a string");
      char quote = text.charAt(at++);
      StringBuilder out = new StringBuilder();
      while (at < text.length()) {
        char c = text.charAt(at++);
        if (c == quote) return out.toString();
        if (c < 0x20 || c == 0x7f || c == '\\' && quote == '"') throw bad(path, "unsupported string character or escape");
        out.append(c);
      }
      throw bad(path, "unterminated string");
    }
    List<String> parse() throws Unreadable {
      List<String> out = new ArrayList<>();
      if (eat('[')) {
        if (!eat(']')) {
          while (true) {
            out.add(string());
            if (eat(']')) break;
            if (!eat(',')) throw bad(path, "array needs comma");
            if (eat(']')) break;
          }
        }
      } else out.add(string());
      space();
      if (at != text.length()) throw bad(path, "text after value");
      return List.copyOf(out);
    }
  }

  private static void validatePatterns(String path, List<String> patterns) throws Unreadable {
    if (patterns.isEmpty()) throw bad(path, "no patterns");
    for (String p : patterns) {
      if (p.isEmpty() || p.startsWith("/") || p.startsWith("./") || p.startsWith("../")
          || p.contains("\\") || p.contains("[") || p.contains("//")
          || List.of(p.split("/")).contains(".") || List.of(p.split("/")).contains("..")) {
        throw bad(path, "ambiguous pattern " + p);
      }
    }
  }

  /** Every wildcard spans slash. Test the file and all its ancestor directories, independent of precedence. */
  static boolean matches(Entry entry, String file) {
    for (String pattern : entry.patterns()) {
      boolean directory = pattern.endsWith("/");
      String g = entry.base().isEmpty() ? pattern : entry.base() + "/" + pattern;
      StringBuilder regex = new StringBuilder();
      for (int i = 0; i < g.length(); i++) {
        char c = g.charAt(i);
        int end = i;
        if (c == '*' && (i == 0 || g.charAt(i - 1) == '/')) {
          while (end < g.length() && g.charAt(end) == '*') end++;
        }
        if (end > i && end < g.length() && g.charAt(end) == '/') {
          // A wildcard directory component may cover zero directories too. This deliberately overmatches '*'.
          regex.append("(?:.*/)?");
          i = end;
        } else {
          regex.append(c == '*' ? ".*" : c == '?' ? "." : Pattern.quote(String.valueOf(c)));
        }
      }
      Pattern re = Pattern.compile(regex.toString(), Pattern.DOTALL);
      if (!directory && re.matcher(file).matches()) return true;
      if (directory && re.matcher("").matches()) return true;
      for (int i = file.indexOf('/'); i >= 0; i = file.indexOf('/', i + 1)) {
        if (re.matcher(file.substring(0, i) + (directory ? "/" : "")).matches()) return true;
      }
    }
    return false;
  }
}
