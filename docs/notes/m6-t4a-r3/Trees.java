// M6-T4a, the third redesign (decision "M6-T4a-r3"), F6's class: the validator's rule for marked records against KS1's
// definition read on the records. A document here is records 0..n-1 (present or not), each with a kind, a super and, when it
// is marked as a node, a list of names. Three readings of a document:
//   D   KS1 read on what a record holds: the marked records are exactly the nodes of the closed trees (the definition);
//   V   the validator's six checks V1 to V6 (plan/M6-tasks.md, KS1, "The validator");
//   B   round 3's four bullets, alone (B) and with the reviewer's three repair bullets (B+R).
// It compares them on every document of two alphabets, and prints its verdicts on named plants. No clock, no file, no
// randomness: the output is a function of this source. Run: java Trees.java (single-file source launch).
import java.util.ArrayList;
import java.util.List;

public class Trees {
  static final int OBJ = -1, ENUM = -2, RTE = -3, Z = 7; // java.lang.Object, java.lang.Enum, java.lang.RuntimeException
  static final int FINAL = 0, CLASS = 1, ABSTRACT = 2, INTERFACE = 3; // Z: a listed name with no record
  static final String[] KIND = {"final", "class", "abstract", "interface"};

  // the document under test
  static int n;
  static boolean[] present = new boolean[8];
  static int[] kind = new int[8], sup = new int[8];
  static int[][] list = new int[8][]; // null: not marked

  static boolean rec(int x) { return x >= 0 && x < n && present[x]; }
  static boolean marked(int x) { return rec(x) && list[x] != null; }
  static boolean names(int[] l, int x) { for (int p : l) if (p == x) return true; return false; }

  /** D. The rule as plan/M6-tasks.md, KS1, "The validator's rule is the definition, read on the records", states it once (its
   *  table's right column and the rule under it; amended at M6-T4a-r4, F7: this comment no longer words it). (c) is read for
   *  every entry of every candidate record's list, the root's own list included. */
  static boolean defn() {
    int cand = 0, mark = 0, nodes = 0;
    for (int x = 0; x < n; x++) {
      if (!marked(x)) continue;
      mark |= 1 << x;
      if (kind[x] == ABSTRACT && list[x].length >= 1) cand |= 1 << x;
    }
    for (int r = 0; r < n; r++) {
      if ((cand >> r & 1) == 0 || sup[r] != OBJ) continue;
      int in = 1 << r; boolean missing = false, grew = true;
      while (grew) {
        grew = false;
        for (int m = 0; m < n; m++) {
          if ((in >> m & 1) == 0 || (cand >> m & 1) == 0) continue;
          for (int p : list[m]) {
            if (!rec(p)) { missing = true; continue; }
            if ((in >> p & 1) == 0) { in |= 1 << p; grew = true; }
          }
        }
      }
      boolean closed = !missing;                                                    // (c) a record for each name
      for (int m = 0; m < n && closed; m++) {
        if ((in >> m & 1) == 0) continue;
        if ((cand >> m & 1) != 0) {
          int[] l = list[m];
          for (int i = 0; i < l.length; i++) {
            if (rec(l[i]) && sup[l[i]] != m) closed = false;                         // (c) its super is the lister
            for (int j = 0; j < i; j++) if (l[i] == l[j]) closed = false;            // (e)
          }
        }
        if (!(m == r || kind[m] == FINAL || (cand >> m & 1) != 0)) closed = false;   // (d)
      }
      if (closed) nodes |= in & cand;
    }
    return mark == nodes;
  }

  /** V. The bit i-1 is set when check Vi fails. */
  static int valid() {
    int fail = 0;
    for (int x = 0; x < n; x++) {
      if (!marked(x)) continue;
      int[] l = list[x];
      if (kind[x] != ABSTRACT) fail |= 1;                                           // V1 kind abstract
      if (l.length == 0) fail |= 2;                                                 // V2 a list: non-empty,
      for (int i = 0; i < l.length; i++) {
        if (!rec(l[i])) fail |= 2;                                                  //    each name a record,
        for (int j = 0; j < i; j++) if (l[i] == l[j]) fail |= 2;                    //    no name twice
        if (rec(l[i]) && sup[l[i]] != x) fail |= 4;                                 // V3 a listed record's super is its lister
        if (rec(l[i]) && !(marked(l[i]) || kind[l[i]] == FINAL)) fail |= 8;         // V4 marked, or final
      }
      int s = sup[x];
      if (!(s == OBJ || (marked(s) && names(list[s], x)))) fail |= 16;              // V5 a root, or named by its super's list
      int y = x, steps = 0;                                                         // V6 the chain of supers reaches a root
      while (sup[y] != OBJ) {
        y = sup[y];
        if (!marked(y) || ++steps > n) { fail |= 32; break; }
      }
    }
    return fail;
  }

  /** B. Round 3's four bullets (the first defines a root and checks nothing). */
  static boolean bullets() {
    for (int x = 0; x < n; x++) {
      if (!marked(x)) continue;
      int s = sup[x];
      if (s != OBJ && !(marked(s) && names(list[s], x))) return false;              // B2
      int[] l = list[x];
      for (int i = 0; i < l.length; i++) {
        int p = l[i];
        if (!rec(p) || sup[p] != x || !(kind[p] == FINAL || marked(p))) return false; // B3
        for (int j = 0; j < i; j++) if (l[i] == l[j]) return false;                 // B4
      }
    }
    return true;
  }

  /** R. The reviewer's three repair bullets; bit 0 R1, bit 1 R2, bit 2 R3 when it fails. */
  static int repair() {
    int fail = 0;
    for (int x = 0; x < n; x++) {
      if (!marked(x)) continue;
      if (kind[x] != ABSTRACT) fail |= 1;                                           // R1
      if (list[x].length == 0) fail |= 2;                                           // R2 non-empty,
      for (int p : list[x]) if (rec(p) && (kind[p] == FINAL) == marked(p)) fail |= 2; //  final exactly when not marked
      int y = x, steps = 0;                                                         // R3
      while (sup[y] != OBJ) {
        y = sup[y];
        if (!marked(y) || ++steps > n) { fail |= 4; break; }
      }
    }
    return fail;
  }

  // one record's options: present, kind, super, list (null: unmarked)
  record Opt(boolean present, int kind, int sup, int[] list) {}

  static List<Opt> options(int names, int[] kinds, int[] sups, int maxLen) {
    List<int[]> lists = new ArrayList<>();
    lists.add(null);
    lists.add(new int[0]);
    int[] alphabet = new int[names + 1];
    for (int i = 0; i < names; i++) alphabet[i] = i;
    alphabet[names] = Z;
    for (int len = 1; len <= maxLen; len++) {
      int count = (int) Math.pow(alphabet.length, len);
      for (int c = 0; c < count; c++) {
        int[] l = new int[len]; int v = c;
        for (int i = 0; i < len; i++) { l[i] = alphabet[v % alphabet.length]; v /= alphabet.length; }
        lists.add(l);
      }
    }
    List<Opt> out = new ArrayList<>();
    out.add(new Opt(false, 0, OBJ, null));
    for (int k : kinds) for (int s : sups) for (int[] l : lists) out.add(new Opt(true, k, s, l));
    return out;
  }

  static void set(int i, Opt o) { present[i] = o.present; kind[i] = o.kind; sup[i] = o.sup; list[i] = o.list; }

  static void sweep(String title, int names, int[] kinds, int[] sups) {
    List<Opt> opts = options(names, kinds, sups, 2);
    n = names;
    long docs = 0, dYes = 0, dYesMarked = 0, vDiff = 0, bFalseYes = 0, bFalseNo = 0, brDiff = 0;
    long[] byRepair = new long[8];
    long[] neededV = new long[6];
    int[] idx = new int[names];
    int size = opts.size();
    long total = 1; for (int i = 0; i < names; i++) total *= size;
    for (long t = 0; t < total; t++) {
      long v = t;
      for (int i = 0; i < names; i++) { idx[i] = (int) (v % size); v /= size; set(i, opts.get(idx[i])); }
      docs++;
      boolean d = defn();
      int vf = valid();
      boolean b = bullets();
      int rf = repair();
      if (d) { dYes++; for (int i = 0; i < n; i++) if (marked(i)) { dYesMarked++; break; } }
      if (d != (vf == 0)) vDiff++;
      if (b && !d) { bFalseYes++; byRepair[rf]++; }
      if (!b && d) bFalseNo++;
      if (d != (b && rf == 0)) brDiff++;
      for (int i = 0; i < 6; i++) if (vf == (1 << i)) neededV[i]++; // only Vi fails: D rejects these (vDiff = 0)
    }
    System.out.println("sweep " + title + ": " + size + " options per name, " + names + " names, documents " + docs);
    System.out.println("  D holds on " + dYes + " (" + dYesMarked + " with a marked record)");
    System.out.println("  V disagrees with D on " + vDiff);
    System.out.println("  B alone: holds where D does not on " + bFalseYes + ", fails where D holds on " + bFalseNo);
    System.out.println("    those " + bFalseYes + " by the repair bullets that fail: R1 only " + byRepair[1] + ", R2 only " + byRepair[2]
        + ", R3 only " + byRepair[4] + ", R1+R2 " + byRepair[3] + ", R1+R3 " + byRepair[5] + ", R2+R3 " + byRepair[6]
        + ", all three " + byRepair[7] + ", none " + byRepair[0]);
    System.out.println("  B with R1 to R3 disagrees with D on " + brDiff);
    StringBuilder sb = new StringBuilder("  documents where Vi alone fails (each a document that D refuses and the other five checks admit):");
    for (int i = 0; i < 6; i++) sb.append(" V").append(i + 1).append(' ').append(neededV[i]);
    System.out.println(sb);
  }

  // ---- named plants -------------------------------------------------------------------------------------------------
  static final List<String> NAMES = new ArrayList<>();
  static String nm(int x) {
    return switch (x) { case OBJ -> "java.lang.Object"; case ENUM -> "java.lang.Enum"; case RTE -> "java.lang.RuntimeException";
      case Z -> "Z (no record)"; default -> NAMES.get(x); };
  }

  /** A plant: records as "name kind super [list]" with names resolved in order; "-" for unmarked. */
  static void plant(String id, String what, String... recs) {
    NAMES.clear();
    for (String r : recs) NAMES.add(r.split(" ")[0]);
    n = recs.length;
    for (int i = 0; i < n; i++) {
      String[] f = recs[i].split(" ", 4);
      present[i] = true;
      kind[i] = List.of(KIND).indexOf(f[1]);
      sup[i] = resolve(f[2]);
      if (f[3].equals("-")) list[i] = null;
      else if (f[3].equals("[]")) list[i] = new int[0];
      else {
        String[] e = f[3].substring(1, f[3].length() - 1).split(",");
        list[i] = new int[e.length];
        for (int j = 0; j < e.length; j++) list[i][j] = resolve(e[j]);
      }
    }
    boolean d = defn(); int vf = valid(); boolean b = bullets(); int rf = repair();
    StringBuilder fails = new StringBuilder();
    for (int i = 0; i < 6; i++) if ((vf >> i & 1) != 0) fails.append(fails.length() == 0 ? "" : ",").append("V").append(i + 1);
    StringBuilder rfails = new StringBuilder();
    for (int i = 0; i < 3; i++) if ((rf >> i & 1) != 0) rfails.append(rfails.length() == 0 ? "" : ",").append("R").append(i + 1);
    System.out.println("plant " + id + " " + what);
    StringBuilder doc = new StringBuilder("  records:");
    for (int i = 0; i < n; i++) {
      doc.append(' ').append(NAMES.get(i)).append('(').append(KIND[kind[i]]).append(", super ").append(nm(sup[i]));
      if (list[i] != null) { doc.append(", marked ["); for (int j = 0; j < list[i].length; j++) doc.append(j == 0 ? "" : " ").append(nm(list[i][j])); doc.append(']'); }
      doc.append(')');
    }
    System.out.println(doc);
    System.out.println("  D " + (d ? "holds" : "fails") + "; V " + (vf == 0 ? "valid" : "invalid: " + fails) + "; B "
        + (b ? "admits" : "rejects") + (b && rf != 0 ? " (repair: " + rfails + ")" : "") + "; V agrees with D: " + (d == (vf == 0)));
  }

  static int resolve(String s) {
    return switch (s) { case "Object" -> OBJ; case "Enum" -> ENUM; case "RTE" -> RTE; case "Z" -> Z; default -> {
      int i = NAMES.indexOf(s); if (i < 0) throw new IllegalArgumentException(s); yield i; } };
  }

  public static void main(String[] args) {
    sweep("1 (three names; kinds final, class, abstract; supers Object, Enum and the three names; lists of up to two of the three names and Z)",
        3, new int[] {FINAL, CLASS, ABSTRACT}, new int[] {OBJ, ENUM, 0, 1, 2});
    sweep("2 (two names; all four kinds; supers Object, Enum, RuntimeException and the two names; lists of up to two of the two names and Z)",
        2, new int[] {FINAL, CLASS, ABSTRACT, INTERFACE}, new int[] {OBJ, ENUM, RTE, 0, 1});
    // round 3's documents (tests/fixtures/review/M6-T4a/expected/reading.md, "The validator's shape check")
    plant("F6a", "ir/cycle.json marked: two records each other's super, each listing the other, kinds as in the file",
        "Base class Sub [Sub]", "Sub final Base [Base]");
    plant("F6a'", "the same cycle with both records of kind abstract (only the cycle is wrong)",
        "Base abstract Sub [Sub]", "Sub abstract Base [Base]");
    plant("F6b", "a marked root with an empty list", "R abstract Object []");
    plant("F6c", "a marked record of kind final listed by a marked root", "R abstract Object [F]", "F final R [G]", "G final F -");
    plant("F6c'", "a marked record of kind class listed by a marked root", "R abstract Object [C]", "C class R [G]", "G final C -");
    plant("F6c''", "a marked record of kind interface listed by a marked root", "R abstract Object [I]", "I interface R [G]", "G final I -");
    // the class's other members
    plant("T1", "a marked record that is its own super and lists itself", "A abstract A [A]");
    plant("T2", "a cycle of three marked records", "A abstract C [B]", "B abstract A [C]", "C abstract B [A]");
    plant("T3", "a marked record below a cycle of two", "A abstract B [B,X]", "B abstract A [A]", "X abstract A [V]", "V final X -");
    plant("T4", "a listed record of kind class, not marked (Java's non-sealed)", "R abstract Object [A,N]", "A final R -", "N class R -");
    plant("T5", "a listed record of kind abstract, not marked", "R abstract Object [A,N]", "A final R -", "N abstract R -");
    plant("T6", "a listed record of kind interface, not marked", "R abstract Object [A,I]", "A final R -", "I interface Object -");
    plant("T7", "a listed name with no record", "R abstract Object [A,Z]", "A final R -");
    plant("T8", "a list that names a class twice (SDup)", "R abstract Object [A,A]", "A final R -");
    plant("T9", "two marked records list one class", "R abstract Object [A,M]", "M abstract R [A]", "A final R -");
    plant("T10", "a marked record whose super is a marked record that does not list it", "R abstract Object [A]", "A final R -", "M abstract R [B]", "B final M -");
    plant("T11", "a marked record whose super is an unmarked record", "U class Object -", "M abstract U [B]", "B final M -");
    plant("T12", "a marked record whose super is java.lang.Enum (EB)", "E abstract Enum [E1,E2]", "E1 final E -", "E2 final E -");
    plant("T13", "a marked record whose super is a predefined exception class", "X abstract RTE [Y]", "Y final X -");
    plant("T14", "a marked root listed by another marked root", "R abstract Object [Q]", "Q abstract Object [A]", "A final Q -");
    plant("T15", "a marked root that lists itself", "R abstract Object [R,A]", "A final R -");
    plant("T16", "two marked records name each other as super, one of them also a root's child", "R abstract Object [A]", "A abstract B [B]", "B abstract A [A]");
    // documents that must stay valid
    plant("K1", "kotlinc's S: S lists A, B, M; M lists C, D", "S abstract Object [A,B,M]", "A final S -", "B final S -",
        "M abstract S [C,D]", "C final M -", "D final M -");
    plant("K2", "two disjoint trees", "R abstract Object [A]", "A final R -", "Q abstract Object [B,C]", "B final Q -", "C final Q -");
    plant("K3", "three node levels (S3, JD)", "R abstract Object [M,A]", "M abstract R [N]", "N abstract M [V]", "V final N -", "A final R -");
    plant("K4", "an unmarked record whose super is a node that does not list it (outside every tree)", "R abstract Object [A]",
        "A final R -", "X final R -");
    plant("K5", "a record whose super is a variant (outside every tree)", "R abstract Object [A]", "A final R -", "Y class A -");
    plant("K6", "no marking: ir/cycle.json as it is", "Base class Sub -", "Lone class Object -", "Sub final Base -");
  }
}
