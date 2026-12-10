package achates.fixture;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Parses the header of a fixture (docs/fixture-format.md sections 2 to 6.2 and 9.2's syntax). Every problem found is
 * reported; a header with a problem yields no {@link Header}. The parser depends on nothing but the file text.
 */
public final class HeaderParser {
  private HeaderParser() {}

  public static final String MARKER = "// achates-fixture";

  /** The outcome of parsing one file: a header, or the errors. */
  public record Result(Optional<Header> header, List<FixtureError> errors) {}

  private static final Pattern FIELD = Pattern.compile("// ([a-z]+): ?(.*)");
  private static final Set<String> KEYS =
      Set.of(
          "source", "feature", "compilers", "milestone", "verdict", "reason", "evidence", "witness", "covers", "bound",
          "method", "stop", "entry");
  private static final Set<String> FILE_PART_ONLY = Set.of("source", "feature", "compilers", "stop", "entry");
  private static final Pattern TOKEN = Pattern.compile("[A-Za-z0-9._-]+");
  private static final Pattern PROMOTED_ORIGIN = Pattern.compile("(gen|real|review|mutant)-[A-Za-z0-9._-]+");
  private static final Pattern FEATURE = Pattern.compile("[A-Za-z][A-Za-z0-9_.:]*");
  private static final Pattern CODE = Pattern.compile("[A-Z][A-Z0-9_]*");
  private static final Pattern COVERS =
      Pattern.compile("(?:pitfall|corner|tricky|rule):[a-z][a-z0-9-]*(?:@(?:int|long|byte|short|char|boolean|ref))?");
  private static final String IDENT = "[A-Za-z_$][A-Za-z0-9_$]*";
  private static final Pattern BOUND =
      Pattern.compile("((?:len|elem)\\((#[0-9]+|" + IDENT + ")\\)|#[0-9]+|" + IDENT + ") in (-?[0-9]+)\\.\\.(-?[0-9]+)");
  private static final Pattern WITNESS =
      Pattern.compile("(?:(monitor|static-write|shared-vs-copied)=)?([A-Za-z_$][A-Za-z0-9_$.]*)#(" + IDENT + ")");
  private static final Set<String> SOURCES = Set.of("jvm-spec", "ownership-rule", "tricky-source", "pitfall");
  private static final Set<String> SHARING_KINDS = Set.of("monitor", "static-write", "shared-vs-copied");

  /** A field as written: its text, its line, and its value once checked ({@code null} if invalid). */
  private record Field(String text, int line, Object value) {}

  private static final class RawPart {
    final String selector; // null for the file part
    final int line;
    final Map<String, Field> fields = new LinkedHashMap<>();

    RawPart(String selector, int line) {
      this.selector = selector;
      this.line = line;
    }
  }

  /**
   * Parses {@code text}, the content of the file {@code file}; {@code extension} is {@code java}, {@code kt} or {@code asm}
   * and decides which compilers are allowed.
   */
  public static Result parse(String file, String text, String extension) {
    List<FixtureError> errors = new ArrayList<>();
    String[] lines = text.split("\n", -1);
    boolean carriageReturn = extension.equals("ir")
        ? java.util.Arrays.stream(lines).takeWhile(l -> l.startsWith("//")).anyMatch(l -> l.indexOf('\r') >= 0)
        : text.indexOf('\r') >= 0;
    if (carriageReturn) {
      int n = 1;
      for (String l : lines) {
        if (l.indexOf('\r') >= 0) {
          break;
        }
        n++;
      }
      errors.add(new FixtureError(file, n, "line-ending", "line endings are \\n"));
    }
    if (lines.length == 0 || !lines[0].replace("\r", "").equals(MARKER)) {
      errors.add(new FixtureError(file, 1, "marker", "the first line must be exactly '" + MARKER + "'"));
      return new Result(Optional.empty(), errors);
    }
    RawPart filePart = new RawPart(null, 1);
    List<RawPart> methods = new ArrayList<>();
    RawPart current = filePart;
    for (int i = 1; i < lines.length; i++) {
      String l = lines[i].replace("\r", "");
      int n = i + 1;
      if (!l.startsWith("//")) {
        break;
      }
      if (l.indexOf('\t') >= 0) {
        errors.add(new FixtureError(file, n, "tab", "a tab in a header line"));
        continue;
      }
      if (l.equals("//")) {
        continue;
      }
      Matcher m = FIELD.matcher(l);
      if (!m.matches() || !l.startsWith("// ")) {
        errors.add(
            new FixtureError(
                file, n, "bad-header-line",
                "a header line is '// <key>: <value>' or '//' alone (no spaces after it): '" + l + "'"));
        continue;
      }
      String key = m.group(1);
      String value = m.group(2).strip();
      if (extension.equals("ir") && Set.of("evidence", "witness", "covers", "bound").contains(key)) {
        bad(errors, file, n, "document-field", "a document fixture has no '" + key + "'");
      }
      if (!KEYS.contains(key)) {
        errors.add(new FixtureError(file, n, "unknown-key", "unknown key '" + key + "'"));
        continue;
      }
      if (value.isEmpty()) {
        errors.add(new FixtureError(file, n, "empty-value", "'" + key + "' has no value"));
        continue;
      }
      if (key.equals("method")) {
        Selector s = Selector.parse(value);
        if (s == null) {
          errors.add(new FixtureError(file, n, "bad-selector", "not a selector: '" + value + "'"));
        } else if (s.name().equals("<clinit>")) {
          errors.add(
              new FixtureError(
                  file, n, "clinit-selector",
                  "<clinit> is not selectable: select the method that reads the static (section 4)"));
        } else {
          for (RawPart earlier : methods) {
            if (earlier.selector.equals(value)) {
              errors.add(
                  new FixtureError(file, n, "duplicate-selector", "'" + value + "' is selected again (line " + earlier.line + ")"));
            }
          }
        }
        current = new RawPart(value, n);
        methods.add(current);
        continue;
      }
      if (current != filePart && FILE_PART_ONLY.contains(key)) {
        errors.add(new FixtureError(file, n, "misplaced-key", "'" + key + "' belongs to the file part only (before the first method:)"));
        continue;
      }
      if (current.fields.containsKey(key)) {
        errors.add(new FixtureError(file, n, "duplicate-key", "'" + key + "' twice in one part (line " + current.fields.get(key).line + ")"));
        continue;
      }
      Object parsed = check(file, n, key, value, extension, errors);
      current.fields.put(key, new Field(value, n, parsed));
    }

    List<Part> parts = new ArrayList<>();
    if (filePart.fields.containsKey("stop")) {
      return stop(file, text, extension, filePart, methods, errors);
    }
    if (filePart.fields.containsKey("entry")) bad(errors, file, filePart.fields.get("entry").line(), "entry-without-stop", "entry requires stop");
    if (extension.equals("ir") && methods.isEmpty()) {
      bad(errors, file, 1, "document-method", "a document fixture needs method parts; no implicit entry");
    }
    if (methods.isEmpty()) {
      merge(file, filePart, filePart, true, parts, errors);
    } else {
      for (RawPart p : methods) {
        merge(file, filePart, p, false, parts, errors);
      }
    }
    if (!errors.isEmpty()) {
      return new Result(Optional.empty(), errors);
    }
    return new Result(Optional.of(new Header(parts)), errors);
  }

  // ---- values ---------------------------------------------------------------------------------------------------

  private static void bad(List<FixtureError> errors, String file, int n, String rule, String message) {
    errors.add(new FixtureError(file, n, rule, message));
  }

  /** Checks the syntax of one field; returns its value, or {@code null} after reporting. */
  private static Object check(String file, int n, String key, String v, String ext, List<FixtureError> errors) {
    switch (key) {
      case "stop": {
        String[] pair = v.split(" +", -1);
        if (pair.length == 2 && binaryClass(pair[0]) && Set.of("CF1", "CF2", "CF4").contains(pair[1]))
          return new Header.Stop(pair[0], pair[1], n);
        bad(errors, file, n, "bad-stop", "stop is <binary-class> <CF1|CF2|CF4>");
        return null;
      }
      case "entry": {
        List<String> entries = split(v);
        if (entries.stream().allMatch(HeaderParser::entryId)) return entries;
        bad(errors, file, n, "bad-entry", "entry is a comma-separated list of full method ids");
        return null;
      }
      case "source":
        if (ext.equals("ir") && v.equals("ir-document")) return v;
        if (ext.equals("ir") || v.equals("ir-document")) {
          bad(errors, file, n, "bad-source", "only .ir takes source ir-document");
          return null;
        }
        if (SOURCES.contains(v)) {
          return v;
        }
        if (v.startsWith("public:") && TOKEN.matcher(v.substring(7)).matches()) {
          return v;
        }
        if (v.startsWith("promoted:") && PROMOTED_ORIGIN.matcher(v.substring(9)).matches()) {
          return v;
        }
        bad(errors, file, n, "bad-source",
            "source is jvm-spec, ownership-rule, tricky-source, pitfall, public:<set> or promoted:<gen|real|review|mutant>-<id>: '" + v + "'");
        return null;
      case "feature":
        if (FEATURE.matcher(v).matches()) {
          return v;
        }
        bad(errors, file, n, "bad-feature", "feature is one token [A-Za-z][A-Za-z0-9_.:]*: '" + v + "'");
        return null;
      case "compilers":
        return compilers(file, n, v, ext, errors);
      case "milestone": {
        int milestone = Milestone.parse(v);
        if (milestone >= 0) {
          return milestone;
        }
        bad(errors, file, n, "bad-milestone", "milestone is a token on PLAN section 14's road: '" + v + "'");
        return null;
      }
      case "verdict":
        if (v.equals("ACCEPT") || v.equals("REJECT")) {
          return v;
        }
        bad(errors, file, n, "bad-verdict", "verdict is ACCEPT or REJECT: '" + v + "'");
        return null;
      case "reason":
        return reasons(file, n, v, errors);
      case "evidence":
        return evidence(file, n, v, errors);
      case "witness":
        return witnesses(file, n, v, errors);
      case "covers":
        return covers(file, n, v, errors);
      case "bound":
        return bounds(file, n, v, errors);
      default:
        throw new IllegalStateException(key);
    }
  }

  private static List<String> split(String v) {
    List<String> out = new ArrayList<>();
    for (String s : v.split(",", -1)) {
      out.add(s.strip());
    }
    return out;
  }

  private static boolean binaryClass(String value) {
    return java.util.Arrays.stream(value.split("\\.", -1)).allMatch(HeaderParser::idName);
  }

  private static boolean idName(String value) {
    return !value.isEmpty() && value.codePoints().allMatch(c -> c > 0x20 && c != 0x7f
        && !(c >= 0xd800 && c <= 0xdfff) && ".;[/#()<>\"\\".indexOf(c) < 0);
  }

  private static boolean entryId(String id) {
    int hash = id.indexOf('#'), paren = id.indexOf('(', hash);
    if (hash <= 0 || !binaryClass(id.substring(0, hash)) || paren <= hash + 1 || id.indexOf('#', hash + 1) >= 0) return false;
    String name = id.substring(hash + 1, paren);
    if (!(idName(name) || name.equals("<init>") || name.equals("<clinit>"))) return false;
    int at = paren + 1;
    while (at < id.length() && id.charAt(at) != ')') {
      at = idType(id, at);
      if (at < 0) return false;
    }
    if (at >= id.length()) return false;
    at++;
    return at < id.length() && (id.charAt(at) == 'V' ? at + 1 : idType(id, at)) == id.length();
  }

  private static int idType(String id, int at) {
    int start = at;
    while (at < id.length() && id.charAt(at) == '[') at++;
    if (at - start > 255 || at == id.length()) return -1;
    char type = id.charAt(at++);
    if ("BCDFIJSZ".indexOf(type) >= 0) return at;
    if (type != 'L') return -1;
    int end = id.indexOf(';', at);
    if (end < 0 || !java.util.Arrays.stream(id.substring(at, end).split("/", -1)).allMatch(HeaderParser::idName)) return -1;
    return end + 1;
  }

  @SuppressWarnings("unchecked")
  private static Result stop(String file, String text, String extension, RawPart part, List<RawPart> methods, List<FixtureError> errors) {
    Map<String, Field> f = part.fields;
    for (String key : List.of("source", "feature", "compilers", "milestone", "entry"))
      if (!f.containsKey(key)) bad(errors, file, 1, "missing-field", "'" + key + "' is required");
    if (!extension.equals("asm")) bad(errors, file, f.get("stop").line(), "stop-extension", "stop requires an .asm listing");
    for (RawPart method : methods) bad(errors, file, method.line, "stop-method", "stop has no method parts");
    for (String key : List.of("verdict", "reason", "evidence", "witness", "covers", "bound"))
      if (f.containsKey(key)) bad(errors, file, f.get(key).line(), "stop-field", "stop forbids " + key);
    if (!errors.isEmpty()) return new Result(Optional.empty(), errors);
    Header.Stop stop = (Header.Stop) f.get("stop").value();
    List<String> entries = (List<String>) f.get("entry").value();
    try { Assembler.stopEntries(text, stop, entries); }
    catch (Assembler.AsmError e) { bad(errors, file, e.line(), "stop-listing", e.getMessage()); }
    if (!errors.isEmpty()) return new Result(Optional.empty(), errors);
    Part p = new Part(null, 1, (String) f.get("source").value(), (String) f.get("feature").value(),
        (List<String>) f.get("compilers").value(), (Integer) f.get("milestone").value(), null,
        List.of(), Set.of(), List.of(), List.of(), List.of());
    return new Result(Optional.of(new Header(List.of(p), stop, entries)), errors);
  }

  private static List<String> compilers(String file, int n, String v, String ext, List<FixtureError> errors) {
    Set<String> allowed =
        switch (ext) {
          case "java" -> Set.of("javac", "ecj");
          case "kt" -> Set.of("kotlinc");
          case "asm" -> Set.of("assembler");
          case "ir" -> Set.of("document");
          default -> Set.of();
        };
    List<String> out = new ArrayList<>();
    boolean ok = true;
    for (String c : split(v)) {
      if (!allowed.contains(c)) {
        bad(errors, file, n, "bad-compiler", "compiler '" + c + "' is not allowed for ." + ext + " (allowed: " + String.join(", ", new java.util.TreeSet<>(allowed)) + ")");
        ok = false;
      } else if (out.contains(c)) {
        bad(errors, file, n, "bad-compiler", "compiler '" + c + "' twice");
        ok = false;
      } else {
        out.add(c);
      }
    }
    return ok ? out : null;
  }

  private static List<Part.Reason> reasons(String file, int n, String v, List<FixtureError> errors) {
    List<Part.Reason> out = new ArrayList<>();
    boolean ok = true;
    for (String e : split(v)) {
      String code = e;
      String detail = null;
      int c = e.indexOf(':');
      if (c >= 0) {
        code = e.substring(0, c);
        detail = e.substring(c + 1).strip();
        if (detail.isEmpty()) {
          bad(errors, file, n, "bad-reason", "'" + e + "' has a colon and no detail");
          ok = false;
          continue;
        }
      }
      if (!CODE.matcher(code).matches()) {
        bad(errors, file, n, "bad-reason", "not a reason code: '" + e + "'");
        ok = false;
        continue;
      }
      if (!ReasonCodes.table().containsKey(code)) {
        bad(errors, file, n, "unknown-reason", "'" + code + "' is not a code of the table in section 6.1");
        ok = false;
        continue;
      }
      out.add(new Part.Reason(code, detail));
    }
    for (int i = 0; ok && i < out.size(); i++) {
      for (int j = 0; j < i; j++) {
        Part.Reason a = out.get(j);
        Part.Reason b = out.get(i);
        if (a.code().equals(b.code()) && (a.detail() == null || b.detail() == null || a.detail().equals(b.detail()))) {
          bad(errors, file, n, "bad-reason",
              a.equals(b) ? "'" + a + "' twice" : "'" + a.code() + "' bare and with a detail in one reason");
          ok = false;
        }
      }
    }
    return ok ? out : null;
  }

  private static Set<String> evidence(String file, int n, String v, List<FixtureError> errors) {
    Set<String> out = new LinkedHashSet<>();
    boolean ok = true;
    List<String> items = split(v);
    for (String e : items) {
      if (!(e.equals("diff+monitor") || e.equals("none") || e.equals(ReasonCodes.STATIC_READ) || SHARING_KINDS.contains(e))) {
        bad(errors, file, n, "bad-evidence", "not an evidence kind: '" + e + "'");
        ok = false;
      } else if (!out.add(e)) {
        bad(errors, file, n, "bad-evidence", "'" + e + "' twice");
        ok = false;
      }
    }
    if (ok && items.size() > 1 && (out.contains("none") || out.contains("diff+monitor"))) {
      bad(errors, file, n, "bad-evidence", "'none' and 'diff+monitor' are never combined with another kind");
      ok = false;
    }
    return ok ? out : null;
  }

  private static List<Part.Witness> witnesses(String file, int n, String v, List<FixtureError> errors) {
    List<Part.Witness> out = new ArrayList<>();
    boolean ok = true;
    for (String e : split(v)) {
      Matcher m = WITNESS.matcher(e);
      if (!m.matches()) {
        bad(errors, file, n, "bad-witness", "a witness is <Class>#<method> or <kind>=<Class>#<method>: '" + e + "'");
        ok = false;
        continue;
      }
      out.add(new Part.Witness(m.group(1), m.group(2), m.group(3)));
    }
    if (ok) {
      long keyed = out.stream().filter(w -> w.kind() != null).count();
      if (keyed != 0 && keyed != out.size()) {
        bad(errors, file, n, "witness-form", "a witness list is all '<kind>=<Class>#<method>' or a single '<Class>#<method>'");
        ok = false;
      } else if (keyed == 0 && out.size() > 1) {
        bad(errors, file, n, "witness-form", "several witnesses need '<kind>=' on each");
        ok = false;
      }
    }
    return ok ? out : null;
  }

  private static List<String> covers(String file, int n, String v, List<FixtureError> errors) {
    List<String> out = new ArrayList<>();
    boolean ok = true;
    for (String t : split(v)) {
      if (!COVERS.matcher(t).matches()) {
        bad(errors, file, n, "bad-covers", "not a coverage token <kind>:<name>[@<width>]: '" + t + "'");
        ok = false;
      } else {
        out.add(t);
      }
    }
    return ok ? out : null;
  }

  /**
   * The entries of one {@code bound} value ({@code <target> in <lo>..<hi>}, separated by {@code ", "}; docs/fixture-format.md 9.2), or {@code null} with the
   * syntax errors added to {@code errors}. {@code achates eval-corpus} reads {@code realworld/libs.toml}'s per-method bounds with it.
   */
  public static List<Part.Bound> parseBounds(String file, int line, String value, List<FixtureError> errors) {
    return bounds(file, line, value, errors);
  }

  private static List<Part.Bound> bounds(String file, int n, String v, List<FixtureError> errors) {
    List<Part.Bound> out = new ArrayList<>();
    boolean ok = true;
    for (String e : split(v)) {
      Matcher m = BOUND.matcher(e);
      if (!m.matches()) {
        bad(errors, file, n, "bad-bound", "a bound is '<target> in <lo>..<hi>': '" + e + "'");
        ok = false;
        continue;
      }
      long lo;
      long hi;
      try {
        lo = Long.parseLong(m.group(3));
        hi = Long.parseLong(m.group(4));
      } catch (NumberFormatException ex) {
        bad(errors, file, n, "bad-bound", "a bound limit does not fit in 64 bits: '" + e + "'");
        ok = false;
        continue;
      }
      if (lo > hi) {
        bad(errors, file, n, "bad-bound", "lo is above hi: '" + e + "'");
        ok = false;
      } else if (m.group(1).startsWith("len(") && lo < 0) {
        bad(errors, file, n, "bad-bound", "a length is at least 0: '" + e + "'");
        ok = false;
      } else {
        out.add(new Part.Bound(m.group(1), lo, hi));
      }
    }
    return ok ? out : null;
  }

  // ---- merge and cross-field rules -------------------------------------------------------------------------------

  private static final List<String> MERGED_KEYS =
      List.of("feature", "milestone", "verdict", "reason", "evidence", "witness", "covers", "bound");

  /** Merges {@code p} over the file part and checks the rules of sections 3, 6.2 and 9.2 on the result. */
  @SuppressWarnings("unchecked")
  private static void merge(String file, RawPart filePart, RawPart p, boolean implicit, List<Part> parts, List<FixtureError> errors) {
    Map<String, Field> f = new LinkedHashMap<>();
    for (String key : List.of("source", "compilers")) {
      if (filePart.fields.containsKey(key)) {
        f.put(key, filePart.fields.get(key));
      }
    }
    for (String key : MERGED_KEYS) {
      Field x = p.fields.containsKey(key) ? p.fields.get(key) : filePart.fields.get(key);
      if (x != null) {
        f.put(key, x);
      }
    }
    int line = implicit ? 1 : p.line;
    String where = implicit ? "" : " (part '" + p.selector + "')";
    boolean ok = true;
    boolean document = filePart.fields.containsKey("source") && "ir-document".equals(filePart.fields.get("source").value());
    for (String key : document ? List.of("source", "feature", "compilers", "milestone", "verdict") : List.of("source", "feature", "compilers", "milestone", "verdict", "evidence")) {
      if (!f.containsKey(key)) {
        bad(errors, file, line, "missing-field", "'" + key + "' is required" + where);
        ok = false;
      }
    }
    for (Field x : f.values()) {
      if (x.value() == null) {
        ok = false; // reported where it was written
      }
    }
    if (!ok) {
      return;
    }
    String verdict = (String) f.get("verdict").value();
    Set<String> evidence = document ? Set.of() : (Set<String>) f.get("evidence").value();
    List<Part.Reason> reasons = f.containsKey("reason") ? (List<Part.Reason>) f.get("reason").value() : List.of();
    List<Part.Witness> witnesses = f.containsKey("witness") ? (List<Part.Witness>) f.get("witness").value() : List.of();
    String source = (String) f.get("source").value();
    int before = errors.size();
    if (verdict.equals("ACCEPT")) {
      if (f.containsKey("reason")) {
        bad(errors, file, f.get("reason").line(), "reason-forbidden", "'reason' is forbidden for ACCEPT" + where);
      }
      if (!document && !evidence.equals(Set.of("diff+monitor"))) {
        bad(errors, file, f.get("evidence").line(), "evidence-mismatch", "an ACCEPT has 'evidence: diff+monitor'" + where);
      }
      if (f.containsKey("witness")) {
        bad(errors, file, f.get("witness").line(), "witness-forbidden", "an ACCEPT has no witness" + where);
      }
    } else {
      if (!f.containsKey("reason")) {
        bad(errors, file, line, "missing-field", "a REJECT needs 'reason'" + where);
      } else {
        Set<String> writes = derived(reasons, ReasonCodes.STATIC_WRITE);
        Set<String> reads = derived(reasons, ReasonCodes.STATIC_READ);
        if (!document && !evidence.equals(writes) && !evidence.equals(reads)) {
          bad(errors, file, f.get("evidence").line(), "evidence-mismatch",
              "the reasons need 'evidence: " + String.join(", ", writes) + "'"
                  + (writes.equals(reads) ? "" : " or 'evidence: " + String.join(", ", reads) + "'")
                  + " (section 6.1), not '" + String.join(", ", evidence) + "'" + where);
        } else {
          witnessRules(file, f, evidence, witnesses, line, where, errors);
        }
      }
      if (f.containsKey("bound")) {
        bad(errors, file, f.get("bound").line(), "bound-on-reject", "'bound' is for ACCEPT parts only" + where);
      }
    }
    if ((source.equals("ownership-rule") || source.equals("tricky-source") || source.equals("pitfall"))
        && !f.containsKey("covers")) {
      bad(errors, file, line, "missing-field", "'covers' is required for source " + source + where);
    }
    if (errors.size() != before) {
      return;
    }
    parts.add(
        new Part(
            implicit ? null : p.selector,
            line,
            source,
            (String) f.get("feature").value(),
            (List<String>) f.get("compilers").value(),
            (Integer) f.get("milestone").value(),
            verdict,
            reasons,
            evidence,
            witnesses,
            f.containsKey("covers") ? (List<String>) f.get("covers").value() : List.of(),
            f.containsKey("bound") ? (List<Part.Bound>) f.get("bound").value() : List.of()));
  }

  /** Section 6.1: choose one kind for MUTABLE_STATIC; all other rows have one kind. */
  private static Set<String> derived(List<Part.Reason> reasons, String mutableStaticKind) {
    Set<String> out = new LinkedHashSet<>();
    for (Part.Reason r : reasons) {
      String kind = r.code().equals("MUTABLE_STATIC") ? mutableStaticKind : ReasonCodes.table().get(r.code()).get(0);
      if (!kind.equals(ReasonCodes.NONE)) out.add(kind);
    }
    if (out.isEmpty()) out.add(ReasonCodes.NONE);
    return out;
  }

  private static void witnessRules(
      String file, Map<String, Field> f, Set<String> kinds, List<Part.Witness> witnesses, int line, String where, List<FixtureError> errors) {
    List<String> needing = kinds.stream().filter(ReasonCodes::needsWitness).toList();
    if (needing.isEmpty()) {
      if (f.containsKey("witness")) {
        bad(errors, file, f.get("witness").line(), "witness-forbidden", "evidence '" + String.join(", ", kinds) + "' has no witness" + where);
      }
      return;
    }
    if (!f.containsKey("witness")) {
      bad(errors, file, line, "missing-field", "'witness' is required for evidence " + String.join(", ", needing) + where);
      return;
    }
    int wl = f.get("witness").line();
    if (needing.size() == 1) {
      if (witnesses.size() != 1 || witnesses.get(0).kind() != null) {
        bad(errors, file, wl, "witness-form", "one kind needs a single '<Class>#<method>'" + where);
      }
      return;
    }
    if (witnesses.stream().anyMatch(w -> w.kind() == null)) {
      bad(errors, file, wl, "witness-form", "kinds " + String.join(", ", needing) + " need '<kind>=<Class>#<method>' each" + where);
      return;
    }
    Set<String> named = new LinkedHashSet<>();
    for (Part.Witness w : witnesses) {
      if (!named.add(w.kind())) {
        bad(errors, file, wl, "witness-form", "kind '" + w.kind() + "' has two witnesses" + where);
      }
    }
    if (!named.equals(new LinkedHashSet<>(needing)) && !named.equals(Set.copyOf(needing))) {
      bad(errors, file, wl, "witness-form", "the witnesses are for " + named + ", the evidence needs " + needing + where);
    }
  }
}
