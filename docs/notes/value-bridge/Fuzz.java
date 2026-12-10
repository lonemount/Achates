// Differential fuzz of the Java value codec (`achates.value.ValueCodec`) against the Lean bridge (M1-T4b).
// docs/notes/value-bridge.md says how it is run.
//   java -cp <classes of frontend/value> Fuzz.java gen  <n> <seed> <out.tsv> [<vectors.ndjson>]   mutated lines
//   java -cp <classes of frontend/value> Fuzz.java gen2 <n> <seed> <out.tsv>                      respelled valid lines
//   java -cp <classes of frontend/value> Fuzz.java verdict <in.tsv>                               one verdict per case
import achates.value.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;

/** gen <n> <seed> <out.tsv> [<vectors.ndjson>]  |  verdict <in.tsv> */
public class Fuzz {
  static final Random R = new Random();
  static final String[] EDGE_INT = {"0","1","-1","2","-2","31","32","33","2147483647","-2147483648","2147483646","-2147483647","65535","255"};
  static final String[] EDGE_LONG = {"0","1","-1","2147483647","2147483648","-2147483648","-2147483649","4294967296","9007199254740991","9007199254740992","9007199254740993","9223372036854775807","-9223372036854775808","9223372036854775806"};
  static final String[] TOKENS = {"-0","01","+1","1.0","1e3","1E0","-","0x10","NaN","tru","true","false","null","\"\"","\"5\"","[]","{}","[1]","\"-0\"","\"05\"","\"+5\"","\" 5\"","\"1e3\"","\"0x10\"","2147483648","-2147483649","99999999999999999999","\"9223372036854775808\"","\"-9223372036854775809\"","1.5","1e","1.",".5","00","-00","\"\\u0031\"","\"\\ud800\"","\"\\u00c9\"","\"\\uFF11\"","\"\\u00zz\"","\"\\x\"","\"a\\\"b\""};
  static final String[] SIGS = {"()I","(I)I","(J)J","(Z)Z","(IJ)J","(IJZ)J","(JIJ)I","(II)I","()J","()Z","(I)V","(IJZ)V","(Z)I","(ZZ)Z","(JJJ)J","()V"};
  static final String[] POSTS = {"","","","I","J","Z","IJ","JZ","II"};
  static final String[] CLASSES = {"java.lang.ArithmeticException","ex.MyException","p.Outer$Inner","Boom","p.Foo$1","","a..B",".Foo","java.lang.","1Abc","a.B c","p.\u00c9xception","java/lang/X","a-b","A.b$c_d9","\u0100","$","_"};
  static final String[] FAILS = {"stack-overflow","out-of-memory","crash","bad-class-name","boom","","Crash"};
  static final String WS = " \t\r";
  // characters to inject: structural, digits, letters, whitespace, controls, non-ASCII
  static final int[] INJECT;
  static {
    List<Integer> l = new ArrayList<>();
    for (char c : "{}[],:\"\\ \t\r\n-+.eE0123456789tfnulraesvgkpoxXbBcCdDFfU/_$".toCharArray()) l.add((int) c);
    for (int c : new int[]{0, 1, 0x1f, 0x7f, 0x80, 0xa0, 0xe9, 0x100, 0x660, 0xff11, 0xfeff, 0x2028, 0x1f600, 0x10ffff, 0xfffd}) l.add(c);
    INJECT = l.stream().mapToInt(Integer::intValue).toArray();
  }

  static String pick(String[] a) { return a[R.nextInt(a.length)]; }

  static String randInt() {
    int k = R.nextInt(4);
    if (k == 0) return pick(EDGE_INT);
    if (k == 1) return Integer.toString(R.nextInt(41) - 20);
    if (k == 2) return Integer.toString(R.nextInt());
    return Long.toString(R.nextLong() >> R.nextInt(40));
  }
  static String randLong() {
    int k = R.nextInt(4);
    if (k == 0) return pick(EDGE_LONG);
    if (k == 1) return Long.toString(R.nextInt(41) - 20);
    if (k == 2) return Long.toString(R.nextLong());
    return Long.toString(R.nextLong() >> R.nextInt(60));
  }
  static String value(char t) {
    switch (t) {
      case 'Z': return R.nextBoolean() ? "true" : "false";
      case 'I': return randInt();
      default: return "\"" + randLong() + "\"";
    }
  }
  static String values(String types) {
    StringBuilder sb = new StringBuilder("[");
    for (int i = 0; i < types.length(); i++) { if (i > 0) sb.append(','); sb.append(value(types.charAt(i))); }
    return sb.append(']').toString();
  }
  static String params(String sig) { return sig.substring(1, sig.indexOf(')')); }
  static String ret(String sig) { return sig.substring(sig.indexOf(')') + 1); }

  /** A valid-ish line for the case (before mutation). */
  static String base(String dir, String sig, String post) {
    String v = "\"v\":\"achates-value/0.1\"";
    if (dir.equals("in")) return "{" + v + ",\"args\":" + values(params(sig)) + "}";
    switch (R.nextInt(7)) {
      case 0: case 1: case 2: {
        String r = ret(sig);
        return "{" + v + ",\"ok\":" + (r.equals("V") ? "null" : value(r.charAt(0))) + ",\"post\":" + values(post) + "}";
      }
      case 3: return "{" + v + ",\"throw\":\"" + pick(CLASSES) + "\"}";
      case 4: return "{" + v + "," + (R.nextBoolean() ? "\"timeout\":true" : "\"div\":true") + "}";
      case 5: return "{" + v + ",\"fail\":\"" + pick(FAILS) + "\"}";
      default: return "{" + v + ",\"ok\":" + value("IJZ".charAt(R.nextInt(3))) + ",\"post\":[]}";
    }
  }

  static int[] cps(String s) { return s.codePoints().toArray(); }
  static String str(int[] a) { return new String(a, 0, a.length); }

  static String mutate(String line) {
    int[] c = cps(line);
    int n = 1 + (R.nextInt(3) == 0 ? R.nextInt(3) : 0);
    for (int m = 0; m < n; m++) {
      List<Integer> l = new ArrayList<>();
      for (int x : c) l.add(x);
      int op = R.nextInt(9);
      int at = l.isEmpty() ? 0 : R.nextInt(l.size() + 1);
      switch (op) {
        case 0: if (!l.isEmpty()) l.remove(Math.min(at, l.size() - 1)); break;
        case 1: l.add(at, INJECT[R.nextInt(INJECT.length)]); break;
        case 2: if (!l.isEmpty()) l.set(Math.min(at, l.size() - 1), INJECT[R.nextInt(INJECT.length)]); break;
        case 3: { // token injection
          int[] t = cps(pick(TOKENS));
          for (int k = 0; k < t.length; k++) l.add(Math.min(at + k, l.size()), t[k]);
          break; }
        case 4: { // truncate
          while (l.size() > at) l.remove(l.size() - 1);
          break; }
        case 5: { // duplicate a slice
          if (l.size() > 1) { int a = R.nextInt(l.size()); int b = a + R.nextInt(Math.min(6, l.size() - a)); List<Integer> s = new ArrayList<>(l.subList(a, b + 1)); l.addAll(Math.min(at, l.size()), s); }
          break; }
        case 6: { // swap two neighbours
          if (l.size() > 1) { int a = R.nextInt(l.size() - 1); Collections.swap(l, a, a + 1); }
          break; }
        case 7: { // wrap / surround with whitespace
          l.add(0, (int) WS.charAt(R.nextInt(WS.length()))); l.add((int) WS.charAt(R.nextInt(WS.length())));
          break; }
        default: { // replace a digit run by a token
          String s = str(l.stream().mapToInt(Integer::intValue).toArray());
          int i = s.indexOf(R.nextBoolean() ? "[" : ":");
          if (i >= 0 && i + 1 < s.length()) { s = s.substring(0, i + 1) + pick(TOKENS) + s.substring(Math.min(s.length(), i + 1 + R.nextInt(4))); l.clear(); s.codePoints().forEach(l::add); }
          break; }
      }
      c = l.stream().mapToInt(Integer::intValue).toArray();
    }
    return str(c);
  }


  static String ws() { int k = R.nextInt(4) == 0 ? 1 + R.nextInt(2) : 0; StringBuilder sb = new StringBuilder(); for (int i = 0; i < k; i++) sb.append(WS.charAt(R.nextInt(WS.length()))); return sb.toString(); }
  static String respellStr(String v) {
    StringBuilder sb = new StringBuilder("\"");
    for (char c : v.toCharArray()) {
      int k = R.nextInt(8);
      if (k == 0) sb.append(String.format("\\u%04x", (int) c));
      else if (k == 1) sb.append(String.format("\\u%04X", (int) c));
      else if (c == '"') sb.append("\\\"");
      else if (c == '\\') sb.append("\\\\");
      else if (c == '/' && k == 2) sb.append("\\/");
      else sb.append(c);
    }
    return sb.append('"').toString();
  }
  static String respell(Json.Node n) {
    if (n instanceof Json.Obj o) {
      List<Map.Entry<String, Json.Node>> es = new ArrayList<>(o.members().entrySet());
      if (R.nextBoolean()) Collections.shuffle(es, R);
      StringBuilder sb = new StringBuilder("{").append(ws());
      boolean first = true;
      for (var e : es) { if (!first) sb.append(ws()).append(',').append(ws()); first = false; sb.append(respellStr(e.getKey())).append(ws()).append(':').append(ws()).append(respell(e.getValue())); }
      return sb.append(ws()).append('}').toString();
    }
    if (n instanceof Json.Arr a) {
      StringBuilder sb = new StringBuilder("[").append(ws());
      boolean first = true;
      for (var x : a.items()) { if (!first) sb.append(ws()).append(',').append(ws()); first = false; sb.append(respell(x)); }
      return sb.append(ws()).append(']').toString();
    }
    if (n instanceof Json.Str s) return respellStr(s.value());
    if (n instanceof Json.Num x) return x.text();
    if (n instanceof Json.Bool b) return Boolean.toString(b.value());
    return "null";
  }

  static String hex(String s) {
    StringBuilder sb = new StringBuilder();
    for (byte b : s.getBytes(StandardCharsets.UTF_8)) sb.append(String.format("%02x", b & 0xff));
    return sb.toString();
  }
  static String unhex(String h) {
    byte[] b = new byte[h.length() / 2];
    for (int i = 0; i < b.length; i++) b[i] = (byte) Integer.parseInt(h.substring(2 * i, 2 * i + 2), 16);
    return new String(b, StandardCharsets.UTF_8);
  }

  static String verdict(String dir, String sig, String post, String line) {
    try {
      int close = sig.indexOf(')');
      String ps = sig.substring(1, close), r = sig.substring(close + 1);
      if (dir.equals("in")) {
        var args = ValueCodec.decodeInput(line, ValueCodec.parseTypes(ps));
        return "OK " + ValueCodec.encodeInput(args);
      } else {
        ValueType rt = r.equals("V") ? null : ValueType.ofDescriptor(r.charAt(0));
        var o = ValueCodec.decodeOutcome(line, rt, ValueCodec.parseTypes(post));
        return "OK " + ValueCodec.encodeOutcome(o);
      }
    } catch (ValueFormatException e) {
      return "ERR " + e.code().id();
    } catch (RuntimeException e) {
      return "CRASH " + e;
    }
  }

  public static void main(String[] a) throws Exception {
    if (a[0].equals("gen")) {
      int n = Integer.parseInt(a[1]); R.setSeed(Long.parseLong(a[2]));
      List<String> out = new ArrayList<>();
      List<String[]> pool = new ArrayList<>(); // vectors as seeds
      if (a.length > 4) for (String l : Files.readAllLines(Path.of(a[4]))) {
        var o = ((Json.Obj) Json.parse(l)).members();
        String dir = ((Json.Str) o.get("dir")).value(), sig = ((Json.Str) o.get("sig")).value();
        String post = o.get("post") instanceof Json.Str s ? s.value() : "";
        String line = ((Json.Str) o.get("line")).value();
        pool.add(new String[]{dir, sig, post, line});
      }
      for (int i = 0; i < n; i++) {
        String dir, sig, post, line;
        if (!pool.isEmpty() && R.nextInt(3) == 0) {
          String[] p = pool.get(R.nextInt(pool.size())); dir = p[0]; sig = p[1]; post = p[2]; line = p[3];
        } else {
          dir = R.nextBoolean() ? "in" : "out"; sig = pick(SIGS); post = dir.equals("out") ? pick(POSTS) : ""; line = base(dir, sig, post);
        }
        if (R.nextInt(5) != 0) line = mutate(line);   // 1 in 5 stays as generated
        out.add(dir + "\t" + sig + "\t" + post + "\t" + hex(line));
      }
      Files.write(Path.of(a[3]), out, StandardCharsets.UTF_8);

    } else if (a[0].equals("gen2")) {
      int n = Integer.parseInt(a[1]); R.setSeed(Long.parseLong(a[2]));
      List<String> out = new ArrayList<>();
      for (int i = 0; i < n; i++) {
        String dir = R.nextBoolean() ? "in" : "out", sig = pick(SIGS), post = dir.equals("out") ? pick(POSTS) : "";
        String line = ws() + respell(Json.parse(base(dir, sig, post))) + ws();
        if (R.nextInt(4) == 0) line = mutate(line);
        out.add(dir + "\t" + sig + "\t" + post + "\t" + hex(line));
      }
      Files.write(Path.of(a[3]), out, StandardCharsets.UTF_8);
    } else {
      StringBuilder sb = new StringBuilder();
      for (String l : Files.readAllLines(Path.of(a[1]))) {
        String[] f = l.split("\t", -1);
        sb.append(verdict(f[0], f[1], f[2], unhex(f[3]))).append('\n');
      }
      System.out.print(sb);
    }
  }
}
