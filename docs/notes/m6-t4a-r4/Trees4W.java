package review;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Deque;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.SplittableRandom;

/**
 * Review M6-T4a, step 0, round 4 (F6's class, the third redesign, decision "M6-T4a-r3"): an independent reading of the
 * validator's rule on marked records, written from the texts and not from docs/notes/m6-t4a-r3/Trees.java. Three readings of a
 * document (records with a kind, a super, and for a marked record a list of names):
 * <ul>
 *   <li><b>P</b>: plan/M6-tasks.md, KS1, "The validator's rule is the definition, read on the records", its four bullets as
 *       worded ("every name of it but the root has a record whose super is the candidate record that lists it"). A name may
 *       have several listers in one tree, so P is read two ways: P(all), every lister is its super; P(any), some lister is;</li>
 *   <li><b>N</b>: docs/notes/m6-t4a-r3.md, section 1 ("(c) every listed name has a record whose super is its lister"), read per
 *       entry of every candidate record's list, the root's entries included, as KS1 (c) reads class files;</li>
 *   <li><b>V</b>: the six checks V1 to V6 as the plan words them.</li>
 * </ul>
 * It compares them on every document of two alphabets, on random documents of four and six names, and on named plants. No
 * clock, no file, no randomness but a fixed seed: the output is a function of this source. run.sh pins it in expected/trees.txt.
 */
/**
 * Architect, M6-T4a's fourth redesign (decision "M6-T4a-r4"): the reviewer's Trees4.java with every line kept and one reading
 * added, <b>W</b>: plan/M6-tasks.md, KS1, "The validator's rule is the definition, read on the records", the right-hand column
 * of its table and the rule under it, read clause by clause as that one statement words them (written from the plan's text,
 * not from N's code above). Every line that W adds to the output starts with "  W", so the output with those lines taken
 * out is the reviewer's expected/trees.txt, byte for byte, and the documents are the reviewer's.
 */
public final class Trees4W {
  static final int OBJ = -1, OTHER = -2, Z = 9; // java.lang.Object; a super with no record; a listed name with no record
  static final int FINAL = 0, CLASS = 1, ABSTRACT = 2, INTERFACE = 3;
  static final String[] KIND = {"final", "class", "abstract", "interface"};
  static int n;
  static boolean[] present = new boolean[10];
  static int[] kind = new int[10], sup = new int[10];
  static int[][] list = new int[10][];

  static boolean rec(int x) { return x >= 0 && x < n && present[x]; }
  static boolean marked(int x) { return rec(x) && list[x] != null; }
  static boolean cand(int x) { return marked(x) && kind[x] == ABSTRACT && list[x].length >= 1; }

  /** The tree of a root r: the names reached from r through the lists of the candidate records in the set. */
  static Set<Integer> tree(int r) {
    Set<Integer> t = new LinkedHashSet<>();
    Deque<Integer> work = new ArrayDeque<>();
    t.add(r); work.add(r);
    while (!work.isEmpty()) { int m = work.poll(); if (!cand(m)) continue; for (int p : list[m]) if (t.add(p)) work.add(p); }
    return t;
  }

  /** mode 0: P(all); 1: P(any); 2: N. */
  static boolean closed(int r, Set<Integer> t, int mode) {
    for (int x : t) {
      List<Integer> listers = new ArrayList<>();
      for (int m : t) if (cand(m)) for (int p : list[m]) if (p == x) listers.add(m);
      if (mode == 2) {
        for (int m : listers) if (!rec(x) || sup[x] != m) return false;             // (c) per entry, the root's entries included
      } else if (x != r) {                                                          // (c) "every name of it but the root ..."
        if (!rec(x)) return false;
        if (mode == 0) { for (int m : listers) if (sup[x] != m) return false; }
        else { boolean ok = false; for (int m : listers) if (sup[x] == m) ok = true; if (!listers.isEmpty() && !ok) return false; }
      }
      if (!(x == r || (rec(x) && kind[x] == FINAL) || cand(x))) return false;      // (d)
    }
    for (int m : t) if (cand(m)) { int[] l = list[m]; for (int i = 0; i < l.length; i++) for (int j = 0; j < i; j++) if (l[i] == l[j]) return false; } // (e)
    return true;
  }

  /** The rule: the marked records are exactly the candidate records of the closed trees. */
  static boolean defn(int mode) {
    int marks = 0, nodes = 0;
    for (int x = 0; x < n; x++) if (marked(x)) marks |= 1 << x;
    for (int r = 0; r < n; r++) {
      if (!cand(r) || sup[r] != OBJ) continue;
      Set<Integer> t = tree(r);
      if (closed(r, t, mode)) for (int x : t) if (cand(x)) nodes |= 1 << x;
    }
    return marks == nodes;
  }

  /** W, a candidate record: "a marked record of kind abstract whose list has at least one entry". */
  static boolean candW(int x) { return marked(x) && kind[x] == ABSTRACT && list[x].length >= 1; }

  /** W, the rule: "the marked records are exactly the nodes of the closed trees of the document". */
  static boolean ruleW() {
    int marks = 0, nodes = 0;
    for (int x = 0; x < n; x++) if (marked(x)) marks |= 1 << x;
    for (int r = 0; r < n; r++) {
      if (!candW(r) || sup[r] != OBJ) continue;                 // "the tree of a candidate record R whose super is java.lang.Object"
      Set<Integer> t = new LinkedHashSet<>();                    // "the smallest set of names that holds R and, for each candidate
      t.add(r);                                                  //  record in it, every name that its list names"
      for (boolean grew = true; grew; ) {
        grew = false;
        for (int m : new ArrayList<>(t)) if (candW(m)) for (int p : list[m]) grew |= t.add(p);
      }
      boolean closed = true;
      for (int m : t) if (candW(m)) for (int p : list[m]) if (!(rec(p) && sup[p] == m)) closed = false;   // (c), every entry
      for (int x : t) if (!(x == r || (rec(x) && kind[x] == FINAL) || candW(x))) closed = false;           // (d)
      for (int m : t) if (marked(m)) {                                                                      // (e), every list of the tree
        int[] l = list[m];
        for (int i = 0; i < l.length; i++) for (int j = 0; j < i; j++) if (l[i] == l[j]) closed = false;
      }
      if (closed) for (int x : t) if (candW(x)) nodes |= 1 << x;  // "its nodes are its candidate records"
    }
    return marks == nodes;
  }

  static long[] wtally = new long[3];
  static final List<String> WEX = new ArrayList<>();

  /** Bit i-1 is set when Vi fails on some marked record. */
  static int valid() {
    int fail = 0;
    for (int x = 0; x < n; x++) {
      if (!marked(x)) continue;
      int[] l = list[x];
      if (kind[x] != ABSTRACT) fail |= 1;                                           // V1
      if (l.length == 0) fail |= 2;                                                 // V2
      for (int i = 0; i < l.length; i++) {
        if (!rec(l[i])) fail |= 2;
        for (int j = 0; j < i; j++) if (l[i] == l[j]) fail |= 2;
        if (rec(l[i]) && sup[l[i]] != x) fail |= 4;                                 // V3
        if (rec(l[i]) && !(marked(l[i]) || kind[l[i]] == FINAL)) fail |= 8;         // V4
      }
      int s = sup[x];
      boolean named = false;
      if (marked(s)) for (int p : list[s]) if (p == x) named = true;
      if (!(s == OBJ || named)) fail |= 16;                                         // V5
      int y = x, steps = 0; boolean ok = true;                                      // V6
      while (sup[y] != OBJ) { y = sup[y]; if (!marked(y) || ++steps > n) { ok = false; break; } }
      if (!ok) fail |= 32;
    }
    return fail;
  }

  static String show() {
    StringBuilder b = new StringBuilder();
    for (int i = 0; i < n; i++) {
      char nm = (char) ('A' + i);
      if (!present[i]) { b.append(' ').append(nm).append("(absent)"); continue; }
      b.append(' ').append(nm).append('(').append(KIND[kind[i]]).append(" super ")
          .append(sup[i] == OBJ ? "Object" : sup[i] == OTHER ? "Other" : String.valueOf((char) ('A' + sup[i])));
      if (list[i] != null) {
        b.append(" marked [");
        for (int j = 0; j < list[i].length; j++) b.append(j == 0 ? "" : " ").append(list[i][j] == Z ? "Z" : String.valueOf((char) ('A' + list[i][j])));
        b.append(']');
      }
      b.append(')');
    }
    return b.toString();
  }

  static String fails(int vf) {
    StringBuilder s = new StringBuilder();
    for (int i = 0; i < 6; i++) if ((vf >> i & 1) != 0) s.append(s.length() == 0 ? "V" : ",V").append(i + 1);
    return s.length() == 0 ? "valid" : s.toString();
  }

  static long[] tally = new long[6];
  static final List<String> EX = new ArrayList<>();

  static void judge() {
    int vf = valid();
    boolean v = vf == 0, pAll = defn(0), pAny = defn(1), nn = defn(2);
    tally[0]++;
    boolean w = ruleW();
    if (w != v) { wtally[0]++; if (WEX.size() < 8) WEX.add("  W  W " + (w ? "holds" : "fails") + ", V " + fails(vf) + ":" + show()); }
    if (w != nn) wtally[1]++;
    if (w != pAll) wtally[2]++;
    if (pAll != v) { tally[1]++; if (EX.size() < 8) EX.add("P(all) " + (pAll ? "holds" : "fails") + ", V " + fails(vf) + ":" + show()); }
    if (pAny != v) { tally[2]++; }
    if (nn != v) { tally[3]++; EX.add("N " + (nn ? "holds" : "fails") + ", V " + fails(vf) + ":" + show()); }
    if (v) { tally[4]++; for (int i = 0; i < n; i++) if (marked(i)) { tally[5]++; break; } }
  }

  static void report(String title) {
    System.out.println(title + ": documents " + tally[0] + ", V valid " + tally[4] + " (" + tally[5] + " with a mark)");
    System.out.println("  P(all) disagrees with V on " + tally[1] + "; P(any) on " + tally[2] + "; N on " + tally[3]);
    for (String s : EX) System.out.println("    " + s);
    System.out.println("  W (the fourth redesign's statement) disagrees with V on " + wtally[0] + "; with N on " + wtally[1]
        + "; with P(all) on " + wtally[2]);
    for (String s : WEX) System.out.println(s);
    Arrays.fill(tally, 0);
    EX.clear();
    Arrays.fill(wtally, 0);
    WEX.clear();
  }

  record Opt(boolean present, int kind, int sup, int[] list) {}

  static List<Opt> options(int names, int[] kinds, int maxLen) {
    List<int[]> lists = new ArrayList<>();
    lists.add(null);
    lists.add(new int[0]);
    int[] alpha = new int[names + 1];
    for (int i = 0; i < names; i++) alpha[i] = i;
    alpha[names] = Z;
    for (int len = 1; len <= maxLen; len++) {
      int count = (int) Math.pow(alpha.length, len);
      for (int c = 0; c < count; c++) {
        int[] l = new int[len]; int v = c;
        for (int i = 0; i < len; i++) { l[i] = alpha[v % alpha.length]; v /= alpha.length; }
        lists.add(l);
      }
    }
    List<Opt> out = new ArrayList<>();
    out.add(new Opt(false, 0, OBJ, null));
    int[] sups = new int[names + 2];
    sups[0] = OBJ; sups[1] = OTHER;
    for (int i = 0; i < names; i++) sups[i + 2] = i;
    for (int k : kinds) for (int s : sups) for (int[] l : lists) out.add(new Opt(true, k, s, l));
    return out;
  }

  static void set(int i, Opt o) { present[i] = o.present; kind[i] = o.kind; sup[i] = o.sup; list[i] = o.list; }

  static void sweep(String title, int names, int[] kinds, int maxLen) {
    List<Opt> opts = options(names, kinds, maxLen);
    n = names;
    int size = opts.size();
    long total = 1;
    for (int i = 0; i < names; i++) total *= size;
    for (long t = 0; t < total; t++) {
      long v = t;
      for (int i = 0; i < names; i++) { set(i, opts.get((int) (v % size))); v /= size; }
      judge();
    }
    report(title + " (" + size + " options per name)");
  }

  static void random(String title, int names, int maxLen, long count, long seed) {
    SplittableRandom rnd = new SplittableRandom(seed);
    n = names;
    for (long t = 0; t < count; t++) {
      for (int i = 0; i < n; i++) {
        present[i] = rnd.nextInt(8) != 0;
        kind[i] = rnd.nextInt(4);
        int s = rnd.nextInt(n + 2);
        sup[i] = s == n ? OBJ : s == n + 1 ? OTHER : s;
        if (rnd.nextInt(4) == 0) sup[i] = OBJ;
        if (rnd.nextInt(3) == 0) {
          int len = rnd.nextInt(maxLen + 1);
          list[i] = new int[len];
          for (int j = 0; j < len; j++) { int p = rnd.nextInt(n + 1); list[i][j] = p == n ? Z : p; }
        } else list[i] = null;
      }
      judge();
    }
    report(title);
  }

  /** A plant: records as "name kind super [list]" ("-" unmarked, "[]" an empty list; supers Object, Other or a name). */
  static void plant(String id, String... recs) {
    n = recs.length;
    Map<String, Integer> names = new HashMap<>();
    for (int i = 0; i < n; i++) names.put(recs[i].split(" ")[0], i);
    for (int i = 0; i < n; i++) {
      String[] f = recs[i].split(" ", 4);
      present[i] = true;
      kind[i] = Arrays.asList(KIND).indexOf(f[1]);
      sup[i] = f[2].equals("Object") ? OBJ : f[2].equals("Other") ? OTHER : names.get(f[2]);
      if (f[3].equals("-")) list[i] = null;
      else if (f[3].equals("[]")) list[i] = new int[0];
      else {
        String[] e = f[3].substring(1, f[3].length() - 1).split(",");
        list[i] = new int[e.length];
        for (int j = 0; j < e.length; j++) list[i][j] = e[j].equals("Z") ? Z : names.get(e[j]);
      }
    }
    System.out.println("plant " + id + ":" + show());
    System.out.println("  V " + fails(valid()) + "; P(all) " + (defn(0) ? "holds" : "fails") + "; P(any) " + (defn(1) ? "holds" : "fails")
        + "; N " + (defn(2) ? "holds" : "fails"));
    System.out.println("  W " + (ruleW() ? "holds" : "fails") + (ruleW() == (valid() == 0) ? ", as V" : ", NOT as V"));
  }

  public static void main(String[] args) {
    sweep("sweep A: two names, all four kinds, lists of up to three names", 2, new int[] {FINAL, CLASS, ABSTRACT, INTERFACE}, 3);
    sweep("sweep B: three names, kinds final, class and abstract, lists of up to two names", 3, new int[] {FINAL, CLASS, ABSTRACT}, 2);
    random("random C: four names, lists of up to three, 1,000,000 documents, seed 4", 4, 3, 1_000_000, 4L);
    random("random D: six names, lists of up to three, 500,000 documents, seed 6", 6, 3, 500_000, 6L);
    // F7's members: the plan's "but the root" exempts a listed root from (c); KS1 (c) and V3 do not.
    plant("F7a a root that lists itself (the note's T15)", "R abstract Object [R,A]", "A final R -");
    plant("F7b a root listed by its child", "R abstract Object [M]", "M abstract R [R]");
    plant("F7c the root listed by its child, beside two variants", "R abstract Object [M,A]", "M abstract R [R,B]", "A final R -", "B final M -");
    plant("F7d two candidate records list one class (the note's T9; P(any) admits it)", "R abstract Object [A,M]", "M abstract R [A]", "A final R -");
    // round 3's documents (F6) and the note's plants, each as the third redesign reads it
    plant("F6a ir/cycle.json marked, kinds as in the file", "Base class Sub [Sub]", "Sub final Base [Base]");
    plant("F6a' the same cycle, both abstract", "Base abstract Sub [Sub]", "Sub abstract Base [Base]");
    plant("F6b a marked root with an empty list", "R abstract Object []");
    plant("F6c a marked final record listed by a marked root", "R abstract Object [F]", "F final R [G]", "G final F -");
    plant("F6c' the same, of kind class", "R abstract Object [C]", "C class R [G]", "G final C -");
    plant("F6c'' the same, of kind interface", "R abstract Object [I]", "I interface R [G]", "G final I -");
    plant("T1 a marked record that is its own super and lists itself", "A abstract A [A]");
    plant("T2 a cycle of three marked records", "A abstract C [B]", "B abstract A [C]", "C abstract B [A]");
    plant("T3 a marked record below a cycle of two", "A abstract B [B,X]", "B abstract A [A]", "X abstract A [V]", "V final X -");
    plant("T4 a listed unmarked record of kind class (non-sealed)", "R abstract Object [A,N]", "A final R -", "N class R -");
    plant("T5 a listed unmarked record of kind abstract", "R abstract Object [A,N]", "A final R -", "N abstract R -");
    plant("T6 a listed unmarked interface", "R abstract Object [A,I]", "A final R -", "I interface Object -");
    plant("T7 a listed name with no record", "R abstract Object [A,Z]", "A final R -");
    plant("T8 a list that names a class twice (SDup)", "R abstract Object [A,A]", "A final R -");
    plant("T10 a marked record whose super is a marked record that does not list it", "R abstract Object [A]", "A final R -", "M abstract R [B]", "B final M -");
    plant("T11 a marked record whose super is an unmarked record", "U class Object -", "M abstract U [B]", "B final M -");
    plant("T12 a marked record whose super has no record (Enum: EB)", "E abstract Other [E1,E2]", "E1 final E -", "E2 final E -");
    plant("T14 a marked root listed by another marked root", "R abstract Object [Q]", "Q abstract Object [A]", "A final Q -");
    plant("T16 two marked records each other's super, one a root's child", "R abstract Object [A]", "A abstract B [B]", "B abstract A [A]");
    plant("K1 kotlinc's S (A, B, M; M lists C, D)", "S abstract Object [A,B,M]", "A final S -", "B final S -", "M abstract S [C,D]", "C final M -", "D final M -");
    plant("K2 two disjoint trees", "R abstract Object [A]", "A final R -", "Q abstract Object [B,C]", "B final Q -", "C final Q -");
    plant("K3 three node levels (S3, JD)", "R abstract Object [M,A]", "M abstract R [N]", "N abstract M [V]", "V final N -", "A final R -");
    plant("K4 an unmarked final record whose super is a node that does not list it", "R abstract Object [A]", "A final R -", "X final R -");
    plant("K5 a record whose super is a variant", "R abstract Object [A]", "A final R -", "Y class A -");
    plant("K6 ir/cycle.json as it is, no mark", "Base class Sub -", "Lone class Object -", "Sub final Base -");
    plant("K7 an unmarked abstract class with final subclasses (no candidate: no tree, valid)", "R abstract Object -", "A final R -", "B final R -");
    plant("K8 a variant listed by a node and extended by an unlisted class (K4 and K5 at once)", "R abstract Object [M]", "M abstract R [A]", "A final M -", "X class M -", "Y final A -");
  }
}
