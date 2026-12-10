package achates.license;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Pattern;
import java.util.regex.PatternSyntaxException;

/**
 * An SPDX legacy text template, read into a tree: literal words, replaceable text ({@code <<var;name=..;original=..;match=..>>}) and omittable text
 * ({@code <<beginOptional>> .. <<endOptional>>}, which nests). The format is that of "Legacy Text Template format" in the guidelines.
 */
final class Template {
  /** A node of the tree. */
  sealed interface Node permits Lit, Var, Opt {}

  /** Words that must be there, in order. */
  record Lit(List<String> words) implements Node {}

  /** Replaceable text: any text that the ERE {@code match} covers as a whole, within {@code maxTokens} tokens. */
  record Var(String name, String match, Pattern re, Kind kind, int maxTokens, int maxChars) implements Node {}

  /** Text that may be there or not. */
  record Opt(List<Node> body) implements Node {}

  /** What a replaceable text is allowed to be, beyond its regular expression. */
  enum Kind {
    /** A list item: {@code bullet}. Nothing but a number, a letter or a numeral, with its marks, or nothing. */
    BULLET,
    /** {@code .*}, {@code .+} or {@code .{0,N}}: a name or a copyright notice. It may hold no word of a grant, an obligation or a condition. */
    GENERIC,
    /** Any other regular expression. */
    REGEX
  }

  static final int GENERIC_TOKENS = 60;
  private static final Pattern GENERIC_RE = Pattern.compile("\\.(?:\\*|\\+|\\{0,([0-9]+)})");

  private static final char VAR = '';
  private static final char BEGIN = '';
  private static final char END = '';

  private final String id;
  private final List<Node> nodes;

  private Template(String id, List<Node> nodes) {
    this.id = id;
    this.nodes = nodes;
  }

  String id() {
    return id;
  }

  List<Node> nodes() {
    return nodes;
  }

  /** Reads the template text. Anything the reader does not understand is an error: a template is never half read. */
  static Template parse(String id, String source) {
    String s = source.replace("\r\n", "\n");
    StringBuilder skeleton = new StringBuilder();
    List<Var> vars = new ArrayList<>();
    int i = 0;
    while (i < s.length()) {
      int at = s.indexOf("<<", i);
      if (at < 0) {
        skeleton.append(s, i, s.length());
        break;
      }
      skeleton.append(s, i, at);
      if (s.startsWith("<<beginOptional>>", at)) {
        skeleton.append(BEGIN);
        i = at + "<<beginOptional>>".length();
      } else if (s.startsWith("<<endOptional>>", at)) {
        skeleton.append(END);
        i = at + "<<endOptional>>".length();
      } else if (s.startsWith("<<var;", at)) {
        int close = s.indexOf("\">>", at);
        if (close < 0) {
          throw new IllegalArgumentException(id + ": a <<var is not closed");
        }
        vars.add(var(id, s.substring(at + "<<var;".length(), close + 1)));
        skeleton.append(VAR);
        i = close + "\">>".length();
      } else {
        throw new IllegalArgumentException(id + ": unknown rule at " + s.substring(at, Math.min(s.length(), at + 30)));
      }
    }
    String prepared = Words.prepare(skeleton.toString(), false);
    int[] pos = {0};
    int[] nextVar = {0};
    List<Node> nodes = sequence(id, prepared, pos, nextVar, vars, false);
    if (nextVar[0] != vars.size()) {
      throw new IllegalStateException(id + ": a variable was lost in the preparation of the template");
    }
    return new Template(id, nodes);
  }

  private static List<Node> sequence(String id, String s, int[] pos, int[] nextVar, List<Var> vars, boolean inOptional) {
    List<Node> out = new ArrayList<>();
    StringBuilder lit = new StringBuilder();
    while (pos[0] < s.length()) {
      char c = s.charAt(pos[0]);
      if (c == VAR || c == BEGIN || c == END) {
        flush(lit, out);
        pos[0]++;
        if (c == VAR) {
          out.add(vars.get(nextVar[0]++));
        } else if (c == BEGIN) {
          out.add(new Opt(sequence(id, s, pos, nextVar, vars, true)));
        } else {
          if (!inOptional) {
            throw new IllegalArgumentException(id + ": <<endOptional>> without <<beginOptional>>");
          }
          return out;
        }
      } else {
        lit.append(c);
        pos[0]++;
      }
    }
    if (inOptional) {
      throw new IllegalArgumentException(id + ": <<beginOptional>> is not closed");
    }
    flush(lit, out);
    return out;
  }

  private static void flush(StringBuilder lit, List<Node> out) {
    if (lit.length() == 0) {
      return;
    }
    List<String> words = new ArrayList<>();
    for (Words.Tok t : Words.canonical(lit.toString())) {
      words.add(t.word());
    }
    lit.setLength(0);
    if (!words.isEmpty()) {
      out.add(new Lit(words));
    }
  }

  private static final Pattern FIELD = Pattern.compile("(name|original|match)=\"(.*?)\"(?=;(?:name|original|match)=\"|$)", Pattern.DOTALL);

  private static Var var(String id, String body) {
    String name = null;
    String match = null;
    var m = FIELD.matcher(body);
    int end = 0;
    while (m.find()) {
      if (m.start() != end && !(m.start() == end + 1 && body.charAt(end) == ';')) {
        throw new IllegalArgumentException(id + ": unreadable <<var;" + body);
      }
      end = m.end();
      switch (m.group(1)) {
        case "name" -> name = m.group(2);
        case "match" -> match = m.group(2).replace("\\;", ";");
        default -> { }
      }
    }
    if (end != body.length() || name == null || match == null) {
      throw new IllegalArgumentException(id + ": a <<var needs a name and a match: " + body);
    }
    Kind kind = name.equals("bullet") ? Kind.BULLET : GENERIC_RE.matcher(match).matches() ? Kind.GENERIC : Kind.REGEX;
    int maxTokens = GENERIC_TOKENS;
    int maxChars = Integer.MAX_VALUE;
    var g = GENERIC_RE.matcher(match);
    if (g.matches() && g.group(1) != null) {
      maxChars = Integer.parseInt(g.group(1));
      maxTokens = Math.max(maxChars, GENERIC_TOKENS);
    }
    if (kind == Kind.BULLET) {
      maxTokens = 3;
    } else if (kind == Kind.REGEX) {
      maxTokens = 100;
    }
    try {
      return new Var(name, match, Pattern.compile(match, Pattern.CASE_INSENSITIVE | Pattern.UNICODE_CASE | Pattern.DOTALL), kind, maxTokens, maxChars);
    } catch (PatternSyntaxException e) {
      throw new IllegalArgumentException(id + ": the match of <<var " + name + " is no regular expression: " + e.getDescription(), e);
    }
  }
}
