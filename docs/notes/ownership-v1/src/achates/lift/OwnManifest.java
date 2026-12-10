package achates.lift;

import static achates.lift.Json.l;
import static achates.lift.Json.m;

import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;

/** SCRATCH, M3-T3a: the manifest of docs/ownership.md section 8 for the examples of OwnCases-like sources (assumes, hazards, form, digest). */
final class OwnManifest {
    static final String SRC = """
package p;
public final class A {
  static void rowWrite(int[][] m, int i, int j, int x) { m[i][j] = x; }
  static int[] copy(int[] a) { int[] c = new int[a.length]; for (int k = 0; k < a.length; k++) c[k] = a[k]; return c; }
  static void put(int[] a, int[] b, int[] c, boolean f, char h, long w) { if (f) { a[0] = b[0]; } else { c[0] = (int) h + (int) (w >> 3); } }
  static int sum(byte[] a, short s) { int t = s; for (int k = 0; k < a.length; k++) t += a[k]; return t; }
  static void rowAlias(int[][] m) { m[0] = m[1]; }
  static int twice(int n) { return n * 2; }
  static int callsTwice(int n) { return twice(n) + twice(n + 1); }
}
""";

    public static void main(String[] args) throws Exception {
        Path dir = Proto.compile("p.A", SRC);
        Proto.Run run = Proto.pipeline(dir, List.of("p.A"), "javac", null);
        String irText = Json.write(run.doc);
        byte[] bytes = irText.getBytes(StandardCharsets.UTF_8);
        String digest = java.util.HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes));
        StringBuilder sb = new StringBuilder("{\n  \"schema\": \"achates-manifest/0.1\",\n  \"ir_sha256\": \"" + digest + "\",\n  \"methods\": [\n");
        List<Object> ms = l(run.doc.get("methods"));
        for (int k = 0; k < ms.size(); k++) {
            Map<String, Object> mm = m(ms.get(k));
            sb.append(entry(mm)).append(k + 1 < ms.size() ? ",\n" : "\n");
        }
        sb.append("  ]\n}\n");
        System.out.print(sb);
    }

    static String q(String s) {
        return "\"" + s + "\"";
    }

    static String arr(List<String> xs) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < xs.size(); i++) {
            sb.append(i == 0 ? "" : ",").append(q(xs.get(i)));
        }
        return sb.append("]").toString();
    }

    static String entry(Map<String, Object> mm) {
        OwnCheck.Result r = OwnCheck.check(mm);
        String id = (String) mm.get("id");
        String ind = "      ";
        StringBuilder sb = new StringBuilder("    {\n");
        sb.append(ind).append("\"id\": ").append(q(id)).append(",\n");
        if (!r.accepted) {
            sb.append(ind).append("\"status\": \"REJECTED\",\n").append(ind).append("\"reasons\": [\n");
            List<Object> rs = mm.containsKey("refused") ? l(mm.get("refused")) : null;
            if (rs != null) {
                for (int i = 0; i < rs.size(); i++) {
                    sb.append(ind).append("  ").append(compact(m(rs.get(i)))).append(i + 1 < rs.size() ? ",\n" : "\n");
                }
            } else {
                List<String> lines = new ArrayList<>(r.reasonLines);
                for (int i = 0; i < lines.size(); i++) {
                    String[] p = lines.get(i).split("@");
                    String[] cd = p[0].split(":", 2);
                    sb.append(ind).append("  {\"code\":").append(q(cd[0])).append(cd.length > 1 ? ",\"detail\":" + q(cd[1]) : "").append(p[1].equals("null") ? "" : ",\"line\":" + p[1]).append("}")
                            .append(i + 1 < lines.size() ? ",\n" : "\n");
                }
            }
            sb.append(ind).append("]\n    }");
            return sb.toString();
        }
        List<Object> ps = l(mm.get("params"));
        List<String> refNames = new ArrayList<>();
        List<String> narrow = new ArrayList<>();
        List<String> names = new ArrayList<>();
        for (int k = 0; k < ps.size(); k++) {
            Map<String, Object> pm = m(ps.get(k));
            String t = (String) pm.get("type");
            names.add((String) pm.get("name"));
            if (t.startsWith("[")) {
                refNames.add((String) pm.get("name"));
            }
            if ("ZBSC".contains(t)) {
                narrow.add((String) pm.get("name"));
            }
        }
        List<String> reads = new ArrayList<>();
        List<String> writes = new ArrayList<>();
        for (int k = 0; k < ps.size(); k++) {
            if (r.reads.contains(k)) {
                reads.add(names.get(k));
            }
            if (r.writes.contains(k)) {
                writes.add(names.get(k));
            }
        }
        List<String> as = new ArrayList<>();
        for (String n : refNames) as.add("nonnull(" + n + ")");
        for (String n : refNames) as.add("unshared(" + n + ")");
        for (int i = 0; i < refNames.size(); i++) for (int j = i + 1; j < refNames.size(); j++) as.add("disjoint(" + refNames.get(i) + ", " + refNames.get(j) + ")");
        for (String n : narrow) as.add("in_range(" + n + ")");
        as.add("clinit_ok");
        as.add("no_stack_overflow");
        as.add("no_oom");
        String lean = id.substring(0, id.indexOf('#')) + "." + id.substring(id.indexOf('#') + 1, id.indexOf('('));
        sb.append(ind).append("\"lean\": ").append(q(lean)).append(",\n");
        sb.append(ind).append("\"status\": \"ACCEPTED\",\n");
        sb.append(ind).append("\"reads\": ").append(arr(reads)).append(",\n");
        sb.append(ind).append("\"writes\": ").append(arr(writes)).append(",\n");
        sb.append(ind).append("\"returns\": {\"kind\":").append(q(r.retKind)).append(",\"updated\":").append(arr(writes)).append("},\n");
        sb.append(ind).append("\"assumes\": ").append(arr(as)).append(",\n");
        sb.append(ind).append("\"externals\": [],\n");
        sb.append(ind).append("\"callees\": ").append(arr(new ArrayList<>(r.callees))).append(",\n");
        sb.append(ind).append("\"hazards\": ").append(arr(hazards(mm))).append("\n    }");
        return sb.toString();
    }

    static String compact(Map<String, Object> reason) {
        StringBuilder sb = new StringBuilder("{");
        boolean first = true;
        for (String k : List.of("code", "detail", "at", "line")) {
            if (reason.containsKey(k)) {
                Object v = reason.get(k);
                sb.append(first ? "" : ",").append(q(k)).append(":").append(v instanceof String ? q((String) v) : String.valueOf(v));
                first = false;
            }
        }
        return sb.append("}").toString();
    }

    static List<String> hazards(Map<String, Object> mm) {
        String text = String.valueOf(mm.get("body")) + String.valueOf(mm.get("outlines"));
        TreeSet<Integer> order = new TreeSet<>();
        List<String> out = new ArrayList<>();
        if (text.matches("(?s).*op=(ishl|ishr|iushr|lshl|lshr|lushr).*")) out.add("shift");
        if (text.matches("(?s).*(op=(idiv|irem|ldiv|lrem)|k=check\\.divisor).*")) out.add("division");
        if (text.matches("(?s).*op=(l2i|i2b|i2s|i2c|toByte|toShort|toChar).*")) out.add("narrowing");
        boolean narrowArr = false;
        for (Object p : l(mm.get("params"))) if (m(p).get("type").toString().matches("\\[+[ZBSC]")) narrowArr = true;
        for (Object p : l(mm.get("locals"))) if (m(p).get("type").toString().matches("\\[+[ZBSC]")) narrowArr = true;
        if (narrowArr) out.add("narrow-array");
        return out;
    }
}
