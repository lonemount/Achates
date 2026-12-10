package review;

import java.util.*;

/**
 * Review M6-T4a, step 0, round 5 (F7's repair, the fourth redesign, decision "M6-T4a-r4"): the one statement of the validator's
 * rule (plan/M6-tasks.md, KS1, "The validator's rule is the definition, read on the records": the table's right column and the
 * rule under it, read here as W, clause by clause, from the plan's text) against the six checks V1 to V6 and round 4's per-entry
 * reading N (tools/Trees4.java), on larger documents than round 4's sweeps: random forests of up to 12 names that V admits, each mutated 1 to 3
 * times (a kind, a super, a list entry, a mark added or dropped, an entry duplicated, a list emptied, a record removed), and
 * random documents of 8 to 12 names with lists of up to 5 entries. Cycles of any length, chains of any depth, cross-tree lists,
 * a root that lists a root, roots listed by their trees, a candidate record listed by two. No clock, no file, a fixed seed: the
 * output is a function of this source. run.sh pins it in expected/trees5.txt (about 2 CPU s).
 */
public final class Trees5 {
  static final int OBJ = -1, OTHER = -2, Z = 99;
  static final int FINAL = 0, CLASS = 1, ABSTRACT = 2, INTERFACE = 3;
  static final String[] KIND = {"final", "class", "abstract", "interface"};
  static int n;
  static boolean[] present = new boolean[16];
  static int[] kind = new int[16], sup = new int[16];
  static int[][] list = new int[16][];

  static boolean rec(int x) { return x >= 0 && x < n && present[x]; }
  static boolean marked(int x) { return rec(x) && list[x] != null; }
  static boolean cand(int x) { return marked(x) && kind[x] == ABSTRACT && list[x].length >= 1; }

  /** W: the table's right column and the rule under it, clause by clause. */
  static boolean ruleW() {
    long marks = 0, nodes = 0;
    for (int x = 0; x < n; x++) if (marked(x)) marks |= 1L << x;
    for (int r = 0; r < n; r++) {
      if (!cand(r) || sup[r] != OBJ) continue;                  // a candidate record R whose super is java.lang.Object
      Set<Integer> t = new LinkedHashSet<>();                   // the smallest set of names that holds R and, for each candidate
      t.add(r);                                                 // record in it, every name that its list names
      for (boolean grew = true; grew; ) {
        grew = false;
        for (int m : new ArrayList<>(t)) if (cand(m)) for (int p : list[m]) grew |= t.add(p);
      }
      boolean closed = true;
      for (int m : t) if (cand(m)) for (int p : list[m]) if (!(rec(p) && sup[p] == m)) closed = false;  // (c) every entry
      for (int x : t) if (!(x == r || (rec(x) && kind[x] == FINAL) || cand(x))) closed = false;          // (d)
      for (int m : t) if (marked(m)) {                                                                     // (e) every list of the tree
        int[] l = list[m];
        for (int i = 0; i < l.length; i++) for (int j = 0; j < i; j++) if (l[i] == l[j]) closed = false;
      }
      if (closed) for (int x : t) if (cand(x)) nodes |= 1L << x;  // its nodes are its candidate records
    }
    return marks == nodes;
  }

  /** N: the per-entry reading of round 4 (the note's (c) read per entry, (e) on candidate records' lists). */
  static boolean ruleN() {
    long marks = 0, nodes = 0;
    for (int x = 0; x < n; x++) if (marked(x)) marks |= 1L << x;
    for (int r = 0; r < n; r++) {
      if (!cand(r) || sup[r] != OBJ) continue;
      Set<Integer> t = new LinkedHashSet<>();
      Deque<Integer> work = new ArrayDeque<>();
      t.add(r); work.add(r);
      while (!work.isEmpty()) { int m = work.poll(); if (!cand(m)) continue; for (int p : list[m]) if (t.add(p)) work.add(p); }
      boolean closed = true;
      for (int x : t) {
        for (int m : t) if (cand(m)) for (int p : list[m]) if (p == x && (!rec(x) || sup[x] != m)) closed = false;
        if (!(x == r || (rec(x) && kind[x] == FINAL) || cand(x))) closed = false;
      }
      for (int m : t) if (cand(m)) { int[] l = list[m]; for (int i = 0; i < l.length; i++) for (int j = 0; j < i; j++) if (l[i] == l[j]) closed = false; }
      if (closed) for (int x : t) if (cand(x)) nodes |= 1L << x;
    }
    return marks == nodes;
  }

  /** V1 to V6, bit i-1 set when Vi fails on some marked record. */
  static int valid() {
    int fail = 0;
    for (int x = 0; x < n; x++) {
      if (!marked(x)) continue;
      int[] l = list[x];
      if (kind[x] != ABSTRACT) fail |= 1;
      if (l.length == 0) fail |= 2;
      for (int i = 0; i < l.length; i++) {
        if (!rec(l[i])) fail |= 2;
        for (int j = 0; j < i; j++) if (l[i] == l[j]) fail |= 2;
        if (rec(l[i]) && sup[l[i]] != x) fail |= 4;
        if (rec(l[i]) && !(marked(l[i]) || kind[l[i]] == FINAL)) fail |= 8;
      }
      int s = sup[x];
      boolean named = false;
      if (marked(s)) for (int p : list[s]) if (p == x) named = true;
      if (!(s == OBJ || named)) fail |= 16;
      int y = x, steps = 0; boolean ok = true;
      while (sup[y] != OBJ) { y = sup[y]; if (!marked(y) || ++steps > n) { ok = false; break; } }
      if (!ok) fail |= 32;
    }
    return fail;
  }

  static String show() {
    StringBuilder b = new StringBuilder();
    for (int i = 0; i < n; i++) {
      String nm = "N" + i;
      if (!present[i]) { b.append(' ').append(nm).append("(absent)"); continue; }
      b.append(' ').append(nm).append('(').append(KIND[kind[i]]).append(" super ")
          .append(sup[i] == OBJ ? "Object" : sup[i] == OTHER ? "Other" : "N" + sup[i]);
      if (list[i] != null) {
        b.append(" marked [");
        for (int j = 0; j < list[i].length; j++) b.append(j == 0 ? "" : " ").append(list[i][j] == Z ? "Z" : "N" + list[i][j]);
        b.append(']');
      }
      b.append(')');
    }
    return b.toString();
  }

  static long docs, wv, wn, nv, valid, validMarked, maxDepthValid, deep;
  static final List<String> EX = new ArrayList<>();

  static void judge() {
    docs++;
    int vf = valid();
    boolean v = vf == 0, w = ruleW(), nn = ruleN();
    if (w != v) { wv++; if (EX.size() < 10) EX.add("W " + (w ? "holds" : "fails") + " V " + vf + ":" + show()); }
    if (w != nn) wn++;
    if (nn != v) nv++;
    if (v) { valid++; boolean any = false; int d = 0; for (int i = 0; i < n; i++) if (marked(i)) { any = true; int y = i, k = 0; while (sup[y] != OBJ) { y = sup[y]; k++; } d = Math.max(d, k); } if (any) validMarked++; maxDepthValid = Math.max(maxDepthValid, d); }
  }

  static void report(String title) {
    System.out.println(title + ": documents " + docs + ", V valid " + valid + " (" + validMarked + " with a mark; deepest node " + maxDepthValid + ")");
    System.out.println("  W disagrees with V on " + wv + "; W with N on " + wn + "; N with V on " + nv);
    for (String s : EX) System.out.println("    " + s);
    docs = wv = wn = nv = valid = validMarked = maxDepthValid = 0; EX.clear();
  }

  /** A random forest that V admits: roots with lists of candidate records and final classes, to depth 4, plus free records. */
  static void forest(SplittableRandom rnd) {
    for (int i = 0; i < n; i++) { present[i] = true; kind[i] = CLASS; sup[i] = OBJ; list[i] = null; }
    int next = 0;
    int roots = 1 + rnd.nextInt(3);
    List<Integer> open = new ArrayList<>();
    for (int r = 0; r < roots && next < n; r++) { kind[next] = ABSTRACT; sup[next] = OBJ; list[next] = new int[0]; open.add(next); next++; }
    while (next < n && !open.isEmpty()) {
      int parent = open.get(rnd.nextInt(open.size()));
      boolean node = rnd.nextInt(3) == 0 && next < n - 1;
      kind[next] = node ? ABSTRACT : FINAL;
      sup[next] = parent;
      if (node) { list[next] = new int[0]; open.add(next); }
      int[] l = list[parent]; list[parent] = Arrays.copyOf(l, l.length + 1); list[parent][l.length] = next;
      next++;
      if (rnd.nextInt(4) == 0) open.remove(Integer.valueOf(parent));
    }
    // a candidate record with an empty list is no node: give it a final child if room, else unmark it
    for (int i = 0; i < n; i++) if (list[i] != null && list[i].length == 0) { list[i] = null; kind[i] = rnd.nextBoolean() ? CLASS : ABSTRACT; }
    // the rest: free records of any kind, super Object, Other or a variant/unmarked record
    for (int i = next; i < n; i++) {
      kind[i] = rnd.nextInt(4);
      int s = rnd.nextInt(n + 2);
      sup[i] = s == n ? OBJ : s == n + 1 ? OTHER : s;
      if (rnd.nextInt(3) == 0) present[i] = false;
    }
  }

  static void mutate(SplittableRandom rnd) {
    int x = rnd.nextInt(n);
    switch (rnd.nextInt(9)) {
      case 0 -> kind[x] = rnd.nextInt(4);
      case 1 -> { int s = rnd.nextInt(n + 2); sup[x] = s == n ? OBJ : s == n + 1 ? OTHER : s; }
      case 2 -> { if (list[x] != null && list[x].length > 0) list[x][rnd.nextInt(list[x].length)] = rnd.nextInt(8) == 0 ? Z : rnd.nextInt(n); }
      case 3 -> { if (list[x] == null) list[x] = new int[rnd.nextInt(3)]; else list[x] = null; for (int j = 0; list[x] != null && j < list[x].length; j++) list[x][j] = rnd.nextInt(n); }
      case 4 -> { if (list[x] != null && list[x].length > 0) { int[] l = list[x]; list[x] = Arrays.copyOf(l, l.length + 1); list[x][l.length] = l[rnd.nextInt(l.length)]; } }
      case 5 -> { if (list[x] != null) list[x] = new int[0]; }
      case 6 -> present[x] = !present[x];
      case 7 -> { if (list[x] != null) { int[] l = list[x]; list[x] = Arrays.copyOf(l, l.length + 1); list[x][l.length] = rnd.nextInt(n); } }
      case 8 -> { int y = rnd.nextInt(n); if (list[y] != null) { int[] l = list[y]; list[y] = Arrays.copyOf(l, l.length + 1); list[y][l.length] = x; } }
      default -> { }
    }
  }

  public static void main(String[] args) {
    SplittableRandom rnd = new SplittableRandom(5L);
    for (int names : new int[] {8, 12}) {
      n = names;
      for (int t = 0; t < 200_000; t++) {
        forest(rnd);
        judge();                                   // the forest itself
        int muts = 1 + rnd.nextInt(3);
        for (int k = 0; k < muts; k++) mutate(rnd);
        judge();                                   // the mutated document
      }
      report("mutation sweep: forests of " + names + " names, each judged before and after 1 to 3 mutations");
    }
    for (int names : new int[] {8, 12}) {
      n = names;
      for (int t = 0; t < 150_000; t++) {
        for (int i = 0; i < n; i++) {
          present[i] = rnd.nextInt(8) != 0;
          kind[i] = rnd.nextInt(4);
          int s = rnd.nextInt(n + 2);
          sup[i] = s == n ? OBJ : s == n + 1 ? OTHER : s;
          if (rnd.nextInt(3) == 0) sup[i] = OBJ;
          if (rnd.nextInt(2) == 0) {
            int len = rnd.nextInt(6);
            list[i] = new int[len];
            for (int j = 0; j < len; j++) { int p = rnd.nextInt(n + 1); list[i][j] = p == n ? Z : p; }
          } else list[i] = null;
        }
        judge();
      }
      report("random sweep: " + names + " names, lists of up to 5");
    }
    // hand plants of shapes the small sweeps cannot hold
    plant("deep chain of 8 nodes and a variant", 10, d -> { for (int i = 0; i < 9; i++) { kind[i] = ABSTRACT; sup[i] = i == 0 ? OBJ : i - 1; list[i] = new int[] {i + 1}; } kind[9] = FINAL; sup[9] = 8; list[9] = null; });
    plant("the same, the deepest node also lists the root", 10, d -> { for (int i = 0; i < 9; i++) { kind[i] = ABSTRACT; sup[i] = i == 0 ? OBJ : i - 1; list[i] = new int[] {i + 1}; } list[8] = new int[] {9, 0}; kind[9] = FINAL; sup[9] = 8; list[9] = null; });
    plant("two closed trees, one root lists the other root", 6, d -> { set(0, ABSTRACT, OBJ, new int[] {1, 3}); set(1, FINAL, 0, null); set(2, FINAL, 3, null); set(3, ABSTRACT, OBJ, new int[] {2}); set(4, CLASS, OBJ, null); set(5, FINAL, OBJ, null); });
    plant("two closed trees, a node of one lists a variant of the other", 6, d -> { set(0, ABSTRACT, OBJ, new int[] {1, 2}); set(1, FINAL, 0, null); set(2, ABSTRACT, 0, new int[] {5, 4}); set(3, ABSTRACT, OBJ, new int[] {5}); set(4, FINAL, 2, null); set(5, FINAL, 3, null); });
    plant("a wide root of 11 variants", 12, d -> { int[] l = new int[11]; for (int i = 1; i < 12; i++) { l[i - 1] = i; set(i, FINAL, 0, null); } set(0, ABSTRACT, OBJ, l); });
    plant("a cycle of 5 marked records below a closed root's node", 8, d -> { set(0, ABSTRACT, OBJ, new int[] {1, 2}); set(1, FINAL, 0, null); set(2, ABSTRACT, 0, new int[] {3}); set(3, ABSTRACT, 7, new int[] {4}); set(4, ABSTRACT, 3, new int[] {5}); set(5, ABSTRACT, 4, new int[] {6}); set(6, ABSTRACT, 5, new int[] {7}); set(7, ABSTRACT, 6, new int[] {3}); });
    plant("a marked interface record listed by nothing, beside a closed tree", 4, d -> { set(0, ABSTRACT, OBJ, new int[] {1}); set(1, FINAL, 0, null); set(2, INTERFACE, OBJ, new int[] {3}); set(3, FINAL, 2, null); });
    plant("a closed tree whose variant is also the super of an unmarked class record", 4, d -> { set(0, ABSTRACT, OBJ, new int[] {1}); set(1, FINAL, 0, null); set(2, CLASS, 1, null); set(3, CLASS, 2, null); });
  }

  static void set(int i, int k, int s, int[] l) { present[i] = true; kind[i] = k; sup[i] = s; list[i] = l; }

  interface Doc { void build(int n); }

  static void plant(String id, int names, Doc doc) {
    n = names;
    for (int i = 0; i < n; i++) { present[i] = true; kind[i] = CLASS; sup[i] = OBJ; list[i] = null; }
    doc.build(n);
    int vf = valid();
    System.out.println("plant " + id + ":" + show());
    System.out.println("  V " + (vf == 0 ? "valid" : "fails " + vf) + "; W " + (ruleW() ? "holds" : "fails") + "; N " + (ruleN() ? "holds" : "fails") + (ruleW() == (vf == 0) ? " (as V)" : " (NOT as V)"));
  }
}
