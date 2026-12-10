package achates.license;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** The adapter's complete SOURCE.md value and canonical writer, shared with the gate. */
public record SourceDocument(String title, String upstream, String commit, String path, String spdx, String taken,
    List<LicenseFile> licenses, LicenseFile sidecar, String verdictPath, String verdicts,
    String task, String set, String pkg, int renames, List<Param> params, int asserts, int assumes, Rule3Record.Record rule3) {
  public record LicenseFile(String name, String path) {}
  public record Param(String name, String type, String call, int line) {}
  private static final String DESCRIPTION = "An SV-COMP task, adapted by `achates adapt` (M4-T8b; `docs/fixture-format.md` section 13).";
  private static final String IDENT = "[A-Za-z_$][A-Za-z0-9_$]*";
  private static final String TYPES = "boolean|byte|char|short|int|long|float|double";

  /** Relative paths whose characters display literally, with underscores only between alphanumerics. */
  public static boolean pathValue(String path) {
    if (path == null || path.isEmpty()) return false;
    for (String part : path.split("/", -1)) {
      if (part.equals(".") || part.equals("..") || !part.matches("[A-Za-z0-9.+_-]+")) return false;
      for (int i = 0; i < part.length(); i++) {
        if (part.charAt(i) == '_' && (i == 0 || i + 1 == part.length()
            || !asciiAlnum(part.charAt(i - 1)) || !asciiAlnum(part.charAt(i + 1)))) return false;
      }
    }
    return true;
  }

  /** Validate all variable fields before writing or using them. */
  public void validate() throws Rule3Record.Invalid {
    require(title.matches(IDENT) && pathValue(title), "class name");
    require(upstream.matches("https?://[A-Za-z0-9./:+_-]+") && literalUnderscores(upstream), "upstream URL");
    require(commit.matches("[0-9a-f]{40}"), "commit");
    require(pathValue(path), "source path");
    require(spdx.matches("[A-Za-z0-9][A-Za-z0-9.+-]*(?: (?:AND|OR) [A-Za-z0-9][A-Za-z0-9.+-]*)*"), "SPDX expression");
    require(taken == null || taken.matches("[A-Za-z0-9][A-Za-z0-9.+-]*"), "Taken identifier");
    require(!licenses.isEmpty(), "license files");
    for (LicenseFile f : licenses) validateFile(f);
    if (sidecar != null) {
      validateFile(sidecar);
      require(sidecar.name().equals(title + ".java.license"), "program license-file name");
    }
    require(pathValue(task) && !task.contains("/") && pathValue(set) && !set.contains("/"), "task and set");
    require(pkg.matches(IDENT + "(?:\\." + IDENT + ")*"), "package");
    require(verdictPath == null ? verdicts == null : pathValue(verdictPath) && verdicts != null
        && verdicts.matches("[A-Za-z0-9_-]+ = (?:true|false)(?:, [A-Za-z0-9_-]+ = (?:true|false))*"), "upstream verdicts");
    require(verdictPath == null || verdictPath.equals("java/" + set + "/" + task + ".yml"), "verdict path");
    require(verdicts == null || literalUnderscores(verdicts), "verdict names");
    require(renames >= 0 && asserts >= 0 && assumes >= 0, "adaptation counts");
    for (int i = 0; i < params.size(); i++) {
      Param p = params.get(i);
      require(p.name().equals("nondet" + i) && p.type().matches(TYPES) && p.line() > 0
          && p.call().equals("Verifier.nondet" + Character.toUpperCase(p.type().charAt(0)) + p.type().substring(1) + "()"), "parameter");
    }
    for (String p : rule3.read()) require(pathValue(p), "rule-3 read path");
    for (Rule3Record.Passed p : rule3.passed()) require(pathValue(p.path()), "rule-3 statement path");
  }

  private static boolean asciiAlnum(char c) {
    return c >= 'A' && c <= 'Z' || c >= 'a' && c <= 'z' || c >= '0' && c <= '9';
  }

  private static boolean literalUnderscores(String s) {
    for (int i = 0; i < s.length(); i++) {
      if (s.charAt(i) == '_' && (i == 0 || i + 1 == s.length() || !asciiAlnum(s.charAt(i - 1)) || !asciiAlnum(s.charAt(i + 1)))) return false;
    }
    return true;
  }

  private static void validateFile(LicenseFile f) throws Rule3Record.Invalid {
    require(pathValue(f.name()) && !f.name().contains("/") && pathValue(f.path()), "license name or upstream path");
  }
  private static void require(boolean ok, String field) throws Rule3Record.Invalid {
    if (!ok) throw new Rule3Record.Invalid("SOURCE.md is not of the adapter's form: " + field);
  }
  private static String file(LicenseFile f) { return "`" + f.name() + "` (upstream `" + f.path() + "`)"; }

  /** No other SOURCE.md writer is used by the adapter or by the round-trip check. */
  public String render() throws Rule3Record.Invalid {
    validate();
    StringBuilder sb = new StringBuilder("# " + title + "\n\n" + DESCRIPTION + "\n\n");
    sb.append("- Upstream: ").append(upstream).append('\n');
    sb.append("- Commit: ").append(commit).append('\n');
    sb.append("- Path: ").append(path).append('\n');
    sb.append("- SPDX: ").append(spdx).append('\n');
    if (taken != null) sb.append("- Taken: ").append(taken).append('\n');
    sb.append("- License files: ").append(String.join(", ", licenses.stream().map(SourceDocument::file).toList())).append('\n');
    if (sidecar != null) sb.append("- License file of the program: ").append(file(sidecar)).append('\n');
    if (verdictPath != null) sb.append("- Upstream verdicts (`").append(verdictPath).append("`): ").append(verdicts).append('\n');
    sb.append("- Task: `").append(task).append("`, in the set `").append(set).append("`; the class is `").append(title).append("` in the package `").append(pkg).append("`.\n\n");
    sb.append("## What was adapted\n\n");
    int n = 1;
    sb.append(n++).append(". A header of the fixture (`source`, `feature`, `compilers`, `milestone`), a note and the line `package ").append(pkg).append(";` were added at the top.\n");
    if (renames > 0) sb.append(n++).append(". The class that holds `main` is named `").append(title).append("` (").append(renames).append(" use(s) of its name, in code).\n");
    sb.append(n++).append(". The import of `org.sosy_lab.sv_benchmarks.Verifier` was removed.\n");
    sb.append(n++).append(". `main(String[] args)` is `entry(").append(String.join(", ", params.stream().map(p -> p.type() + " " + p.name()).toList())).append(")`.");
    if (params.isEmpty()) sb.append(" The program calls no `Verifier.nondet*`.\n");
    else {
      sb.append(" Each parameter stands for one call, in source order:\n");
      for (Param p : params) sb.append("   - `").append(p.name()).append("` (").append(p.type()).append("): `").append(p.call()).append("`, line ").append(p.line()).append(" of the upstream file.\n");
    }
    sb.append(n++).append(". ").append(asserts).append(" `assert` statement(s) became `{ if (!(c)) throw new AssertionError(m); }`: a failed assertion is an `AssertionError` that leaves `entry`.\n");
    sb.append(n).append(". ").append(assumes).append(" `Verifier.assume(c);` call(s) became `{ if (!(c)) return; }`.\n\n");
    return sb.append(Rule3Record.render(rule3)).toString();
  }

  /** Parse values, then demand exact writer bytes; no normalization participates in equality. */
  public static SourceDocument parse(String text) throws Rule3Record.Invalid {
    Lines c = new Lines(text);
    String title = c.value("# "); c.exact(""); c.exact(DESCRIPTION); c.exact("");
    String upstream = c.value("- Upstream: "), commit = c.value("- Commit: "), path = c.value("- Path: "), spdx = c.value("- SPDX: ");
    String taken = c.starts("- Taken: ") ? c.value("- Taken: ") : null;
    List<LicenseFile> licenses = new ArrayList<>();
    for (String f : c.value("- License files: ").split(", ", -1)) licenses.add(parseFile(f));
    LicenseFile sidecar = c.starts("- License file of the program: ") ? parseFile(c.value("- License file of the program: ")) : null;
    String verdictPath = null, verdicts = null;
    if (c.starts("- Upstream verdicts")) {
      Matcher m = c.match("- Upstream verdicts \\(`([^`]+)`\\): (.+)"); verdictPath = m.group(1); verdicts = m.group(2);
    }
    Matcher taskLine = c.match("- Task: `([^`]+)`, in the set `([^`]+)`; the class is `([^`]+)` in the package `([^`]+)`\\.");
    require(title.equals(taskLine.group(3)), "task class");
    String task = taskLine.group(1), set = taskLine.group(2), pkg = taskLine.group(4);
    c.exact(""); c.exact("## What was adapted"); c.exact("");
    c.match("[0-9]+\\. A header of the fixture .*" );
    int renames = 0;
    if (c.peek().contains(". The class that holds `main`")) renames = number(c.match("[0-9]+\\. The class that holds `main` is named `[^`]+` \\(([0-9]+) use\\(s\\) of its name, in code\\)\\.").group(1));
    c.exact((renames > 0 ? "3" : "2") + ". The import of `org.sosy_lab.sv_benchmarks.Verifier` was removed.");
    c.match("[0-9]+\\. `main\\(String\\[\\] args\\)` is `entry\\([^`]*\\)`\\..*");
    List<Param> params = new ArrayList<>();
    while (c.starts("   - ")) {
      Matcher m = c.match("   - `([^`]+)` \\((" + TYPES + ")\\): `([^`]+)`, line ([0-9]+) of the upstream file\\.");
      params.add(new Param(m.group(1), m.group(2), m.group(3), number(m.group(4))));
    }
    int asserts = number(c.match("[0-9]+\\. ([0-9]+) `assert` statement\\(s\\).*" ).group(1));
    int assumes = number(c.match("[0-9]+\\. ([0-9]+) `Verifier\\.assume\\(c\\);` call\\(s\\).*" ).group(1));
    c.exact(""); c.exact(Rule3Record.HEADING);
    SourceDocument doc = new SourceDocument(title, upstream, commit, path, spdx, taken, List.copyOf(licenses), sidecar,
        verdictPath, verdicts, task, set, pkg, renames, List.copyOf(params), asserts, assumes, Rule3Record.parse(text));
    require(text.equals(doc.render()), "bytes differ from the canonical writer");
    return doc;
  }
  private static int number(String s) throws Rule3Record.Invalid {
    try { return Integer.parseInt(s); } catch (NumberFormatException e) { throw new Rule3Record.Invalid("SOURCE.md count is out of range"); }
  }
  private static LicenseFile parseFile(String s) throws Rule3Record.Invalid {
    Matcher m = Pattern.compile("`([^`]+)` \\(upstream `([^`]+)`\\)").matcher(s);
    require(m.matches(), "license-file item"); return new LicenseFile(m.group(1), m.group(2));
  }
  private static final class Lines {
    final String[] lines; int i;
    Lines(String text) { lines = text.split("\n", -1); }
    String peek() throws Rule3Record.Invalid { require(i < lines.length, "unexpected EOF"); return lines[i]; }
    boolean starts(String prefix) throws Rule3Record.Invalid { return peek().startsWith(prefix); }
    String value(String prefix) throws Rule3Record.Invalid { require(starts(prefix), "line " + (i + 1)); return lines[i++].substring(prefix.length()); }
    void exact(String expected) throws Rule3Record.Invalid { require(peek().equals(expected), "line " + (i + 1)); i++; }
    Matcher match(String pattern) throws Rule3Record.Invalid { Matcher m = Pattern.compile(pattern).matcher(peek()); require(m.matches(), "line " + (i + 1)); i++; return m; }
  }
}
