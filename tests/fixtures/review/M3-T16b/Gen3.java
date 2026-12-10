// Reviewer fixture (M3-T16b): a seeded generator of adversarial lines over the M3 types of docs/value-format.md: `Z`, `B`,
// `S`, `C`, `I`, `J` and arrays of them with 1 to 31 dimensions (31 is `unsupported-type`), input lines, every outcome
// kind, `post` of written parameters. Not a fixture in the sense of docs/fixture-format.md (no marker): a driver.
//
//   java -cp <codec classes + ../M1-T4b/Diff.class + this> Gen3 <n> <seed> <out.tsv>
//
// The case format is Diff.lean's (`dir <TAB> sig <TAB> post <TAB> line`, `line` raw or `hex:<utf-8 hex>`); the verdicts
// are printed by the M1-T4b drivers (Diff.java for the Java codec, Diff.lean for the bridge) and compared byte for byte.
// What this generator reaches that the builder's fuzz (docs/notes/value-bridge-m3/fuzz.py, up to three dimensions) and
// the M1 generator (Diff.java gen, scalars only) do not: arrays of 4 to 31 dimensions, with `null` rows at every depth
// and scalars at the bottom (the 32-level nesting limit of the JSON reader meets the 30-dimension limit of the types
// there); out-of-range and non-canonical numbers inside rows; `post` columns that name scalar types, too many or too few
// types, or unsupported descriptors; a value wrapped in extra brackets so that its depth crosses 31, 32 and 33; the
// null array where a scalar is read and a scalar where an array is read. ASCII only and no backslash-u escape that spells a
// surrogate (the two readers differ there by design: decision M1-T4b item 6, tests/fixtures/review/M1-T4b/known-diff.tsv).
import achates.value.*;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

public final class Gen3 {
  public static void main(String[] a) throws Exception {
    gen(Integer.parseInt(a[0]), Long.parseLong(a[1]), Path.of(a[2]));
  }

  static final String BASES = "ZBSCIJ";
  static final String INSERT = "{}[]\",:\\ -+.eE0123456789tfnu xX\t\r/";
  static final String[] TOKENS = {
    "-0", "01", "00", "1e3", "1.0", "1.", ".5", "-", "+1", "0x1", "1_0", "\"x\"", "null", "true", "false", "tru",
    "\"-0\"", "\"01\"", "\"\"", "\" 1\"", "\"+1\"", " ", "\t", "\r", "\\u0031", "\\/", "\\n", "\\\"", "\\x", "\\u00",
    "\"post\":[]", ",\"post\":[]", ",\"post\":[1]", ",\"post\":[[1]]", ",\"post\":[null]", "\"ok\":", ",\"ok\":null",
    ",\"ok\":[]", ",\"ok\":[null]", ",\"throw\":\"X\"", ",\"timeout\":true", ",\"div\":true", ",\"fail\":\"crash\"",
    ",\"v\":\"achates-value/0.1\"", ",\"args\":[]", "2147483648", "-2147483649", "\"9223372036854775808\"",
    "\"-9223372036854775809\"", "99999999999999999999", "[", "]", "{", "}", ",", ":", "\"", "[]", "{}", "[[", "]]",
    "[null]", "[[null]]", "null,null", "[1,null]", "[[],[]]", "[[1],[2,3]]", "128", "-129", "255", "256", "65535",
    "65536", "-32769", "32768", "1.5", "1E2", "-1", "\"1\"", "[true]", "[1.0]", "[-0]", "[01]", "[\"1\"]", "[[\"1\"]]",
    "[[[]]]", "[[[[]]]]", "[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]"
  };
  // value tokens: well-formed JSON values of other types or edges, put where a value stands
  static final String[] VALUE_TOKENS = {
    "null", "[]", "[null]", "[[]]", "[null,null]", "true", "false", "0", "-1", "1", "127", "128", "-128", "-129", "255",
    "256", "32767", "32768", "65535", "65536", "-32768", "-32769", "2147483647", "2147483648", "-2147483648",
    "-2147483649", "\"1\"", "\"0\"", "\"-1\"", "\"9223372036854775807\"", "\"9223372036854775808\"",
    "\"-9223372036854775808\"", "\"-9223372036854775809\"", "1.0", "1e1", "-0", "01", "[1]", "[[1]]", "[1,2]", "[-129]",
    "[128]", "[65536]", "[-1]", "[true]", "[null,1]", "[[null]]", "[[\"1\"]]", "{}", "\"\"", "\"x\"", "\"-0\"", "\"00\"",
    "\"+1\"", "[1.5]", "[[],[1],null]", "99999999999999999999", "-99999999999999999999", "100000000000000000000",
    "\"100000000000000000000\"", "\"-10000000000000000000\"", "[[[[1]]]]", "[[[[null]]]]", "[[[[]]]]"
  };
  static final long[] EDGES = {0, 1, -1, 2, -2, 7, 10, 100, 127, 128, -128, -129, 255, 256, 32767, 32768, -32768, -32769,
    65535, 65536, -65536, 2147483647L, 2147483648L, -2147483648L, -2147483649L, 4294967296L, 9007199254740991L,
    9007199254740992L, 9007199254740993L, Long.MAX_VALUE, Long.MIN_VALUE, Long.MAX_VALUE - 1, Long.MIN_VALUE + 1};

  static long min(char b) { return switch (b) { case 'B' -> -128; case 'S' -> -32768; case 'C' -> 0; case 'I' -> Integer.MIN_VALUE; default -> Long.MIN_VALUE; }; }
  static long max(char b) { return switch (b) { case 'B' -> 127; case 'S' -> 32767; case 'C' -> 65535; case 'I' -> Integer.MAX_VALUE; default -> Long.MAX_VALUE; }; }

  /** A descriptor: dims 0 (half), 1 to 3 (most of the rest), 4 to 29, 30 and 31; the base a value type, rarely another letter. */
  static String rtype(Random r) {
    int d;
    int k = r.nextInt(100);
    if (k < 50) d = 0;
    else if (k < 75) d = 1;
    else if (k < 85) d = 2;
    else if (k < 90) d = 3;
    else if (k < 95) d = 4 + r.nextInt(26);
    else if (k < 98) d = 30;
    else d = 31;
    char b = r.nextInt(40) == 0 ? "FDVLi[;".charAt(r.nextInt(7)) : BASES.charAt(r.nextInt(6));
    return "[".repeat(d) + b;
  }

  static boolean valid(String t) {
    int d = 0;
    while (d < t.length() && t.charAt(d) == '[') d++;
    return d <= 30 && d < t.length() && BASES.indexOf(t.charAt(d)) >= 0 && d + 1 == t.length();
  }

  /** The canonical text of a value of the type, or sometimes a near miss (out of range by one, wrong kind). */
  static String value(Random r, String t, int nearMiss) {
    if (t.charAt(0) == '[') {
      if (r.nextInt(8) == 0) return "null";
      int n = switch (r.nextInt(8)) { case 0, 1 -> 0; case 2, 3, 4 -> 1; case 5 -> 2; case 6 -> 3; default -> 4; };
      if (t.length() > 4 && n > 2) n = 1;  // deep arrays stay narrow
      var sb = new StringBuilder("[");
      for (int k = 0; k < n; k++) { if (k > 0) sb.append(','); sb.append(value(r, t.substring(1), nearMiss)); }
      return sb.append(']').toString();
    }
    char b = t.charAt(0);
    if (nearMiss > 0 && r.nextInt(nearMiss) == 0) {
      switch (r.nextInt(6)) {
        case 0: return b == 'J' ? "\"" + (new java.math.BigInteger(Long.toString(max(b))).add(java.math.BigInteger.ONE)) + "\"" : Long.toString(max(b) + 1);
        case 1: return b == 'J' ? "\"" + (new java.math.BigInteger(Long.toString(min(b))).subtract(java.math.BigInteger.ONE)) + "\"" : Long.toString(min(b) - 1);
        case 2: return "null";
        case 3: return b == 'J' ? "1" : "\"1\"";
        case 4: return "[]";
        default: return b == 'Z' ? "1" : "true";
      }
    }
    if (b == 'Z') return r.nextBoolean() ? "true" : "false";
    long v;
    if (r.nextBoolean()) {
      var in = new ArrayList<Long>();
      for (long e : EDGES) if (e >= min(b) && e <= max(b)) in.add(e);
      v = in.get(r.nextInt(in.size()));
    } else if (b == 'J') {
      v = r.nextLong() >> r.nextInt(64);
    } else {
      long lo = min(b), hi = max(b);
      v = lo + (long) (r.nextDouble() * (hi - lo + 1));
      if (r.nextBoolean()) v = v >> r.nextInt(16);
      if (v < lo) v = lo; if (v > hi) v = hi;
    }
    return b == 'J' ? "\"" + v + "\"" : Long.toString(v);
  }

  static final String V = "{\"v\":\"achates-value/0.1\"";

  /** A canonical case (dir, sig, post, line); the signature may hold an unsupported type. */
  static String[] canonical(Random r) {
    int np = r.nextInt(5);
    var params = new ArrayList<String>();
    for (int k = 0; k < np; k++) params.add(rtype(r));
    String ret = r.nextInt(4) == 0 ? "V" : rtype(r);
    var sig = "(" + String.join("", params) + ")" + ret;
    int nearMiss = r.nextInt(3) == 0 ? 6 : 0;
    if (r.nextInt(100) < 45) {
      var args = new ArrayList<String>();
      for (var t : params) args.add(valid(t) ? value(r, t, nearMiss) : VALUE_TOKENS[r.nextInt(VALUE_TOKENS.length)]);
      return new String[] {"in", sig, "", V + ",\"args\":[" + String.join(",", args) + "]}"};
    }
    // post: the written parameters, usually the arrays among them, sometimes a scalar or an unsupported type too
    var written = new ArrayList<String>();
    for (var t : params) {
      boolean arr = t.charAt(0) == '[';
      if ((arr && r.nextBoolean()) || (!arr && r.nextInt(8) == 0)) written.add(t);
    }
    if (r.nextInt(12) == 0) written.add(rtype(r));
    var post = String.join("", written);
    int k = r.nextInt(100);
    if (k < 60) {
      var okv = ret.equals("V") ? "null" : valid(ret) ? value(r, ret, nearMiss) : VALUE_TOKENS[r.nextInt(VALUE_TOKENS.length)];
      var ps = new ArrayList<String>();
      for (var t : written) ps.add(valid(t) ? value(r, t, nearMiss) : VALUE_TOKENS[r.nextInt(VALUE_TOKENS.length)]);
      if (r.nextInt(10) == 0 && !ps.isEmpty()) ps.remove(r.nextInt(ps.size()));      // arity
      if (r.nextInt(10) == 0) ps.add(VALUE_TOKENS[r.nextInt(VALUE_TOKENS.length)]);  // arity
      return new String[] {"out", sig, post, V + ",\"ok\":" + okv + ",\"post\":[" + String.join(",", ps) + "]}"};
    }
    if (k < 75) {
      var names = new String[] {"java.lang.ArrayIndexOutOfBoundsException", "java.lang.NullPointerException", "p.A$B",
        "java.lang.NegativeArraySizeException", "java/lang/X", "a..b", "X"};
      return new String[] {"out", sig, post, V + ",\"throw\":\"" + names[r.nextInt(names.length)] + "\"}"};
    }
    if (k < 85) return new String[] {"out", sig, post, V + ",\"timeout\":true}"};
    if (k < 93) return new String[] {"out", sig, post, V + ",\"div\":true}"};
    var codes = new String[] {"crash", "stack-overflow", "out-of-memory", "bad-class-name", "boom"};
    return new String[] {"out", sig, post, V + ",\"fail\":\"" + codes[r.nextInt(codes.length)] + "\"}"};
  }

  /** Replace one value token (after the version string) by another well-formed value. */
  static String mutateValue(Random r, String s) {
    var re = java.util.regex.Pattern.compile("-?\\d+(?:\\.\\d+)?(?:[eE][-+]?\\d+)?|\"-?\\d+\"|true|false|null|\\[\\]");
    for (int rounds = 1 + r.nextInt(2); rounds > 0; rounds--) {
      var m = re.matcher(s);
      var hits = new ArrayList<int[]>();
      while (m.find()) if (m.start() > 26) hits.add(new int[] {m.start(), m.end()});
      if (hits.isEmpty()) break;
      var h = hits.get(r.nextInt(hits.size()));
      s = s.substring(0, h[0]) + VALUE_TOKENS[r.nextInt(VALUE_TOKENS.length)] + s.substring(h[1]);
    }
    return s;
  }

  /** Wrap one value token in d brackets, so that its depth moves (to 31, 32, 33 for a deep array). */
  static String wrap(Random r, String s) {
    var re = java.util.regex.Pattern.compile("-?\\d+|\"-?\\d+\"|true|false|null|\\[\\]");
    var m = re.matcher(s);
    var hits = new ArrayList<int[]>();
    while (m.find()) if (m.start() > 26) hits.add(new int[] {m.start(), m.end()});
    if (hits.isEmpty()) return s;
    var h = hits.get(r.nextInt(hits.size()));
    int d = switch (r.nextInt(6)) { case 0 -> 1; case 1 -> 2; case 2 -> 29; case 3 -> 30; case 4 -> 31; default -> 32; };
    return s.substring(0, h[0]) + "[".repeat(d) + s.substring(h[0], h[1]) + "]".repeat(d) + s.substring(h[1]);
  }

  static String respell(Random r, String s) {
    var sb = new StringBuilder();
    boolean in = false;
    for (int i = 0; i < s.length(); i++) {
      char c = s.charAt(i);
      if (c == '"') in = !in;
      if (in && c != '"' && c != '\\' && Character.isLetterOrDigit(c) && c < 0x80 && r.nextInt(7) == 0) {
        sb.append(String.format(r.nextBoolean() ? "\\u%04x" : "\\u%04X", (int) c));
      } else sb.append(c);
      if (!in && "{[:,]}".indexOf(c) >= 0 && r.nextInt(5) == 0) sb.append(new String[] {" ", "\t", "  ", "\r"}[r.nextInt(4)]);
    }
    return sb.toString();
  }

  static String mutate(Random r, String s) {
    int ops = 1 + r.nextInt(3);
    for (int k = 0; k < ops; k++) {
      if (s.isEmpty()) { s = TOKENS[r.nextInt(TOKENS.length)]; continue; }
      int i = r.nextInt(s.length() + 1);
      int j = r.nextInt(s.length());
      switch (r.nextInt(8)) {
        case 0 -> { int e = Math.min(s.length(), i + 1 + r.nextInt(4)); s = s.substring(0, Math.min(i, e)) + s.substring(e); }
        case 1 -> s = s.substring(0, i) + INSERT.charAt(r.nextInt(INSERT.length())) + s.substring(i);
        case 2 -> s = s.substring(0, j) + INSERT.charAt(r.nextInt(INSERT.length())) + s.substring(j + 1);
        case 3 -> { if (s.length() > 1) { int a = r.nextInt(s.length() - 1); var c = s.toCharArray(); char t = c[a]; c[a] = c[a + 1]; c[a + 1] = t; s = new String(c); } }
        case 4 -> s = s.substring(0, i);
        case 5 -> { int e = Math.min(s.length(), i + 1 + r.nextInt(8)); s = s.substring(0, e) + s.substring(Math.min(i, e), e) + s.substring(e); }
        case 6 -> s = s.substring(0, j) + TOKENS[r.nextInt(TOKENS.length)] + s.substring(j + 1);
        default -> s = s.substring(0, i) + TOKENS[r.nextInt(TOKENS.length)] + s.substring(i);
      }
    }
    return s;
  }

  static void gen(int n, long seed, Path out) throws Exception {
    var r = new Random(seed);
    var lines = new ArrayList<String>();
    lines.add("# generated by Gen3 " + n + " " + seed + ": ASCII lines over the M3 types, 0 to 31 dimensions, no surrogate escape");
    for (int k = 0; k < n; k++) {
      var c = canonical(r);
      var line = c[3];
      int m = r.nextInt(100);
      if (m < 20) { /* canonical */ }
      else if (m < 32) { line = respell(r, line); if (r.nextInt(4) == 0) line = mutate(r, line); }
      else if (m < 62) { line = mutateValue(r, line); if (r.nextInt(6) == 0) line = respell(r, line); }
      else if (m < 72) line = wrap(r, line);
      else line = mutate(r, line);
      var dir = r.nextInt(12) == 0 ? (c[0].equals("in") ? "out" : "in") : c[0];
      var sig = r.nextInt(12) == 0 ? canonical(r)[1] : c[1];
      var post = r.nextInt(12) == 0 ? canonical(r)[2] : c[2];
      String field;
      if (line.indexOf('\t') >= 0 || line.chars().anyMatch(ch -> ch < 0x20 || ch == 0x7f)) {
        var sb = new StringBuilder("hex:");
        for (byte b : line.getBytes(StandardCharsets.UTF_8)) sb.append(String.format("%02x", b & 0xff));
        field = sb.toString();
      } else field = line;
      lines.add(dir + "\t" + sig + "\t" + post + "\t" + field);
    }
    Files.write(out, lines, StandardCharsets.UTF_8);
  }
}
