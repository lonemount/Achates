// Reviewer fixture (M1-T4b): the Java codec's verdict on each case of a case file, and a seeded generator
// of adversarial lines. Not a fixture in the sense of docs/fixture-format.md (no marker): a driver.
//
//   java -cp <codec classes + this> Diff verdict <cases.tsv>      one `n <TAB> OK <canonical>` or `n <TAB> ERR <id>` per case
//   java -cp ... Diff gen <n> <seed> <out.tsv>                     n mutated lines, ASCII only (see below)
//
// The case format is Diff.lean's: `dir <TAB> sig <TAB> post <TAB> line`, `line` raw or `hex:<utf-8 hex>`.
// A crash of the codec on a line is printed as `CRASH <class>`, so that it shows up as a difference.
//
// The generator stays inside the lines on which the two readers are specified to agree: ASCII only (the Java
// codec's backslash-u digits accept non-ASCII digits, a filed bug), and no backslash-u escape can spell a surrogate (the
// insert alphabet has no `d`/`D`, and no `a`-`c`/`f`/`A`-`C`/`F`; `e`/`E` stay for exponents). Since M3-T16a the Java
// codec also reads `B`, `S`, `C` and arrays, which the bridge reads from M3-T16b (docs/value-format.md section 2): the
// generator's signatures stay on `Z`, `I`, `J` and `V` (TYPES, in the order of the M1 enum, so that a seed gives the
// lines it gave before), and the signatures of the other types are judged per side in known-diff.tsv.
import achates.value.*;

import java.io.PrintStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

public final class Diff {
  public static void main(String[] a) throws Exception {
    switch (a[0]) {
      case "verdict" -> verdicts(Path.of(a[1]));
      case "gen" -> gen(Integer.parseInt(a[1]), Long.parseLong(a[2]), Path.of(a[3]));
      default -> throw new IllegalArgumentException(a[0]);
    }
  }

  // ---- verdicts -----------------------------------------------------------------------------------------------

  static void verdicts(Path cases) throws Exception {
    var out = new PrintStream(System.out, true, StandardCharsets.UTF_8);
    int n = 0;
    for (var l : Files.readAllLines(cases, StandardCharsets.UTF_8)) {
      if (l.isEmpty() || l.startsWith("#")) continue;
      n++;
      var f = l.split("\t", -1);
      if (f.length < 4) { out.println(n + "\t<<bad case>>"); continue; }
      out.println(n + "\t" + verdict(f[0], f[1], f[2], lineOf(f[3])));
    }
  }

  static String lineOf(String field) {
    if (!field.startsWith("hex:")) return field;
    var h = field.substring(4);
    var b = new byte[h.length() / 2];
    for (int i = 0; i < b.length; i++) b[i] = (byte) Integer.parseInt(h.substring(2 * i, 2 * i + 2), 16);
    return new String(b, StandardCharsets.UTF_8);
  }

  static String verdict(String dir, String sig, String post, String line) {
    try {
      int close = sig.indexOf(')');
      if (!sig.startsWith("(") || close < 0) return "ERR unsupported-type";
      var params = ValueCodec.parseTypes(sig.substring(1, close));
      var retS = sig.substring(close + 1);
      // the return: `V` is void; everything else is read whole by the codec (`unsupported-type` for what it does
      // not read, for `""` and for two descriptors), so that a return of an M3 type reaches the codec too
      ValueType ret = retS.equals("V") ? null : ValueType.ofDescriptor(retS);
      if (dir.equals("in")) {
        return "OK " + ValueCodec.encodeInput(ValueCodec.decodeInput(line, params));
      }
      var postT = ValueCodec.parseTypes(post);
      return "OK " + ValueCodec.encodeOutcome(ValueCodec.decodeOutcome(line, ret, postT));
    } catch (ValueFormatException e) {
      return "ERR " + e.code().id();
    } catch (RuntimeException | StackOverflowError e) {
      return "CRASH " + e.getClass().getName();
    }
  }

  // ---- generator ----------------------------------------------------------------------------------------------

  static final String INSERT = "{}[]\",:\\ -+.eE0123456789tfnu xX\t\r/";
  static final String[] TOKENS = {
    "-0", "01", "00", "1e3", "1.0", "1.", ".5", "-", "+1", "0x1", "1_0", "\"x\"", "null", "true", "false", "tru",
    "\"-0\"", "\"01\"", "\"\"", "\" 1\"", "\"1 \"", "\"+1\"", " ", "\t", "\r", "\\u0031", "\\/", "\\n", "\\\"",
    "\\x", "\\u00", "\"post\":[]", ",\"post\":[]", ",\"post\":[1]", "\"ok\":", ",\"ok\":null", ",\"throw\":\"X\"",
    ",\"timeout\":true", ",\"div\":true", ",\"fail\":\"crash\"", ",\"v\":\"achates-value/0.1\"", ",\"args\":[]",
    "2147483648", "-2147483649", "2147483647", "-2147483648", "\"9223372036854775808\"", "\"-9223372036854775809\"",
    "\"9223372036854775807\"", "\"-9223372036854775808\"", "9223372036854775807", "99999999999999999999",
    "\"java/lang/X\"", "\"a..b\"", "\".a\"", "\"a.\"", "\"1a\"", "\"$\"", "\"_\"", "\"a b\"", "\"stack-overflow\"",
    "\"bad-class-name\"", "\"Crash\"", "\"achates-value/0.2\"", "\"achates-value/0.1 \"", "[", "]", "{", "}", ",", ":",
    "\"", "[]", "{}", "[[", "]]", "\"v\"", "\"args\"", "\"ok\"", "\"post\"", "\"throw\"", "\"div\"", "\"fail\"",
    "\"timeout\"", "\"threw\"", "\"id\"", "1", "0", "-1", "\"1\"", "\"0\"", "\"-1\"", "\"\\u0000\"", "\"\\u007f\"",
    "\"\\u0020\"", "\"a\\bc\"", "\"\\uD8\"", "\"\\u00e9\""
  };
  static final ValueType[] TYPES = {ValueType.BOOLEAN, ValueType.INT, ValueType.LONG}; // the M1 enum's order
  static final long[] LONG_EDGES = {0, 1, -1, 2, -2, 127, 128, -128, -129, 255, 256, 32767, 32768, -32768, -32769, 65535,
    65536, 2147483647L, 2147483648L, -2147483648L, -2147483649L, 4294967295L, 4294967296L, 9007199254740991L,
    9007199254740992L, 9007199254740993L, -9007199254740993L, Long.MAX_VALUE, Long.MIN_VALUE, Long.MAX_VALUE - 1,
    Long.MIN_VALUE + 1, 1000000000000000000L, -1000000000000000000L, 10, 100, 1000000, 999999999};

  static Value randValue(Random r, ValueType t) {
    switch ((ValueType.Prim) t) { // one of TYPES
      case BOOLEAN: return new Value.Bool(r.nextBoolean());
      case INT: {
        long e = LONG_EDGES[r.nextInt(LONG_EDGES.length)];
        if (r.nextInt(3) == 0 && e == (int) e) return new Value.Int((int) e);
        return new Value.Int(r.nextInt(5) == 0 ? r.nextInt() >> r.nextInt(32) : r.nextInt());
      }
      default: {
        if (r.nextInt(3) == 0) return new Value.Long(LONG_EDGES[r.nextInt(LONG_EDGES.length)]);
        return new Value.Long(r.nextInt(5) == 0 ? r.nextLong() >> r.nextInt(64) : r.nextLong());
      }
    }
  }

  static final String NAME_CHARS = "abcXYZ_$019";

  static String randName(Random r) {
    var sb = new StringBuilder();
    int segs = 1 + r.nextInt(3);
    for (int s = 0; s < segs; s++) {
      if (s > 0) sb.append('.');
      int len = 1 + r.nextInt(4);
      for (int j = 0; j < len; j++) {
        char c = NAME_CHARS.charAt(r.nextInt(NAME_CHARS.length()));
        if (j == 0 && c >= '0' && c <= '9') c = 'q';
        sb.append(c);
      }
    }
    return sb.toString();
  }

  /** A canonical case: dir, sig, post, line. */
  static String[] canonical(Random r) {
    int np = r.nextInt(4);
    var params = new ArrayList<ValueType>();
    var sb = new StringBuilder("(");
    for (int k = 0; k < np; k++) { var t = TYPES[r.nextInt(3)]; params.add(t); sb.append(t.descriptor()); }
    sb.append(')');
    ValueType ret = r.nextInt(5) == 0 ? null : TYPES[r.nextInt(3)];
    sb.append(ret == null ? 'V' : ret.descriptor());
    var sig = sb.toString();
    if (r.nextBoolean()) {
      var args = new ArrayList<Value>();
      for (var t : params) args.add(randValue(r, t));
      return new String[] {"in", sig, "", ValueCodec.encodeInput(args)};
    }
    // post types: none in M1, but the reader is given them; sometimes one or two
    var postT = new ArrayList<ValueType>();
    var postS = new StringBuilder();
    if (r.nextInt(4) == 0) { int m = 1 + r.nextInt(2); for (int k = 0; k < m; k++) { var t = TYPES[r.nextInt(3)]; postT.add(t); postS.append(t.descriptor()); } }
    Outcome o;
    switch (r.nextInt(8)) {
      case 0, 1, 2 -> { var post = new ArrayList<Datum>(); for (var t : postT) post.add(randValue(r, t));
        o = new Outcome.Ok(ret == null ? null : randValue(r, ret), post); }
      case 3 -> o = new Outcome.Threw(randName(r));
      case 4 -> o = new Outcome.Timeout();
      case 5 -> o = new Outcome.Div();
      default -> o = new Outcome.Fail(Outcome.FailCode.values()[r.nextInt(4)]);
    }
    return new String[] {"out", sig, postS.toString(), ValueCodec.encodeOutcome(o)};
  }

  static String mutate(Random r, String s) {
    int ops = r.nextInt(4);
    for (int k = 0; k < ops; k++) {
      int i = s.isEmpty() ? 0 : r.nextInt(s.length() + 1);
      int j = s.isEmpty() ? 0 : r.nextInt(s.length());
      switch (r.nextInt(9)) {
        case 0 -> s = s.substring(0, i) + INSERT.charAt(r.nextInt(INSERT.length())) + s.substring(i);
        case 1 -> { if (!s.isEmpty()) s = s.substring(0, j) + s.substring(j + 1); }
        case 2 -> { if (!s.isEmpty()) s = s.substring(0, j) + INSERT.charAt(r.nextInt(INSERT.length())) + s.substring(j + 1); }
        case 3 -> s = s.substring(0, i) + TOKENS[r.nextInt(TOKENS.length)] + s.substring(i);
        case 4 -> { if (!s.isEmpty()) s = s.substring(0, j) + TOKENS[r.nextInt(TOKENS.length)] + s.substring(j + 1); }
        case 5 -> { if (!s.isEmpty()) s = s.substring(0, r.nextInt(s.length() + 1)); }
        case 6 -> { if (s.length() > 1) { int a = r.nextInt(s.length()), b = r.nextInt(s.length()); int lo = Math.min(a, b), hi = Math.max(a, b);
          s = s.substring(0, hi) + s.substring(lo, hi) + s.substring(hi); } }
        case 7 -> { if (s.length() > 1) { int a = r.nextInt(s.length()), b = r.nextInt(s.length());
          var c = s.toCharArray(); char t = c[a]; c[a] = c[b]; c[b] = t; s = new String(c); } }
        default -> { // respell one ASCII character as a backslash-u escape, in either case
          if (!s.isEmpty()) { char c = s.charAt(j); if (c < 0x80 && c >= 0x20 && "dD".indexOf(c) < 0) {
            var h = String.format(r.nextBoolean() ? "\\u%04x" : "\\u%04X", (int) c);
            s = s.substring(0, j) + h + s.substring(j + 1); } } }
      }
    }
    if (r.nextInt(5) == 0) { // whitespace around and inside
      var ws = new String[] {" ", "\t", "\r", "  "};
      int i = r.nextInt(s.length() + 1);
      s = s.substring(0, i) + ws[r.nextInt(ws.length)] + s.substring(i);
      if (r.nextBoolean()) s = ws[r.nextInt(ws.length)] + s + ws[r.nextInt(ws.length)];
    }
    return s;
  }

  static void gen(int n, long seed, Path out) throws Exception {
    var r = new Random(seed);
    var lines = new ArrayList<String>();
    lines.add("# generated by Diff gen " + n + " " + seed + ": ASCII lines, no surrogate escape");
    for (int k = 0; k < n; k++) {
      var c = canonical(r);
      var line = r.nextInt(5) == 0 ? c[3] : mutate(r, c[3]);
      // sometimes read an input line as an output line or the reverse, or against another signature
      var dir = r.nextInt(10) == 0 ? (c[0].equals("in") ? "out" : "in") : c[0];
      var sig = r.nextInt(10) == 0 ? canonical(r)[1] : c[1];
      String field;
      if (line.indexOf('\t') >= 0 || line.chars().anyMatch(ch -> ch < 0x20 || ch == 0x7f)) {
        var sb = new StringBuilder("hex:");
        for (byte b : line.getBytes(StandardCharsets.UTF_8)) sb.append(String.format("%02x", b & 0xff));
        field = sb.toString();
      } else field = line;
      lines.add(dir + "\t" + sig + "\t" + c[2] + "\t" + field);
    }
    Files.write(out, lines, StandardCharsets.UTF_8);
  }
}
