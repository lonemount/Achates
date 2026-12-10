package achates.license;

import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Independent validation of a recorded by-path entry. Prose requires exact reviewed bytes. */
final class RecordedByPath {
  private RecordedByPath() {}

  private record Entry(List<String> patterns, List<String> expressions, List<String> values) {}

  static List<String> licenses(String path, String entry, List<String> copied) throws Rule3Record.Invalid {
    if (entry.indexOf('\r') >= 0 || entry.indexOf('\u0000') >= 0) throw bad("requires LF and no NUL");
    Entry parsed = path.equals("REUSE.toml") || path.endsWith("/REUSE.toml")
        ? reuse(entry) : fields(entry, path.endsWith(".license"));
    String base = path.endsWith("/REUSE.toml") ? path.substring(0, path.length() - "REUSE.toml".length()) : "";
    List<String> patterns = path.endsWith(".license") ? List.of(path.substring(0, path.length() - ".license".length())) : parsed.patterns();
    if (patterns.isEmpty()) throw bad("entry has no patterns");
    for (String pattern : patterns) {
      if (pattern.isEmpty() || pattern.startsWith("/") || pattern.contains("\\") || pattern.contains("[")
          || pattern.contains("//") || List.of(pattern.split("/")).contains(".") || List.of(pattern.split("/")).contains("..")) {
        throw bad("entry pattern is outside the closed grammar");
      }
    }
    if (patterns.stream().noneMatch(pattern -> copied.stream().anyMatch(file -> matches(base + pattern, file)))) {
      throw bad("entry patterns hold none of the copied files");
    }
    for (String value : parsed.values()) {
      var reading = ReviewedReadings.find(ReviewedReadings.Kind.BY_PATH_VALUE, value);
      if (reading == null || !reading.statements().isEmpty()) throw bad("entry value has no reviewed reading that names nothing");
    }
    List<String> ids = new ArrayList<>();
    for (String expression : parsed.expressions()) {
      for (String id : expression.split(" AND ", -1)) {
        if (!LicenseMatcher.ALLOWLIST.contains(id) && !id.matches("LicenseRef-[A-Za-z0-9.-]+")) {
          throw bad("license expression is outside the closed conjunction grammar");
        }
        ids.add(id);
      }
    }
    return List.copyOf(ids);
  }

  private static Rule3Record.Invalid bad(String message) {
    return new Rule3Record.Invalid(message);
  }

  private static Entry fields(String entry, boolean dotLicense) throws Rule3Record.Invalid {
    Set<String> seen = new LinkedHashSet<>();
    List<String> licenses = new ArrayList<>();
    List<String> values = new ArrayList<>();
    var fields = new LinkedHashMap<String, String>();
    String previous = null;
    boolean ended = false;
    for (String line : entry.split("\n", -1)) {
      if (line.isEmpty()) { ended = true; continue; }
      if (!dotLicense && ended) throw bad("more than one paragraph in an entry");
      if (!dotLicense && (line.startsWith(" ") || line.startsWith("\t"))) {
        if (line.isBlank() || previous == null || previous.equals("License")) throw bad("invalid field continuation");
        fields.put(previous, fields.get(previous) + "\n" + line);
        continue;
      }
      Matcher m = Pattern.compile("^([A-Za-z0-9-]+):[ \\t]*(.*)$").matcher(line);
      if (!m.matches()) throw bad("not a license entry field");
      String key = m.group(1);
      List<String> allowed = dotLicense ? List.of("SPDX-License-Identifier", "SPDX-FileCopyrightText")
          : List.of("Files", "Copyright", "License");
      if (!allowed.contains(key) || !seen.add(key) && !dotLicense) throw bad("unknown or duplicate field " + key);
      if (key.equals(dotLicense ? "SPDX-License-Identifier" : "License")) licenses.add(m.group(2));
      if (dotLicense && key.equals("SPDX-FileCopyrightText")) values.add(m.group(2));
      fields.put(key, m.group(2));
      previous = key;
    }
    if (licenses.isEmpty() || !dotLicense && !seen.equals(Set.of("Files", "Copyright", "License"))) {
      throw bad("missing fields of a license entry");
    }
    if (!dotLicense) values.add(fields.get("Copyright"));
    List<String> patterns = dotLicense ? List.of() : List.of(fields.get("Files").strip().split("\\s+"));
    return new Entry(patterns, licenses, values);
  }

  private static Entry reuse(String entry) throws Rule3Record.Invalid {
    Toml cursor = new Toml(entry);
    cursor.space();
    cursor.expect("[[annotations]]");
    cursor.lineEnd();
    Set<String> seen = new LinkedHashSet<>();
    List<String> licenses = null;
    List<String> patterns = null;
    List<String> prose = new ArrayList<>();
    while (true) {
      cursor.space();
      if (cursor.at == entry.length()) break;
      Matcher key = Pattern.compile("[A-Za-z][A-Za-z0-9-]*").matcher(entry.substring(cursor.at));
      if (!key.lookingAt()) throw bad("not an annotation key");
      String name = key.group();
      cursor.at += name.length();
      if (!List.of("path", "precedence", "SPDX-FileCopyrightText", "SPDX-License-Identifier").contains(name)
          || !seen.add(name)) throw bad("unknown or duplicate annotation key " + name);
      cursor.horizontal();
      cursor.expect("=");
      cursor.horizontal();
      int start = cursor.at;
      List<String> values = cursor.value();
      if (name.equals("SPDX-License-Identifier")) licenses = values;
      if (name.equals("path")) patterns = values;
      if (name.equals("SPDX-FileCopyrightText") || name.equals("precedence")) prose.add(entry.substring(start, cursor.at));
      cursor.lineEnd();
    }
    if (!seen.contains("path") || licenses == null || licenses.isEmpty()) throw bad("annotation has no path or license");
    return new Entry(patterns, licenses, prose);
  }

  /** Match the file and its ancestors; wildcards span slash and directory wildcards may be empty. */
  private static boolean matches(String pattern, String file) {
    StringBuilder regex = new StringBuilder();
    for (int i = 0; i < pattern.length(); i++) {
      char c = pattern.charAt(i);
      int end = i;
      if (c == '*' && (i == 0 || pattern.charAt(i - 1) == '/')) {
        while (end < pattern.length() && pattern.charAt(end) == '*') end++;
      }
      if (end > i && end < pattern.length() && pattern.charAt(end) == '/') {
        regex.append("(?:.*/)?");
        i = end;
      } else regex.append(c == '*' ? ".*" : c == '?' ? "." : Pattern.quote(String.valueOf(c)));
    }
    Pattern re = Pattern.compile(regex.toString(), Pattern.DOTALL);
    boolean directory = pattern.endsWith("/");
    if (!directory && re.matcher(file).matches() || directory && re.matcher("").matches()) return true;
    for (int slash = file.indexOf('/'); slash >= 0; slash = file.indexOf('/', slash + 1)) {
      if (re.matcher(file.substring(0, slash) + (directory ? "/" : "")).matches()) return true;
    }
    return false;
  }

  /** The same closed string subset as the adapter, implemented here without its parser. */
  private static final class Toml {
    final String text;
    int at;
    Toml(String text) { this.text = text; }
    void horizontal() {
      while (at < text.length() && (text.charAt(at) == ' ' || text.charAt(at) == '\t')) at++;
    }
    void space() {
      while (at < text.length()) {
        char c = text.charAt(at);
        if (c == ' ' || c == '\t' || c == '\n') at++;
        else break;
      }
    }
    void expect(String value) throws Rule3Record.Invalid {
      if (!text.startsWith(value, at)) throw bad("expected " + value);
      at += value.length();
    }
    boolean eat(char c) {
      space();
      if (at < text.length() && text.charAt(at) == c) { at++; return true; }
      return false;
    }
    void lineEnd() throws Rule3Record.Invalid {
      horizontal();
      if (at < text.length()) expect("\n");
    }
    String string() throws Rule3Record.Invalid {
      space();
      if (at == text.length() || text.charAt(at) != '"' && text.charAt(at) != '\'') throw bad("expected a TOML string");
      char quote = text.charAt(at++);
      StringBuilder value = new StringBuilder();
      while (at < text.length()) {
        char c = text.charAt(at++);
        if (c == quote) return value.toString();
        if (c < 0x20 || c == 0x7f || c == '\\' && quote == '"') throw bad("unsupported TOML string character");
        value.append(c);
      }
      throw bad("unterminated TOML string");
    }
    List<String> value() throws Rule3Record.Invalid {
      List<String> values = new ArrayList<>();
      if (at < text.length() && text.charAt(at) == '[') {
        at++;
        if (!eat(']')) {
          while (true) {
            values.add(string());
            if (eat(']')) break;
            if (!eat(',')) throw bad("expected an array comma");
            if (eat(']')) break;
          }
        }
      } else values.add(string());
      return List.copyOf(values);
    }
  }
}
