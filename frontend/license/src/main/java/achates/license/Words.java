package achates.license;

import java.io.IOException;
import java.io.InputStream;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Pattern;

/**
 * A text as the SPDX License List Matching Guidelines read it: a list of words and punctuation marks, each with the span of the prepared text it came from.
 * Whitespace separates tokens and is not one; capitals are lowercase; every dash is {@code -} and every quote {@code "}; {@code ©} and {@code (c)} are
 * {@code copyright}; words that the guidelines' list of equivalent words puts together are one word; {@code http} and {@code https} are one.
 * Punctuation is matched, as the guidelines say ("Guideline: punctuation").
 */
final class Words {
  private Words() {}

  /** One token: its text (canonical) and the span {@code [start, end)} of the prepared text it covers. */
  record Tok(String word, int start, int end) {}

  private static final String DASHES = "\u2010\u2011\u2012\u2013\u2014\u2015\u2212\uFE58\uFE63\uFF0D";
  private static final String QUOTES = "'\u2018\u2019\u201A\u201B\u201C\u201D\u201E\u201F`\u00B4\u00AB\u00BB\u2039\u203A";

  /** The tokens of a prepared text, before the guidelines' equivalences. */
  static List<Tok> raw(String s) {
    List<Tok> out = new ArrayList<>();
    int i = 0;
    int n = s.length();
    while (i < n) {
      int cp = s.codePointAt(i);
      int len = Character.charCount(cp);
      if (Character.isWhitespace(cp) || cp == 0xA0 || Character.isSpaceChar(cp)) {
        i += len;
      } else if (Character.isLetterOrDigit(cp)) {
        int j = i + len;
        while (j < n) {
          int c = s.codePointAt(j);
          if (!Character.isLetterOrDigit(c)) {
            break;
          }
          j += Character.charCount(c);
        }
        out.add(new Tok(s.substring(i, j).toLowerCase(Locale.ROOT), i, j));
        i = j;
      } else {
        String w;
        if (cp == '-' || DASHES.indexOf(cp) >= 0) {
          w = "-";
        } else if (cp == '"' || QUOTES.indexOf(cp) >= 0) {
          w = "\"";
        } else if (cp == 0xA9) {
          w = "copyright";
        } else {
          w = new String(Character.toChars(cp));
        }
        out.add(new Tok(w, i, i + len));
        i += len;
      }
    }
    return out;
  }

  /** The tokens after the equivalences: {@code (c)} to {@code copyright}, then the equivalent words and phrases. */
  static List<Tok> canonical(String s) {
    return Equivalents.INSTANCE.apply(copyright(raw(s)));
  }

  private static List<Tok> copyright(List<Tok> toks) {
    List<Tok> out = new ArrayList<>(toks.size());
    for (int i = 0; i < toks.size(); i++) {
      if (i + 2 < toks.size() && toks.get(i).word().equals("(") && toks.get(i + 1).word().equals("c") && toks.get(i + 2).word().equals(")")) {
        out.add(new Tok("copyright", toks.get(i).start(), toks.get(i + 2).end()));
        i += 2;
      } else {
        out.add(toks.get(i));
      }
    }
    return out;
  }

  /** The words of {@code equivalentwords.txt} and {@code http}/{@code https}, as classes of phrases of at most three tokens. */
  static final class Equivalents {
    static final Equivalents INSTANCE = new Equivalents();
    private static final int MAX_PHRASE = 3;

    private final Map<String, String[]> representative = new HashMap<>();

    private Equivalents() {
      Map<String, String> parent = new LinkedHashMap<>();
      try (InputStream in = Equivalents.class.getResourceAsStream("/spdx/equivalentwords.txt")) {
        if (in == null) {
          throw new IllegalStateException("spdx/equivalentwords.txt is missing from the jar");
        }
        for (String line : new String(in.readAllBytes(), StandardCharsets.UTF_8).split("\n")) {
          if (line.isBlank()) {
            continue;
          }
          String first = null;
          for (String member : line.split(",")) {
            String key = key(raw(member));
            parent.putIfAbsent(key, key);
            if (first == null) {
              first = key;
            } else {
              union(parent, first, key);
            }
          }
        }
      } catch (IOException e) {
        throw new UncheckedIOException(e);
      }
      parent.putIfAbsent("http", "http");
      parent.putIfAbsent("https", "https");
      union(parent, "http", "https");
      // The representative of a class is its member that the list names first, in the order of the file.
      Map<String, String> repOf = new HashMap<>();
      for (String key : parent.keySet()) {
        repOf.putIfAbsent(find(parent, key), key);
      }
      for (String key : parent.keySet()) {
        String rep = repOf.get(find(parent, key));
        if (key.split(" ").length > MAX_PHRASE) {
          throw new IllegalStateException("equivalent phrase too long: " + key);
        }
        representative.put(key, rep.split(" "));
      }
    }

    private static String key(List<Tok> toks) {
      StringBuilder b = new StringBuilder();
      for (Tok t : toks) {
        if (b.length() > 0) {
          b.append(' ');
        }
        b.append(t.word());
      }
      return b.toString();
    }

    private static String find(Map<String, String> parent, String k) {
      String r = k;
      while (!parent.get(r).equals(r)) {
        r = parent.get(r);
      }
      return r;
    }

    private static void union(Map<String, String> parent, String a, String b) {
      String ra = find(parent, a);
      String rb = find(parent, b);
      if (!ra.equals(rb)) {
        parent.put(rb, ra);
      }
    }

    List<Tok> apply(List<Tok> toks) {
      List<Tok> out = new ArrayList<>(toks.size());
      int i = 0;
      while (i < toks.size()) {
        boolean replaced = false;
        for (int len = Math.min(MAX_PHRASE, toks.size() - i); len >= 1 && !replaced; len--) {
          StringBuilder k = new StringBuilder();
          for (int j = 0; j < len; j++) {
            if (j > 0) {
              k.append(' ');
            }
            k.append(toks.get(i + j).word());
          }
          String[] rep = representative.get(k.toString());
          if (rep != null) {
            int start = toks.get(i).start();
            int end = toks.get(i + len - 1).end();
            for (String w : rep) {
              out.add(new Tok(w, start, end));
            }
            i += len;
            replaced = true;
          }
        }
        if (!replaced) {
          out.add(toks.get(i));
          i++;
        }
      }
      return out;
    }
  }

  // ---- the preparation of a text (and of a template) before it is read as tokens -----------------------------------------------------------------------

  private static final Pattern REPEATED = Pattern.compile("([\\p{P}\\p{S}])\\1{2,}");
  private static final Pattern BULLET = Pattern.compile(
      "^[ \\t]*(?:[-*\u2022]|(?!\\([cC]\\))\\(?(?:[0-9]{1,3}|[a-zA-Z]|[ivxlcdmIVXLCDM]{1,4})[.)])[ \\t]+(?=\\S)", Pattern.MULTILINE);
  private static final String[] PREFIXES = {"//", "#", "*", ";", "--", ">"};

  /**
   * The text the matcher reads: a byte order mark and carriage returns gone, a comment prefix that every line has gone, a run of three or more of one
   * punctuation mark gone, and the list item at the start of a line gone, but not {@code (c)}, which is a copyright mark before it is a list item (the guidelines' "Code comment indicators", "Repeated characters", "Bullets").
   * A template gets the last two as well, so that both sides lose the same text.
   */
  static String prepare(String raw, boolean text) {
    String s = raw.replace("\uFEFF", "").replace("\r\n", "\n").replace('\r', '\n').replace('\u00A0', ' ');
    if (text) {
      s = stripPrefix(s);
    }
    s = REPEATED.matcher(s).replaceAll(" ");
    return BULLET.matcher(s).replaceAll("");
  }

  private static String stripPrefix(String s) {
    String[] lines = s.split("\n", -1);
    for (String p : PREFIXES) {
      boolean all = true;
      boolean any = false;
      for (String l : lines) {
        String t = l.stripLeading();
        if (t.isEmpty()) {
          continue;
        }
        any = true;
        if (!t.startsWith(p)) {
          all = false;
          break;
        }
      }
      if (all && any) {
        StringBuilder b = new StringBuilder();
        for (String l : lines) {
          String t = l.stripLeading();
          b.append(t.startsWith(p) ? t.substring(p.length()) : l).append('\n');
        }
        return b.toString();
      }
    }
    return s;
  }
}
