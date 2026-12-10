package achates.lift;

import static achates.lift.Json.l;
import static achates.lift.Json.m;

import java.nio.file.Path;
import java.util.List;
import java.util.Map;

/** SCRATCH, M3-T3a: the examples of section 11 of docs/ownership.md, each with the verdict and the reasons the text gives, through the kit's lifter and OwnCheck. */
final class OwnCases {
    static final String SRC = """
package p;
public final class A {
  static void inPlace(int[] a, int i, int x) { a[i] = x; }
  static void reborrow(int[] a) { int[] t = a; t[0] = 1; }
  static void rowWrite(int[][] m, int i, int j, int x) { m[i][j] = x; }
  static void tab(int[] t, int i, int j) { t[i] = t[j]; }
  static void rowAlias(int[][] m) { m[0] = m[1]; }
  static void storeParam(int[][] m, int[] a) { m[0] = a; }
  static int[] retParam(int[] a) { return a; }
  static int[] retRow(int[][] m) { return m[0]; }
  static void swapRows(int[][] m) { int[] t = m[0]; m[0] = m[1]; m[1] = t; }
  static int[] fresh(int n) { return new int[n]; }
  static void moveRow(int[][] m, int i, int k) { m[i] = new int[k]; }
  static void moveThenWrite(int[][] m) { int[] t = new int[4]; m[0] = t; t[0] = 1; }
  static void moveTwice(int[][] m) { int[] t = new int[4]; m[0] = t; m[1] = t; }
  static int[] moveThenReturn(int[][] m) { int[] t = new int[4]; m[0] = t; return t; }
  static int[] copy(int[] a) { int[] c = new int[a.length]; for (int i = 0; i < a.length; i++) c[i] = a[i]; return c; }
  static void stale(int[][] m) { int[] t = m[0]; m[0] = new int[2]; t[0] = 1; }
  static void idx(int[][] m, int i) { int[] t = m[i]; i++; t[0] = 1; }
  static void staleOk(int[][] m) { int[] t = m[0]; m[1] = new int[2]; t[0] = 1; }
  static void ifjoin(int[] a, int[] b, int c) { int[] t; if ((c & 1) == 0) t = a; else t = b; t[0] = 1; }
  static void loopRebind(int[] a, int[] b, int n) { int[] t = a; for (int i = 0; i < n; i++) { t[0]++; t = b; } }
  static void same(int[] a, int c) { int[] t; if ((c & 1) == 0) t = a; else t = a; t[0] = 1; }
  static void sameIdx(int[][] m, int i, int c) { int[] t; if ((c & 1) == 0) t = m[i]; else t = m[i]; t[0] = 1; }
  static void diffIdx(int[][] m, int c) { int[] t; if ((c & 1) == 0) t = m[0]; else t = m[1]; t[0] = 1; }
  static int[] mk(int n) { int[] r = null; if (n > 0) r = new int[n]; return r; }
  static void clear(int[][] m) { m[0] = null; }
  static int[][] g(int n) { return new int[n][]; }
  static int[][] full(int n, int k) { return new int[n][k]; }
  static int first(int[] a) { return a[0]; }
  static int nt(int[] a) { if (a == null) return 0; return a[0]; }
  static int may(int[] a, int c) { int[] t = (c & 1) == 0 ? a : null; return t[0]; }
  static void defensive(int[] a) { if (a == null) a = new int[1]; a[0] = 1; }
  static int calleeBad(int n) { int[] t = null; if (n > 0) t = new int[n]; return t == null ? 0 : t[0]; }
  static int callerOfBad(int n) { return calleeBad(n) + 1; }
  static int callerOfCaller(int n) { return callerOfBad(n) * 2; }
  static int ev(int n) { return n == 0 ? 1 : od(n - 1); }
  static int od(int n) { return n == 0 ? 0 : ev(n - 1); }
  static int callsOk(int n) { return ev(n) + 1; }
  static int afterNpe(int n) { int[] r = null; int v = r[0]; return calleeBad(n) + v; }
  static int afterNpeGood(int n) { int[] r = null; int v = r[0]; return ev(n) + v; }
  static int callerOfDead(int n) { return afterNpe(n) + 1; }
  static void last(int[][] m, int x) { m[m.length - 1][0] = x; }
  static void lenRow(int[][] m, int[][] n) { int[] t = m[0]; int[] u = n[t.length & 1]; u[0] = 1; }
  static void moveSlotLen(int[][] m) { int[] t = new int[2]; m[t.length & 1] = t; t[0] = 1; }
  static void lenReassigned(int[][] m, int[] a, int[] b) { int[] t = m[a.length & 1]; a = b; t[0] = 1; }
}
""";

    static final String[][] WANT = {
        {"inPlace", "ACCEPT", "writes=[0]"},
        {"reborrow", "ACCEPT", "writes=[0]"},
        {"rowWrite", "ACCEPT", "writes=[0]"},
        {"tab", "ACCEPT", "writes=[0]"},
        {"rowAlias", "REJECT", "ALIAS_STORE"},
        {"storeParam", "REJECT", "ALIAS_STORE"},
        {"retParam", "REJECT", "ALIAS_RETURN"},
        {"retRow", "REJECT", "ALIAS_RETURN"},
        {"swapRows", "REJECT", "ALIAS_STORE"},
        {"fresh", "ACCEPT", "writes=[]"},
        {"moveRow", "ACCEPT", "writes=[0]"},
        {"moveThenWrite", "ACCEPT", "writes=[0]"},
        {"moveTwice", "REJECT", "ALIAS_STORE"},
        {"moveThenReturn", "REJECT", "ALIAS_RETURN"},
        {"copy", "ACCEPT", "writes=[]"},
        {"stale", "REJECT", "AMBIGUOUS_PATH"},
        {"idx", "REJECT", "AMBIGUOUS_PATH"},
        {"staleOk", "ACCEPT", "writes=[0]"},
        {"ifjoin", "REJECT", "AMBIGUOUS_PATH"},
        {"loopRebind", "REJECT", "AMBIGUOUS_PATH"},
        {"same", "ACCEPT", "writes=[0]"},
        {"sameIdx", "ACCEPT", "writes=[0]"},
        {"diffIdx", "REJECT", "AMBIGUOUS_PATH"},
        {"mk", "REJECT", "NULL_ELEMENTS"},
        {"clear", "REJECT", "NULL_ELEMENTS"},
        {"g", "REJECT", "NULL_ELEMENTS"},
        {"full", "ACCEPT", "writes=[]"},
        {"first", "ACCEPT", "writes=[]"},
        {"nt", "ACCEPT", "writes=[]"},
        {"may", "REJECT", "NULL_ELEMENTS"},
        {"defensive", "REJECT", "AMBIGUOUS_PATH"},
        {"calleeBad", "REJECT", "NULL_ELEMENTS"},
        {"callerOfBad", "REJECT", "UNKNOWN_EXTERNAL:p.A#calleeBad(I)I"},
        {"callerOfCaller", "REJECT", "UNKNOWN_EXTERNAL:p.A#callerOfBad(I)I"},
        {"ev", "ACCEPT", "writes=[]"},
        {"od", "ACCEPT", "writes=[]"},
        {"callsOk", "ACCEPT", "writes=[]"},
        {"afterNpe", "REJECT", "UNKNOWN_EXTERNAL:p.A#calleeBad(I)I"},
        {"afterNpeGood", "ACCEPT", "callees=[p.A#ev(I)I]"},
        {"callerOfDead", "REJECT", "UNKNOWN_EXTERNAL:p.A#afterNpe(I)I"},
        {"last", "ACCEPT", "writes=[0]"},
        {"lenRow", "REJECT", "AMBIGUOUS_PATH"},
        {"moveSlotLen", "REJECT", "AMBIGUOUS_PATH"},
        {"lenReassigned", "REJECT", "AMBIGUOUS_PATH"},
    };

    public static void main(String[] args) throws Exception {
        Path dir = Proto.compile("p.A", SRC);
        Proto.Run run = Proto.pipeline(dir, List.of("p.A"), "javac", null);
        int bad = 0;
        Map<String, OwnCheck.Result> all = OwnCheck.checkDocument(run.doc);
        for (String[] w : WANT) {
            OwnCheck.Result r = null;
            for (OwnCheck.Result x : all.values()) {
                if (x.id.startsWith("p.A#" + w[0] + "(")) {
                    r = x;
                }
            }
            boolean ok = (w[1].equals("ACCEPT") == r.accepted) && (r.accepted ? w[2].equals((w[2].startsWith("callees=") ? "callees=" + r.callees : "writes=" + r.writes)) : r.reasons.equals(new java.util.TreeSet<>(List.of(w[2]))));
            if (!ok) {
                bad++;
            }
            System.out.println((ok ? "ok   " : "FAIL ") + w[0] + ": " + r + (ok ? "" : "   WANT " + w[1] + " " + w[2]));
        }
        System.out.println(bad == 0 ? "all " + WANT.length + " cases as section 11 says" : bad + " cases differ");
    }
}
