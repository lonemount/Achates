package achates.adapt;

import java.util.ArrayList;
import java.util.List;

/**
 * Just enough of Java's lexical structure to tell code from comments and literals: where the comments are, and where an identifier is written in code.
 * It does not parse; the JDK's parser does that where a tree is needed.
 */
final class JavaLex {
  private JavaLex() {}

  /** A comment: its span in the text, and what is between the delimiters. */
  record Comment(int start, int end, String body, boolean block) {}

  /** Every comment of {@code text} that starts before {@code limit}, in order. */
  static List<Comment> comments(String text, int limit) {
    List<Comment> out = new ArrayList<>();
    scan(text, (kind, start, end) -> {
      if (start < limit && (kind == 'L' || kind == 'B')) {
        boolean block = kind == 'B';
        String body = block ? text.substring(start + 2, Math.max(start + 2, end - 2)) : text.substring(start + 2, end);
        out.add(new Comment(start, end, body, block));
      }
    });
    return out;
  }

  /** The start of every identifier token {@code name} in code (not in a comment, a string, a text block or a character literal). */
  static List<Integer> identifiers(String text, String name) {
    List<Integer> out = new ArrayList<>();
    scan(text, (kind, start, end) -> {
      if (kind == 'I' && text.startsWith(name, start) && end - start == name.length()) {
        out.add(start);
      }
    });
    return out;
  }

  /** The text with every comment, string, text block and character literal replaced by spaces (newlines kept), so that a pattern matches code only. */
  static String codeOnly(String text) {
    char[] c = text.toCharArray();
    scan(text, (kind, start, end) -> {
      if (kind != 'I') {
        for (int i = start; i < end; i++) {
          if (c[i] != '\n') {
            c[i] = ' ';
          }
        }
      }
    });
    return new String(c);
  }

  private interface Sink {
    void token(char kind, int start, int end);
  }

  /** Kinds: 'L' line comment, 'B' block comment, 'S' string or text block, 'C' character literal, 'I' identifier or keyword. */
  private static void scan(String t, Sink sink) {
    int n = t.length();
    int i = 0;
    while (i < n) {
      char ch = t.charAt(i);
      if (ch == '/' && i + 1 < n && t.charAt(i + 1) == '/') {
        int e = t.indexOf('\n', i);
        e = e < 0 ? n : e;
        sink.token('L', i, e);
        i = e;
      } else if (ch == '/' && i + 1 < n && t.charAt(i + 1) == '*') {
        int e = t.indexOf("*/", i + 2);
        e = e < 0 ? n : e + 2;
        sink.token('B', i, e);
        i = e;
      } else if (ch == '"') {
        int e;
        if (t.startsWith("\"\"\"", i)) {
          e = i + 3;
          while (e < n && !(t.startsWith("\"\"\"", e) && t.charAt(e - 1) != '\\')) {
            e++;
          }
          e = Math.min(n, e + 3);
        } else {
          e = i + 1;
          while (e < n && t.charAt(e) != '"' && t.charAt(e) != '\n') {
            e += t.charAt(e) == '\\' ? 2 : 1;
          }
          e = Math.min(n, e + 1);
        }
        sink.token('S', i, e);
        i = e;
      } else if (ch == '\'') {
        int e = i + 1;
        while (e < n && t.charAt(e) != '\'' && t.charAt(e) != '\n') {
          e += t.charAt(e) == '\\' ? 2 : 1;
        }
        e = Math.min(n, e + 1);
        sink.token('C', i, e);
        i = e;
      } else if (Character.isJavaIdentifierStart(ch)) {
        int e = i + 1;
        while (e < n && Character.isJavaIdentifierPart(t.charAt(e))) {
          e++;
        }
        sink.token('I', i, e);
        i = e;
      } else if (Character.isDigit(ch)) {
        int e = i + 1;
        while (e < n && (Character.isJavaIdentifierPart(t.charAt(e)) || t.charAt(e) == '.')) {
          e++;
        }
        i = e;
      } else {
        i++;
      }
    }
  }
}
