// Review M6-T6: hand probes of tools/Must6.java's reading of KS3.3, KS7 and KS8 (javac and ECJ). No fixture marker: judged by
// run.sh against expected/must-probes.txt, each line derived by hand from plan/M6-tasks.md KS3 to KS8 and ir-spec L36 (see README.md).
package probe;

sealed abstract class JS permits JA, JB, JC {}

final class JA extends JS { final int v; JA(int v) { this.v = v; } }

final class JB extends JS { final int w; JB(int w) { this.w = w; } }

final class JC extends JS {}

sealed interface JI permits JX {}

record JX(int v) implements JI {}

public final class JavaP {
  private JavaP() {}

  static JS mk(int k) { return k > 0 ? new JA(k) : k < 0 ? new JB(k) : new JC(); }

  // A pattern binding on a local of a class tree: proved.
  public static int proved(int k) { JS s = mk(k); if (s instanceof JA a) return a.v; return 0; }

  // The cast to the other variant after the failed test: unproved.
  public static int unproved(int k) { JS s = mk(k); if (s instanceof JA a) return a.v; JB b = (JB) s; return b.w; }

  static JI mkI(int k) { return new JX(k); }

  // A sealed interface on a local: KS8 (the test's operand is an interface).
  public static int iface(int k) { JI s = mkI(k); if (s instanceof JX x) return x.v(); return 0; }

  // A node parameter (KS7).
  public static int param(JS s) { return s instanceof JA a ? a.v : 0; }

  // M6-T4c's step (L36): a copy through a cast that cannot throw is `assign(t, load s)`, so the test on t proves JA for s.
  public static int copyCast(int k) { JS s = mk(k); JS t = (JS) (Object) s; if (t instanceof JA a) return a.v + ((JA) s).v; return 0; }

  // A variant local cast up and stored keeps its class JA: the cast back to JA is no narrowing.
  public static int upKept(int k) { JA a0 = new JA(k); JS s = (JS) (Object) a0; return ((JA) s).v; }

  // The same local tested for the other variant: the cast after the test, JB on JA, is across the tree (KS3.2).
  public static int upAcross(int k) { JA a0 = new JA(k); JS s = (JS) (Object) a0; if (s instanceof JB b) return b.w; return 0; }
}
