package achates.value;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * A strict reader for the JSON that {@code achates-value/0.1} lines use. Insignificant whitespace is space, tab and
 * carriage return; a duplicate member name is an error; a number is kept as its text, so that the value reader decides
 * what it means. The codec owns this reader so that no JSON library's leniency decides what a line is.
 */
public final class Json {
  static final int MAX_DEPTH = 32;

  /** A parsed JSON value. */
  public sealed interface Node {}

  /** An object; members in the order of the text, names unique. */
  public record Obj(Map<String, Node> members) implements Node {}

  /** An array. */
  public record Arr(List<Node> items) implements Node {}

  /** A string, unescaped. */
  public record Str(String value) implements Node {}

  /** A number, as written. */
  public record Num(String text) implements Node {}

  /** {@code true} or {@code false}. */
  public record Bool(boolean value) implements Node {}

  /** {@code null}. */
  public record Null() implements Node {}

  private final String s;
  private int i;

  private Json(String s) {
    this.s = s;
  }

  /** Parses one JSON value that fills the whole text (only whitespace around it). */
  public static Node parse(String text) throws ValueFormatException {
    var p = new Json(text);
    p.ws();
    var n = p.value(0);
    p.ws();
    if (p.i != text.length()) {
      throw p.syntax("characters after the value");
    }
    return n;
  }

  private ValueFormatException syntax(String what) {
    return new ValueFormatException(ErrorCode.SYNTAX, what + " at column " + (i + 1));
  }

  private void ws() {
    while (i < s.length() && (s.charAt(i) == ' ' || s.charAt(i) == '\t' || s.charAt(i) == '\r')) {
      i++;
    }
  }

  private Node value(int depth) throws ValueFormatException {
    if (i >= s.length()) {
      throw syntax("unexpected end of line");
    }
    if (depth > MAX_DEPTH) {
      throw syntax("nesting deeper than " + MAX_DEPTH);
    }
    char c = s.charAt(i);
    switch (c) {
      case '{':
        return object(depth);
      case '[':
        return array(depth);
      case '"':
        return new Str(string());
      case 't':
        literal("true");
        return new Bool(true);
      case 'f':
        literal("false");
        return new Bool(false);
      case 'n':
        literal("null");
        return new Null();
      default:
        if (c == '-' || (c >= '0' && c <= '9')) {
          return number();
        }
        throw syntax("unexpected character '" + c + "'");
    }
  }

  private void literal(String word) throws ValueFormatException {
    if (!s.startsWith(word, i)) {
      throw syntax("expected " + word);
    }
    i += word.length();
  }

  private Node object(int depth) throws ValueFormatException {
    i++;
    var members = new LinkedHashMap<String, Node>();
    ws();
    if (peek('}')) {
      i++;
      return new Obj(members);
    }
    while (true) {
      ws();
      if (!peek('"')) {
        throw syntax("expected a member name");
      }
      var name = string();
      ws();
      if (!peek(':')) {
        throw syntax("expected ':'");
      }
      i++;
      ws();
      var v = value(depth + 1);
      if (members.put(name, v) != null) {
        throw new ValueFormatException(ErrorCode.DUPLICATE_MEMBER, "member \"" + name + "\" occurs twice");
      }
      ws();
      if (peek(',')) {
        i++;
      } else if (peek('}')) {
        i++;
        return new Obj(members);
      } else {
        throw syntax("expected ',' or '}'");
      }
    }
  }

  private Node array(int depth) throws ValueFormatException {
    i++;
    var items = new ArrayList<Node>();
    ws();
    if (peek(']')) {
      i++;
      return new Arr(items);
    }
    while (true) {
      ws();
      items.add(value(depth + 1));
      ws();
      if (peek(',')) {
        i++;
      } else if (peek(']')) {
        i++;
        return new Arr(items);
      } else {
        throw syntax("expected ',' or ']'");
      }
    }
  }

  private boolean peek(char c) {
    return i < s.length() && s.charAt(i) == c;
  }

  private String string() throws ValueFormatException {
    i++;
    var sb = new StringBuilder();
    while (true) {
      if (i >= s.length()) {
        throw syntax("unterminated string");
      }
      char c = s.charAt(i++);
      if (c == '"') {
        return sb.toString();
      }
      if (c < 0x20) {
        throw syntax("control character in a string");
      }
      if (c != '\\') {
        sb.append(c);
        continue;
      }
      if (i >= s.length()) {
        throw syntax("unterminated escape");
      }
      char e = s.charAt(i++);
      switch (e) {
        case '"', '\\', '/' -> sb.append(e);
        case 'b' -> sb.append('\b');
        case 'f' -> sb.append('\f');
        case 'n' -> sb.append('\n');
        case 'r' -> sb.append('\r');
        case 't' -> sb.append('\t');
        case 'u' -> {
          if (i + 4 > s.length()) {
            throw syntax("short \\u escape");
          }
          int cp = 0;
          for (int k = 0; k < 4; k++) {
            // RFC 8259 HEXDIG: ASCII digits only (`Character.digit` also takes fullwidth and other Unicode digits)
            char h = s.charAt(i + k);
            int d = h >= '0' && h <= '9' ? h - '0' : h >= 'a' && h <= 'f' ? h - 'a' + 10 : h >= 'A' && h <= 'F' ? h - 'A' + 10 : -1;
            if (d < 0) {
              throw syntax("bad \\u escape");
            }
            cp = cp * 16 + d;
          }
          i += 4;
          sb.append((char) cp);
        }
        default -> throw syntax("bad escape \\" + e);
      }
    }
  }

  /** The JSON number grammar, nothing more. */
  private Node number() throws ValueFormatException {
    int start = i;
    if (peek('-')) {
      i++;
    }
    if (peek('0')) {
      i++;
    } else if (i < s.length() && s.charAt(i) >= '1' && s.charAt(i) <= '9') {
      digits();
    } else {
      throw syntax("bad number");
    }
    if (peek('.')) {
      i++;
      digitsRequired();
    }
    if (peek('e') || peek('E')) {
      i++;
      if (peek('+') || peek('-')) {
        i++;
      }
      digitsRequired();
    }
    return new Num(s.substring(start, i));
  }

  private void digits() {
    while (i < s.length() && s.charAt(i) >= '0' && s.charAt(i) <= '9') {
      i++;
    }
  }

  private void digitsRequired() throws ValueFormatException {
    int before = i;
    digits();
    if (i == before) {
      throw syntax("bad number");
    }
  }
}
